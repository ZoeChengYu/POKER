// bigtwo.c — Big Two (Taiwan rules) CLI game
// Single-file C implementation (no jokers, no dragon, no "cut with bombs").
// Supports: Singles, Pairs, Trips, Straights, Full Houses, Four-of-a-kind(+kicker), Straight Flushes.
// 1 human + 1..4 AIs, English UI, hints + quick play, first trick must include 3C.
// After the human wins, AIs will auto-finish quickly and final rankings are shown.
//
// Build: gcc -O2 -std=c11 -Wall -Wextra -o bigtwo bigtwo.c
// Run  : ./bigtwo

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <ctype.h>

#define MAX_PLAYERS 5
#define DECK_SIZE 52
#define MAX_HAND 52         // Max cards per player (26 in 2-player game)
#define MAX_MOVE_CARDS 5
#define MAX_MOVES 65570    // C(26,5) = 65,780. Use this for MoveList/HintList.
#define NAME_LEN 32

typedef enum { CLUBS=0, DIAMONDS=1, HEARTS=2, SPADES=3 } Suit;

typedef struct { int r; int s; } Card; // r: 0..12 => 3..2, s: 0..3 => C,D,H,S

typedef enum {
    COMBO_NONE=0, COMBO_SINGLE=1, COMBO_PAIR=2, COMBO_TRIPS=3,
    COMBO_STRAIGHT=5, COMBO_FULLHOUSE=6, COMBO_FOURKIND=7, COMBO_STFLUSH=8
} ComboType;

typedef struct {
    ComboType type;
    int count;
    Card c[MAX_MOVE_CARDS];
    int categoryRank;   // 5-card only: Straight(0), FullHouse(1), FourKind(2), StFlush(3); else -1
    int topRank;        // for compare (e.g. straight/stflush top; FH=trip rank; 4K=quad rank)
    int topSuit;        // tiebreak for single/pair/straight/stflush
    int pairHighSuit;   // highest suit among the pair (same as topSuit but explicit)
} Combo;

typedef struct {
    char name[NAME_LEN];
    int isAI;
    Card hand[MAX_HAND];
    int handN;
    int out;
    int place;
} Player;

typedef struct {
    int numPlayers;     // 2..5 (including human)
    int humanIndex;     // human always index 0 in this build
    Player P[MAX_PLAYERS];
    int firstTrick;     // 1 until first trick is completed
    int currentPlayer;  // whose turn
    int lastPlayPlayer; // who played last (owner of table combo)
    int passesInRow;    // consecutive passes since last play
    int activeCount;    // players still with cards
    Combo table;        // current combo to beat (COMBO_NONE if free lead)
    int autoFinishMode; // after human wins, AI auto-plays remaining
    int finishedOrder[MAX_PLAYERS];
    int finishedCount;
    int trickJustEnded; // set to 1 when trick ends due to passes
} Game;

// ---------- Forward declarations ----------
static int combo_strength_key(const Combo *c);

// ---------- UI helpers ----------

static const char *rankStrShort[13] = {
    "3","4","5","6","7","8","9","10","J","Q","K","A","2"
};
static const char suitChar[4] = { 'C','D','H','S' };

static void print_card(const Card c) { printf("%s%c", rankStrShort[c.r], suitChar[c.s]); }
static void print_card_with_space(const Card c) { printf("%s%c ", rankStrShort[c.r], suitChar[c.s]); }

// case-insensitive equals (portable; avoid strcasecmp)
static int iequals(const char* a, const char* b){
    for (;; a++, b++){
        unsigned char ca = (unsigned char)*a, cb = (unsigned char)*b;
        if (tolower(ca) != tolower(cb)) return 0;
        if (ca == 0 || cb == 0) return ca == cb;
    }
}

// ---------- Rank/suit comparisons and helpers ----------

static int card_cmp(const void *a, const void *b) {
    const Card *x = (const Card*)a, *y = (const Card*)b;
    if (x->r != y->r) return x->r - y->r;
    return x->s - y->s;
}
static void sort_hand(Player *pl) { qsort(pl->hand, pl->handN, sizeof(Card), card_cmp); }
static int has_3C(const Card *arr, int n) {
    for (int i=0;i<n;i++) if (arr[i].r==0 && arr[i].s==CLUBS) return 1;
    return 0;
}

// ---------- Deck & dealing ----------

static void build_deck(Card deck[DECK_SIZE]) {
    int idx = 0;
    for (int r=0;r<13;r++) for (int s=0;s<4;s++) { deck[idx].r = r; deck[idx].s = s; idx++; }
}
static void shuffle_deck(Card deck[DECK_SIZE]) {
    for (int i=DECK_SIZE-1;i>0;i--) {
        int j = rand() % (i+1);
        Card tmp = deck[i]; deck[i]=deck[j]; deck[j]=tmp;
    }
}
static void deal(Game *G) {
    Card deck[DECK_SIZE];
    build_deck(deck);
    shuffle_deck(deck);
    for (int p=0;p<G->numPlayers;p++){ G->P[p].handN=0; G->P[p].out=0; G->P[p].place=0; }

    // simple round-robin dealing of all 52 cards
    int idx=0;
    while (idx<DECK_SIZE){
        for (int p=0;p<G->numPlayers && idx<DECK_SIZE; p++){
            G->P[p].hand[G->P[p].handN++] = deck[idx++];
        }
    }
    // sort hands and find starter (holder of 3C)
    int starter = 0;
    for (int p=0;p<G->numPlayers;p++){
        sort_hand(&G->P[p]);
        if (has_3C(G->P[p].hand, G->P[p].handN)) starter=p;
    }

    G->currentPlayer = starter;
    G->firstTrick = 1;
    G->activeCount = G->numPlayers;
    G->passesInRow = 0;
    G->finishedCount = 0;
    G->autoFinishMode = 0;
    G->table.type = COMBO_NONE;
    G->table.count = 0;
    G->lastPlayPlayer = starter;
    G->trickJustEnded = 0;
}

// ---------- Parsing input like "3C", "10h", "Qd", "tS" ----------

static int parse_suit_char(char c, int *outS) {
    c = toupper((unsigned char)c);
    if (c=='C'){ *outS=CLUBS; return 1; }
    if (c=='D'){ *outS=DIAMONDS; return 1; }
    if (c=='H'){ *outS=HEARTS; return 1; }
    if (c=='S'){ *outS=SPADES; return 1; }
    return 0;
}
static int parse_rank_token(const char *tok, int *outR, int *consumed) {
    // Accept: 2,3..9,10 (or T/t), J, Q, K, A
    if (!tok || !*tok) return 0;
    if (isdigit((unsigned char)tok[0])) {
        if (tok[0]=='1' && tok[1]=='0') { *outR = 7; *consumed = 2; return 1; } // "10"
        int d = tok[0]-'0';
        if (d==2){ *outR=12; *consumed=1; return 1; }      // "2"
        if (d>=3 && d<=9){ *outR=d-3; *consumed=1; return 1; } // 3..9
        return 0;
    } else {
        char c = toupper((unsigned char)tok[0]); *consumed = 1;
        if (c=='T'){ *outR=7;  return 1; }
        if (c=='J'){ *outR=8;  return 1; }
        if (c=='Q'){ *outR=9;  return 1; }
        if (c=='K'){ *outR=10; return 1; }
        if (c=='A'){ *outR=11; return 1; }
        if (c=='2'){ *outR=12; return 1; }
        return 0;
    }
}
static int parse_card_token(const char *tok, Card *out) {
    int r, s, cons=0;
    if (!parse_rank_token(tok, &r, &cons)) return 0;
    if (!tok[cons]) return 0;
    if (!parse_suit_char(tok[cons], &s)) return 0;
    out->r = r; out->s = s;
    return 1;
}

// ---------- Combo identification ----------

static int is_all_same_suit(const Card *a, int n) {
    for (int i=1;i<n;i++) if (a[i].s != a[0].s) return 0;
    return 1;
}
static int ranks_histogram(const Card *a, int n, int hist[13], int distinctRanks[13], int *drN) {
    for (int i=0;i<13;i++) hist[i]=0;
    for (int i=0;i<n;i++) hist[a[i].r]++;
    int cnt=0;
    for (int r=0;r<13;r++) if (hist[r]>0) distinctRanks[cnt++]=r;
    *drN = cnt;
    return 1;
}
static int ranks_are_cyclic_consecutive(const int *ranks, int n) {
    // check if there exists x such that {x,x+1,...,x+4} mod 13 equals the set
    for (int k=0;k<n;k++) {
        int x = ranks[k], ok = 1;
        for (int i=0;i<n;i++){
            int need = (x+i)%13, found=0;
            for (int j=0;j<n;j++){ if (ranks[j]==need){found=1;break;} }
            if (!found){ ok=0; break; }
        }
        if (ok) return 1;
    }
    return 0;
}
static int cyclic_top_rank_of_straight(const Card *a, int n) {
    int hist[13], distinct[13], drN=0;
    ranks_histogram(a,n,hist,distinct,&drN);
    for (int k=0;k<drN;k++){
        int x = distinct[k], ok=1;
        for (int i=0;i<5;i++){ int need=(x+i)%13; if (hist[need]==0){ ok=0; break; } }
        if (ok) return (x+4)%13;
    }
    // fallback (should not happen)
    int maxr = distinct[0]; for (int i=1;i<drN;i++) if (distinct[i]>maxr) maxr=distinct[i];
    return maxr;
}
static int identify_combo(const Card *in, int n, Combo *out) {
    Card a[MAX_MOVE_CARDS];
    for (int i=0;i<n;i++) a[i]=in[i];
    qsort(a, n, sizeof(Card), card_cmp);

    out->type = COMBO_NONE; out->count=n;
    out->categoryRank = -1; out->topRank=-1; out->topSuit=-1; out->pairHighSuit=-1;
    for (int i=0;i<n;i++) out->c[i]=a[i];

    if (n==1){
        out->type = COMBO_SINGLE; out->topRank = a[0].r; out->topSuit = a[0].s; return 1;
    } else if (n==2){
        if (a[0].r==a[1].r){
            out->type = COMBO_PAIR; out->topRank = a[1].r;
            out->pairHighSuit = (a[1].s > a[0].s ? a[1].s : a[0].s); out->topSuit = out->pairHighSuit;
            return 1;
        }
        return 0;
    } else if (n==3){
        if (a[0].r==a[1].r && a[1].r==a[2].r){ out->type = COMBO_TRIPS; out->topRank = a[0].r; return 1; }
        return 0;
    } else if (n==5){
        int hist[13], distinct[13], drN=0;
        ranks_histogram(a,n,hist,distinct,&drN);

        int isStraight=0, isFlush=0, isFour=0, isFull=0;
        isFlush = is_all_same_suit(a,n);
        if (drN==5) isStraight = ranks_are_cyclic_consecutive(distinct,5);

        int has4=0, has3=0, has2=0, quadRank=-1, tripRank=-1, pairRank=-1;
        for (int r=0;r<13;r++){
            if (hist[r]==4){ has4=1; quadRank=r; }
            if (hist[r]==3){ has3=1; tripRank=r; }
            if (hist[r]==2){ has2=1; pairRank=r; }
        }
        if (has3 && has2) isFull=1;
        if (has4) isFour=1;

        if (isStraight && isFlush){
            out->type = COMBO_STFLUSH; out->categoryRank = 3;
            out->topRank = cyclic_top_rank_of_straight(a,n);
            int suitTop=-1; for (int i=0;i<n;i++) if (a[i].r==out->topRank){ suitTop=a[i].s; break; }
            out->topSuit = suitTop; return 1;
        }
        if (isFour){ out->type = COMBO_FOURKIND; out->categoryRank = 2; out->topRank = quadRank; return 1; }
        if (isFull){ out->type = COMBO_FULLHOUSE; out->categoryRank = 1; out->topRank = tripRank; return 1; }
        if (isStraight){
            out->type = COMBO_STRAIGHT; out->categoryRank = 0;
            out->topRank = cyclic_top_rank_of_straight(a,n);
            int suitTop=-1; for (int i=0;i<n;i++) if (a[i].r==out->topRank){ suitTop=a[i].s; break; }
            out->topSuit = suitTop; return 1;
        }
        return 0;
    }
    return 0;
}

// ---------- Combo comparison ----------

static int compare_combos_same_size(const Combo *A, const Combo *B) {
    // Return: -1 if A<B, 0 if equal, +1 if A>B. Assumes A->count == B->count and valid.
    int n = A->count; if (n != B->count) return 0;

    if (n==1){
        if (A->topRank!=B->topRank) return (A->topRank > B->topRank)? +1:-1;
        if (A->topSuit!=B->topSuit) return (A->topSuit > B->topSuit)? +1:-1;
        return 0;
    } else if (n==2){
        if (A->type!=COMBO_PAIR || B->type!=COMBO_PAIR) return 0;
        if (A->topRank!=B->topRank) return (A->topRank > B->topRank)? +1:-1;
        if (A->pairHighSuit!=B->pairHighSuit) return (A->pairHighSuit > B->pairHighSuit)? +1:-1;
        return 0;
    } else if (n==3){
        if (A->type!=COMBO_TRIPS || B->type!=COMBO_TRIPS) return 0;
        if (A->topRank!=B->topRank) return (A->topRank > B->topRank)? +1:-1;
        return 0;
    } else if (n==5){
        if (A->categoryRank != B->categoryRank)
            return (A->categoryRank > B->categoryRank)? +1:-1;
        if (A->topRank!=B->topRank) return (A->topRank > B->topRank)? +1:-1;
        if (A->type==COMBO_STRAIGHT || A->type==COMBO_STFLUSH) {
            if (A->topSuit!=B->topSuit) return (A->topSuit > B->topSuit)? +1:-1;
        }
        return 0;
    }
    return 0;
}

// ---------- Hand / move operations ----------

static int card_equal(Card a, Card b){ return (a.r==b.r && a.s==b.s); }
static void remove_cards_from_hand(Player *pl, const Card *move, int m) {
    for (int i=0;i<m;i++){
        int pos=-1;
        for (int j=0;j<pl->handN;j++){ if (card_equal(pl->hand[j], move[i])){ pos=j; break; } }
        if (pos>=0){ for (int j=pos+1;j<pl->handN;j++) pl->hand[j-1]=pl->hand[j]; pl->handN--; }
    }
    sort_hand(pl);
}
static void print_hand(const Player *pl) {
    for (int i=0;i<pl->handN;i++) print_card_with_space(pl->hand[i]);
    printf("\n");
}
static void print_combo(const Combo *co) {
    for (int i=0;i<co->count;i++) print_card_with_space(co->c[i]);
    const char *label = "";
    switch(co->type){
        case COMBO_SINGLE: label="(Single)"; break;
        case COMBO_PAIR: label="(Pair)"; break;
        case COMBO_TRIPS: label="(Three of a Kind)"; break;
        case COMBO_STRAIGHT: label="(Straight)"; break;
        case COMBO_FULLHOUSE: label="(Full House)"; break;
        case COMBO_FOURKIND: label="(Four of a Kind)"; break;
        case COMBO_STFLUSH: label="(Straight Flush)"; break;
        default: break;
    }
    printf("%s", label);
}

// ---------- Move generation ----------

typedef struct { Combo list[MAX_MOVES]; int n; } MoveList;

static void add_move_if_valid(MoveList *L, const Card *pick, int k) {
    // Add boundary check in case C(n,k) exceeds MAX_MOVES (shouldn't with 65k)
    if (L->n >= MAX_MOVES) return;
    Combo c; if (identify_combo(pick,k,&c)) L->list[L->n++] = c;
}
static void choose_k_from(const Card *arr, int n, int k, int start, int depth, Card *pick, MoveList *out) {
    if (depth==k){ add_move_if_valid(out, pick, k); return; }
    for (int i=start; i<=n-(k-depth); i++){ pick[depth]=arr[i]; choose_k_from(arr,n,k,i+1,depth+1,pick,out); }
}
static void generate_all_leads(const Player *pl, MoveList *L, int mustInclude3C) {
    L->n=0; Card pick[MAX_MOVE_CARDS]; int ks[4]={1,2,3,5};
    for (int t=0;t<4;t++){ int k = ks[t]; choose_k_from(pl->hand, pl->handN, k, 0, 0, pick, L); }
    if (mustInclude3C) {
        int w=0; for (int i=0;i<L->n;i++) if (has_3C(L->list[i].c, L->list[i].count)) L->list[w++]=L->list[i];
        L->n = w;
    }
}
static void generate_all_following(const Player *pl, const Combo *table, MoveList *L) {
    L->n=0; Card pick[MAX_MOVE_CARDS]; int k=table->count;
    if (k<=0){ generate_all_leads(pl, L, 0); return; }
    choose_k_from(pl->hand, pl->handN, k, 0, 0, pick, L);
    int w=0;
    for (int i=0;i<L->n;i++){
        if (L->list[i].count==k && compare_combos_same_size(&L->list[i], table) > 0) L->list[w++]=L->list[i];
    }
    L->n = w;
}

// ---------- AI heuristics ----------

static int combo_strength_key(const Combo *c) {
    // Lower is weaker; used for greedy selection & hints
    int keyBase=0;
    if (c->count==1)      keyBase = (0<<20) + (c->topRank<<4) + (c->topSuit<0?0:c->topSuit);
    else if (c->count==2) keyBase = (1<<20) + (c->topRank<<4) + (c->pairHighSuit<0?0:c->pairHighSuit);
    else if (c->count==3) keyBase = (2<<20) + (c->topRank<<4);
    else if (c->count==5) keyBase = (3<<20) + ((c->categoryRank&0xF)<<8) + (c->topRank<<4) + (c->topSuit<0?0:c->topSuit);
    return keyBase;
}
static int qsort_combo_cmp(const void *a, const void *b) {
    const Combo *ca = (const Combo*)a;
    const Combo *cb = (const Combo*)b;
    int keyA = combo_strength_key(ca);
    int keyB = combo_strength_key(cb);
    if (keyA < keyB) return -1;
    if (keyA > keyB) return 1;
    return 0;
}
static int any_opponent_close_to_out(const Game *G, int self) {
    for (int p=0;p<G->numPlayers;p++){ if (p==self || G->P[p].out) continue; if (G->P[p].handN<=2) return 1; }
    return 0;
}
static int ai_choose_move(const Game *G, int idx, Combo *outMove) {
    const Player *me = &G->P[idx];
    static MoveList L; // Use static to avoid stack overflow
    if (G->table.type==COMBO_NONE) generate_all_leads(me, &L, G->firstTrick && (idx==G->currentPlayer));
    else                            generate_all_following(me, &G->table, &L);
    if (L.n==0) return 0; // pass

    int bestI = -1, bestKey = 0x7fffffff;
    int urgent = any_opponent_close_to_out(G, idx);

    for (int i=0;i<L.n;i++){
        int key = combo_strength_key(&L.list[i]);
        // *** MODIFIED: >=1 (was >=2) to conserve Full Houses as well ***
        if (!urgent && me->handN>7 && L.list[i].count==5 && L.list[i].categoryRank>=1) continue; // conserve FH, 4K, SF
        if (key < bestKey){ bestKey=key; bestI=i; }
    }
    if (bestI<0){ // if all were skipped for conservation, take the weakest anyway
        for (int i=0;i<L.n;i++){ int key = combo_strength_key(&L.list[i]); if (key < bestKey){ bestKey=key; bestI=i; } }
    }
    if (bestI>=0){ *outMove = L.list[bestI]; return 1; }
    return 0;
}

// ---------- Hints for human ----------

typedef struct { Combo list[MAX_MOVES]; int n; } HintList;

static void build_hints_for_human(const Game *G, HintList *HL) {
    HL->n=0; const Player *me=&G->P[G->humanIndex];
    static MoveList L; // Use static to avoid stack overflow
    int freshLead = (G->table.type==COMBO_NONE);
    if (freshLead) generate_all_leads(me, &L, G->firstTrick && (G->currentPlayer==G->humanIndex));
    else           generate_all_following(me, &G->table, &L);
    if (L.n==0) return;

    if (!freshLead){ // following: take the weakest up to MAX_HINTS
        static Combo tmp[MAX_MOVES]; // Use static to avoid stack overflow
        for (int i=0;i<L.n;i++) tmp[i]=L.list[i];
        // *** MODIFIED: qsort(tmp, ...) (was qsort(HL, ...)) ***
        qsort(tmp, L.n, sizeof(Combo), qsort_combo_cmp);
        // *** MODIFIED: MAX_HINTS is now MAX_MOVES ***
        for (int i=0;i<L.n && HL->n<MAX_MOVES;i++) HL->list[HL->n++]=tmp[i];
        return;
    }

    // fresh lead: ensure diversity (at least one of each size if available), then fill
    // Use static to avoid stack overflow
    static Combo singles[MAX_MOVES], pairs[MAX_MOVES], trips[MAX_MOVES], fives[MAX_MOVES];
    int ns=0,np=0,nt=0,nf=0;
    for (int i=0;i<L.n;i++){
        const Combo *c=&L.list[i];
        if      (c->count==1) singles[ns++]=*c;
        else if (c->count==2) pairs[np++]=*c;
        else if (c->count==3) trips[nt++]=*c;
        else if (c->count==5) fives[nf++]=*c;
    }
    // *** MODIFIED: Use qsort (was custom O(n^2) sort) ***
    qsort(singles, ns, sizeof(Combo), qsort_combo_cmp); qsort(pairs, np, sizeof(Combo), qsort_combo_cmp);
    qsort(trips, nt, sizeof(Combo), qsort_combo_cmp);   qsort(fives, nf, sizeof(Combo), qsort_combo_cmp);

    int is=0, ip=0, it=0, ifv=0;
    if (ns>0 && HL->n<MAX_MOVES) HL->list[HL->n++]=singles[is++];
    if (np>0 && HL->n<MAX_MOVES) HL->list[HL->n++]=pairs[ip++];
    if (nt>0 && HL->n<MAX_MOVES) HL->list[HL->n++]=trips[it++];
    if (nf>0 && HL->n<MAX_MOVES) HL->list[HL->n++]=fives[ifv++];

    while (HL->n<MAX_MOVES) { // interleave Pair -> Trips -> Fives -> Singles
        int added=0;
        if (ip<np && HL->n<MAX_MOVES){ HL->list[HL->n++]=pairs[ip++]; added=1; }
        if (it<nt && HL->n<MAX_MOVES){ HL->list[HL->n++]=trips[it++]; added=1; }
        if (ifv<nf && HL->n<MAX_MOVES){ HL->list[HL->n++]=fives[ifv++]; added=1; }
        if (is<ns && HL->n<MAX_MOVES){ HL->list[HL->n++]=singles[is++]; added=1; }
        if (!added) break;
    }
}
static void show_hints(const HintList *HL) {
    if (HL->n==0){ printf("Hint: No legal play that can beat the current hand. You may PASS.\n"); return; }
    // Only show a reasonable number of hints even if we generated thousands
    int showN = (HL->n > 8) ? 8 : HL->n; // Show max 8 hints
    printf("Hints (enter 1..%d to quick-play, %d total found):\n", showN, HL->n);
    for (int i=0;i<showN;i++){ printf("  %d) ", i+1); print_combo(&HL->list[i]); printf("\n"); }
}

// ---------- Turn / trick management ----------

static void announce_table(const Game *G) {
    if (G->table.type==COMBO_NONE) printf("Current play: (none) — fresh lead\n");
    else { printf("Current play by %s: ", G->P[G->lastPlayPlayer].name); print_combo(&G->table); printf("\n"); }
}
static void show_status(const Game *G) {
    printf("\n=== Status ===\n");
    for (int p=0;p<G->numPlayers;p++){
        if (G->P[p].out) printf("%s: OUT (place #%d)\n", G->P[p].name, G->P[p].place);
        else {
            if (p==G->humanIndex){ printf("%s: %d cards -> ", G->P[p].name, G->P[p].handN); print_hand(&G->P[p]); }
            else printf("%s: %d cards\n", G->P[p].name, G->P[p].handN);
        }
    }
    announce_table(G);
    printf("==============\n");
}
static int is_first_lead_and_must_include_3C(const Game *G, int idx) {
    return (G->firstTrick && G->table.type==COMBO_NONE && idx==G->currentPlayer);
}
static int validate_and_play_move(Game *G, int idx, const Combo *move, int verbose) {
    if (move->type==COMBO_NONE) return 0;

    if (G->table.type==COMBO_NONE) {
        if (is_first_lead_and_must_include_3C(G, idx) && !has_3C(move->c, move->count)) {
            if (verbose) printf("First move must include 3C. Try again.\n");
            return 0;
        }
    } else {
        if (move->count != G->table.count){
            if (verbose) printf("You must play the same number of cards (%d).\n", G->table.count);
            return 0;
        }
        if (compare_combos_same_size(move, &G->table) <= 0){
            if (verbose) printf("Your play is not strong enough to beat the current hand.\n");
            return 0;
        }
    }

    remove_cards_from_hand(&G->P[idx], move->c, move->count);
    G->table = *move;
    G->lastPlayPlayer = idx;
    G->passesInRow = 0;
    if (verbose){ printf("%s plays: ", G->P[idx].name); print_combo(&G->table); printf("\n"); }

    if (G->P[idx].handN==0 && !G->P[idx].out) {
        G->P[idx].out=1;
        G->P[idx].place = ++G->finishedCount;
        G->finishedOrder[G->finishedCount-1] = idx;
        G->activeCount--;
        printf("*** %s is OUT! (place #%d) ***\n", G->P[idx].name, G->P[idx].place);

        // Only when the human finishes, enable auto-finish of remaining AIs
        if (idx == G->humanIndex) G->autoFinishMode = 1;

        // Clear table and mark end of trick
        G->table.type = COMBO_NONE; G->table.count = 0;
        G->passesInRow = 0; G->firstTrick = 0;
    }
    return 1;
}
static void apply_pass(Game *G, int idx, int verbose) {
    if (verbose) printf("%s passes.\n", G->P[idx].name);
    // *** MODIFIED: Removed dead code block (if G->table.type==COMBO_NONE) ***
    // This check is handled by human_turn and ai_turn *before* calling apply_pass.
    G->passesInRow++;
    int aliveOthers = 0; for (int p=0;p<G->numPlayers;p++) if (!G->P[p].out) aliveOthers++;
    int needPasses = aliveOthers - 1; // all except last player who played
    if (G->passesInRow >= needPasses) {
        printf(">>> Trick ends. %s wins the trick and leads next.\n", G->P[G->lastPlayPlayer].name);
        G->currentPlayer = G->lastPlayPlayer;
        G->table.type = COMBO_NONE; G->table.count = 0;
        G->passesInRow = 0; G->firstTrick = 0;
        G->trickJustEnded = 1;
    }
}

// ---------- Human turn ----------

static int human_turn(Game *G) {
    Player *me=&G->P[G->humanIndex];
    show_status(G);

    // *** FIX: Use static to prevent Stack Overflow (4MB variable) ***
    static HintList HL; 
    build_hints_for_human(G, &HL);

    if (G->table.type!=COMBO_NONE) printf("You must play %d card(s) to beat the current hand or 'pass'.\n", G->table.count);
    else {
        printf("You lead. Play 1, 2, 3 or 5 cards");
        if (is_first_lead_and_must_include_3C(G, G->humanIndex)) printf(" (must include 3C)");
        printf(".\n");
    }
    if (HL.n>0) show_hints(&HL); else printf("No valid plays available.\n");

    char line[256];
    while (1){
        printf("Enter cards (e.g. \"3C 4D 5H 6S 7C\"), a number (hint), or 'pass': ");
        if (!fgets(line,sizeof(line),stdin)) return 0;
        line[strcspn(line,"\r\n")]=0; // strip newline
        char *p=line; while (*p==' ') p++; if (*p==0) continue;

        // quick play via hint index
        int allDigits=1; for (char *q=p; *q; q++) if (!isdigit((unsigned char)*q)){ allDigits=0; break; }
        if (allDigits){
            int k = atoi(p);
            // Note: HL.n could be > 8, but user can only quick-play the shown hints
            int showN = (HL.n > 8) ? 8 : HL.n;
            if (k>=1 && k<=showN){ Combo mv = HL.list[k-1]; if (validate_and_play_move(G, G->humanIndex, &mv, 1)) return 1; }
            else printf("Invalid hint number.\n");
            continue;
        }

        // pass
        if (iequals(p,"pass") || iequals(p,"p")){
            if (G->table.type==COMBO_NONE){ printf("You cannot pass on a fresh lead.\n"); continue; }
            apply_pass(G, G->humanIndex, 1);
            return 1;
        }

        // parse tokens -> selected cards
        Card pick[MAX_MOVE_CARDS]; int k=0;
        for (char *tok=strtok(p," \t"); tok; tok=strtok(NULL," \t")){
            if (k>=MAX_MOVE_CARDS){ printf("Too many cards. Play 1,2,3 or 5 cards only.\n"); k=0; break; }
            Card c; if (!parse_card_token(tok,&c)){ printf("Bad token: '%s'\n", tok); k=0; break; }
            int found=0, dup=0;
            for (int i=0;i<me->handN;i++){ if (card_equal(me->hand[i],c)){ found=1; break; } }
            for (int i=0;i<k;i++){ if (card_equal(pick[i],c)){ dup=1; break; } }
            if (!found){ printf("You don't have "); print_card(c); printf(".\n"); k=0; break; }
            if (dup){ printf("Duplicate card in selection.\n"); k=0; break; }
            pick[k++]=c;
        }
        if (k==0) continue;
        if (!(k==1||k==2||k==3||k==5)){ printf("You can only play 1, 2, 3, or 5 cards.\n"); continue; }
        Combo mv; if (!identify_combo(pick,k,&mv)){ printf("That selection is not a valid combination.\n"); continue; }
        if (validate_and_play_move(G, G->humanIndex, &mv, 1)) return 1;
    }
}
// ---------- AI turn and auto-play ----------

static void ai_fast_sleep(void){
    // Optional: add a tiny sleep to improve readability (POSIX nanosleep omitted for portability)
    // (no-op by default)
}
static void next_alive_player(Game *G) {
    int idx = G->currentPlayer;
    for (int step=1; step<=G->numPlayers; step++){
        int p = (idx + step) % G->numPlayers;
        if (!G->P[p].out){ G->currentPlayer = p; return; }
    }
}
static int everyone_finished(const Game *G){
    return (G->activeCount<=0 || G->finishedCount>=G->numPlayers-1);
}
static void finalize_last_place(Game *G){
    if (G->finishedCount < G->numPlayers){
        for (int p=0;p<G->numPlayers;p++){
            if (!G->P[p].out){
                G->P[p].out=1;
                G->P[p].place = ++G->finishedCount;
                G->finishedOrder[G->finishedCount-1] = p;
            }
        }
    }
}
static void ai_turn(Game *G, int idx) {
    if (G->P[idx].out) return;
    ai_fast_sleep();
    Combo mv; int ok = ai_choose_move(G, idx, &mv);
    if (!ok){ apply_pass(G, idx, 1); return; }
    validate_and_play_move(G, idx, &mv, 1);
}

// ---------- Main ----------

static void print_title(void){
    printf("====================================\n");
    printf("          Big Two (Taiwan)          \n");
    printf("====================================\n");
    printf("Rules: No jokers/dragon, no bomb-cut.\n");
    printf("5-card hierarchy: Straight < Full House < Four of a Kind < Straight Flush\n");
    printf("First trick must include 3C. Rank: 3..A < 2. Suit tiebreak: S > H > D > C\n\n");
}
static void setup_players(Game *G, int aiCount){
    G->numPlayers = aiCount + 1;
    G->humanIndex = 0;
    for (int p=0;p<G->numPlayers;p++){
        sprintf(G->P[p].name, (p==0)?"Human":"AI_%d", p);
        G->P[p].isAI = (p!=0);
        G->P[p].handN=0; G->P[p].out=0; G->P[p].place=0;
    }
}
static void show_results(const Game *G){
    printf("\n===== Final Ranking =====\n");
    for (int i=0;i<G->finishedCount;i++){
        int p = G->finishedOrder[i];
        printf("%d) %s\n", i+1, G->P[p].name);
    }
    printf("=========================\n\n");
}

int main(void){
    srand((unsigned)time(NULL));
    print_title();

    while (1){
        int aiCount=0;
        // *** MODIFIED: Comment reflects 1-4 AIs ***
        // 1 human + 1..4 AIs, English UI, ...

        printf("Enter number of AI players (1-4), or 0 to quit: ");
        if (scanf("%d", &aiCount)!=1){ return 0; }
        if (aiCount==0) { printf("Bye!\n"); return 0; }
        if (aiCount<1 || aiCount>4){
            // *** MODIFIED: Error message now 1..4 ***
            printf("Please enter 1..4.\n");
            int ch; while ((ch=getchar())!='\n' && ch!=EOF);
            continue;
        }

        int ch; while ((ch=getchar())!='\n' && ch!=EOF); // clear line

        Game G; memset(&G,0,sizeof(G));
        setup_players(&G, aiCount);
        deal(&G);

        printf("\nDealing complete. %s starts (has 3C).\n", G.P[G.currentPlayer].name);

        // Game loop
        while (!everyone_finished(&G)){
            if (G.P[G.currentPlayer].out) { next_alive_player(&G); continue; }

            if (!G.autoFinishMode && G.currentPlayer==G.humanIndex){
                if (!human_turn(&G)) break; // EOF / error
            } else {
                ai_turn(&G, G.currentPlayer);
            }

            // If a trick just ended due to passes, keep currentPlayer (lastPlayPlayer) to lead fresh
            if (G.trickJustEnded) { G.trickJustEnded = 0; }
            else { next_alive_player(&G); }
        }

        finalize_last_place(&G);
        show_results(&G);

        printf("Play again? (y/n): ");
        char buf[16]; if (!fgets(buf,sizeof(buf),stdin)) break;
        if (tolower((unsigned char)buf[0])!='y') break;
        printf("\n");
    }
    return 0;
}