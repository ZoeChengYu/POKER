.data
# ---------- Constants (from #define and enums) ----------
MAX_PLAYERS:    .word 5
DECK_SIZE:      .word 52
MAX_HAND:       .word 20
MAX_MOVE_CARDS: .word 5
MAX_HINTS:      .word 8
NAME_LEN:       .word 32

# Enum Suit
CLUBS:          .word 0
DIAMONDS:       .word 1
HEARTS:         .word 2
SPADES:         .word 3

# ---------- UI String Data ----------
rankStrShort:
    .word str_rank_3, str_rank_4, str_rank_5, str_rank_6
    .word str_rank_7, str_rank_8, str_rank_9, str_rank_10
    .word str_rank_J, str_rank_Q, str_rank_K, str_rank_A, str_rank_2
    
str_rank_3:     .asciiz "3"
str_rank_4:     .asciiz "4"
str_rank_5:     .asciiz "5"
str_rank_6:     .asciiz "6"
str_rank_7:     .asciiz "7"
str_rank_8:     .asciiz "8"
str_rank_9:     .asciiz "9"
str_rank_10:    .asciiz "10"
str_rank_J:     .asciiz "J"
str_rank_Q:     .asciiz "Q"
str_rank_K:     .asciiz "K"
str_rank_A:     .asciiz "A"
str_rank_2:     .asciiz "2"

suitChar:       .asciiz "CDHS"

space:          .asciiz " "

# ---------- String Labels for print_combo ----------
str_label_default:      .asciiz ""
str_label_single:       .asciiz "(Single)"
str_label_pair:         .asciiz "(Pair)"
str_label_trips:        .asciiz "(Three of a Kind)"
str_label_straight:     .asciiz "(Straight)"
str_label_fullhouse:    .asciiz "(Full House)"
str_label_fourkind:     .asciiz "(Four of a Kind)"
str_label_stflush:      .asciiz "(Straight Flush)"
.align 2

# Jump table for combo type strings
# Corresponds to ComboType enum:
# 0: COMBO_NONE
# 1: COMBO_SINGLE
# 2: COMBO_PAIR
# 3: COMBO_TRIPS
# 4: (unused) -> default
# 5: COMBO_STRAIGHT
# 6: COMBO_FULLHOUSE
# 7: COMBO_FOURKIND
# 8: COMBO_STFLUSH
combo_label_table:
    .word str_label_default
    .word str_label_single
    .word str_label_pair
    .word str_label_trips
    .word str_label_default     # Index 4
    .word str_label_straight
    .word str_label_fullhouse
    .word str_label_fourkind
    .word str_label_stflush

newline:                .asciiz "\n"

# ---------- Constants for MoveList ----------
# sizeof(Combo) = 64 bytes
#   type(4), count(4), c[5*8=40], categoryRank(4), topRank(4), topSuit(4), pairHighSuit(4)
SIZEOF_COMBO:   .word 64
MOVELIST_N_OFFSET: .word 262144 # 4096 * 64

# Local array for generate_all_leads
ks_array:       .word 1, 2, 3, 5

.align 4
# Static buffer for the AI's MoveList.
# sizeof(Combo) = 64 bytes. 4096 * 64 = 262144 bytes.
# Add 4 bytes for the 'n' counter. Total = 262148.
ai_move_list_buffer: .space 262148

# Constants (already defined, but good to remember)
# SIZEOF_COMBO:      .word 64
# MOVELIST_N_OFFSET: .word 262144

# ---------- String Labels for show_hints ----------
str_hint_pass:       .asciiz "Hint: No legal play that can beat the current hand. You may PASS.\n"
str_hint_header:     .asciiz "Hints (enter 1.."
str_hint_header_end: .asciiz " to quick-play):\n"
str_hint_prefix:     .asciiz "   "
str_hint_suffix:     .asciiz ") "

# ---------- Strings for UI ----------
str_play_none:      .asciiz "Current play: (none) — fresh lead\n"
str_play_by_1:      .asciiz "Current play by "
str_status_hdr_1:   .asciiz "\n=== Status ===\n"
str_status_hdr_2:   .asciiz "==============\n"
str_status_ai_1:  .asciiz ": "
str_status_ai_2:  .asciiz " cards\n"

str_status_human_1: .asciiz ": "
str_status_human_2: .asciiz " cards -> "

str_status_out_1: .asciiz ": OUT (place #"
str_status_out_2: .asciiz ")\n"
str_err_3c:         .asciiz "First move must include 3C. Try again.\n"
str_err_count_1:    .asciiz "You must play the same number of cards ("
str_err_count_2:    .asciiz ").\n"
str_err_weak:       .asciiz "Your play is not strong enough to beat the current hand.\n"
str_plays_1:        .asciiz " plays: "
str_player_out_1:   .asciiz "*** "
str_player_out_2:   .asciiz " is OUT! (place #"
str_player_out_3:   .asciiz " ) ***\n"
str_pass_1:         .asciiz " passes.\n"
str_pass_err:       .asciiz "(Note) Cannot pass on fresh lead; you must play. We'll keep turn.\n"
str_trick_end_1:    .asciiz ">>> Trick ends. "
str_trick_end_2:    .asciiz " wins the trick and leads next.\n"

# ---------- Strings for human_turn ----------
str_prompt_follow_1: .asciiz "You must play %d card(s) to beat the current hand or 'pass'.\n"
str_prompt_lead:     .asciiz "You lead. Play 1, 2, 3 or 5 cards"
str_prompt_3c:       .asciiz " (must include 3C)"
str_prompt_lead_end: .asciiz ".\n"
str_no_hints:        .asciiz "No hints available.\n"
str_prompt_enter:    .asciiz "Enter cards (e.g. \"3C 4D 5H 6S 7C\"), a number (hint), or 'pass': "
str_hint_invalid:    .asciiz "Invalid hint number.\n"
str_pass_token:      .asciiz "pass"
str_p_token:         .asciiz "p"
str_pass_lead_err:   .asciiz "You cannot pass on a fresh lead.\n"
str_tok_many_err:    .asciiz "Too many cards. Play 1,2,3 or 5 cards only.\n"
str_tok_bad_err_1:   .asciiz "Bad token: '"
str_tok_bad_err_2:   .asciiz "'\n"
str_tok_no_card_1:   .asciiz "You don't have "
str_tok_no_card_2:   .asciiz ".\n"
str_tok_dup_err:     .asciiz "Duplicate card in selection.\n"
str_tok_bad_k_err:   .asciiz "You can only play 1, 2, 3, or 5 cards.\n"
str_tok_invalid_err: .asciiz "That selection is not a valid combination.\n"

# ---------- Strings for print_title ----------
str_title_1:    .asciiz "====================================\n"
str_title_2:    .asciiz "        Big Two (Taiwan)        \n"
str_title_3:    .asciiz "Rules: No jokers/dragon, no bomb-cut.\n"
str_title_4:    .asciiz "5-card hierarchy: Straight < Full House < Four of a Kind < Straight Flush\n"
str_title_5:    .asciiz "First trick must include 3C. Rank: 3..A < 2. Suit tiebreak: S > H > D > C\n\n"

# ---------- Strings for setup_players ----------
.align 2
str_you:        .asciiz "You"
str_AI_prefix:  .asciiz "AI"

# ---------- Strings for show_results ----------
str_res_hdr_1:  .asciiz "\n===== Final Ranking =====\n"
str_res_hdr_2:  .asciiz "=========================\n\n"
str_res_suffix: .asciiz ") "

# ---------- Strings for main ----------
str_prompt_ai:  .asciiz "Enter number of AI players (2-4), or 0 to quit: "
str_bye:        .asciiz "Bye!\n"
str_err_2_4:    .asciiz "Please enter 2..4.\n"
str_deal_1:     .asciiz "\nDealing complete. "
str_deal_2:     .asciiz " starts (has 3C).\n"
str_play_again: .asciiz "Play again? (y/n): "

# ---------- Constants ----------
SIZEOF_GAME:    .word 1164
SIZEOF_PLAYER:  .word 208

.text
j main
.globl print_card print_card_with_space iequals sort_hand has_3C

# -----------------------------------------------------------------------------
# FUNCTION: print_card
# Prints a single card to the console without a trailing space (e.g., "10S", "KH").
# Arguments:
#   $a0 - Card c.r (passed by value)
#   $a1 - Card c.s (passed by value)
# -----------------------------------------------------------------------------
print_card:
    # --- Prologue ---
    addi $sp, $sp, -4
    sw   $ra, 0($sp)

    # --- Body ---
    move $t0, $a0           # t0 = card.r (from $a0)
    move $t1, $a1           # t1 = card.s (from $a1)

    # Print rank string
    sll  $t2, $t0, 2        # t2 = rank * 4 (offset into rankStrShort array)
    la   $t3, rankStrShort  # t3 = base address of rankStrShort
    add  $t3, $t3, $t2      # t3 = &rankStrShort[rank]
    lw   $a0, 0($t3)        # a0 = pointer to the rank string
    li   $v0, 4             # syscall for print_string
    syscall 		    

    # Print suit character
    la   $t3, suitChar      # t3 = base address of suitChar
    add  $t3, $t3, $t1      # t3 = &suitChar[suit]
    lb   $a0, 0($t3)        # a0 = the suit character itself
    li   $v0, 11            # syscall for print_character
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: print_card_with_space
# Prints a single card followed by a space.
# Arguments:
#   $a0 - Card c.r (passed by value)
#   $a1 - Card c.s (passed by value)
# -----------------------------------------------------------------------------
print_card_with_space:
    # --- Prologue ---
    addi $sp, $sp, -12
    sw   $ra, 0($sp)
    sw   $a0, 4($sp)        # Save c.r
    sw   $a1, 8($sp)        # Save c.s

    # --- Body ---
    # $a0 and $a1 are already set correctly for print_card
    jal  print_card         # Call print_card to print the card part

    # Print the trailing space
    la   $a0, space
    li   $v0, 4
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $a0, 4($sp)        # Restore original args (good practice)
    lw   $a1, 8($sp)
    addi $sp, $sp, 12
    jr   $ra
    
# -----------------------------------------------------------------------------
# FUNCTION: iequals
# Compares two strings case-insensitively.
# Arguments:
#   $a0 - Address of the first string.
#   $a1 - Address of the second string.
# Returns:
#   $v0 - 1 if they are equal, 0 otherwise.
# -----------------------------------------------------------------------------
iequals:
iequals_loop:
    lb   $t0, 0($a0)        # t0 = char from string a
    lb   $t1, 0($a1)        # t1 = char from string b

    # Convert char from string a to lowercase
    li   $t2, 'A'
    li   $t3, 'Z'
    blt  $t0, $t2, skip_lower_a # If char < 'A', skip
    bgt  $t0, $t3, skip_lower_a # If char > 'Z', skip
    addi $t0, $t0, 32           # It's an uppercase letter, add 32 to make it lower
skip_lower_a:

    # Convert char from string b to lowercase
    blt  $t1, $t2, skip_lower_b # If char < 'A', skip
    bgt  $t1, $t3, skip_lower_b # If char > 'Z', skip
    addi $t1, $t1, 32           # It's an uppercase letter, add 32 to make it lower
skip_lower_b:

    bne  $t0, $t1, iequals_notequal # If chars are different, strings are not equal
    beq  $t0, $zero, iequals_equal # If char is null terminator (and they are equal), strings are equal

    # Move to next characters
    addi $a0, $a0, 1
    addi $a1, $a1, 1
    j    iequals_loop

iequals_notequal:
    li   $v0, 0             # Return 0 (false)
    jr   $ra

iequals_equal:
    li   $v0, 1             # Return 1 (true)
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: sort_hand
# Sorts a player's hand using Bubble Sort.
# (The C code uses qsort, but implementing qsort's callback mechanism in MIPS is
# complex. Bubble sort is simpler to implement directly for this translation.)
# Sorting criteria: Primary by rank, secondary by suit.
# Arguments:
#   $a0 - Address of the Player struct.
# Returns:
#   None. The player's hand is sorted in-place.
# -----------------------------------------------------------------------------
sort_hand:
    # --- Prologue ---
    addi $sp, $sp, -28
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)      # s0 = player base address
    sw   $s1, 8($sp)      # s1 = hand base address
    sw   $s2, 12($sp)     # s2 = handN (count)
    sw   $s3, 16($sp)     # s3 = i (outer loop)
    sw   $s4, 20($sp)     # s4 = j (inner loop)
    sw   $s5, 24($sp)     # s5 = loop bound

    # --- Body ---
    move $s0, $a0
    
    # Get hand base address: player_addr + offsetof(hand)
    # offsetof(hand) = sizeof(name)[32] + sizeof(isAI)[4] = 36
    addi $s1, $s0, 36
    
    # Get handN: player_addr + offsetof(handN)
    # offsetof(handN) = 36 + sizeof(hand)[20*8=160] = 196
    lw   $s2, 196($s0)

    # Outer loop: for (i = 0; i < handN - 1; i++)
    li   $s3, 0 # i = 0
outer_loop_start:
    addi $s5, $s2, -1         # s5 = handN - 1
    bge  $s3, $s5, outer_loop_end

    # Inner loop: for (j = 0; j < handN - i - 1; j++)
    li   $s4, 0 # j = 0
inner_loop_start:
    sub  $s5, $s2, $s3       # s5 = handN - i
    addi $s5, $s5, -1       # s5 = handN - i - 1
    bge  $s4, $s5, inner_loop_end

    # Get addresses of hand[j] and hand[j+1]
    # Card size is 8 bytes.
    sll  $t0, $s4, 3         # t0 = j * 8
    add  $t1, $s1, $t0       # t1 = &hand[j]
    addi $t2, $t1, 8        # t2 = &hand[j+1]

    # Perform comparison (card_cmp logic)
    # if (hand[j] > hand[j+1])
    lw   $t3, 0($t1)         # t3 = hand[j].r
    lw   $t4, 0($t2)         # t4 = hand[j+1].r
    blt  $t3, $t4, no_swap   # if r1 < r2, no swap
    bgt  $t3, $t4, do_swap   # if r1 > r2, swap
    
    # Ranks are equal, check suits
    lw   $t3, 4($t1)         # t3 = hand[j].s
    lw   $t4, 4($t2)         # t4 = hand[j+1].s
    ble  $t3, $t4, no_swap   # if s1 <= s2, no swap

do_swap:
    # Swap the two 8-byte Card structs
    lw   $t5, 0($t1)         # Load card j
    lw   $t6, 4($t1)
    lw   $t7, 0($t2)         # Load card j+1
    lw   $t8, 4($t2)
    sw   $t7, 0($t1)         # Store card j+1 into j's slot
    sw   $t8, 4($t1)
    sw   $t5, 0($t2)         # Store card j into j+1's slot
    sw   $t6, 4($t2)

no_swap:
    addi $s4, $s4, 1         # j++
    j    inner_loop_start
inner_loop_end:

    addi $s3, $s3, 1         # i++
    j    outer_loop_start
outer_loop_end:

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    lw   $s5, 24($sp)
    addi $sp, $sp, 28
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: has_3C
# Checks if a given array of cards contains the 3 of Clubs.
# Arguments:
#   $a0 - Address of the card array.
#   $a1 - Number of cards in the array.
# Returns:
#   $v0 - 1 if the 3 of Clubs is found, 0 otherwise.
# -----------------------------------------------------------------------------
has_3C:
    # --- Prologue ---
    addi $sp, $sp, -4
    sw   $s0, 0($sp)      # s0 for loop counter i

    # --- Body ---
    li   $s0, 0             # i = 0
    li   $v0, 0             # Default return value is 0 (false)

has_3C_loop:
    bge  $s0, $a1, has_3C_end # if (i >= n), exit loop

    sll  $t0, $s0, 3         # t0 = i * 8 (offset for card struct)
    add  $t1, $a0, $t0       # t1 = &arr[i]

    lw   $t2, 0($t1)         # t2 = arr[i].r
    lw   $t3, 4($t1)         # t3 = arr[i].s

    bne  $t2, 0, has_3C_continue # if rank is not 3 (rank 0), continue
    bne  $t3, 0, has_3C_continue # if suit is not Clubs (suit 0), continue

    # Found 3 of Clubs
    li   $v0, 1             # Set return value to 1 (true)
    j    has_3C_end

has_3C_continue:
    addi $s0, $s0, 1         # i++
    j    has_3C_loop

has_3C_end:
    # --- Epilogue ---
    lw   $s0, 0($sp)
    addi $sp, $sp, 4
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: build_deck
# Initializes a 52-card deck array in standard order.
# Arguments:
#   $a0 - Address of the deck array (Card deck[DECK_SIZE])
# Returns:
#   None.
# -----------------------------------------------------------------------------
.globl build_deck
j main
build_deck:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = r (rank)
    sw   $s1, 8($sp)        # s1 = s (suit)
    sw   $s2, 12($sp)       # s2 = idx

    # --- Body ---
    li   $s2, 0             # idx = 0
    li   $s0, 0             # r = 0
build_deck_outer_loop:
    bge  $s0, 13, build_deck_outer_end # for (r=0; r<13; r++)

    li   $s1, 0             # s = 0
build_deck_inner_loop:
    bge  $s1, 4, build_deck_inner_end # for (s=0; s<4; s++)

    # Get address of deck[idx]
    sll  $t0, $s2, 3        # t0 = idx * 8 (size of Card)
    add  $t1, $a0, $t0      # t1 = &deck[idx]

    # deck[idx].r = r
    sw   $s0, 0($t1)
    # deck[idx].s = s
    sw   $s1, 4($t1)

    addi $s2, $s2, 1        # idx++
    addi $s1, $s1, 1        # s++
    j    build_deck_inner_loop
build_deck_inner_end:

    addi $s0, $s0, 1        # r++
    j    build_deck_outer_loop
build_deck_outer_end:

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: shuffle_deck
# Shuffles a 52-card deck using the Fisher-Yates algorithm.
# Arguments:
#   $a0 - Address of the deck array (Card deck[DECK_SIZE])
# Returns:
#   None.
# -----------------------------------------------------------------------------
.globl shuffle_deck
shuffle_deck:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = i (loop counter)
    sw   $s1, 8($sp)        # s1 = j (random index)
    sw   $s2,12($sp)

    # --- Body ---
    move $s2, $a0
    li   $s0, 51            # i = DECK_SIZE - 1
shuffle_loop_start:
    blez $s0, shuffle_loop_end # for (i=...; i>0; i--)

    # int j = rand() % (i+1);
    # We use syscall 42 (random int range).
    # $a0 = 0 (lower bound, ignored)
    # $a1 = i + 1 (upper bound, exclusive)
    # Result is returned in $a0.
    addi $a1, $s0, 1        # a1 = i + 1
    li   $v0, 42
    syscall
    move $s1, $a0           # s1 = j = random result

    # Get addresses for swap
    sll  $t0, $s0, 3        # t0 = i * 8
    add  $t1, $s2, $t0      # t1 = &deck[i]
    sll  $t2, $s1, 3        # t2 = j * 8
    add  $t3, $s2, $t2      # t3 = &deck[j]

    # Card tmp = deck[i];
    lw   $t4, 0($t1)        # t4 = tmp.r
    lw   $t5, 4($t1)        # t5 = tmp.s

    # deck[i] = deck[j];
    lw   $t6, 0($t3)
    lw   $t7, 4($t3)
    sw   $t6, 0($t1)
    sw   $t7, 4($t1)

    # deck[j] = tmp;
    sw   $t4, 0($t3)
    sw   $t5, 4($t3)

    addi $s0, $s0, -1       # i--
    j    shuffle_loop_start
shuffle_loop_end:

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2,12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: deal
# Builds, shuffles, and deals a deck of cards to all players.
# Resets the game state for a new round.
# Arguments:
#   $a0 - Address of the Game struct (Game *G)
# Returns:
#   None.
# -----------------------------------------------------------------------------
.globl deal
deal:
    # --- Prologue ---
    # Stack space:
    # 416 bytes for local deck (52 * 8)
    #  24 bytes for saved registers ($ra, $s0-s5)
    # Total: 440 bytes
    addi $sp, $sp, -440
    sw   $ra, 436($sp)
    sw   $s0, 432($sp)      # s0 = G (Game struct base)
    sw   $s1, 428($sp)      # s1 = p (player loop counter)
    sw   $s2, 424($sp)      # s2 = idx (card index)
    sw   $s3, 420($sp)      # s3 = starter
    sw   $s4, 416($sp)      # s4 = numPlayers
    sw   $s5, 412($sp)      # s5 = &deck (local deck on stack)

    # --- Body ---
    move $s0, $a0           # s0 = G
    move $s5, $sp           # s5 = address of local deck[0]

    # build_deck(deck);
    move $a0, $s5           # a0 = &deck
    jal  build_deck

    # shuffle_deck(deck);
    move $a0, $s5           # a0 = &deck
    jal  shuffle_deck

    # Load G->numPlayers
    lw   $s4, 0($s0)        # s4 = G->numPlayers (offset 0)

    # Loop 1: Reset players
    # for (int p=0; p<G->numPlayers; p++)
    li   $s1, 0             # p = 0
deal_reset_loop_start:
    bge  $s1, $s4, deal_reset_loop_end

    # Get &G->P[p]
    # Player struct size is 208 bytes (calculated in previous analysis)
    li   $t0, 208
    mul  $t0, $s1, $t0      # t0 = p * 208
    add  $t1, $s0, $t0      # t1 = &G->P[p] - 8
    add  $t1, $t1, 8        # t1 = &G->P[p] (offset 8)

    # G->P[p].handN=0; (offset 196)
    sw   $zero, 196($t1)
    # G->P[p].out=0; (offset 200)
    sw   $zero, 200($t1)
    # G->P[p].place=0; (offset 204)
    sw   $zero, 204($t1)

    addi $s1, $s1, 1        # p++
    j    deal_reset_loop_start
deal_reset_loop_end:

    # Loop 2: Deal cards
    li   $s2, 0             # idx = 0
deal_while_start:
    li   $t0, 52            # DECK_SIZE
    bge  $s2, $t0, deal_while_end # while (idx < DECK_SIZE)

    li   $s1, 0             # p = 0
deal_for_start:
    bge  $s1, $s4, deal_for_end # for (p=0; p<G->numPlayers; p++)
    bge  $s2, $t0, deal_for_end # ... && idx<DECK_SIZE

    # Get &G->P[p]
    li   $t1, 208
    mul  $t1, $s1, $t1
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[p]

    # Get G->P[p].handN
    lw   $t3, 196($t2)      # t3 = handN

    # Get &G->P[p].hand[handN]
    sll  $t4, $t3, 3        # t4 = handN * 8
    add  $t5, $t2, $t4      # t5 = &G->P[p].hand[0] + (handN*8)
    add  $t5, $t5, 36       # t5 = &G->P[p].hand[handN] (hand offset 36)

    # Get &deck[idx]
    sll  $t6, $s2, 3        # t6 = idx * 8
    add  $t7, $s5, $t6      # t7 = &deck[idx] (base is s5)

    # G->P[p].hand[handN] = deck[idx] (8-byte copy)
    lw   $t8, 0($t7)
    lw   $t9, 4($t7)
    sw   $t8, 0($t5)
    sw   $t9, 4($t5)

    # G->P[p].handN++
    addi $t3, $t3, 1
    sw   $t3, 196($t2)

    # idx++
    addi $s2, $s2, 1

    addi $s1, $s1, 1        # p++
    j    deal_for_start
deal_for_end:
    j    deal_while_start
deal_while_end:

    # Loop 3: Sort hands and find starter
    li   $s3, 0             # starter = 0
    li   $s1, 0             # p = 0
deal_sort_loop_start:
    bge  $s1, $s4, deal_sort_loop_end # for (p=0; p<G->numPlayers; p++)

    # Get &G->P[p]
    li   $t0, 208
    mul  $t0, $s1, $t0
    add  $t1, $s0, $t0
    add  $a0, $t1, 8        # a0 = &G->P[p]
    
    # sort_hand(&G->P[p])
    jal  sort_hand

    # Get &G->P[p] again
    li   $t0, 208
    mul  $t0, $s1, $t0
    add  $t1, $s0, $t0
    add  $t1, $t1, 8        # t1 = &G->P[p]

    # has_3C(G->P[p].hand, G->P[p].handN)
    add  $a0, $t1, 36       # a0 = G->P[p].hand (offset 36)
    lw   $a1, 196($t1)      # a1 = G->P[p].handN (offset 196)
    jal  has_3C

    # if (v0 != 0) starter = p
    beq  $v0, $zero, deal_no_starter_update
    move $s3, $s1           # starter = p
deal_no_starter_update:

    addi $s1, $s1, 1        # p++
    j    deal_sort_loop_start
deal_sort_loop_end:

    # Final Game struct setup
    # Game struct offsets:
    # 1048: firstTrick
    # 1052: currentPlayer
    # 1056: lastPlayPlayer
    # 1060: passesInRow
    # 1064: activeCount
    # 1068: table.type (COMBO_NONE = 0)
    # 1072: table.count
    # 1132: autoFinishMode
    # 1156: finishedCount
    # 1160: trickJustEnded

    sw   $s3, 1052($s0)     # G->currentPlayer = starter
    li   $t0, 1
    sw   $t0, 1048($s0)     # G->firstTrick = 1
    sw   $s4, 1064($s0)     # G->activeCount = G->numPlayers
    sw   $zero, 1060($s0)   # G->passesInRow = 0
    sw   $zero, 1156($s0)   # G->finishedCount = 0
    sw   $zero, 1132($s0)   # G->autoFinishMode = 0
    sw   $zero, 1068($s0)   # G->table.type = COMBO_NONE
    sw   $zero, 1072($s0)   # G->table.count = 0
    sw   $s3, 1056($s0)     # G->lastPlayPlayer = starter
    sw   $zero, 1160($s0)   # G->trickJustEnded = 0

    # --- Epilogue ---
    lw   $ra, 436($sp)
    lw   $s0, 432($sp)
    lw   $s1, 428($sp)
    lw   $s2, 424($sp)
    lw   $s3, 420($sp)
    lw   $s4, 416($sp)
    lw   $s5, 412($sp)
    addi $sp, $sp, 440      # Deallocate stack
    jr   $ra

.globl parse_suit_char parse_rank_token parse_card_token

# -----------------------------------------------------------------------------
# FUNCTION: parse_suit_char
# Parses a single character ('C', 'D', 'H', 'S') into a suit enum.
# Arguments:
#   $a0 - char c (passed as an int)
#   $a1 - int *outS
# Returns:
#   $v0 - 1 on success, 0 on failure.
# -----------------------------------------------------------------------------
parse_suit_char:
    # c = toupper((unsigned char)c);
    move $t0, $a0           # t0 = c
    li   $t1, 'a'
    li   $t2, 'z'
    blt  $t0, $t1, psc_toupper_skip
    bgt  $t0, $t2, psc_toupper_skip
    addi $t0, $t0, -32      # 'a' - 'A' = 32
psc_toupper_skip:

    # if (c=='C'){ *outS=CLUBS; return 1; }
    li   $t1, 'C'
    bne  $t0, $t1, psc_check_D
    sw   $zero, 0($a1)      # *outS = 0 (CLUBS)
    li   $v0, 1
    jr   $ra

    # if (c=='D'){ *outS=DIAMONDS; return 1; }
psc_check_D:
    li   $t1, 'D'
    bne  $t0, $t1, psc_check_H
    li   $t2, 1
    sw   $t2, 0($a1)        # *outS = 1 (DIAMONDS)
    li   $v0, 1
    jr   $ra

    # if (c=='H'){ *outS=HEARTS; return 1; }
psc_check_H:
    li   $t1, 'H'
    bne  $t0, $t1, psc_check_S
    li   $t2, 2
    sw   $t2, 0($a1)        # *outS = 2 (HEARTS)
    li   $v0, 1
    jr   $ra

    # if (c=='S'){ *outS=SPADES; return 1; }
psc_check_S:
    li   $t1, 'S'
    bne  $t0, $t1, psc_fail
    li   $t2, 3
    sw   $t2, 0($a1)        # *outS = 3 (SPADES)
    li   $v0, 1
    jr   $ra

    # return 0;
psc_fail:
    li   $v0, 0
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: parse_rank_token
# Parses a string token into a rank (0-12) and reports consumed chars.
# Arguments:
#   $a0 - const char *tok
#   $a1 - int *outR
#   $a2 - int *consumed
# Returns:
#   $v0 - 1 on success, 0 on failure.
# -----------------------------------------------------------------------------
parse_rank_token:
    # if (!tok || !*tok) return 0;
    beq  $a0, $zero, prt_fail # if (!tok)
    lb   $t0, 0($a0)        # t0 = tok[0]
    beq  $t0, $zero, prt_fail # if (!*tok)

    # if (isdigit((unsigned char)tok[0]))
    li   $t1, '0'
    li   $t2, '9'
    blt  $t0, $t1, prt_is_char
    bgt  $t0, $t2, prt_is_char

    # --- Is a Digit ---
    # if (tok[0]=='1' && tok[1]=='0') { *outR = 7; *consumed = 2; return 1; }
    li   $t1, '1'
    bne  $t0, $t1, prt_digit_not_10
    lb   $t1, 1($a0)
    li   $t2, '0'
    bne  $t1, $t2, prt_digit_not_10
    
    li   $t3, 7             # "10" rank
    sw   $t3, 0($a1)        # *outR = 7
    li   $t3, 2             # consumed 2
    sw   $t3, 0($a2)        # *consumed = 2
    li   $v0, 1
    jr   $ra

prt_digit_not_10:
    # int d = tok[0]-'0';
    li   $t1, '0'
    sub  $t2, $t0, $t1      # t2 = d

    # if (d==2){ *outR=12; *consumed=1; return 1; }
    li   $t1, 2
    bne  $t2, $t1, prt_check_3_9
    li   $t3, 12            # "2" rank
    sw   $t3, 0($a1)        # *outR = 12
    li   $t3, 1
    sw   $t3, 0($a2)        # *consumed = 1
    li   $v0, 1
    jr   $ra

    # if (d>=3 && d<=9){ *outR=d-3; *consumed=1; return 1; }
prt_check_3_9:
    li   $t1, 3
    blt  $t2, $t1, prt_fail # if (d < 3) fail
    li   $t1, 9
    bgt  $t2, $t1, prt_fail # if (d > 9) fail
    
    sub  $t3, $t2, 3        # rank = d - 3
    sw   $t3, 0($a1)        # *outR = d - 3
    li   $t3, 1
    sw   $t3, 0($a2)        # *consumed = 1
    li   $v0, 1
    jr   $ra

    # --- Is a Char ---
prt_is_char:
    # char c = toupper((unsigned char)tok[0]);
    # (t0 still holds tok[0])
    li   $t1, 'a'
    li   $t2, 'z'
    blt  $t0, $t1, prt_toupper_skip
    bgt  $t0, $t2, prt_toupper_skip
    addi $t0, $t0, -32      # convert to uppercase
prt_toupper_skip:

    # *consumed = 1;
    li   $t1, 1
    sw   $t1, 0($a2)

    # if (c=='T'){ *outR=7; return 1; }
    li   $t1, 'T'
    bne  $t0, $t1, prt_check_J
    li   $t2, 7
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

    # if (c=='J'){ *outR=8; return 1; }
prt_check_J:
    li   $t1, 'J'
    bne  $t0, $t1, prt_check_Q
    li   $t2, 8
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

    # if (c=='Q'){ *outR=9; return 1; }
prt_check_Q:
    li   $t1, 'Q'
    bne  $t0, $t1, prt_check_K
    li   $t2, 9
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

    # if (c=='K'){ *outR=10; return 1; }
prt_check_K:
    li   $t1, 'K'
    bne  $t0, $t1, prt_check_A
    li   $t2, 10
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

    # if (c=='A'){ *outR=11; return 1; }
prt_check_A:
    li   $t1, 'A'
    bne  $t0, $t1, prt_check_2
    li   $t2, 11
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

    # if (c=='2'){ *outR=12; return 1; }
prt_check_2:
    li   $t1, '2'
    bne  $t0, $t1, prt_fail
    li   $t2, 12
    sw   $t2, 0($a1)
    li   $v0, 1
    jr   $ra

prt_fail:
    # return 0;
    li   $v0, 0
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: parse_card_token
# Parses a full card token (e.g., "10S") into a Card struct.
# Arguments:
#   $a0 - const char *tok
#   $a1 - Card *out
# Returns:
#   $v0 - 1 on success, 0 on failure.
# -----------------------------------------------------------------------------
parse_card_token:
    # --- Prologue ---
    # Stack frame: 24 bytes
    # $sp+0:  local var s
    # $sp+4:  local var cons
    # $sp+8:  local var r
    # $sp+12: saved $s1 (out)
    # $sp+16: saved $s0 (tok)
    # $sp+20: saved $ra
    addi $sp, $sp, -24
    sw   $ra, 20($sp)
    sw   $s0, 16($sp)
    sw   $s1, 12($sp)

    move $s0, $a0           # s0 = tok
    move $s1, $a1           # s1 = out

    # if (!parse_rank_token(tok, &r, &cons)) return 0;
    move $a0, $s0           # a0 = tok
    addi $a1, $sp, 8        # a1 = &r
    addi $a2, $sp, 4        # a2 = &cons
    jal  parse_rank_token
    beq  $v0, $zero, pct_fail

    # if (!tok[cons]) return 0;
    lw   $t0, 4($sp)         # t0 = cons
    add  $t1, $s0, $t0       # t1 = &tok[cons]
    lb   $t2, 0($t1)         # t2 = tok[cons]
    beq  $t2, $zero, pct_fail

    # if (!parse_suit_char(tok[cons], &s)) return 0;
    move $a0, $t2           # a0 = tok[cons] (as char)
    addi $a1, $sp, 0        # a1 = &s
    jal  parse_suit_char
    beq  $v0, $zero, pct_fail

    # out->r = r; out->s = s;
    lw   $t0, 8($sp)         # t0 = r
    lw   $t1, 0($sp)         # t1 = s
    sw   $t0, 0($s1)         # out->r = r
    sw   $t1, 4($s1)         # out->s = s

    # return 1;
    li   $v0, 1
    j    pct_end

pct_fail:
    # return 0;
    li   $v0, 0

pct_end:
    # --- Epilogue ---
    lw   $ra, 20($sp)
    lw   $s0, 16($sp)
    lw   $s1, 12($sp)
    addi $sp, $sp, 24
    jr   $ra

.globl is_all_same_suit ranks_histogram ranks_are_cyclic_consecutive
.globl cyclic_top_rank_of_straight identify_combo

# -----------------------------------------------------------------------------
# FUNCTION: is_all_same_suit
# Checks if all cards in an array have the same suit.
# Arguments:
#   $a0 - const Card *a
#   $a1 - int n
# Returns:
#   $v0 - 1 if all same suit, 0 otherwise.
# -----------------------------------------------------------------------------
is_all_same_suit:
    # --- Prologue ---
    addi $sp, $sp, -12      # <<< --- 修正後 ---
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = i
    sw   $s1, 8($sp)        # s1 = first_suit

    # --- Body ---
    li   $t0, 1
    ble  $a1, $t0, iass_true # if n <= 1, return true

    lw   $s1, 4($a0)        # s1 = a[0].s
    li   $s0, 1             # i = 1
iass_loop:
    bge  $s0, $a1, iass_true # for (i=1; i<n; i++)

    sll  $t0, $s0, 3        # t0 = i * 8
    add  $t1, $a0, $t0      # t1 = &a[i]
    lw   $t2, 4($t1)        # t2 = a[i].s

    bne  $s1, $t2, iass_false # if (a[i].s != a[0].s) return 0

    addi $s0, $s0, 1        # i++
    j    iass_loop

iass_false:
    li   $v0, 0
    j    iass_end
iass_true:
    li   $v0, 1
iass_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    addi $sp, $sp, 12       # <<< --- 修正後 ---
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: ranks_histogram
# Fills a 13-int histogram and a list of distinct ranks from a card array.
# Arguments:
#   $a0 - const Card *a
#   $a1 - int n
#   $a2 - int hist[13]
#   $a3 - int distinctRanks[13]
#   16($sp) - int *drN (5th argument passed on the stack)
# Returns:
#   $v0 - 1 (always)
# -----------------------------------------------------------------------------
ranks_histogram:
    # --- Prologue ---
    addi $sp, $sp, -24
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = i (loop) / r (loop)
    sw   $s1, 8($sp)        # s1 = cnt
    sw   $s2, 12($sp)       # s2 = hist base ($a2)
    sw   $s3, 16($sp)       # s3 = distinctRanks base ($a3)
    sw   $s4, 20($sp)       # s4 = *drN (address)

    # --- Body ---
    move $s2, $a2
    move $s3, $a3
    lw   $s4,40($sp)    # Load 5th arg (&drN) from caller's stack frame

    # Loop 1: for (int i=0;i<13;i++) hist[i]=0;
    li   $s0, 0             # i = 0
rh_init_loop:
    bge  $s0, 13, rh_init_end
    sll  $t0, $s0, 2        # t0 = i * 4
    add  $t1, $s2, $t0      # t1 = &hist[i]
    sw   $zero, 0($t1)      # hist[i] = 0
    addi $s0, $s0, 1
    j    rh_init_loop
rh_init_end:

    # Loop 2: for (int i=0;i<n;i++) hist[a[i].r]++;
    li   $s0, 0             # i = 0
rh_fill_loop:
    bge  $s0, $a1, rh_fill_end
    sll  $t0, $s0, 3        # t0 = i * 8
    add  $t1, $a0, $t0      # t1 = &a[i]
    lw   $t2, 0($t1)        # t2 = r = a[i].r
    
    sll  $t3, $t2, 2        # t3 = r * 4
    add  $t4, $s2, $t3      # t4 = &hist[r]
    lw   $t5, 0($t4)        # t5 = hist[r]
    addi $t5, $t5, 1        # hist[r] + 1
    sw   $t5, 0($t4)        # hist[r] = ...
    
    addi $s0, $s0, 1
    j    rh_fill_loop
rh_fill_end:

    # Loop 3: for (int r=0;r<13;r++) if (hist[r]>0) distinctRanks[cnt++]=r;
    li   $s1, 0             # cnt = 0
    li   $s0, 0             # r = 0
rh_distinct_loop:
    bge  $s0, 13, rh_distinct_end
    sll  $t0, $s0, 2        # t0 = r * 4
    add  $t1, $s2, $t0      # t1 = &hist[r]
    lw   $t2, 0($t1)        # t2 = hist[r]
    blez $t2, rh_distinct_skip # if (hist[r] <= 0) skip
    
    sll  $t3, $s1, 2        # t3 = cnt * 4
    add  $t4, $s3, $t3      # t4 = &distinctRanks[cnt]
    sw   $s0, 0($t4)        # distinctRanks[cnt] = r
    addi $s1, $s1, 1        # cnt++
    
rh_distinct_skip:
    addi $s0, $s0, 1
    j    rh_distinct_loop
rh_distinct_end:

    # *drN = cnt;
    sw   $s1, 0($s4)
    li   $v0, 1             # return 1

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    addi $sp, $sp, 24
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: ranks_are_cyclic_consecutive
# Checks if a list of 5 distinct ranks forms a cyclic straight.
# Arguments:
#   $a0 - const int *ranks
#   $a1 - int n (assumed to be 5)
# Returns:
#   $v0 - 1 if it is a cyclic straight, 0 otherwise.
# -----------------------------------------------------------------------------
ranks_are_cyclic_consecutive:
    # --- Prologue ---
    addi $sp, $sp, -32
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = k
    sw   $s1, 8($sp)        # s1 = i
    sw   $s2, 12($sp)       # s2 = j
    sw   $s3, 16($sp)       # s3 = x
    sw   $s4, 20($sp)       # s4 = ok
    sw   $s5, 24($sp)       # s5 = need
    sw   $s6, 28($sp)       # s6 = found

    # --- Body ---
    li   $s0, 0             # for (k=0; k<n; k++)
racc_k_loop:
    bge  $s0, $a1, racc_ret_0

    sll  $t0, $s0, 2        # t0 = k * 4
    add  $t1, $a0, $t0      # t1 = &ranks[k]
    lw   $s3, 0($t1)        # s3 = x = ranks[k]
    li   $s4, 1             # ok = 1

    li   $s1, 0             # for (i=0; i<n; i++)
racc_i_loop:
    bge  $s1, $a1, racc_i_end

    add  $t0, $s3, $s1      # t0 = x + i
    li   $t1, 13
    div  $t0, $t1
    mfhi $s5                # s5 = need = (x+i) % 13
    li   $s6, 0             # found = 0

    li   $s2, 0             # for (j=0; j<n; j++)
racc_j_loop:
    bge  $s2, $a1, racc_j_end

    sll  $t0, $s2, 2        # t0 = j * 4
    add  $t1, $a0, $t0      # t1 = &ranks[j]
    lw   $t2, 0($t1)        # t2 = ranks[j]
    
    bne  $t2, $s5, racc_j_cont
    li   $s6, 1             # found = 1
    j    racc_j_end         # break
racc_j_cont:
    addi $s2, $s2, 1
    j    racc_j_loop
racc_j_end:

    beq  $s6, $zero, racc_not_found # if (!found)
    
    addi $s1, $s1, 1        # i++
    j    racc_i_loop
    
racc_not_found:
    li   $s4, 0             # ok = 0
    # (fall through to racc_i_end)

racc_i_end:
    bne  $s4, $zero, racc_ret_1 # if (ok) return 1
    
    addi $s0, $s0, 1        # k++
    j    racc_k_loop

racc_ret_0:
    li   $v0, 0
    j    racc_end
racc_ret_1:
    li   $v0, 1
racc_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    lw   $s5, 24($sp)
    lw   $s6, 28($sp)
    addi $sp, $sp, 32
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: cyclic_top_rank_of_straight
# Finds the top rank of a 5-card cyclic straight.
# Arguments:
#   $a0 - const Card *a
#   $a1 - int n (assumed 5)
# Returns:
#   $v0 - The top rank (0-12) of the straight.
# -----------------------------------------------------------------------------
cyclic_top_rank_of_straight:
    # --- Prologue ---
    # Stack frame: 128 bytes
    # 0..51:   hist[13]
    # 52..103: distinct[13]
    # 104:     drN
    # 108:     $s0 (k)
    # 112:     $s1 (i)
    # 116:     $s2 (maxr)
    # 120:     $s3 (drN_val)
    # 124:     $ra
    addi $sp, $sp, -128
    sw   $ra, 124($sp)
    sw   $s0, 108($sp)
    sw   $s1, 112($sp)
    sw   $s2, 116($sp)
    sw   $s3, 120($sp)
    
    # Need to save $a0, $a1 across call
    sw   $a0, 100($sp) # Temp save
    sw   $a1, 96($sp)  # Temp save

    # --- Body ---
    # Call ranks_histogram(a, n, &hist, &distinct, &drN)
    # $a0, $a1 are already set
    addi $a2, $sp, 0        # a2 = &hist
    addi $a3, $sp, 52       # a3 = &distinct
    addi $t0, $sp, 104      # t0 = &drN
    sw   $t0, 16($sp)       # Store 5th arg (&drN) for callee
    jal  ranks_histogram
    
    # Restore $a0, $a1
    lw   $a0, 100($sp)
    lw   $a1, 96($sp)

    lw   $s3, 104($sp)      # s3 = drN (the value)
    
    # for (int k=0; k<drN; k++)
    li   $s0, 0             # k = 0
ctrs_k_loop:
    bge  $s0, $s3, ctrs_fallback

    sll  $t0, $s0, 2        # t0 = k * 4
    add  $t1, $sp, 52       # t1 = &distinct
    add  $t1, $t1, $t0      # t1 = &distinct[k]
    lw   $t2, 0($t1)        # t2 = x = distinct[k]
    li   $t3, 1             # ok = 1

    # for (int i=0; i<5; i++)
    li   $s1, 0             # i = 0
ctrs_i_loop:
    bge  $s1, 5, ctrs_i_end

    add  $t4, $t2, $s1      # t4 = x + i
    li   $t5, 13
    div  $t4, $t5
    mfhi $t6                # t6 = need = (x+i) % 13
    
    sll  $t7, $t6, 2        # t7 = need * 4
    add  $t8, $sp, $t7      # t8 = &hist[need] (hist base is $sp+0)
    lw   $t9, 0($t8)        # t9 = hist[need]
    
    bnez $t9, ctrs_i_cont   # if (hist[need] != 0)
    li   $t3, 0             # ok = 0
    j    ctrs_i_end         # break
ctrs_i_cont:
    addi $s1, $s1, 1
    j    ctrs_i_loop
ctrs_i_end:

    beq  $t3, $zero, ctrs_k_cont # if (!ok) continue
    
    # if (ok) return (x+4)%13;
    add  $t0, $t2, 4        # t0 = x + 4
    li   $t1, 13
    div  $t0, $t1
    mfhi $v0                # v0 = (x+4) % 13
    j    ctrs_end

ctrs_k_cont:
    addi $s0, $s0, 1
    j    ctrs_k_loop

    # Fallback
ctrs_fallback:
    add  $t0, $sp, 52       # t0 = &distinct[0]
    lw   $s2, 0($t0)        # s2 = maxr = distinct[0]
    
    li   $s1, 1             # i = 1
ctrs_fb_loop:
    bge  $s1, $s3, ctrs_fb_end # for (i=1; i<drN; i++)
    
    sll  $t0, $s1, 2        # t0 = i * 4
    add  $t1, $sp, 52
    add  $t1, $t1, $t0      # t1 = &distinct[i]
    lw   $t2, 0($t1)        # t2 = distinct[i]
    
    ble  $t2, $s2, ctrs_fb_cont
    move $s2, $t2           # maxr = distinct[i]
    
ctrs_fb_cont:
    addi $s1, $s1, 1
    j    ctrs_fb_loop
ctrs_fb_end:
    move $v0, $s2           # return maxr

ctrs_end:
    # --- Epilogue ---
    lw   $ra, 124($sp)
    lw   $s0, 108($sp)
    lw   $s1, 112($sp)
    lw   $s2, 116($sp)
    lw   $s3, 120($sp)
    addi $sp, $sp, 128
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: identify_combo
# Identifies the combo type of a set of cards.
# Arguments:
#   $a0 - const Card *in
#   $a1 - int n
#   $a2 - Combo *out
# Returns:
#   $v0 - 1 on success, 0 on failure.
# -----------------------------------------------------------------------------
identify_combo:
    # --- Prologue ---
    # Stack frame: 224 bytes
    # 0..39:   Card a[5] (40)
    # 40..91:  int hist[13] (52)
    # 92..143: int distinct[13] (52)
    # 144:     int drN (4)
    # 148:     int isStraight (4)
    # 152:     int isFlush (4)
    # 156:     int isFour (4)
    # 160:     int isFull (4)
    # 164:     int has4 (4)
    # 168:     int has3 (4)
    # 172:     int has2 (4)
    # 176:     int quadRank (4)
    # 180:     int tripRank (4)
    # 184:     int pairRank (4)
    # 188..219: Saved $s0-s7, $ra (36)
    addi $sp, $sp, -224
    sw   $ra, 216($sp)
    sw   $s0, 212($sp)      # s0 = n
    sw   $s1, 208($sp)      # s1 = out
    sw   $s2, 204($sp)      # s2 = i
    sw   $s3, 200($sp)      # s3 = j
    sw   $s4, 196($sp)      # s4 = loop bound
    sw   $s5, 192($sp)      # s5 = &a[j]
    sw   $s6, 188($sp)      # s6 = &a[j+1]

    # --- Body ---
    move $s0, $a1           # s0 = n
    move $s1, $a2           # s1 = out

    # Copy `in` to local `a`
    li   $s2, 0             # i = 0
ic_copy_loop:
    bge  $s2, $s0, ic_copy_end
    sll  $t0, $s2, 3        # t0 = i * 8
    add  $t1, $a0, $t0      # t1 = &in[i]
    add  $t2, $sp, $t0      # t2 = &a[i] (a base is $sp)
    lw   $t3, 0($t1)
    lw   $t4, 4($t1)
    sw   $t3, 0($t2)
    sw   $t4, 4($t2)
    addi $s2, $s2, 1
    j    ic_copy_loop
ic_copy_end:

    # Bubble sort local `a` (qsort replacement)
    li   $s2, 0             # i = 0
ic_sort_outer:
    addi $s4, $s0, -1
    bge  $s2, $s4, ic_sort_end # for (i=0; i<n-1; i++)

    li   $s3, 0             # j = 0
ic_sort_inner:
    sub  $s4, $s0, $s2
    addi $s4, $s4, -1
    bge  $s3, $s4, ic_sort_inner_end # for (j=0; j<n-i-1; j++)

    sll  $t0, $s3, 3        # t0 = j * 8
    add  $s5, $sp, $t0      # s5 = &a[j]
    add  $s6, $s5, 8        # s6 = &a[j+1]

    lw   $t1, 0($s5)        # t1 = a[j].r
    lw   $t2, 0($s6)        # t2 = a[j+1].r
    blt  $t1, $t2, ic_sort_no_swap
    bgt  $t1, $t2, ic_sort_do_swap
    
    lw   $t1, 4($s5)        # t1 = a[j].s
    lw   $t2, 4($s6)        # t2 = a[j+1].s
    ble  $t1, $t2, ic_sort_no_swap
    
ic_sort_do_swap:
    lw   $t3, 0($s5)
    lw   $t4, 4($s5)
    lw   $t5, 0($s6)
    lw   $t6, 4($s6)
    sw   $t5, 0($s5)
    sw   $t6, 4($s5)
    sw   $t3, 0($s6)
    sw   $t4, 4($s6)
    
ic_sort_no_swap:
    addi $s3, $s3, 1
    j    ic_sort_inner
ic_sort_inner_end:
    addi $s2, $s2, 1
    j    ic_sort_outer
ic_sort_end:

    # Initialize `out` struct
    sw   $zero, 0($s1)      # out->type = COMBO_NONE
    sw   $s0, 4($s1)        # out->count = n
    li   $t0, -1
    sw   $t0, 48($s1)       # out->categoryRank = -1
    sw   $t0, 52($s1)       # out->topRank = -1
    sw   $t0, 56($s1)       # out->topSuit = -1
    sw   $t0, 60($s1)       # out->pairHighSuit = -1
    
    # Copy sorted `a` to `out->c`
    li   $s2, 0             # i = 0
ic_outcopy_loop:
    bge  $s2, $s0, ic_outcopy_end
    sll  $t0, $s2, 3        # t0 = i * 8
    add  $t1, $sp, $t0      # t1 = &a[i]
    add  $t2, $s1, 8        # t2 = &out->c[0]
    add  $t2, $t2, $t0      # t2 = &out->c[i]
    lw   $t3, 0($t1)
    lw   $t4, 4($t1)
    sw   $t3, 0($t2)
    sw   $t4, 4($t2)
    addi $s2, $s2, 1
    j    ic_outcopy_loop
ic_outcopy_end:

    # --- if (n==1) ---
    bne  $s0, 1, ic_n_is_2
    li   $t0, 1             # COMBO_SINGLE
    sw   $t0, 0($s1)        # out->type
    lw   $t0, 0($sp)        # a[0].r
    sw   $t0, 52($s1)       # out->topRank
    lw   $t0, 4($sp)        # a[0].s
    sw   $t0, 56($s1)       # out->topSuit
    li   $v0, 1
    j    ic_end

    # --- else if (n==2) ---
ic_n_is_2:
    bne  $s0, 2, ic_n_is_3
    lw   $t0, 0($sp)        # a[0].r
    lw   $t1, 8($sp)        # a[1].r
    bne  $t0, $t1, ic_fail  # if (a[0].r != a[1].r)
    
    li   $t0, 2             # COMBO_PAIR
    sw   $t0, 0($s1)        # out->type
    sw   $t1, 52($s1)       # out->topRank = a[1].r
    lw   $t0, 4($sp)        # a[0].s
    lw   $t1, 12($sp)       # a[1].s
    bgt  $t0, $t1, ic_pair_s0_high
    move $t2, $t1
    j    ic_pair_s_set
ic_pair_s0_high:
    move $t2, $t0
ic_pair_s_set:
    sw   $t2, 60($s1)       # out->pairHighSuit
    sw   $t2, 56($s1)       # out->topSuit
    li   $v0, 1
    j    ic_end

    # --- else if (n==3) ---
ic_n_is_3:
    bne  $s0, 3, ic_n_is_5
    lw   $t0, 0($sp)        # a[0].r
    lw   $t1, 8($sp)        # a[1].r
    lw   $t2, 16($sp)       # a[2].r
    bne  $t0, $t1, ic_fail
    bne  $t1, $t2, ic_fail
    
    li   $t0, 3             # COMBO_TRIPS
    sw   $t0, 0($s1)        # out->type
    sw   $t0, 52($s1)       # out->topRank = a[0].r
    li   $v0, 1
    j    ic_end
    
    # --- else if (n==5) ---
ic_n_is_5:
    bne  $s0, 5, ic_fail
    
    # Call ranks_histogram(&a, n, &hist, &distinct, &drN)
    move $a0, $sp           # a0 = &a
    move $a1, $s0           # a1 = n (5)
    addi $a2, $sp, 40       # a2 = &hist
    addi $a3, $sp, 92       # a3 = &distinct
    addi $t0, $sp, 144      # t0 = &drN
    sw   $t0, 16($sp)       # Store 5th arg
    jal  ranks_histogram
    
    # Call is_all_same_suit(&a, n)
    move $a0, $sp           # a0 = &a
    move $a1, $s0           # a1 = n (5)
    jal  is_all_same_suit
    sw   $v0, 152($sp)      # isFlush = $v0
    
    # Check isStraight
    lw   $t0, 144($sp)      # t0 = drN
    bne  $t0, 5, ic_n5_not_straight
    
    # Call ranks_are_cyclic_consecutive(&distinct, 5)
    addi $a0, $sp, 92       # a0 = &distinct
    li   $a1, 5             # a1 = 5
    jal  ranks_are_cyclic_consecutive
    sw   $v0, 148($sp)      # isStraight = $v0
    j    ic_n5_hist_loop
ic_n5_not_straight:
    sw   $zero, 148($sp)    # isStraight = 0

    # Analyze histogram
ic_n5_hist_loop:
    sw   $zero, 164($sp)    # has4 = 0
    sw   $zero, 168($sp)    # has3 = 0
    sw   $zero, 172($sp)    # has2 = 0
    li   $t0, -1
    sw   $t0, 176($sp)      # quadRank = -1
    sw   $t0, 180($sp)      # tripRank = -1
    sw   $t0, 184($sp)      # pairRank = -1
    
    li   $s2, 0             # r = 0
ic_n5_hist_r_loop:
    bge  $s2, 13, ic_n5_hist_r_end
    
    sll  $t0, $s2, 2        # t0 = r * 4
    add  $t1, $sp, 40       # t1 = &hist base
    add  $t1, $t1, $t0      # t1 = &hist[r]
    lw   $t2, 0($t1)        # t2 = hist[r]
    
    bne  $t2, 4, ic_h_not_4
    li   $t3, 1
    sw   $t3, 164($sp)      # has4 = 1
    sw   $s2, 176($sp)      # quadRank = r
ic_h_not_4:
    bne  $t2, 3, ic_h_not_3
    li   $t3, 1
    sw   $t3, 168($sp)      # has3 = 1
    sw   $s2, 180($sp)      # tripRank = r
ic_h_not_3:
    bne  $t2, 2, ic_h_not_2
    li   $t3, 1
    sw   $t3, 172($sp)      # has2 = 1
    sw   $s2, 184($sp)      # pairRank = r
ic_h_not_2:
    addi $s2, $s2, 1
    j    ic_n5_hist_r_loop
ic_n5_hist_r_end:

    # Check for FullHouse
    lw   $t0, 168($sp)      # has3
    lw   $t1, 172($sp)      # has2
    beq  $t0, $zero, ic_n5_not_full
    beq  $t1, $zero, ic_n5_not_full
    li   $t2, 1
    sw   $t2, 160($sp)      # isFull = 1
    j    ic_n5_check_4k
ic_n5_not_full:
    sw   $zero, 160($sp)    # isFull = 0
    
    # Check for FourKind
ic_n5_check_4k:
    lw   $t0, 164($sp)      # has4
    sw   $t0, 156($sp)      # isFour = has4
    
    # --- Check combos in order ---
    
    # if (isStraight && isFlush)
    lw   $t0, 148($sp)      # isStraight
    lw   $t1, 152($sp)      # isFlush
    beq  $t0, $zero, ic_n5_not_stflush
    beq  $t1, $zero, ic_n5_not_stflush
    
    # Is STFLUSH
    li   $t0, 8             # COMBO_STFLUSH
    sw   $t0, 0($s1)        # out->type
    li   $t0, 3
    sw   $t0, 48($s1)       # categoryRank = 3
    
    move $a0, $sp           # a0 = &a
    move $a1, $s0           # a1 = n (5)
    jal  cyclic_top_rank_of_straight
    sw   $v0, 52($s1)       # out->topRank = $v0
    move $s2, $v0           # s2 = topRank
    
    li   $s3, 0             # i = 0
ic_stflush_suit_loop:
    sll  $t3, $s3, 3        # t3 = i * 8
    add  $t3, $sp, $t3      # t3 = &a[i] (base is $sp)
    lw   $t0, 0($t3)        # &a[i].r
    bne  $t0, $s2, ic_stflush_suit_cont
    lw   $t1, 4($t3)        # &a[i].s
    sw   $t1, 56($s1)       # out->topSuit
    j    ic_stflush_suit_end
ic_stflush_suit_cont:
    # (do not modify $sp)
    addi $s3, $s3, 1
    blt  $s3, 5, ic_stflush_suit_loop
ic_stflush_suit_end:
    li   $v0, 1
    j    ic_end             # Return success

ic_n5_not_stflush:
    # if (isFour)
    lw   $t0, 156($sp)      # isFour
    beq  $t0, $zero, ic_n5_not_4k
    
    li   $t0, 7             # COMBO_FOURKIND
    sw   $t0, 0($s1)
    li   $t0, 2
    sw   $t0, 48($s1)       # categoryRank = 2
    lw   $t0, 176($sp)      # quadRank
    sw   $t0, 52($s1)       # out->topRank
    li   $v0, 1
    j    ic_end
    
ic_n5_not_4k:
    # if (isFull)
    lw   $t0, 160($sp)      # isFull
    beq  $t0, $zero, ic_n5_not_fullhouse
    
    li   $t0, 6             # COMBO_FULLHOUSE
    sw   $t0, 0($s1)
    li   $t0, 1
    sw   $t0, 48($s1)       # categoryRank = 1
    lw   $t0, 180($sp)      # tripRank
    sw   $t0, 52($s1)       # out->topRank
    li   $v0, 1
    j    ic_end
    
ic_n5_not_fullhouse:
    # if (isStraight)
    lw   $t0, 148($sp)      # isStraight
    beq  $t0, $zero, ic_fail
    
    # Is STRAIGHT
    li   $t0, 5             # COMBO_STRAIGHT
    sw   $t0, 0($s1)
    sw   $zero, 48($s1)     # categoryRank = 0
    
    move $a0, $sp           # a0 = &a
    move $a1, $s0           # a1 = n (5)
    jal  cyclic_top_rank_of_straight
    sw   $v0, 52($s1)       # out->topRank = $v0
    move $s2, $v0           # s2 = topRank
    
    li   $s3, 0             # i = 0
ic_straight_suit_loop:
    sll  $t3, $s3, 3        # t3 = i * 8
    add  $t3, $sp, $t3      # t3 = &a[i] (base is $sp)
    lw   $t0, 0($t3)        # &a[i].r
    bne  $t0, $s2, ic_straight_suit_cont
    lw   $t1, 4($t3)        # &a[i].s
    sw   $t1, 56($s1)       # out->topSuit
    j    ic_straight_suit_end
ic_straight_suit_cont:
    # (do not modify $sp)
    addi $s3, $s3, 1
    blt  $s3, 5, ic_straight_suit_loop
ic_straight_suit_end:
    li   $v0, 1
    j    ic_end

    # --- Fail / End ---
ic_fail:
    li   $v0, 0

ic_end:
    # --- Epilogue ---
    lw   $ra, 216($sp)
    lw   $s0, 212($sp)
    lw   $s1, 208($sp)
    lw   $s2, 204($sp)
    lw   $s3, 200($sp)
    lw   $s4, 196($sp)
    lw   $s5, 192($sp)
    lw   $s6, 188($sp)
    addi $sp, $sp, 224
    jr   $ra

.globl compare_combos_same_size

# -----------------------------------------------------------------------------
# FUNCTION: compare_combos_same_size
# Compares two combos (A and B) of the same size.
# Arguments:
#   $a0 - const Combo *A
#   $a1 - const Combo *B
# Returns:
#   $v0 - -1 if A<B, 0 if equal, +1 if A>B.
#
# Combo Struct Offsets:
#   0:  type
#   4:  count
#   48: categoryRank
#   52: topRank
#   56: topSuit
#   60: pairHighSuit
# -----------------------------------------------------------------------------
compare_combos_same_size:
    # --- Prologue ---
    addi $sp, $sp, -8
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = n (count)

    # --- Body ---
    # int n = A->count;
    lw   $s0, 4($a0)        # s0 = n = A->count
    
    # if (n != B->count) return 0;
    lw   $t0, 4($a1)
    bne  $s0, $t0, ccss_ret_0

    # if (n==1)
    li   $t0, 1
    bne  $s0, $t0, ccss_n_is_2
    
    # n == 1 (Single)
    # if (A->topRank != B->topRank)
    lw   $t0, 52($a0)       # t0 = A->topRank
    lw   $t1, 52($a1)       # t1 = B->topRank
    bne  $t0, $t1, ccss_rank_diff
    
    # Ranks are same, check suit
    # if (A->topSuit != B->topSuit)
    lw   $t0, 56($a0)       # t0 = A->topSuit
    lw   $t1, 56($a1)       # t1 = B->topSuit
    bne  $t0, $t1, ccss_suit_diff
    
    # Ranks and suits are same
    j    ccss_ret_0

ccss_n_is_2:
    # else if (n==2)
    li   $t0, 2
    bne  $s0, $t0, ccss_n_is_3

    # n == 2 (Pair)
    # if (A->type!=COMBO_PAIR || B->type!=COMBO_PAIR) return 0;
    li   $t2, 2             # COMBO_PAIR = 2
    lw   $t0, 0($a0)        # A->type
    lw   $t1, 0($a1)        # B->type
    bne  $t0, $t2, ccss_ret_0
    bne  $t1, $t2, ccss_ret_0

    # if (A->topRank != B->topRank)
    lw   $t0, 52($a0)       # A->topRank
    lw   $t1, 52($a1)       # B->topRank
    bne  $t0, $t1, ccss_rank_diff

    # Ranks are same, check pairHighSuit
    # if (A->pairHighSuit != B->pairHighSuit)
    lw   $t0, 60($a0)       # A->pairHighSuit
    lw   $t1, 60($a1)       # B->pairHighSuit
    bne  $t0, $t1, ccss_suit_diff # Re-use suit_diff logic

    j    ccss_ret_0

ccss_n_is_3:
    # else if (n==3)
    li   $t0, 3
    bne  $s0, $t0, ccss_n_is_5

    # n == 3 (Trips)
    # if (A->type!=COMBO_TRIPS || B->type!=COMBO_TRIPS) return 0;
    li   $t2, 3             # COMBO_TRIPS = 3
    lw   $t0, 0($a0)        # A->type
    lw   $t1, 0($a1)        # B->type
    bne  $t0, $t2, ccss_ret_0
    bne  $t1, $t2, ccss_ret_0

    # if (A->topRank != B->topRank)
    lw   $t0, 52($a0)       # A->topRank
    lw   $t1, 52($a1)       # B->topRank
    bne  $t0, $t1, ccss_rank_diff

    j    ccss_ret_0

ccss_n_is_5:
    # else if (n==5)
    li   $t0, 5
    bne  $s0, $t0, ccss_ret_0 # Not 1,2,3, or 5 cards, return 0

    # n == 5
    # if (A->categoryRank != B->categoryRank)
    lw   $t0, 48($a0)       # A->categoryRank
    lw   $t1, 48($a1)       # B->categoryRank
    bne  $t0, $t1, ccss_rank_diff # Use rank_diff logic for any int comparison

    # Category ranks are same, check topRank
    # if (A->topRank != B->topRank)
    lw   $t0, 52($a0)       # A->topRank
    lw   $t1, 52($a1)       # B->topRank
    bne  $t0, $t1, ccss_rank_diff

    # Top ranks are same, check for Straight or StFlush
    # if (A->type==COMBO_STRAIGHT || A->type==COMBO_STFLUSH)
    lw   $t0, 0($a0)        # A->type
    li   $t1, 5             # COMBO_STRAIGHT
    beq  $t0, $t1, ccss_n5_suit_check
    li   $t1, 8             # COMBO_STFLUSH
    beq  $t0, $t1, ccss_n5_suit_check

    # Not Straight or StFlush (e.g., FH, 4K) and ranks were equal, so return 0
    j    ccss_ret_0

ccss_n5_suit_check:
    # if (A->topSuit != B->topSuit)
    lw   $t0, 56($a0)       # A->topSuit
    lw   $t1, 56($a1)       # B->topSuit
    bne  $t0, $t1, ccss_suit_diff

    j    ccss_ret_0

# --- Comparison Logic Blocks ---

ccss_rank_diff:
    # Generic logic for: return (A->rank > B->rank)? +1:-1;
    # $t0 = A->rank, $t1 = B->rank
    sgt  $v0, $t0, $t1      # v0 = (A > B) ? 1 : 0
    beq  $v0, $zero, ccss_ret_neg_1 # if 0, A < B, return -1
    li   $v0, 1             # if 1, A > B, return 1
    j    ccss_end

ccss_suit_diff:
    # Generic logic for: return (A->suit > B->suit)? +1:-1;
    # $t0 = A->suit, $t1 = B->suit
    sgt  $v0, $t0, $t1      # v0 = (A > B) ? 1 : 0
    beq  $v0, $zero, ccss_ret_neg_1 # if 0, A < B, return -1
    li   $v0, 1             # if 1, A > B, return 1
    j    ccss_end

# --- Return Blocks ---

ccss_ret_0:
    li   $v0, 0
    j    ccss_end

ccss_ret_neg_1:
    li   $v0, -1
    j    ccss_end

ccss_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

.text
.globl card_equal remove_cards_from_hand print_hand print_combo

# -----------------------------------------------------------------------------
# FUNCTION: card_equal
# Checks if two cards are identical.
# Arguments:
#   $a0 - Card *a (Address of first card)
#   $a1 - Card *b (Address of second card)
# Returns:
#   $v0 - 1 if (a.r==b.r && a.s==b.s), 0 otherwise.
# -----------------------------------------------------------------------------
card_equal:
    lw   $t0, 0($a0)        # t0 = a.r
    lw   $t1, 0($a1)        # t1 = b.r
    bne  $t0, $t1, ce_fail

    lw   $t0, 4($a0)        # t0 = a.s
    lw   $t1, 4($a1)        # t1 = b.s
    bne  $t0, $t1, ce_fail

    # Cards are equal
    li   $v0, 1
    jr   $ra

ce_fail:
    li   $v0, 0
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: remove_cards_from_hand
# Removes a set of 'm' cards (in 'move') from a player's hand.
# Arguments:
#   $a0 - Player *pl
#   $a1 - const Card *move
#   $a2 - int m
# Returns:
#   None.
# -----------------------------------------------------------------------------
remove_cards_from_hand:
    # --- Prologue ---
    addi $sp, $sp, -36
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = pl
    sw   $s1, 8($sp)        # s1 = move
    sw   $s2, 12($sp)       # s2 = m
    sw   $s3, 16($sp)       # s3 = i (outer loop)
    sw   $s4, 20($sp)       # s4 = j (inner/shift loop)
    sw   $s5, 24($sp)       # s5 = pos
    sw   $s6, 28($sp)       # s6 = pl->handN
    sw   $s7, 32($sp)       # s7 = &pl->hand[0]

    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    move $s2, $a2
    
    add  $s7, $s0, 36       # s7 = &pl->hand[0] (offset 36)

    # for (int i=0; i<m; i++)
    li   $s3, 0             # i = 0
rcfh_outer_loop:
    bge  $s3, $s2, rcfh_outer_end

    li   $s5, -1            # pos = -1
    lw   $s6, 196($s0)      # s6 = pl->handN
    
    # for (int j=0; j<pl->handN; j++)
    li   $s4, 0             # j = 0
rcfh_inner_loop:
    bge  $s4, $s6, rcfh_inner_end

    # Get &pl->hand[j]
    sll  $t0, $s4, 3        # t0 = j * 8
    add  $t1, $s7, $t0      # t1 = &pl->hand[j]
    
    # Get &move[i]
    sll  $t2, $s3, 3        # t2 = i * 8
    add  $t3, $s1, $t2      # t3 = &move[i]

    # Save registers before jal
    
    move $a0, $t1
    move $a1, $t3
    jal  card_equal

    # if (card_equal(...))
    beq  $v0, $zero, rcfh_inner_cont
    
    move $s5, $s4           # pos = j
    j    rcfh_inner_end     # break

rcfh_inner_cont:
    addi $s4, $s4, 1        # j++
    j    rcfh_inner_loop
rcfh_inner_end:

    # if (pos >= 0)
    blt  $s5, $zero, rcfh_shift_skip

    # for (int j=pos+1; j<pl->handN; j++)
    addi $s4, $s5, 1        # j = pos + 1
rcfh_shift_loop:
    bge  $s4, $s6, rcfh_shift_end

    # pl->hand[j-1] = pl->hand[j]
    sll  $t0, $s4, 3        # t0 = j * 8
    add  $t1, $s7, $t0      # t1 = &pl->hand[j]
    
    addi $t2, $s4, -1      # t2 = j - 1
    sll  $t2, $t2, 3        # t2 = (j-1) * 8
    add  $t3, $s7, $t2      # t3 = &pl->hand[j-1]
    
    # Copy 8-byte card
    lw   $t4, 0($t1)
    lw   $t5, 4($t1)
    sw   $t4, 0($t3)
    sw   $t5, 4($t3)

    addi $s4, $s4, 1        # j++
    j    rcfh_shift_loop
rcfh_shift_end:

    # pl->handN--
    addi $s6, $s6, -1
    sw   $s6, 196($s0)

rcfh_shift_skip:
    addi $s3, $s3, 1        # i++
    j    rcfh_outer_loop
rcfh_outer_end:

    # sort_hand(pl)
    move $a0, $s0
    jal  sort_hand

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    lw   $s5, 24($sp)
    lw   $s6, 28($sp)
    lw   $s7, 32($sp)
    addi $sp, $sp, 36
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: print_hand
# Prints all cards in a player's hand, followed by a newline.
# Arguments:
#   $a0 - const Player *pl
# Returns:
#   None.
# -----------------------------------------------------------------------------
print_hand:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = pl
    sw   $s1, 8($sp)        # s1 = pl->handN
    sw   $s2, 12($sp)       # s2 = i

    # --- Body ---
    move $s0, $a0
    lw   $s1, 196($s0)      # s1 = pl->handN
    
    # for (int i=0; i<pl->handN; i++)
    li   $s2, 0             # i = 0
ph_loop_start:
    bge  $s2, $s1, ph_loop_end

    # Get &pl->hand[i]
    sll  $t0, $s2, 3        # t0 = i * 8
    add  $t0, $s0, $t0      
    add  $t0, $t0, 36       # (修正) t0 = &pl->hand[i] (offset 36)
                            # 
                            # (錯誤點) 原本: add  $a0, $t0, 36

    # (新增) 現在 $t0 中有指標，我們需要從該指標載入值
    lw   $a0, 0($t0)        # a0 = pl->hand[i].r
    lw   $a1, 4($t0)        # a1 = pl->hand[i].s

    jal  print_card_with_space

    addi $s2, $s2, 1        # i++
    j    ph_loop_start
ph_loop_end:

    # printf("\n")
    la   $a0, newline
    li   $v0, 4
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: print_combo
# Prints all cards in a combo, followed by its type label.
# Arguments:
#   $a0 - const Combo *co
# Returns:
#   None.
#
# Combo Struct Offsets:
#   0: type
#   4: count
#   8: c[0]
# -----------------------------------------------------------------------------
print_combo:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = co
    sw   $s1, 8($sp)        # s1 = co->count
    sw   $s2, 12($sp)       # s2 = i

    # --- Body ---
    move $s0, $a0
    lw   $s1, 4($s0)        # s1 = co->count

    # for (int i=0; i<co->count; i++)
    li   $s2, 0             # i = 0
pc_loop_start:
    bge  $s2, $s1, pc_loop_end

    # Get &co->c[i]
    sll  $t0, $s2, 3        # t0 = i * 8
    add  $t0, $s0, $t0      
    add  $t0, $t0, 8        # (修正) t0 = &co->c[i] (offset 8)
                            # 
                            # (錯誤點) 原本: add  $a0, $t0, 8

    # (新增) 從 t0 指標處載入卡片的值
    lw   $a0, 0($t0)        # a0 = co->c[i].r
    lw   $a1, 4($t0)        # a1 = co->c[i].s

    jal  print_card_with_space

    addi $s2, $s2, 1        # i++
    j    pc_loop_start
pc_loop_end:

    # Get label string
    lw   $t0, 0($s0)        # t0 = co->type
    
    # Bound check (0 <= type <= 8)
    li   $t1, 8
    blt  $t0, $zero, pc_set_default
    bgt  $t0, $t1, pc_set_default

    # Get from table
    sll  $t1, $t0, 2        # t1 = type * 4
    la   $t2, combo_label_table
    add  $t2, $t2, $t1
    lw   $a0, 0($t2)        # a0 = address of label string
    j    pc_print_label

pc_set_default:
    la   $a0, str_label_default

pc_print_label:
    # printf("%s", label)
    li   $v0, 4
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

.globl add_move_if_valid choose_k_from generate_all_leads generate_all_following

# -----------------------------------------------------------------------------
# FUNCTION: add_move_if_valid
# Helper function: identifies a combo and adds it to the MoveList if valid.
# Arguments:
#   $a0 - MoveList *L
#   $a1 - const Card *pick
#   $a2 - int k
# Returns:
#   None.
# -----------------------------------------------------------------------------
add_move_if_valid:
    # --- Prologue ---
    # Stack frame: 80 bytes
    # 0..63: local Combo c
    # 64:    saved $ra
    # 68:    saved $s0 (L)
    # 72:    saved $s1 (pick)
    # 76:    saved $s2 (k)
    addi $sp, $sp, -80
    sw   $ra, 64($sp)
    sw   $s0, 68($sp)
    sw   $s1, 72($sp)
    sw   $s2, 76($sp)
    
    move $s0, $a0
    move $s1, $a1
    move $s2, $a2

    # --- Body ---
    # Call identify_combo(pick, k, &c)
    move $a0, $s1           # a0 = pick
    move $a1, $s2           # a1 = k
    move $a2, $sp           # a2 = &c (local combo is at $sp)
    jal  identify_combo
    
    beq  $v0, $zero, amiv_end # if (identify_combo(...) == 0) return

    # L->list[L->n++] = c;
    
   # Get L->n
    la   $t8, MOVELIST_N_OFFSET    # $t8 = MOVELIST_N_OFFSET 的 "位址"
    lw   $t8, 0($t8)             # $t8 = 262144 (載入 "值")
    add  $t9, $s0, $t8           # $t9 = $s0(L) + 262144 (L->n 的完整位址)
    lw   $t0, 0($t9)             # t0 = L->n (從 $t9 指向的位址載入)

    # Get &L->list[L->n]
    la   $t8, SIZEOF_COMBO       # <--- 同樣修正 SIZEOF_COMBO
    lw   $t1, 0($t8)             # <--- (它也是個 .word)
    mul  $t2, $t0, $t1      # t2 = L->n * sizeof(Combo)
    add  $t3, $s0, $t2      # t3 = &L->list[L->n]
    
    # Copy c (from $sp) to &L->list[L->n] (at $t3)
    # 64-byte copy (16 words)
    li   $t4, 0             # i = 0
amiv_copy_loop:
    bge  $t4, 64, amiv_copy_end
    
    add  $t5, $sp, $t4      # t5 = &c[i]
    lw   $t6, 0($t5)
    add  $t7, $t3, $t4      # t7 = &L->list[L->n][i]
    sw   $t6, 0($t7)
    
    addi $t4, $t4, 4
    j    amiv_copy_loop
amiv_copy_end:

    # L->n++
    addi $t0, $t0, 1
    la   $t8, MOVELIST_N_OFFSET    # $t8 = MOVELIST_N_OFFSET 的 "位址"
    lw   $t8, 0($t8)             # $t8 = 262144 (載入 "值")
    add  $t9, $s0, $t8           # $t9 = $s0(L) + 262144 (L->n 的完整位址)
    sw   $t0, 0($t9)             # L->n = $t0 (儲存到 $t9 指向的位址)

amiv_end:
    # --- Epilogue ---
    lw   $ra, 64($sp)
    lw   $s0, 68($sp)
    lw   $s1, 72($sp)
    lw   $s2, 76($sp)
    addi $sp, $sp, 80
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: choose_k_from (RECURSIVE)
# Generates all k-combinations from an n-card array.
# Arguments:
#   $a0 - const Card *arr
#   $a1 - int n
#   $a2 - int k
#   $a3 - int start
# Stack Args:
#   16($sp) - int depth
#   20($sp) - Card *pick
#   24($sp) - MoveList *out
# -----------------------------------------------------------------------------
choose_k_from:
    # --- Prologue ---
    # Stack frame: 40 bytes
    # 4:  saved $s7 (loop var i)
    # 8:  saved $s6 (out)
    # 12: saved $s5 (pick)
    # 16: saved $s4 (depth)
    # 20: saved $s3 (start)
    # 24: saved $s2 (k)
    # 28: saved $s1 (n)
    # 32: saved $s0 (arr)
    # 36: saved $ra
    addi $sp, $sp, -40
    sw   $ra, 36($sp)
    sw   $s0, 32($sp)
    sw   $s1, 28($sp)
    sw   $s2, 24($sp)
    sw   $s3, 20($sp)
    sw   $s4, 16($sp)
    sw   $s5, 12($sp)
    sw   $s6, 8($sp)
    sw   $s7, 4($sp)
    
    # Store args from registers/stack into saved registers
    move $s0, $a0           # arr
    move $s1, $a1           # n
    move $s2, $a2           # k
    move $s3, $a3           # start
    lw   $s4, 56($sp)    # depth (from caller's frame)
    lw   $s5, 60($sp)    # pick (from caller's frame)
    lw   $s6, 64($sp)    # out (from caller's frame)
    
    # --- Body ---
    # Base Case: if (depth == k)
    bne  $s4, $s2, ckf_recurse
    
    # add_move_if_valid(out, pick, k)
    move $a0, $s6
    move $a1, $s5
    move $a2, $s2
    jal  add_move_if_valid
    j    ckf_end

ckf_recurse:
    # for (int i=start; i<=n-(k-depth); i++)
    
    # Calculate loop bound: n - (k - depth)
    sub  $t0, $s2, $s4      # t0 = k - depth
    sub  $t1, $s1, $t0      # t1 = n - (k - depth)
    
    move $s7, $s3           # s7 = i = start
ckf_loop:
    bgt  $s7, $t1, ckf_loop_end

    # pick[depth] = arr[i]
    sll  $t2, $s7, 3        # t2 = i * 8
    add  $t3, $s0, $t2      # t3 = &arr[i]
    sll  $t4, $s4, 3        # t4 = depth * 8
    add  $t5, $s5, $t4      # t5 = &pick[depth]
    
    lw   $t6, 0($t3)        # Copy 8-byte card
    lw   $t7, 4($t3)
    sw   $t6, 0($t5)
    sw   $t7, 4($t5)
    
    # Recursive call: choose_k_from(arr, n, k, i+1, depth+1, pick, out)
    move $a0, $s0           # arr
    move $a1, $s1           # n
    move $a2, $s2           # k
    addi $a3, $s7, 1        # i + 1
    
    addi $t0, $s4, 1        # depth + 1
    sw   $t0, 16($sp)       # Push depth+1 for callee
    sw   $s5, 20($sp)       # Push pick for callee
    sw   $s6, 24($sp)       # Push out for callee
    
    jal  choose_k_from
    
    addi $s7, $s7, 1        # i++
    j    ckf_loop
    
ckf_loop_end:

ckf_end:
    # --- Epilogue ---
    lw   $ra, 36($sp)
    lw   $s0, 32($sp)
    lw   $s1, 28($sp)
    lw   $s2, 24($sp)
    lw   $s3, 20($sp)
    lw   $s4, 16($sp)
    lw   $s5, 12($sp)
    lw   $s6, 8($sp)
    lw   $s7, 4($sp)
    addi $sp, $sp, 40
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: generate_all_leads
# Generates all possible lead moves for a player.
# Arguments:
#   $a0 - const Player *pl
#   $a1 - MoveList *L
#   $a2 - int mustInclude3C
# Returns:
#   None.
# -----------------------------------------------------------------------------
generate_all_leads:
    # --- Prologue ---
    # Stack frame: 80 bytes
    # 0..39:  local Card pick[5]
    # 40..55: (padding/unused)
    # 56:     saved $s6 (i)
    # 60:     saved $s5 (w)
    # 64:     saved $s4 (t)
    # 68:     saved $s3 (mustInclude3C)
    # 72:     saved $s1 (L)
    # 76:     saved $s0 (pl)
    # 80:     saved $ra
    addi $sp, $sp, -88
    sw   $ra, 84($sp)
    sw   $s0, 80($sp)
    sw   $s1, 76($sp)
    sw   $s2, 72($sp) # s2 for mustInclude3C
    sw   $s3, 68($sp) # s3 for t
    sw   $s4, 64($sp) # s4 for k
    sw   $s5, 60($sp) # s5 for w
    sw   $s6, 56($sp) # s6 for i

    move $s0, $a0
    move $s1, $a1
    move $s2, $a2

    # --- Body ---
    # L->n = 0
    la   $t8, MOVELIST_N_OFFSET    # $t8 = MOVELIST_N_OFFSET 的 "位址"
    lw   $t8, 0($t8)             # $t8 = 262144 (載入 "值")
    add  $t9, $s1, $t8           # $t9 = $s1(L) + 262144 (L->n 的完整位址)
    sw   $zero, 0($t9)           # L->n = 0 (儲存到 $t9 指向的位址)

    # for (int t=0; t<4; t++)
    li   $s3, 0             # t = 0
gal_loop:
    bge  $s3, 4, gal_loop_end
    
    # int k = ks[t]
    la   $t0, ks_array
    sll  $t1, $s3, 2
    add  $t0, $t0, $t1
    lw   $s4, 0($t0)        # s4 = k = ks[t]
    
    # choose_k_from(pl->hand, pl->handN, k, 0, 0, pick, L)
    add  $a0, $s0, 36       # a0 = pl->hand
    lw   $a1, 196($s0)      # a1 = pl->handN
    move $a2, $s4           # a2 = k
    li   $a3, 0             # a3 = start=0
    
    sw   $zero, 16($sp)     # Push depth=0
    move $t0, $sp
    sw   $t0, 20($sp)       # Push &pick (at $sp)
    sw   $s1, 24($sp)       # Push L
    
    jal  choose_k_from
    
    addi $s3, $s3, 1
    j    gal_loop
gal_loop_end:

    # if (mustInclude3C)
    beq  $s2, $zero, gal_end
    
    # Filter loop
    li   $s5, 0             # w = 0
    li   $s6, 0             # i = 0
    la   $t8, MOVELIST_N_OFFSET
    lw   $t8, 0($t8)
    add  $t0, $s1, $t8       # t0 = $s1(L) + 262144
    lw   $t0, 0($t0)         # t0 = L->n
gal_filter_loop:
    bge  $s6, $t0, gal_filter_end
    
    # Get &L->list[i]
    la   $t8, SIZEOF_COMBO   # 載入 "常數的位址"
    lw   $t1, 0($t8)         # 載入 "常數的值" (64)
    mul  $t2, $s6, $t1
    add  $t3, $s1, $t2      # t3 = &L->list[i]
    
    # if (has_3C(L->list[i].c, L->list[i].count))
    add  $a0, $t3, 8        # a0 = L->list[i].c (offset 8)
    lw   $a1, 4($t3)        # a1 = L->list[i].count
    jal  has_3C
    
    beq  $v0, $zero, gal_filter_cont

    # L->list[w++] = L->list[i]
    # Get &L->list[w]
    mul  $t4, $s5, $t1
    add  $t5, $s1, $t4      # t5 = &L->list[w]
    
    # Only copy if w != i
    beq  $s5, $s6, gal_filter_w_inc
    
    # 64-byte copy
    li   $t6, 0
gal_filter_copy_loop:
    bge  $t6, 64, gal_filter_w_inc
    add  $t7, $t3, $t6
    lw   $t8, 0($t7)
    add  $t9, $t5, $t6
    sw   $t8, 0($t9)
    addi $t6, $t6, 4
    j    gal_filter_copy_loop
    
gal_filter_w_inc:
    addi $s5, $s5, 1        # w++
    
gal_filter_cont:
    addi $s6, $s6, 1        # i++
    j    gal_filter_loop
gal_filter_end:

    # L->n = w
    la   $t8, MOVELIST_N_OFFSET
    lw   $t8, 0($t8)
    add  $t9, $s1, $t8       # t9 = $s1(L) + 262144
    sw   $s5, 0($t9)         # L->n = w

gal_end:
    # --- Epilogue ---
    lw   $ra, 84($sp)
    lw   $s0, 80($sp)
    lw   $s1, 76($sp)
    lw   $s2, 72($sp)
    lw   $s3, 68($sp)
    lw   $s4, 64($sp)
    lw   $s5, 60($sp)
    lw   $s6, 56($sp)
    addi $sp, $sp, 88
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: generate_all_following
# Generates all moves that can beat the current table combo.
# Arguments:
#   $a0 - const Player *pl
#   $a1 - const Combo *table
#   $a2 - MoveList *L
# Returns:
#   None.
# -----------------------------------------------------------------------------
generate_all_following:
    # --- Prologue ---
    # Stack frame: 80 bytes
    # 0..39:  local Card pick[5]
    # 40..51: (padding/unused)
    # 52:     saved $s5 (i)
    # 56:     saved $s4 (w)
    # 60:     saved $s3 (k)
    # 64:     saved $s2 (L)
    # 68:     saved $s1 (table)
    # 72:     saved $s0 (pl)
    # 76:     saved $ra
    addi $sp, $sp, -80
    sw   $ra, 76($sp)
    sw   $s0, 72($sp)
    sw   $s1, 68($sp)
    sw   $s2, 64($sp)
    sw   $s3, 60($sp) # s3 for k
    sw   $s4, 56($sp) # s4 for w
    sw   $s5, 52($sp) # s5 for i

    move $s0, $a0
    move $s1, $a1
    move $s2, $a2

    # --- Body ---
    # L->n = 0
    la   $t8, MOVELIST_N_OFFSET    # 載入 "常數的位址"
    lw   $t8, 0($t8)             # 載入 "常數的值" (262144)
    add  $t9, $s2, $t8           # $t9 = &L->n (完整位址)
    sw   $zero, 0($t9)           # L->n = 0

    # int k = table->count
    lw   $s3, 4($s1)        # s3 = k

    # if (k <= 0)
    bgt  $s3, $zero, gaf_k_ok
    
    # generate_all_leads(pl, L, 0)
    move $a0, $s0
    move $a1, $s2
    li   $a2, 0
    jal  generate_all_leads
    j    gaf_end

gaf_k_ok:
    # choose_k_from(pl->hand, pl->handN, k, 0, 0, pick, L)
    add  $a0, $s0, 36       # a0 = pl->hand
    lw   $a1, 196($s0)      # a1 = pl->handN
    move $a2, $s3           # a2 = k
    li   $a3, 0             # a3 = start=0
    
    sw   $zero, 16($sp)     # Push depth=0
    move $t0, $sp
    sw   $t0, 20($sp)       # Push &pick (at $sp)
    sw   $s2, 24($sp)       # Push L
    
    jal  choose_k_from
    
    # Filter loop
    li   $s4, 0             # w = 0
    li   $s5, 0                 # i = 0
    la   $t8, MOVELIST_N_OFFSET    # 載入 "常數的位址"
    lw   $t8, 0($t8)             # 載入 "常數的值" (262144)
    add  $t9, $s2, $t8           # $t9 = &L->n (完整位址)
    lw   $t0, 0($t9)             # t0 = L->n
gaf_filter_loop:
    bge  $s5, $t0, gaf_filter_end

    # Get &L->list[i]
    la   $t8, SIZEOF_COMBO   # 載入 "常數的位址"
    lw   $t1, 0($t8)         # 載入 "常數的值" (64)
    mul  $t2, $s5, $t1
    add  $t3, $s2, $t2     # t3 = &L->list[i]
    
    # if (L->list[i].count == k ...)
    lw   $t4, 4($t3)
    bne  $t4, $s3, gaf_filter_cont
    
    # ... && compare_combos_same_size(&L->list[i], table) > 0
    move $a0, $t3
    move $a1, $s1
    jal  compare_combos_same_size
    
    blez $v0, gaf_filter_cont # if result <= 0, continue

    # L->list[w++] = L->list[i]
    # Get &L->list[w]
    mul  $t4, $s4, $t1
    add  $t5, $s2, $t4      # t5 = &L->list[w]
    
    beq  $s4, $s5, gaf_filter_w_inc
    
    li   $t6, 0
gaf_filter_copy_loop:
    bge  $t6, 64, gaf_filter_w_inc
    add  $t7, $t3, $t6
    lw   $t8, 0($t7)
    add  $t9, $t5, $t6
    sw   $t8, 0($t9)
    addi $t6, $t6, 4
    j    gaf_filter_copy_loop
    
gaf_filter_w_inc:
    addi $s4, $s4, 1        # w++
    
gaf_filter_cont:
    addi $s5, $s5, 1        # i++
    j    gaf_filter_loop
gaf_filter_end:
    # L->n = w
    la   $t8, MOVELIST_N_OFFSET    # 載入 "常數的位址"
    lw   $t8, 0($t8)             # 載入 "常數的值" (262144)
    add  $t9, $s2, $t8           # $t9 = &L->n (完整位址)
    sw   $s4, 0($t9)             # L->n = w

gaf_end:
    # --- Epilogue ---
    lw   $ra, 76($sp)
    lw   $s0, 72($sp)
    lw   $s1, 68($sp)
    lw   $s2, 64($sp)
    lw   $s3, 60($sp)
    lw   $s4, 56($sp)
    lw   $s5, 52($sp)
    addi $sp, $sp, 80
    jr   $ra

.globl combo_strength_key sort_combos_by_key any_opponent_close_to_out ai_choose_move

# -----------------------------------------------------------------------------
# FUNCTION: combo_strength_key
# Calculates a single integer key for a combo for easy comparison.
# Arguments:
#   $a0 - const Combo *c
# Returns:
#   $v0 - The integer key.
#
# Combo Struct Offsets:
#   4: count
#   48: categoryRank
#   52: topRank
#   56: topSuit
#   60: pairHighSuit
# -----------------------------------------------------------------------------
combo_strength_key:
    lw   $t0, 4($a0)        # t0 = c->count
    li   $v0, 0             # keyBase = 0

    # if (c->count == 1)
    li   $t1, 1
    bne  $t0, $t1, csk_n_is_2
    
    # keyBase = (0<<20) + (c->topRank<<4) + (c->topSuit<0?0:c->topSuit);
    lw   $t1, 52($a0)       # t1 = c->topRank
    lw   $t2, 56($a0)       # t2 = c->topSuit
    bltz $t2, csk_n1_suit_neg
    move $t3, $t2
    j    csk_n1_suit_ok
csk_n1_suit_neg:
    li   $t3, 0
csk_n1_suit_ok:
    sll  $t1, $t1, 4        # topRank << 4
    add  $v0, $t1, $t3
    jr   $ra

csk_n_is_2:
    # else if (c->count == 2)
    li   $t1, 2
    bne  $t0, $t1, csk_n_is_3
    
    # keyBase = (1<<20) + (c->topRank<<4) + (c->pairHighSuit<0?0:c->pairHighSuit);
    lw   $t1, 52($a0)       # t1 = c->topRank
    lw   $t2, 60($a0)       # t2 = c->pairHighSuit
    bltz $t2, csk_n2_suit_neg
    move $t3, $t2
    j    csk_n2_suit_ok
csk_n2_suit_neg:
    li   $t3, 0
csk_n2_suit_ok:
    sll  $t1, $t1, 4        # topRank << 4
    add  $v0, $t1, $t3
    li   $t4, 0x100000      # (1 << 20)
    add  $v0, $v0, $t4
    jr   $ra
    
csk_n_is_3:
    # else if (c->count == 3)
    li   $t1, 3
    bne  $t0, $t1, csk_n_is_5
    
    # keyBase = (2<<20) + (c->topRank<<4);
    lw   $t1, 52($a0)       # t1 = c->topRank
    sll  $v0, $t1, 4
    li   $t4, 0x200000      # (2 << 20)
    add  $v0, $v0, $t4
    jr   $ra

csk_n_is_5:
    # else if (c->count == 5)
    li   $t1, 5
    bne  $t0, $t1, csk_end  # Not 1, 2, 3, or 5. Return 0.
    
    # keyBase = (3<<20) + ((c->categoryRank&0xF)<<8) + (c->topRank<<4) + (c->topSuit<0?0:c->topSuit);
    lw   $t1, 48($a0)       # t1 = c->categoryRank
    andi $t1, $t1, 0xF
    sll  $t1, $t1, 8        # ((categoryRank&0xF)<<8)
    
    lw   $t2, 52($a0)       # t2 = c->topRank
    sll  $t2, $t2, 4        # (topRank<<4)
    
    lw   $t3, 56($a0)       # t3 = c->topSuit
    bltz $t3, csk_n5_suit_neg
    move $t4, $t3
    j    csk_n5_suit_ok
csk_n5_suit_neg:
    li   $t4, 0
csk_n5_suit_ok:

    add  $v0, $t1, $t2      # (catRank...) + (topRank...)
    add  $v0, $v0, $t4      # ... + (topSuit...)
    li   $t5, 0x300000      # (3 << 20)
    add  $v0, $v0, $t5
    
csk_end:
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: sort_combos_by_key
# Sorts an array of Combos using selection sort based on combo_strength_key.
# Arguments:
#   $a0 - Combo *arr
#   $a1 - int n
# Returns:
#   None.
# -----------------------------------------------------------------------------
sort_combos_by_key:
    # --- Prologue ---
    addi $sp, $sp, -40
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = arr
    sw   $s1, 8($sp)        # s1 = n
    sw   $s2, 12($sp)       # s2 = i
    sw   $s3, 16($sp)       # s3 = j
    sw   $s4, 20($sp)       # s4 = best (index)
    sw   $s5, 24($sp)       # s5 = bestKey
    sw   $s6, 28($sp)       # s6 = key
    sw   $s7, 32($sp)       # s7 = swap offset
    sw   $a0, 36($sp)       # Save $a0 (arr)
    
    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    
    # for (int i=0; i<n; i++)
    li   $s2, 0             # i = 0
sck_outer_loop:
    bge  $s2, $s1, sck_outer_end

    move $s4, $s2           # best = i
    
    # Get &arr[i]
    lw   $t0, SIZEOF_COMBO
    mul  $t1, $s2, $t0
    add  $a0, $s0, $t1
    
    jal  combo_strength_key # bestKey = combo_strength_key(&arr[i])
    move $s5, $v0
    lw   $a0, 36($sp)       # Restore $a0 (arr base)
    
    # for (int j=i+1; j<n; j++)
    addi $s3, $s2, 1        # j = i + 1
sck_inner_loop:
    bge  $s3, $s1, sck_inner_end
    
    # Get &arr[j]
    lw   $t0, SIZEOF_COMBO
    mul  $t1, $s3, $t0
    add  $a0, $s0, $t1
    
    jal  combo_strength_key # key = combo_strength_key(&arr[j])
    move $s6, $v0
    lw   $a0, 36($sp)       # Restore $a0 (arr base)

    # if (key < bestKey)
    bge  $s6, $s5, sck_key_not_less
    move $s4, $s3           # best = j
    move $s5, $s6           # bestKey = key
    
sck_key_not_less:
    addi $s3, $s3, 1
    j    sck_inner_loop
sck_inner_end:

    # if (best != i)
    beq  $s4, $s2, sck_no_swap
    
    # Swap arr[i] and arr[best]
    lw   $t0, SIZEOF_COMBO
    mul  $t1, $s2, $t0
    add  $t2, $s0, $t1      # t2 = &arr[i]
    mul  $t1, $s4, $t0
    add  $t3, $s0, $t1      # t3 = &arr[best]
    
    # 64-byte swap (16 words)
    li   $s7, 0
sck_swap_loop:
    bge  $s7, 64, sck_swap_end
    add  $t4, $t2, $s7
    lw   $t5, 0($t4)        # t5 = tmp = arr[i][offset]
    add  $t6, $t3, $s7
    lw   $t7, 0($t6)        # t7 = arr[best][offset]
    sw   $t7, 0($t4)        # arr[i][offset] = t7
    sw   $t5, 0($t6)        # arr[best][offset] = t5
    addi $s7, $s7, 4
    j    sck_swap_loop
sck_swap_end:

sck_no_swap:
    addi $s2, $s2, 1
    j    sck_outer_loop
sck_outer_end:

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    lw   $s5, 24($sp)
    lw   $s6, 28($sp)
    lw   $s7, 32($sp)
    lw   $a0, 36($sp)
    addi $sp, $sp, 40
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: any_opponent_close_to_out
# Checks if any opponent has 2 or fewer cards.
# Arguments:
#   $a0 - const Game *G
#   $a1 - int self (index of the AI player)
# Returns:
#   $v0 - 1 if an opponent is close, 0 otherwise.
#
# Player Struct Offsets:
#   196: handN
#   200: out
# Game Struct Offsets:
#   0: numPlayers
#   8: P[0]
# -----------------------------------------------------------------------------
any_opponent_close_to_out:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = self
    sw   $s2, 12($sp)       # s2 = p (loop)

    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    lw   $t0, 0($s0)        # t0 = G->numPlayers
    li   $s2, 0             # p = 0
    li   $v0, 0             # Default return 0

aoco_loop:
    bge  $s2, $t0, aoco_end

    # if (p == self) continue
    beq  $s2, $s1, aoco_cont

    # Get &G->P[p]
    li   $t1, 208           # sizeof(Player)
    mul  $t2, $s2, $t1
    add  $t3, $s0, $t2
    add  $t3, $t3, 8        # t3 = &G->P[p]

    # if (G->P[p].out) continue
    lw   $t4, 200($t3)      # t4 = G->P[p].out
    bnez $t4, aoco_cont

    # if (G->P[p].handN <= 2) return 1
    lw   $t4, 196($t3)      # t4 = G->P[p].handN
    li   $t5, 2
    bgt  $t4, $t5, aoco_cont

    li   $v0, 1             # Return 1
    j    aoco_end

aoco_cont:
    addi $s2, $s2, 1
    j    aoco_loop

aoco_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: ai_choose_move
# Main AI logic to choose a move.
# Arguments:
#   $a0 - const Game *G
#   $a1 - int idx (self)
#   $a2 - Combo *outMove
# Returns:
#   $v0 - 1 if a move was chosen, 0 if passing.
#
# Game Struct Offsets:
#   1048: firstTrick
#   1052: currentPlayer
#   1068: table (start of Combo struct)
# -----------------------------------------------------------------------------
ai_choose_move:
    # --- Prologue ---
    addi $sp, $sp, -40
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = idx
    sw   $s2, 12($sp)       # s2 = outMove
    sw   $s3, 16($sp)       # s3 = &L (ai_move_list_buffer)
    sw   $s4, 20($sp)       # s4 = *me
    sw   $s5, 24($sp)       # s5 = L.n
    sw   $s6, 28($sp)       # s6 = bestI
    sw   $s7, 32($sp)       # s7 = bestKey
    sw   $a2, 36($sp)       # Save $a2 (outMove)
    
    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    move $s2, $a2
    la   $s3, ai_move_list_buffer # s3 = &L

    # const Player *me = &G->P[idx];
    li   $t0, 208           # sizeof(Player)
    mul  $t1, $s1, $t0
    add  $s4, $s0, $t1
    add  $s4, $s4, 8        # s4 = me = &G->P[idx]

    # if (G->table.type == COMBO_NONE)
    lw   $t0, 1068($s0)     # t0 = G->table.type
    bnez $t0, acm_gen_following
    
    # generate_all_leads(me, &L, G->firstTrick && (idx==G->currentPlayer));
    move $a0, $s4           # a0 = me
    move $a1, $s3           # a1 = &L
    lw   $t0, 1048($s0)     # t0 = G->firstTrick
    beq  $t0, $zero, acm_set_mustInclude3C_0
    lw   $t1, 1052($s0)     # t1 = G->currentPlayer
    bne  $s1, $t1, acm_set_mustInclude3C_0
    
    li   $a2, 1             # mustInclude3C = 1
    j    acm_call_gen_leads
acm_set_mustInclude3C_0:
    li   $a2, 0             # mustInclude3C = 0
acm_call_gen_leads:
    jal  generate_all_leads
    j    acm_gen_done

acm_gen_following:
    # generate_all_following(me, &G->table, &L);
    move $a0, $s4
    add  $a1, $s0, 1068     # a1 = &G->table
    move $a2, $s3
    jal  generate_all_following

# 位於 ai_choose_move 函數中
acm_gen_done:
    # if (L.n == 0) return 0;
    la   $t8, MOVELIST_N_OFFSET
    lw   $t8, 0($t8)
    add  $t9, $s3, $t8
    lw   $s5, 0($t9)         # s5 = L.n

    # =========== 錯誤修正開始 ===========
    # if (L.n > 0), 則跳過修正，繼續正常邏輯
    bgtz $s5, acm_post_fix_continue 
    
    # --- L.n 是 0。我們必須檢查這是「領牌」還是「跟牌」---
    lw   $t0, 1068($s0)   # t0 = G->table.type (s0 是 G)
    
    # if (G->table.type != COMBO_NONE), 表示這是在「跟牌」
    # 跟牌時找不到牌 (L.n=0) 是合法的，所以我們允許 Pass。
    bnez $t0, acm_ret_0   # 跳轉到原始的 "return 0" (Pass)
    
    # --- L.n 是 0 **而且** 這是「領牌」 (G->table.type == COMBO_NONE) ---
    # 這是非法的 Pass。我們必須強制 AI 出一張牌。
    # 我們強制它打出手中最小的單張牌。
    
    # moveOut->type = COMBO_SINGLE (1)
    li   $t1, 1
    sw   $t1, 0($s2)      # s2 是 outMove, offset 0 是 'type'
    
    # moveOut->nCards = 1
    sw   $t1, 4($s2)      # offset 4 是 'count'
    
    # moveOut->cards[0] = me->hand.cards[0] (複製這張 8-byte 的卡片)
    # $s4 (me = &G->P[idx]) 是在函數開頭計算好的
    # me->hand.cards[0].r 的偏移量是 36
    lw   $t2, 36($s4)     # t2 = me->hand.cards[0].r
    lw   $t3, 40($s4)     # t3 = me->hand.cards[0].s
    
    # moveOut->cards[0] 的偏移量是 8
    sw   $t2, 8($s2)      # moveOut->cards[0].r = t2
    sw   $t3, 12($s2)     # moveOut->cards[0].s = t3
    
    # return 1; (表示我們選擇了一手牌)
    li   $v0, 1
    j    acm_end          # 跳轉到函數的結尾 (epilogue)
    
    # =========== 錯誤修正結束 ===========

acm_post_fix_continue:
    # (原始的 'blez $s5, acm_ret_0' 指令已被上面的邏輯取代)

    # 原始邏輯從這裡繼續
    li   $s6, -1            # bestI = -1
    li   $s7, 0x7fffffff    # bestKey = 0x7fffffff

    # int urgent = any_opponent_close_to_out(G, idx);
    move $a0, $s0
    move $a1, $s1
    jal  any_opponent_close_to_out
    move $t0, $v0           # t0 = urgent

    # Loop 1: Find best move, skipping bombs if not urgent
    li   $t1, 0             # i = 0
acm_loop1:
    bge  $t1, $s5, acm_loop1_end

    # Get &L.list[i]
    la   $t8, SIZEOF_COMBO       # 載入 SIZEOF_COMBO 的 "位址"
    lw   $t2, 0($t8)             # 載入 SIZEOF_COMBO 的 "值" (64)
    mul  $t3, $t1, $t2
    add  $a0, $s3, $t3      # a0 = &L.list[i]
    
    jal  combo_strength_key
    move $t4, $v0           # t4 = key
    lw   $a0, 36($sp)       # Restore $a0 (outMove ptr, not needed, but good practice)

    # if (!urgent && me->handN>7 && L.list[i].count==5 && L.list[i].categoryRank>=2) continue;
    bnez $t0, acm_loop1_skip_check  # if (urgent) skip
    lw   $t5, 196($s4)      # t5 = me->handN
    li   $t6, 7
    ble  $t5, $t6, acm_loop1_skip_check # if (handN <= 7) skip
    
    lw   $a0, 72($sp)    # Restore $a0 (G)
    add  $a0, $s3, $t3      # a0 = &L.list[i] (again)
    lw   $t5, 4($a0)        # t5 = L.list[i].count
    li   $t6, 5
    bne  $t5, $t6, acm_loop1_skip_check # if (count != 5) skip
    
    lw   $t5, 48($a0)       # t5 = L.list[i].categoryRank
    li   $t6, 2
    blt  $t5, $t6, acm_loop1_skip_check # if (catRank < 2) skip
    
    # All conditions met, skip this bomb
    j    acm_loop1_cont

acm_loop1_skip_check:
    # if (key < bestKey)
    bge  $t4, $s7, acm_loop1_cont
    move $s7, $t4           # bestKey = key
    move $s6, $t1           # bestI = i

acm_loop1_cont:
    addi $t1, $t1, 1
    j    acm_loop1
acm_loop1_end:

    # if (bestI < 0) { ... fallback loop ... }
    bgez $s6, acm_found_best

    # Fallback loop: all moves were skipped, find weakest
    li   $s7, 0x7fffffff    # Reset bestKey
    li   $t1, 0             # i = 0
acm_loop2:
    bge  $t1, $s5, acm_loop2_end

    # Get &L.list[i]
    la   $t8, SIZEOF_COMBO
    lw   $t2, 0($t8)             # 載入 "值" (64)
    mul  $t3, $t1, $t2
    add  $a0, $s3, $t3
    
    jal  combo_strength_key
    move $t4, $v0           # t4 = key
    
    bge  $t4, $s7, acm_loop2_cont
    move $s7, $t4           # bestKey = key
    move $s6, $t1           # bestI = i
    
acm_loop2_cont:
    addi $t1, $t1, 1
    j    acm_loop2
acm_loop2_end:

acm_found_best:
    # if (bestI >= 0)
    bltz $s6, acm_ret_0     # if (bestI < 0) return 0
    
    # *outMove = L.list[bestI]
    # Get &L.list[bestI]
    la   $t8, SIZEOF_COMBO
    lw   $t2, 0($t8)             # 載入 "值" (64)
    mul  $t3, $s6, $t2
    add  $t4, $s3, $t3      # t4 = &L.list[bestI]
    
    # s2 = outMove (dest)
    # t4 = &L.list[bestI] (src)
    # 64-byte copy
    li   $t1, 0
acm_copy_loop:
    bge  $t1, 64, acm_copy_end
    add  $t5, $t4, $t1
    lw   $t6, 0($t5)        # word from src
    add  $t7, $s2, $t1
    sw   $t6, 0($t7)        # word to dest
    addi $t1, $t1, 4
    j    acm_copy_loop
acm_copy_end:

    li   $v0, 1             # return 1
    j    acm_end

acm_ret_0:
    li   $v0, 0             # return 0

acm_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    lw   $s4, 20($sp)
    lw   $s5, 24($sp)
    lw   $s6, 28($sp)
    lw   $s7, 32($sp)
    # No need to restore $a2, it was a copy
    addi $sp, $sp, 40
    jr   $ra

.text
.globl build_hints_for_human show_hints

# -----------------------------------------------------------------------------
# FUNCTION: build_hints_for_human
# Generates a list of up to MAX_HINTS for the human player.
# Arguments:
#   $a0 - const Game *G
#   $a1 - HintList *HL
# Returns:
#   None.
#
# Note: This function re-implements the C logic to avoid stack-allocating
# 4x 256KB arrays. It re-uses the static 'ai_move_list_buffer' by
# partitioning it into 4 sections for singles, pairs, trips, and fives.
#
# Stack Frame Layout (104 bytes):
#   0-3:   ns (singles count)
#   4-7:   np (pairs count)
#   8-11:  nt (trips count)
#   12-15: nf (fives count)
#   16-19: is (singles index)
#   20-23: ip (pairs index)
#   24-27: it (trips index)
#   28-31: ifv (fives index)
#   32-35: $s0 (G)
#   36-39: $s1 (HL)
#   40-43: $s2 (me)
#   44-47: $s3 (&L)
#   48-51: $s4 (L.n)
#   52-55: $s5 (s_ptr)
#   56-59: $s6 (p_ptr)
#   60-63: $s7 (t_ptr)
#   64-67: $s8 (f_ptr)  (using $s8 via $fp)
#   68-71: $fp
#   72-75: $ra
#   76-103: (saved $a0, $a1, $a2 for calls)
# -----------------------------------------------------------------------------
build_hints_for_human:
    # --- Prologue ---
    addi $sp, $sp, -104
    sw   $ra, 72($sp)
    sw   $fp, 68($sp)
    sw   $s0, 32($sp)
    sw   $s1, 36($sp)
    sw   $s2, 40($sp)
    sw   $s3, 44($sp)
    sw   $s4, 48($sp)
    sw   $s5, 52($sp)
    sw   $s6, 56($sp)
    sw   $s7, 60($sp)
    # We need a 9th saved reg ($s8). We use $fp as $s8.
    # $fp will be $s8 = f_ptr
    move $s0, $a0
    move $s1, $a1
    
    # --- Body ---
    # HL->n = 0
    li   $t0, 512           # Offset of HL->n (8 * 64)
    sw   $zero, 512($s1)

    # const Player *me = &G->P[G->humanIndex];
    lw   $t1, 4($s0)        # t1 = G->humanIndex (offset 4)
    li   $t2, 208           # sizeof(Player)
    mul  $t1, $t1, $t2
    add  $s2, $s0, $t1
    add  $s2, $s2, 8        # s2 = me = &G->P[G->humanIndex]

    # MoveList L (use static buffer)
    la   $s3, ai_move_list_buffer

    # int freshLead = (G->table.type == COMBO_NONE);
    lw   $t0, 1068($s0)     # t0 = G->table.type
    bnez $t0, bhh_following
    li   $t1, 1             # t1 = freshLead = 1
    j    bhh_gen_moves
bhh_following:
    li   $t1, 0             # t1 = freshLead = 0

bhh_gen_moves:
    # Save $t1 (freshLead) and $s registers across call
    sw   $t1, 76($sp)
    sw   $s0, 80($sp)
    sw   $s1, 84($sp)
    sw   $s2, 88($sp)
    sw   $s3, 92($sp)

    beq  $t1, $zero, bhh_gen_follow_call
    
bhh_gen_leads:
    # generate_all_leads(me, &L, G->firstTrick && (G->currentPlayer==G->humanIndex));
    move $a0, $s2
    move $a1, $s3
    lw   $t0, 1048($s0)     # firstTrick
    beq  $t0, $zero, bhh_set_3c_0
    lw   $t2, 1052($s0)     # currentPlayer
    lw   $t3, 4($s0)        # humanIndex
    bne  $t2, $t3, bhh_set_3c_0
    
    li   $a2, 1
    j    bhh_call_gen_leads
bhh_set_3c_0:
    li   $a2, 0
bhh_call_gen_leads:
    jal  generate_all_leads
    j    bhh_gen_done
    
bhh_gen_follow_call:
    # generate_all_following(me, &G->table, &L);
    move $a0, $s2
    add  $a1, $s0, 1068     # &G->table
    move $a2, $s3
    jal  generate_all_following

bhh_gen_done:
    # Restore registers
    lw   $t1, 76($sp)       # freshLead
    lw   $s0, 80($sp)
    lw   $s1, 84($sp)
    lw   $s2, 88($sp)
    lw   $s3, 92($sp)

    # if (L.n == 0) return;
    la   $t8, MOVELIST_N_OFFSET    # 載入 "常數的位址"
    lw   $t8, 0($t8)             # 載入 "常數的值" (262144)
    add  $t9, $s3, $t8           # $t9 = &L->n (完整位址)
    lw   $s4, 0($t9)             # s4 = L->n
    blez $s4, bhh_end

    # if (!freshLead)
    bnez $t1, bhh_handle_leads
    
# --- Case 1: Following a move ---
bhh_handle_following:
    # sort_combos_by_key(L.list, L.n);
    sw   $s0, 76($sp)       # Save G, HL, L.n across call
    sw   $s1, 80($sp)
    sw   $s4, 84($sp)
    move $a0, $s3           # a0 = &L.list[0]
    move $a1, $s4           # a1 = L.n
    jal  sort_combos_by_key
    lw   $s0, 76($sp)
    lw   $s1, 80($sp)
    lw   $s4, 84($sp)
    
    # for (int i=0; i<L.n && HL->n<MAX_HINTS; i++)
    li   $t0, 0             # i = 0
    li   $t1, 0             # HL->n = 0
    li   $t2, 8             # MAX_HINTS
    la   $t8, SIZEOF_COMBO       # 載入 "常數的位址"
    lw   $t3, 0($t8)             # 載入 "常數的值" (64)
bhh_follow_loop:
    bge  $t0, $s4, bhh_follow_loop_end
    bge  $t1, $t2, bhh_follow_loop_end

    # HL->list[HL->n++] = L.list[i]
    mul  $t4, $t1, $t3      # offset for HL.list[HL.n]
    add  $a0, $s1, $t4      # a0 = dest = &HL->list[HL.n]
    mul  $t5, $t0, $t3      # offset for L.list[i]
    add  $a1, $s3, $t5      # a1 = src = &L.list[i]
    
    # Save registers needed by loop
    sw   $t0, 76($sp)
    sw   $t1, 80($sp)
    sw   $s4, 84($sp)
    jal  _copy_combo_64
    lw   $t0, 76($sp)
    lw   $t1, 80($sp)
    lw   $s4, 84($sp)

    addi $t1, $t1, 1        # HL.n++
    addi $t0, $t0, 1        # i++
    j    bhh_follow_loop
bhh_follow_loop_end:
    sw   $t1, 512($s1)      # Store final HL.n
    j    bhh_end

# --- Case 2: Fresh Lead ---
bhh_handle_leads:
    # Setup partitions in ai_move_list_buffer
    move $s5, $s3           # s_ptr = &L.list[0]
    addi $s6, $s3, 65536    # p_ptr = &L.list[1024]
    addi $s7, $s3, 131072   # t_ptr = &L.list[2048]
    addi $fp, $s3, 196608   # $s8(fp) = f_ptr = &L.list[3072]
    
    # Init counters ns, np, nt, nf
    sw   $zero, 0($sp)
    sw   $zero, 4($sp)
    sw   $zero, 8($sp)
    sw   $zero, 12($sp)
    
    li   $t0, 0             # i = 0
    la   $t8, SIZEOF_COMBO       # 載入 "常數的位址"
    lw   $t1, 0($t8)             # 載入 "常數的值" (64)
bhh_partition_loop:
    bge  $t0, $s4, bhh_partition_end
    
    mul  $t2, $t0, $t1
    add  $a1, $s3, $t2      # a1 = src = &L.list[i]
    lw   $t3, 4($a1)        # t3 = c->count
    
    li   $t4, 1
    bne  $t3, $t4, bhh_p_not_1
    lw   $t5, 0($sp)        # t5 = ns
    mul  $t6, $t5, $t1
    add  $a0, $s5, $t6      # a0 = dest = s_ptr[ns]
    addi $t5, $t5, 1
    sw   $t5, 0($sp)        # ns++
    j    bhh_p_copy
    
bhh_p_not_1:
    li   $t4, 2
    bne  $t3, $t4, bhh_p_not_2
    lw   $t5, 4($sp)        # t5 = np
    mul  $t6, $t5, $t1
    add  $a0, $s6, $t6      # a0 = dest = p_ptr[np]
    addi $t5, $t5, 1
    sw   $t5, 4($sp)        # np++
    j    bhh_p_copy

bhh_p_not_2:
    li   $t4, 3
    bne  $t3, $t4, bhh_p_not_3
    lw   $t5, 8($sp)        # t5 = nt
    mul  $t6, $t5, $t1
    add  $a0, $s7, $t6      # a0 = dest = t_ptr[nt]
    addi $t5, $t5, 1
    sw   $t5, 8($sp)        # nt++
    j    bhh_p_copy
    
bhh_p_not_3:
    li   $t4, 5
    bne  $t3, $t4, bhh_p_cont
    lw   $t5, 12($sp)       # t5 = nf
    mul  $t6, $t5, $t1
    add  $a0, $fp, $t6      # a0 = dest = f_ptr[nf]
    addi $t5, $t5, 1
    sw   $t5, 12($sp)       # nf++
    
bhh_p_copy:
    # Save loop state ($s4, $t0)
    sw   $s4, 76($sp)
    sw   $t0, 80($sp)
    jal  _copy_combo_64
    lw   $s4, 76($sp)
    lw   $t0, 80($sp)
    
bhh_p_cont:
    addi $t0, $t0, 1
    j    bhh_partition_loop
bhh_partition_end:

    # --- Sort partitions ---
    # Save pointers ($s5-s7, $fp)
    sw   $s5, 76($sp)
    sw   $s6, 80($sp)
    sw   $s7, 84($sp)
    sw   $fp, 88($sp)

    move $a0, $s5           # s_ptr
    lw   $a1, 0($sp)        # ns
    jal  sort_combos_by_key
    
    lw   $s6, 80($sp)       # Restore p_ptr
    move $a0, $s6
    lw   $a1, 4($sp)        # np
    jal  sort_combos_by_key
    
    lw   $s7, 84($sp)       # Restore t_ptr
    move $a0, $s7
    lw   $a1, 8($sp)        # nt
    jal  sort_combos_by_key
    
    lw   $fp, 88($sp)       # Restore f_ptr
    move $a0, $fp
    lw   $a1, 12($sp)       # nf
    jal  sort_combos_by_key
    
    lw   $s5, 76($sp)       # Restore s_ptr

    # --- Fill Diversity Pass ---
    sw   $zero, 16($sp)     # is=0
    sw   $zero, 20($sp)     # ip=0
    sw   $zero, 24($sp)     # it=0
    sw   $zero, 28($sp)     # ifv=0
    
    li   $t0, 0             # HL->n = 0
    li   $t1, 8             # MAX_HINTS
    la   $t8, SIZEOF_COMBO       # 載入 "常數的位址"
    lw   $t2, 0($t8)             # 載入 "常數的值" (64)
    
    # if (ns>0 && HL->n<MAX_HINTS)...
    lw   $t3, 0($sp)        # ns
    blez $t3, bhh_div_skip_s
    bge  $t0, $t1, bhh_div_skip_s
    mul  $t4, $t0, $t2
    add  $a0, $s1, $t4      # dest = &HL->list[HL.n]
    move $a1, $s5           # src = &s_ptr[0]
    jal  _copy_combo_64
    addi $t0, $t0, 1        # HL.n++
    li   $t4, 1
    sw   $t4, 16($sp)       # is = 1
bhh_div_skip_s:

    # if (np>0 && HL->n<MAX_HINTS) HL->list[HL->n++]=pairs[ip++];
    lw   $t3, 4($sp)        # np
    blez $t3, bhh_div_skip_p
    bge  $t0, $t1, bhh_div_skip_p
    mul  $t4, $t0, $t2
    add  $a0, $s1, $t4      # dest = &HL->list[HL.n]
    move $a1, $s6           # src = &p_ptr[0]
    jal  _copy_combo_64
    addi $t0, $t0, 1        # HL.n++
    li   $t4, 1
    sw   $t4, 20($sp)       # ip = 1
bhh_div_skip_p:

    # if (nt>0 && HL->n<MAX_HINTS) HL->list[HL->n++]=trips[it++];
    lw   $t3, 8($sp)        # nt
    blez $t3, bhh_div_skip_t
    bge  $t0, $t1, bhh_div_skip_t
    mul  $t4, $t0, $t2
    add  $a0, $s1, $t4      # dest = &HL->list[HL.n]
    move $a1, $s7           # src = &t_ptr[0]
    jal  _copy_combo_64
    addi $t0, $t0, 1        # HL.n++
    li   $t4, 1
    sw   $t4, 24($sp)       # it = 1
bhh_div_skip_t:

    # if (nf>0 && HL->n<MAX_HINTS) HL->list[HL->n++]=fives[ifv++];
    lw   $t3, 12($sp)       # nf
    blez $t3, bhh_div_skip_f
    bge  $t0, $t1, bhh_div_skip_f
    mul  $t4, $t0, $t2
    add  $a0, $s1, $t4      # dest = &HL->list[HL.n]
    move $a1, $fp           # src = &f_ptr[0]
    jal  _copy_combo_64
    addi $t0, $t0, 1        # HL.n++
    li   $t4, 1
    sw   $t4, 28($sp)       # ifv = 1
bhh_div_skip_f:
    
    # --- Fill Interleave Pass ---
bhh_interleave_loop:
    bge  $t0, $t1, bhh_interleave_end # while (HL->n < MAX_HINTS)
    li   $t3, 0             # added = 0
    
    # if (ip<np && HL->n<MAX_HINTS){ HL->list[HL->n++]=pairs[ip++]; added=1; }
    lw   $t4, 20($sp)       # ip
    lw   $t5, 4($sp)        # np
    bge  $t4, $t5, bhh_int_skip_p
    bge  $t0, $t1, bhh_int_skip_p
    mul  $t6, $t4, $t2      # offset = ip * 64
    add  $a1, $s6, $t6      # src = p_ptr[ip]
    mul  $t6, $t0, $t2
    add  $a0, $s1, $t6      # dest = HL->list[HL.n]
    jal  _copy_combo_64
    addi $t0, $t0, 1        # HL.n++
    addi $t4, $t4, 1
    sw   $t4, 20($sp)       # ip++
    li   $t3, 1             # added = 1
bhh_int_skip_p:
    
    # if (it<nt && HL->n<MAX_HINTS){ HL->list[HL->n++]=trips[it++]; added=1; }
    lw   $t4, 24($sp)       # it
    lw   $t5, 8($sp)        # nt
    bge  $t4, $t5, bhh_int_skip_t
    bge  $t0, $t1, bhh_int_skip_t
    mul  $t6, $t4, $t2
    add  $a1, $s7, $t6      # src = t_ptr[it]
    mul  $t6, $t0, $t2
    add  $a0, $s1, $t6      # dest = HL->list[HL.n]
    jal  _copy_combo_64
    addi $t0, $t0, 1
    addi $t4, $t4, 1
    sw   $t4, 24($sp)       # it++
    li   $t3, 1
bhh_int_skip_t:

    # if (ifv<nf && HL->n<MAX_HINTS){ HL->list[HL->n++]=fives[ifv++]; added=1; }
    lw   $t4, 28($sp)       # ifv
    lw   $t5, 12($sp)       # nf
    bge  $t4, $t5, bhh_int_skip_f
    bge  $t0, $t1, bhh_int_skip_f
    mul  $t6, $t4, $t2
    add  $a1, $fp, $t6      # src = f_ptr[ifv]
    mul  $t6, $t0, $t2
    add  $a0, $s1, $t6      # dest = HL->list[HL.n]
    jal  _copy_combo_64
    addi $t0, $t0, 1
    addi $t4, $t4, 1
    sw   $t4, 28($sp)       # ifv++
    li   $t3, 1
bhh_int_skip_f:
    
    # if (is<ns && HL->n<MAX_HINTS){ HL->list[HL->n++]=singles[is++]; added=1; }
    lw   $t4, 16($sp)       # is
    lw   $t5, 0($sp)        # ns
    bge  $t4, $t5, bhh_int_skip_s
    bge  $t0, $t1, bhh_int_skip_s
    mul  $t6, $t4, $t2
    add  $a1, $s5, $t6      # src = s_ptr[is]
    mul  $t6, $t0, $t2
    add  $a0, $s1, $t6      # dest = HL->list[HL.n]
    jal  _copy_combo_64
    addi $t0, $t0, 1
    addi $t4, $t4, 1
    sw   $t4, 16($sp)       # is++
    li   $t3, 1
bhh_int_skip_s:

    # if (!added) break;
    beq  $t3, $zero, bhh_interleave_end
    j    bhh_interleave_loop
bhh_interleave_end:

    # Store final HL->n
    sw   $t0, 512($s1)

bhh_end:
    # --- Epilogue ---
    lw   $ra, 72($sp)
    lw   $fp, 68($sp)
    lw   $s0, 32($sp)
    lw   $s1, 36($sp)
    lw   $s2, 40($sp)
    lw   $s3, 44($sp)
    lw   $s4, 48($sp)
    lw   $s5, 52($sp)
    lw   $s6, 56($sp)
    lw   $s7, 60($sp)
    addi $sp, $sp, 104
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: show_hints
# Prints the generated hints for the human.
# Arguments:
#   $a0 - const HintList *HL
# Returns:
#   None.
#
# HintList Offsets:
#   0..511: list[8] (8 * 64)
#   512:    n
# -----------------------------------------------------------------------------
show_hints:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = HL
    sw   $s1, 8($sp)        # s1 = HL->n
    sw   $s2, 12($sp)       # s2 = i

    # --- Body ---
    move $s0, $a0
    lw   $s1, 512($s0)      # s1 = HL->n
    
    # if (HL->n == 0)
    bnez $s1, sh_has_hints
    
sh_no_hints:
    la   $a0, str_hint_pass
    li   $v0, 4
    syscall
    j    sh_end

sh_has_hints:
    # printf("Hints (enter 1..%d to quick-play):\n", HL->n);
    la   $a0, str_hint_header
    li   $v0, 4
    syscall
    
    move $a0, $s1
    li   $v0, 1
    syscall
    
    la   $a0, str_hint_header_end
    li   $v0, 4
    syscall

    # for (int i=0; i<HL->n; i++)
    li   $s2, 0             # i = 0
sh_loop:
    bge  $s2, $s1, sh_loop_end
    
    # printf("  %d) ", i+1);
    la   $a0, str_hint_prefix
    li   $v0, 4
    syscall
    
    addi $a0, $s2, 1
    li   $v0, 1
    syscall
    
    la   $a0, str_hint_suffix
    li   $v0, 4
    syscall

    # print_combo(&HL->list[i]);
    # Save loop counters
    sw   $s1, -4($sp)
    sw   $s2, -8($sp)
    
    lw   $t0, SIZEOF_COMBO
    mul  $t1, $s2, $t0
    add  $a0, $s0, $t1      # a0 = &HL->list[i]
    jal  print_combo
    
    # Restore loop counters
    lw   $s1, -4($sp)
    lw   $s2, -8($sp)

    # printf("\n");
    la   $a0, newline
    li   $v0, 4
    syscall

    addi $s2, $s2, 1
    j    sh_loop
sh_loop_end:

sh_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# HELPER FUNCTION: _copy_combo_64
# Copies a 64-byte (16-word) Combo struct.
# Arguments:
#   $a0 - dest address
#   $a1 - src address
# Clobbers:
#   $t0, $t1, $t2, $t3
# Returns:
#   None.
# -----------------------------------------------------------------------------
_copy_combo_64:
    lw   $t0, 0($a1)
    lw   $t1, 4($a1)
    lw   $t2, 8($a1)
    lw   $t3, 12($a1)
    sw   $t0, 0($a0)
    sw   $t1, 4($a0)
    sw   $t2, 8($a0)
    sw   $t3, 12($a0)
    
    lw   $t0, 16($a1)
    lw   $t1, 20($a1)
    lw   $t2, 24($a1)
    lw   $t3, 28($a1)
    sw   $t0, 16($a0)
    sw   $t1, 20($a0)
    sw   $t2, 24($a0)
    sw   $t3, 28($a0)

    lw   $t0, 32($a1)
    lw   $t1, 36($a1)
    lw   $t2, 40($a1)
    lw   $t3, 44($a1)
    sw   $t0, 32($a0)
    sw   $t1, 36($a0)
    sw   $t2, 40($a0)
    sw   $t3, 44($a0)

    lw   $t0, 48($a1)
    lw   $t1, 52($a1)
    lw   $t2, 56($a1)
    lw   $t3, 60($a1)
    sw   $t0, 48($a0)
    sw   $t1, 52($a0)
    sw   $t2, 56($a0)
    sw   $t3, 60($a0)
    
    jr   $ra

.globl announce_table show_status is_first_lead_and_must_include_3C
.globl validate_and_play_move apply_pass

# -----------------------------------------------------------------------------
# FUNCTION: announce_table
# Prints the current combo on the table.
# Arguments:
#   $a0 - const Game *G
# Returns:
#   None.
#
# Game Struct Offsets:
#   8: P[0]
#   1056: lastPlayPlayer
#   1068: table.type
#   (1068 is also &G->table)
# -----------------------------------------------------------------------------
announce_table:
    # --- Prologue ---
    addi $sp, $sp, -8
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)     # 儲存 $s0

    # --- Body ---
    move $s0, $a0           # s0 = G
    lw   $t0, 1068($s0)     # t0 = G->table.type
    bnez $t0, at_has_play
    
at_no_play:
    la   $a0, str_play_none
    li   $v0, 4
    syscall
    j    at_end

at_has_play:
    # printf("Current play by %s: ", G->P[G->lastPlayPlayer].name);
    la   $a1, str_play_by_1 # Use $a1 to preserve $a0 (G)
    li   $v0, 4
    syscall
    
    lw   $t0, 1056($s0)     # t0 = G->lastPlayPlayer
    li   $t1, 208           # sizeof(Player)
    mul  $t1, $t0, $t1
    add  $a1, $s0, $t1
    add  $a1, $a1, 8        # a1 = &G->P[lastPlayPlayer]
    la   $a0, 0($a1)        # a0 = G->P[lastPlayPlayer].name (name is offset 0)
    li   $v0, 4
    syscall  #Line 3746

    # print_combo(&G->table):
    add  $a0, $s0, 1068     # 修正: a0 = &G->table (s0 是 G)
    jal  print_combo
    
    # printf("\n");
    la   $a0, newline
    li   $v0, 4
    syscall

at_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    addi $sp, $sp, 8
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: show_status
# Prints the status of all players and the table.
# Arguments:
#   $a0 - const Game *G
# Returns:
#   None.
#
# Game Struct Offsets:
#   0: numPlayers
#   4: humanIndex
# Player Struct Offsets:
#   0: name
#   196: handN
#   200: out
#   204: place
# -----------------------------------------------------------------------------
show_status:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = p (loop)
    sw   $s2, 12($sp)       # s2 = numPlayers

    # --- Body ---
    move $s0, $a0
    
    la   $a0, str_status_hdr_1
    li   $v0, 4
    syscall

    lw   $s2, 0($s0)        # s2 = G->numPlayers
    li   $s1, 0             # p = 0
ss_loop:
    bge  $s1, $s2, ss_loop_end

    # Get &G->P[p]
    li   $t0, 208           # sizeof(Player)
    mul  $t1, $s1, $t0
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[p]
    
    lw   $t3, 200($t2)      # t3 = G->P[p].out
    bnez $t3, ss_is_out

ss_not_out:
    lw   $t3, 4($s0)        # t3 = G->humanIndex
    bne  $s1, $t3, ss_is_ai

ss_is_human:
    # printf("%s: %d cards -> ", G->P[p].name, G->P[p].handN);
    la   $a0, 0($t2)        # name
    li   $v0, 4
    syscall 
    
    la   $a0, str_status_human_1
    li   $v0, 4
    syscall
    
    lw   $a0, 196($t2)      # handN
    li   $v0, 1
    syscall
    
    la   $a0, str_status_human_2 # 印出 " cards\n"
    li   $v0, 4
    syscall

    # print_hand(&G->P[p]);
    move $a0, $t2
    jal  print_hand
    
    la   $a0, newline
    li   $v0, 4
    syscall
    
    j    ss_loop_cont

ss_is_ai:
    # printf("%s: %d cards\n", G->P[p].name, G->P[p].handN);
    la   $a0, 0($t2)        # name
    li   $v0, 4
    syscall
    
    la   $a0, str_status_ai_1
    li   $v0, 4
    syscall
    
    lw   $a0, 196($t2)      # handN
    li   $v0, 1
    syscall
    
    la   $a0, str_status_ai_2 # 印出 " cards\n"
    li   $v0, 4
    syscall
    
    j    ss_loop_cont
    
ss_is_out:
    # printf("%s: OUT (place #%d)\n", G->P[p].name, G->P[p].place);
    la   $a0, 0($t2)        # name
    li   $v0, 4
    syscall

    la   $a0, str_status_out_1
    li   $v0, 4
    syscall
    
    lw   $a0, 204($t2)      # place
    li   $v0, 1
    syscall
    
    la   $a0, str_status_out_2 # 印出 " cards\n"
    li   $v0, 4
    syscall
    
ss_loop_cont:
    addi $s1, $s1, 1
    j    ss_loop

ss_loop_end:
    # announce_table(G);
    move $a0, $s0
    jal  announce_table
    
    la   $a0, str_status_hdr_2
    li   $v0, 4
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: is_first_lead_and_must_include_3C
# Checks if the current move is the very first lead (which must have 3C).
# Arguments:
#   $a0 - const Game *G
#   $a1 - int idx
# Returns:
#   $v0 - 1 if true, 0 if false.
#
# Game Struct Offsets:
#   1048: firstTrick
#   1068: table.type
#   1052: currentPlayer
# -----------------------------------------------------------------------------
is_first_lead_and_must_include_3C:
    li   $v0, 0             # Default return 0
    
    lw   $t0, 1048($a0)     # G->firstTrick
    beq  $t0, $zero, ifl_end
    
    lw   $t0, 1068($a0)     # G->table.type
    bnez $t0, ifl_end
    
    lw   $t0, 1052($a0)     # G->currentPlayer
    bne  $t0, $a1, ifl_end  # if (currentPlayer != idx)
    
    li   $v0, 1             # All conditions met
ifl_end:
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: validate_and_play_move
# Validates a move and applies it to the game state.
# Arguments:
#   $a0 - Game *G
#   $a1 - int idx
#   $a2 - const Combo *move
#   $a3 - int verbose
# Returns:
#   $v0 - 1 on success, 0 on failure.
# -----------------------------------------------------------------------------
validate_and_play_move:
    # --- Prologue ---
    addi $sp, $sp, -20
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = idx
    sw   $s2, 12($sp)       # s2 = move
    sw   $s3, 16($sp)       # s3 = verbose

    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    move $s2, $a2
    move $s3, $a3

    li   $v0, 0             # Default return 0
    
    lw   $t0, 0($s2)        # t0 = move->type
    beq  $t0, $zero, vapm_end_0

    lw   $t0, 1068($s0)     # t0 = G->table.type
    bnez $t0, vapm_check_following

vapm_check_lead:
    # Check if (is_first_lead_and_must_include_3C(G, idx))
    move $a0, $s0
    move $a1, $s1
    jal  is_first_lead_and_must_include_3C
    
    beq  $v0, $zero, vapm_play_move  # If not first lead, it's OK. Jump to play.
    
    # ... && !has_3C(move->c, move->count)
    add  $a0, $s2, 8        # a0 = move->c
    lw   $a1, 4($s2)        # a1 = move->count
    jal  has_3C
    
    bnez $v0, vapm_play_move  # If it has 3C, it's OK. Jump to play.

vapm_err_3c:
    beq  $s3, $zero, vapm_end_0 # if (!verbose)
    la   $a0, str_err_3c
    li   $v0, 4
    syscall
    j    vapm_end_0

vapm_check_following:
    lw   $t0, 4($s2)        # t0 = move->count
    lw   $t1, 1072($s0)     # t1 = G->table.count
    beq  $t0, $t1, vapm_check_strength
    
vapm_err_count:
    beq  $s3, $zero, vapm_end_0 # if (!verbose)
    la   $a0, str_err_count_1
    li   $v0, 4
    syscall
    move $a0, $t1           # a0 = G->table.count
    li   $v0, 1
    syscall
    beq  $s3, $zero, vapm_end_0 # if (!verbose)
    la   $a0, str_err_count_2
    li   $v0, 4
    j    vapm_end_0

vapm_check_strength:
    move $a0, $s2           # a0 = move
    add  $a1, $s0, 1068     # a1 = &G->table
    jal  compare_combos_same_size
    
    bgtz $v0, vapm_play_move # if (result > 0)
    
vapm_err_weak:
    beq  $s3, $zero, vapm_end_0 # if (!verbose)
    la   $a0, str_err_weak
    li   $v0, 4
    syscall
    j    vapm_end_0
    
vapm_play_move:
    # Get &G->P[idx]
    li   $t0, 208
    mul  $t1, $s1, $t0
    add  $t2, $s0, $t1
    add  $a0, $t2, 8        # a0 = &G->P[idx]
    
    # remove_cards_from_hand(&G->P[idx], move->c, move->count);
    add  $a1, $s2, 8        # a1 = move->c
    lw   $a2, 4($s2)        # a2 = move->count
    jal  remove_cards_from_hand
    
    # G->table = *move;
    add  $a0, $s0, 1068     # a0 = &G->table
    move $a1, $s2           # a1 = move
    jal  _copy_combo_64     # (Helper from previous section)
    
    sw   $s1, 1056($s0)     # G->lastPlayPlayer = idx
    sw   $zero, 1060($s0)   # G->passesInRow = 0

    beq  $s3, $zero, vapm_check_out # if (!verbose)
    
    # printf("%s plays: ", G->P[idx].name);
    li   $t0, 208
    mul  $t1, $s1, $t0
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[idx]
    la   $a0, 0($t2)        # a0 = name
    li   $v0, 4
    syscall 
    
    la   $a0, str_plays_1
    li   $v0, 4
    syscall
    
    # print_combo(&G->table);
    add  $a0, $s0, 1068
    jal  print_combo
    
    la   $a0, newline
    li   $v0, 4
    syscall
    
vapm_check_out:
    # Get &G->P[idx]
    li   $t0, 208
    mul  $t1, $s1, $t0
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[idx]

    lw   $t3, 196($t2)      # G->P[idx].handN
    bnez $t3, vapm_end_1
    
    lw   $t3, 200($t2)      # G->P[idx].out
    bnez $t3, vapm_end_1

vapm_is_out:
    li   $t3, 1
    sw   $t3, 200($t2)      # G->P[idx].out = 1
    
    lw   $t3, 1156($s0)     # G->finishedCount
    addi $t3, $t3, 1        # ++G->finishedCount
    sw   $t3, 1156($s0)     # Store new finishedCount
    sw   $t3, 204($t2)      # G->P[idx].place = finishedCount
    
    # G->finishedOrder[G->finishedCount-1] = idx;
    addi $t4, $t3, -1
    sll  $t4, $t4, 2
    add  $t4, $s0, $t4
    add  $t4, $t4, 1136     # &G->finishedOrder[G->finishedCount-1]
    sw   $s1, 0($t4)        # = idx
    
    lw   $t5, 1064($s0)     # G->activeCount
    addi $t5, $t5, -1
    sw   $t5, 1064($s0)     # G->activeCount--
    
    # printf("*** %s is OUT! (place #%d) ***\n", ...);
    la   $a0, str_player_out_1
    li   $v0, 4
    syscall
    
    la   $a0, 0($t2)        # name
    li   $v0, 4
    syscall
    
    la   $a0, str_player_out_2
    li   $v0, 4
    syscall
    
    lw   $a0, 204($t2)      # place
    li   $v0, 1
    syscall
    
    la   $a0, str_player_out_3
    li   $v0, 4
    syscall
    
    # if (idx == G->humanIndex) G->autoFinishMode = 1;
    lw   $t3, 4($s0)        # G->humanIndex
    bne  $s1, $t3, vapm_out_skip_auto
    li   $t4, 1
    sw   $t4, 1132($s0)     # G->autoFinishMode = 1
vapm_out_skip_auto:

    sw   $zero, 1068($s0)   # G->table.type = COMBO_NONE
    sw   $zero, 1072($s0)   # G->table.count = 0
    sw   $zero, 1060($s0)   # G->passesInRow = 0
    sw   $zero, 1048($s0)   # G->firstTrick = 0
    
    li   $t0, 1                # <-- 加上這行
    sw   $t0, 1160($s0)        # <-- 加上這行 (G->trickJustEnded = 1)

vapm_end_1:
    li   $v0, 1             # return 1
    j    vapm_end

vapm_end_0:
    li   $v0, 0             # return 0

vapm_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    addi $sp, $sp, 20
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: apply_pass
# Applies a "pass" action from a player.
# Arguments:
#   $a0 - Game *G
#   $a1 - int idx
#   $a2 - int verbose
# Returns:
#   None.
# -----------------------------------------------------------------------------
apply_pass:
    # --- Prologue ---
    addi $sp, $sp, -20
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = idx
    sw   $s2, 12($sp)       # s2 = verbose
    sw   $s3, 16($sp)       # s3 = p (loop)

    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    move $s2, $a2

    beq  $s2, $zero, ap_skip_print1
    
    # printf("%s passes.\n", G->P[idx].name);
    li   $t0, 208
    mul  $t1, $s1, $t0
    add  $t1, $s0, $t1
    add  $t1, $t1, 8       # t1 = &G->P[idx]
    la   $a0, 0($t1)       # a0 = &name (正確的位址)
    li   $v0, 4
    syscall
    
    la   $a0, str_pass_1
    li   $v0, 4
    syscall
    
ap_skip_print1:
    lw   $t0, 1068($s0)     # G->table.type
    bnez $t0, ap_pass_ok
    
ap_err_lead_pass:
    beq  $s2, $zero, ap_end # if (!verbose)
    la   $a0, str_pass_err
    li   $v0, 4
    syscall
    j    ap_end
    
ap_pass_ok:
    lw   $t0, 1060($s0)     # G->passesInRow
    addi $t0, $t0, 1
    sw   $t0, 1060($s0)     # G->passesInRow++
    
    li   $t1, 0             # aliveOthers = 0
    li   $s3, 0             # p = 0
    lw   $t2, 0($s0)        # t2 = G->numPlayers
    
ap_count_loop:
    bge  $s3, $t2, ap_count_end
    
    li   $t3, 208
    mul  $t4, $s3, $t3
    add  $t4, $s0, $t4
    add  $t4, $t4, 8        # t4 = &G->P[p]
    
    lw   $t5, 200($t4)      # G->P[p].out
    bnez $t5, ap_count_cont
    
    addi $t1, $t1, 1        # aliveOthers++
    
ap_count_cont:
    addi $s3, $s3, 1
    j    ap_count_loop
    
ap_count_end:
    addi $t3, $t1, -1       # needPasses = aliveOthers - 1
    lw   $t4, 1060($s0)     # G->passesInRow
    blt  $t4, $t3, ap_end   # if (G->passesInRow < needPasses)
    
ap_trick_end:
    # printf(">>> Trick ends. %s wins the trick and leads next.\n", ...);
    la   $a0, str_trick_end_1
    li   $v0, 4
    syscall
    
    lw   $t5, 1056($s0)     # G->lastPlayPlayer
    
    li   $t0, 208
    mul  $t1, $t5, $t0
    add  $t1, $s0, $t1
    add  $t1, $t1, 8       # t1 = &G->P[lastPlayPlayer]
    la   $a0, 0($t1)       # a0 = &name (正確的位址)
    li   $v0, 4
    syscall
    
    la   $a0, str_trick_end_2
    li   $v0, 4
    syscall
    
    sw   $t5, 1052($s0)     # G->currentPlayer = G->lastPlayPlayer
    sw   $zero, 1068($s0)   # G->table.type = COMBO_NONE
    sw   $zero, 1072($s0)   # G->table.count = 0
    sw   $zero, 1060($s0)   # G->passesInRow = 0
    sw   $zero, 1048($s0)   # G->firstTrick = 0
    li   $t0, 1
    sw   $t0, 1160($s0)     # G->trickJustEnded = 1

ap_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    addi $sp, $sp, 20
    jr   $ra

.globl human_turn

# -----------------------------------------------------------------------------
# HELPER FUNCTION: _strip_newline
# Finds the first \r or \n in a string and replaces it with \0.
# Arguments: $a0 - address of the string
# -----------------------------------------------------------------------------
_strip_newline:
    move $t0, $a0
_sn_loop:
    lb   $t1, 0($t0)
    beq  $t1, $zero, _sn_end
    li   $t2, '\n'
    beq  $t1, $t2, _sn_found
    li   $t2, '\r'
    beq  $t1, $t2, _sn_found
    addi $t0, $t0, 1
    j    _sn_loop
_sn_found:
    sb   $zero, 0($t0)
_sn_end:
    jr   $ra

# -----------------------------------------------------------------------------
# HELPER FUNCTION: _simple_atoi
# Converts a string of digits to an integer. Stops at first non-digit.
# Arguments: $a0 - address of the string
# Returns:   $v0 - the integer
# -----------------------------------------------------------------------------
_simple_atoi:
    li   $v0, 0             # result = 0
_sa_loop:
    lb   $t0, 0($a0)
    li   $t1, '0'
    blt  $t0, $t1, _sa_end
    li   $t1, '9'
    bgt  $t0, $t1, _sa_end
    
    subi $t0, $t0, '0'      # t0 = digit value
    li   $t1, 10
    mul  $v0, $v0, $t1      # result = result * 10
    add  $v0, $v0, $t0      # result = result + digit
    
    addi $a0, $a0, 1
    j    _sa_loop
_sa_end:
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: human_turn
# Manages the human player's entire turn loop.
# Arguments:
#   $a0 - Game *G
# Returns:
#   $v0 - 1 on success (move made), 0 on EOF.
#
# Stack Frame Layout: 928 bytes
#   0..515:   HintList HL (516)
#   516..771: char line[256] (256)
#   772..811: Card pick[5] (40)
#   812..875: Combo mv (64)
#   876..883: Card c (8)
#   884..927: Saved Regs $ra, $fp, $s0-s7 (44)
# -----------------------------------------------------------------------------
human_turn:
    # --- Prologue ---
    addi $sp, $sp, -928
    sw   $ra, 924($sp)
    sw   $fp, 920($sp)
    sw   $s7, 916($sp)
    sw   $s6, 912($sp)
    sw   $s5, 908($sp)
    sw   $s4, 904($sp)
    sw   $s3, 900($sp)
    sw   $s2, 896($sp)
    sw   $s1, 892($sp)
    sw   $s0, 888($sp)
    
    move $s0, $a0           # s0 = G
    addi $s2, $sp, 0        # s2 = &HL
    add  $fp, $sp, 812      # $fp(s8) = &mv
    addi $s7, $sp, 772      # s7 = &pick

    # Player *me = &G->P[G->humanIndex];
    lw   $t0, 4($s0)        # humanIndex
    li   $t1, 208
    mul  $t1, $t0, $t1
    add  $s1, $s0, $t1
    add  $s1, $s1, 8        # s1 = me

    # show_status(G);
    move $a0, $s0
    jal  show_status
    
    # build_hints_for_human(G, &HL);
    move $a0, $s0
    move $a1, $s2
    jal  build_hints_for_human

    # --- Print Prompt ---
    lw   $t0, 1068($s0)     # G->table.type
    bnez $t0, ht_prompt_follow
    
ht_prompt_lead:
    la   $a0, str_prompt_lead
    li   $v0, 4
    syscall
    move $a0, $s0
    lw   $a1, 4($s0)
    jal  is_first_lead_and_must_include_3C
    beq  $v0, $zero, ht_prompt_lead_end
    la   $a0, str_prompt_3c
    li   $v0, 4
    syscall
ht_prompt_lead_end:
    la   $a0, str_prompt_lead_end
    li   $v0, 4
    syscall
    j    ht_prompt_hints
    
ht_prompt_follow:
    la   $a0, str_prompt_follow_1
    li   $v0, 4
    syscall
    lw   $a0, 1072($s0)     # G->table.count
    li   $v0, 1
    syscall

ht_prompt_hints:
    lw   $t0, 512($s2)      # HL.n
    blez $t0, ht_no_hints
    move $a0, $s2
    jal  show_hints
    j    ht_loop_start
ht_no_hints:
    la   $a0, str_no_hints
    li   $v0, 4
    syscall
    
    # --- Main while(1) loop ---
ht_loop_start:
    la   $a0, str_prompt_enter
    li   $v0, 4
    syscall
    
    # if (!fgets(line, sizeof(line), stdin)) return 0;
    addi $a0, $sp, 516      # &line
    li   $a1, 256
    li   $v0, 8
    syscall
    # (Assuming fgets success)
    
    # line[strcspn(line,"\r\n")]=0;
    addi $a0, $sp, 516
    jal  _strip_newline
    
    # char *p=line; while (*p==' ') p++;
    addi $s3, $sp, 516      # s3 = p
ht_skip_spaces:
    lb   $t0, 0($s3)
    li   $t1, ' '
    bne  $t0, $t1, ht_skip_spaces_end
    addi $s3, $s3, 1
    j    ht_skip_spaces
ht_skip_spaces_end:
    
    # if (*p==0) continue;
    lb   $t0, 0($s3)
    beq  $t0, $zero, ht_loop_start
    
    # --- Check if all digits (hint) ---
    li   $s6, 1             # s6 = allDigits = 1
    move $s4, $s3           # s4 = q = p
ht_check_digits_loop:
    lb   $t0, 0($s4)
    beq  $t0, $zero, ht_check_digits_end
    li   $t1, '0'
    blt  $t0, $t1, ht_not_digit
    li   $t1, '9'
    bgt  $t0, $t1, ht_not_digit
    addi $s4, $s4, 1
    j    ht_check_digits_loop
ht_not_digit:
    li   $s6, 0             # allDigits = 0
ht_check_digits_end:
    beq  $s6, $zero, ht_check_pass

    # --- Hint Play ---
    move $a0, $s3
    jal  _simple_atoi
    move $t0, $v0           # t0 = k (hint number)
    lw   $t1, 512($s2)      # HL.n
    li   $t2, 1
    blt  $t0, $t2, ht_hint_invalid
    bgt  $t0, $t1, ht_hint_invalid
    
    addi $t0, $t0, -1       # k - 1
    lw   $t3, SIZEOF_COMBO
    mul  $t0, $t0, $t3
    add  $t0, $s2, $t0      # &HL.list[k-1]
    
    move $a0, $fp           # &mv
    move $a1, $t0           # &HL.list[k-1]
    jal  _copy_combo_64
    
    move $a0, $s0
    lw   $a1, 4($s0)        # humanIndex
    move $a2, $fp           # &mv
    li   $a3, 1
    jal  validate_and_play_move
    
    bnez $v0, ht_return_1   # if (validate) return 1
    j    ht_loop_start      # else continue
    
ht_hint_invalid:
    la   $a0, str_hint_invalid
    li   $v0, 4
    syscall
    j    ht_loop_start

    # --- Pass Play ---
ht_check_pass:
    move $a0, $s3
    la   $a1, str_pass_token
    jal  iequals
    bnez $v0, ht_is_pass
    
    move $a0, $s3
    la   $a1, str_p_token
    jal  iequals
    beq  $v0, $zero, ht_check_tokens
    
ht_is_pass:
    lw   $t0, 1068($s0)     # G->table.type
    beq  $t0, $zero, ht_pass_invalid
    move $a0, $s0
    lw   $a1, 4($s0)        # humanIndex
    li   $a2, 1
    jal  apply_pass
    j    ht_return_1
ht_pass_invalid:
    la   $a0, str_pass_lead_err
    li   $v0, 4
    syscall
    j    ht_loop_start

    # --- Token Parsing ---
ht_check_tokens:
    li   $s5, 0             # s5 = k = 0
    # $s3 still points to p (start of tokens)
ht_token_loop:
    # Skip leading whitespace
ht_tok_skip_space:
    lb   $t0, 0($s3)
    beq  $t0, $zero, ht_token_loop_end
    li   $t1, ' '
    beq  $t0, $t1, ht_tok_skip_adv
    li   $t1, '\t'
    bne  $t0, $t1, ht_tok_found_start
ht_tok_skip_adv:
    addi $s3, $s3, 1
    j    ht_tok_skip_space
ht_tok_found_start:
    
    move $s4, $s3           # s4 = tok = p
    
    # Find end of token
ht_tok_find_end:
    lb   $t0, 0($s3)
    beq  $t0, $zero, ht_tok_got_token
    li   $t1, ' '
    beq  $t0, $t1, ht_tok_null_term
    li   $t1, '\t'
    beq  $t0, $t1, ht_tok_null_term
    addi $s3, $s3, 1
    j    ht_tok_find_end
ht_tok_null_term:
    sb   $zero, 0($s3)      # *p = '\0'
    addi $s3, $s3, 1        # p++
ht_tok_got_token:
    
    # if (k >= MAX_MOVE_CARDS)
    li   $t0, 5
    bge  $s5, $t0, ht_tok_err_many
    
   # if (!parse_card_token(tok, &c))
    move $a0, $s4           # a0 = tok
    addi $a1, $sp, 876      # a1 = &c
    jal  parse_card_token
    beq  $v0, $zero, ht_tok_err_bad
    
    # Check if card is in hand
    li   $s6, 0             # s6 = found = 0
    li   $t0, 0             # i = 0
    lw   $t1, 196($s1)      # me->handN
ht_tok_check_hand_loop:
    bge  $t0, $t1, ht_tok_check_hand_end

    # --- 修正：儲存 $t0 和 $t1 ---
    addi $sp, $sp, -8
    sw   $t0, 0($sp)
    sw   $t1, 4($sp)

    sll  $t2, $t0, 3
    add  $t2, $s1, $t2
    add  $a0, $t2, 36      # &me->hand[i]
    addi $a1, $sp, 884     # &c (注意：$sp 已經改變，偏移量也需 +8)
    jal  card_equal

    # --- 修正：還原 $t0 和 $t1 ---
    lw   $t0, 0($sp)
    lw   $t1, 4($sp)
    addi $sp, $sp, 8

    bnez $v0, ht_tok_found_card
    addi $t0, $t0, 1
    j    ht_tok_check_hand_loop
ht_tok_found_card:
    li   $s6, 1
ht_tok_check_hand_end:
    bnez $s6, ht_tok_check_dup
    j    ht_tok_err_no_card
    
    # Check for duplicate in selection
ht_tok_check_dup:
    li   $s6, 0             # s6 = dup = 0
    li   $t0, 0             # i = 0
ht_tok_check_dup_loop:
    bge  $t0, $s5, ht_tok_check_dup_end
    sll  $t2, $t0, 3
    add  $a0, $s7, $t2      # &pick[i]
    addi $a1, $sp, 876      # &c
    jal  card_equal
    bnez $v0, ht_tok_found_dup
    addi $t0, $t0, 1
    j    ht_tok_check_dup_loop
ht_tok_found_dup:
    li   $s6, 1
ht_tok_check_dup_end:
    beq  $s6, $zero, ht_tok_add_card
    j    ht_tok_err_dup

    # Add card to pick[]
ht_tok_add_card:
    sll  $t0, $s5, 3
    add  $t1, $s7, $t0      # &pick[k]
    addi $a0, $sp, 876      # &c
    lw   $t2, 0($a0)
    lw   $t3, 4($a0)
    sw   $t2, 0($t1)
    sw   $t3, 4($t1)
    addi $s5, $s5, 1        # k++
    j    ht_token_loop

ht_token_loop_end:
    # if (k==0) continue;
    beq  $s5, $zero, ht_loop_start
    
    # --- Final Validation ---
    li   $t0, 1
    beq  $s5, $t0, ht_k_ok
    li   $t0, 2
    beq  $s5, $t0, ht_k_ok
    li   $t0, 3
    beq  $s5, $t0, ht_k_ok
    li   $t0, 5
    bne  $s5, $t0, ht_tok_err_bad_k
ht_k_ok:

    # if (!identify_combo(pick, k, &mv))
    move $a0, $s7           # &pick
    move $a1, $s5           # k
    move $a2, $fp           # &mv
    jal  identify_combo
    bnez $v0, ht_validate_final
    la   $a0, str_tok_invalid_err
    li   $v0, 4
    syscall
    j    ht_loop_start
    
ht_validate_final:
    # if (validate_and_play_move(G, G->humanIndex, &mv, 1)) return 1;
    move $a0, $s0
    lw   $a1, 4($s0)
    move $a2, $fp
    li   $a3, 1
    jal  validate_and_play_move
    bnez $v0, ht_return_1
    
    j    ht_loop_start      # Validation failed, loop again
    
    # --- Error Handlers ---
ht_tok_err_many:
    la   $a0, str_tok_many_err
    li   $v0, 4
    syscall
    j    ht_tok_error_reset
ht_tok_err_bad:
    la   $a0, str_tok_bad_err_1
    li   $v0, 4
    syscall
    move $a0, $s4
    li   $v0, 4
    syscall
    la   $a0, str_tok_bad_err_2
    li   $v0, 4
    syscall
    j    ht_tok_error_reset
ht_tok_err_no_card:
    la   $a0, str_tok_no_card_1
    li   $v0, 4
    syscall

    # (新增) $t0 = &Card (stack address)
    addi $t0, $sp, 876      
                            
    # (錯誤點) 原本: addi $a0, $sp, 876

    # (新增) 從 t0 指標處載入卡片的值
    lw   $a0, 0($t0)        # a0 = Card.r
    lw   $a1, 4($t0)        # a1 = Card.s

    jal  print_card

    la   $a0, str_tok_no_card_2
    li   $v0, 4
    syscall
    j    ht_tok_error_reset
ht_tok_err_dup:
    la   $a0, str_tok_dup_err
    li   $v0, 4
    syscall
    j    ht_tok_error_reset
ht_tok_err_bad_k:
    la   $a0, str_tok_bad_k_err
    li   $v0, 4
    syscall
    j    ht_loop_start
ht_tok_error_reset:
    li   $s5, 0             # k = 0
    j    ht_token_loop_end
    
    # --- Return Paths ---
ht_return_1:
    li   $v0, 1
    j    ht_epilogue
ht_return_0:
    li   $v0, 0
    
ht_epilogue:
    # --- Epilogue ---
    lw   $ra, 924($sp)
    lw   $fp, 920($sp)
    lw   $s7, 916($sp)
    lw   $s6, 912($sp)
    lw   $s5, 908($sp)
    lw   $s4, 904($sp)
    lw   $s3, 900($sp)
    lw   $s2, 896($sp)
    lw   $s1, 892($sp)
    lw   $s0, 888($sp)
    addi $sp, $sp, 928
    jr   $ra

.globl ai_fast_sleep next_alive_player everyone_finished finalize_last_place ai_turn

# -----------------------------------------------------------------------------
# FUNCTION: ai_fast_sleep
# (No-op)
# -----------------------------------------------------------------------------
ai_fast_sleep:
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: next_alive_player
# Finds the next active player and updates G->currentPlayer.
# Arguments:
#   $a0 - Game *G
# Returns:
#   None.
#
# Game Struct Offsets:
#   0: numPlayers
#   1052: currentPlayer
# Player Struct Offsets:
#   200: out
# -----------------------------------------------------------------------------
next_alive_player:
    # --- Prologue ---
    addi $sp, $sp, -20
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = idx (G->currentPlayer)
    sw   $s2, 12($sp)       # s2 = numPlayers
    sw   $s3, 16($sp)       # s3 = step (loop)

    # --- Body ---
    move $s0, $a0
    lw   $s1, 1052($s0)     # s1 = idx = G->currentPlayer
    lw   $s2, 0($s0)        # s2 = numPlayers
    
    # for (int step=1; step<=G->numPlayers; step++)
    li   $s3, 1
nap_loop_start:
    bgt  $s3, $s2, nap_end

    # int p = (idx + step) % numPlayers;
    add  $t0, $s1, $s3
    div  $t0, $s2
    mfhi $t1                # t1 = p
    
    # Get &G->P[p]
    li   $t2, 208           # sizeof(Player)
    mul  $t3, $t1, $t2
    add  $t4, $s0, $t3
    add  $t4, $t4, 8        # t4 = &G->P[p]
    
    # if (!G->P[p].out)
    lw   $t5, 200($t4)      # t5 = G->P[p].out
    bnez $t5, nap_loop_cont
    
    # G->currentPlayer = p; return;
    sw   $t1, 1052($s0)
    j    nap_end
    
nap_loop_cont:
    addi $s3, $s3, 1
    j    nap_loop_start

nap_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    lw   $s3, 16($sp)
    addi $sp, $sp, 20
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: everyone_finished
# Checks if the game is over.
# Arguments:
#   $a0 - const Game *G
# Returns:
#   $v0 - 1 if everyone is finished, 0 otherwise.
#
# Game Struct Offsets:
#   0: numPlayers
#   1064: activeCount
#   1156: finishedCount
# -----------------------------------------------------------------------------
everyone_finished:
    lw   $t0, 1064($a0)     # t0 = G->activeCount
    lw   $t1, 1156($a0)     # t1 = G->finishedCount
    lw   $t2, 0($a0)        # t2 = G->numPlayers
    
    li   $v0, 0             # Default return 0
    
    # return (G->activeCount<=0 || G->finishedCount>=G->numPlayers-1);
    blez $t0, ef_true
    addi $t2, $t2, -1       # t2 = numPlayers - 1
    bge  $t1, $t2, ef_true
    
    j    ef_end

ef_true:
    li   $v0, 1
ef_end:
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: finalize_last_place
# Finds the last player and assigns them the final place.
# Arguments:
#   $a0 - Game *G
# Returns:
#   None.
#
# Game Struct Offsets:
#   0: numPlayers
#   1136: finishedOrder[0]
#   1156: finishedCount
# Player Struct Offsets:
#   200: out
#   204: place
# -----------------------------------------------------------------------------
finalize_last_place:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = numPlayers
    sw   $s2, 12($sp)       # s2 = p (loop)

    # --- Body ---
    move $s0, $a0
    lw   $s1, 0($s0)        # s1 = numPlayers
    
    # if (G->finishedCount < G->numPlayers)
    lw   $t0, 1156($s0)
    bge  $t0, $s1, flp_end
    
    # for (int p=0; p<G->numPlayers; p++)
    li   $s2, 0
flp_loop_start:
    bge  $s2, $s1, flp_end

    # Get &G->P[p]
    li   $t0, 208
    mul  $t1, $s2, $t0
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[p]
    
    # if (!G->P[p].out)
    lw   $t3, 200($t2)
    bnez $t3, flp_loop_cont
    
    # Found last player
    li   $t4, 1
    sw   $t4, 200($t2)      # G->P[p].out = 1
    
    lw   $t4, 1156($s0)     # finishedCount
    addi $t4, $t4, 1        # ++finishedCount
    sw   $t4, 1156($s0)
    sw   $t4, 204($t2)      # G->P[p].place = finishedCount
    
    # G->finishedOrder[G->finishedCount-1] = p;
    addi $t5, $t4, -1
    sll  $t5, $t5, 2
    add  $t5, $s0, $t5
    add  $t5, $t5, 1136     # &G->finishedOrder[finishedCount - 1]
    sw   $s2, 0($t5)
    
flp_loop_cont:
    addi $s2, $s2, 1
    j    flp_loop_start

flp_end:
    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: ai_turn
# Executes a full turn for an AI player.
# Arguments:
#   $a0 - Game *G
#   $a1 - int idx
# Returns:
#   None.
# -----------------------------------------------------------------------------
ai_turn:
    # --- Prologue ---
    # Stack frame: 80 bytes
    # 0..63: local Combo mv
    # 64:    saved $ra
    # 68:    saved $s0 (G)
    # 72:    saved $s1 (idx)
    # 76:    saved $s2 (ok)
    addi $sp, $sp, -80
    sw   $ra, 64($sp)
    sw   $s0, 68($sp)
    sw   $s1, 72($sp)
    sw   $s2, 76($sp)

    # --- Body ---
    move $s0, $a0
    move $s1, $a1
    
    # if (G->P[idx].out) return;
    li   $t0, 208
    mul  $t1, $s1, $t0
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[idx]
    lw   $t3, 200($t2)
    bnez $t3, ait_end

    # ai_fast_sleep();
    jal  ai_fast_sleep
    
    # int ok = ai_choose_move(G, idx, &mv);
    move $a0, $s0
    move $a1, $s1
    move $a2, $sp           # a2 = &mv (at $sp+0)
    jal  ai_choose_move
    move $s2, $v0           # s2 = ok
    
    # if (!ok)
    bnez $s2, ait_play_move
    
    # apply_pass(G, idx, 1); return;
    move $a0, $s0
    move $a1, $s1
    li   $a2, 1
    jal  apply_pass
    j    ait_end
    
ait_play_move:
    # validate_and_play_move(G, idx, &mv, 1);
    move $a0, $s0
    move $a1, $s1
    move $a2, $sp           # a2 = &mv
    li   $a3, 1
    jal  validate_and_play_move

ait_end:
    # --- Epilogue ---
    lw   $ra, 64($sp)
    lw   $s0, 68($sp)
    lw   $s1, 72($sp)
    lw   $s2, 76($sp)
    addi $sp, $sp, 80
    jr   $ra

.globl print_title setup_players show_results main

# -----------------------------------------------------------------------------
# FUNCTION: print_title
# Prints the game's title and rules.
# -----------------------------------------------------------------------------
print_title:
    la   $a0, str_title_1
    li   $v0, 4
    syscall
    la   $a0, str_title_2
    li   $v0, 4
    syscall
    la   $a0, str_title_1
    li   $v0, 4
    syscall
    la   $a0, str_title_3
    li   $v0, 4
    syscall
    la   $a0, str_title_4
    li   $v0, 4
    syscall
    la   $a0, str_title_5
    li   $v0, 4
    syscall
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: setup_players
# Initializes the Game struct with player info.
# Arguments:
#   $a0 - Game *G
#   $a1 - int aiCount
# Returns:
#   None.
#
# Game Struct Offsets:
#   0: numPlayers
#   4: humanIndex
# Player Struct Offsets:
#   0: name (32)
#   32: isAI (4)
#   196: handN (4)
#   200: out (4)
#   204: place (4)
# -----------------------------------------------------------------------------
setup_players:
    # --- Prologue ---
    addi $sp, $sp, -12
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = p (loop)

    # --- Body ---
    move $s0, $a0
    
    # G->numPlayers = aiCount + 1;
    addi $t0, $a1, 1
    sw   $t0, 0($s0)
    
    # G->humanIndex = 0;
    sw   $zero, 4($s0)
    
    # for (int p=0; p<G->numPlayers; p++)
    li   $s1, 0             # p = 0
sp_loop_start:
    lw   $t0, 0($s0)        # G->numPlayers
    bge  $s1, $t0, sp_loop_end

    # Get &G->P[p]
    lw   $t1, SIZEOF_PLAYER
    mul  $t2, $s1, $t1
    add  $t3, $s0, $t2
    add  $t3, $t3, 8        # t3 = &G->P[p]

    # if (p == G->humanIndex)
    lw   $t4, 4($s0)        # G->humanIndex
    bne  $s1, $t4, sp_is_ai
    
sp_is_human:
    # snprintf(G->P[p].name, NAME_LEN, "You");
    la   $t5, str_you
    lw   $t6, 0($t5)        # Load "You\0"
    sw   $t6, 0($t3)        # Store in G->P[p].name
    
    # G->P[p].isAI = 0;
    sw   $zero, 32($t3)
    j    sp_loop_common
    
sp_is_ai:
    # snprintf(G->P[p].name, NAME_LEN, "AI%d", p);
    la   $t5, str_AI_prefix
    lhu  $t6, 0($t5)        # Load "AI" (2 bytes)
    sh   $t6, 0($t3)        # Store "AI" at G->P[p].name
    
    li   $t7, '0'
    add  $t7, $t7, $s1      # '0' + p
    sb   $t7, 2($t3)        # Store digit
    sb   $zero, 3($t3)      # Store null terminator
    
    # G->P[p].isAI = 1;
    li   $t6, 1
    sw   $t6, 32($t3)
    
sp_loop_common:
    # G->P[p].handN=0; G->P[p].out=0; G->P[p].place=0;
    sw   $zero, 196($t3)
    sw   $zero, 200($t3)
    sw   $zero, 204($t3)
    
    addi $s1, $s1, 1        # p++
    j    sp_loop_start
sp_loop_end:

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    addi $sp, $sp, 12
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: show_results
# Prints the final ranking.
# Arguments:
#   $a0 - const Game *G
# Returns:
#   None.
#
# Game Struct Offsets:
#   1136: finishedOrder[0]
#   1156: finishedCount
# -----------------------------------------------------------------------------
show_results:
    # --- Prologue ---
    addi $sp, $sp, -16
    sw   $ra, 0($sp)
    sw   $s0, 4($sp)        # s0 = G
    sw   $s1, 8($sp)        # s1 = finishedCount
    sw   $s2, 12($sp)       # s2 = i (loop)

    # --- Body ---
    move $s0, $a0
    
    la   $a0, str_res_hdr_1
    li   $v0, 4
    syscall
    
    lw   $s1, 1156($s0)     # s1 = G->finishedCount
    li   $s2, 0             # i = 0
sr_loop_start:
    bge  $s2, $s1, sr_loop_end

    # int p = G->finishedOrder[i];
    sll  $t0, $s2, 2
    add  $t0, $s0, $t0
    add  $t0, $t0, 1136     # &G->finishedOrder[i]
    lw   $t1, 0($t0)        # t1 = p
    
    # printf("%d) ", i+1);
    addi $a0, $s2, 1
    li   $v0, 1
    syscall
    la   $a0, str_res_suffix
    li   $v0, 4
    syscall
    
    # printf("%s\n", G->P[p].name);
    lw   $t2, SIZEOF_PLAYER
    mul  $t3, $t1, $t2
    add  $t3, $s0, $t3
    add  $t3, $t3, 8        # t3 = &G->P[p]
    la   $a0, 0($t3)        # G->P[p].name
    li   $v0, 4
    syscall
    
    la   $a0, newline
    li   $v0, 4
    syscall

    addi $s2, $s2, 1        # i++
    j    sr_loop_start
sr_loop_end:

    la   $a0, str_res_hdr_2
    li   $v0, 4
    syscall

    # --- Epilogue ---
    lw   $ra, 0($sp)
    lw   $s0, 4($sp)
    lw   $s1, 8($sp)
    lw   $s2, 12($sp)
    addi $sp, $sp, 16
    jr   $ra

# -----------------------------------------------------------------------------
# FUNCTION: main
# Main game entry point and loop.
# -----------------------------------------------------------------------------
.text
main:
    # --- Prologue ---
    # Stack Frame: 1192 bytes
    # 0..1163:   Game G (1164 bytes)
    # 1164..1179: char buf[16] (16 bytes)
    # 1180:      saved $s0 (will hold &G)
    # 1184:      saved $s1 (will hold aiCount)
    # 1188:      saved $ra
    addi $sp, $sp, -1192
    sw   $ra, 1188($sp)
    sw   $s0, 1180($sp)
    sw   $s1, 1184($sp)

    # --- Body ---
    # srand((unsigned)time(NULL));
    li   $v0, 30            # syscall 30: time
    syscall                 # $a0 = time
    move $a1, $a0
    li   $v0, 40            # syscall 40: srand
    syscall
    
    # print_title();
    jal  print_title
    
    move $s0, $sp           # s0 = &G (base of stack frame)

main_loop_start:
    # printf("Enter number of AI players (2-4), or 0 to quit: ");
    la   $a0, str_prompt_ai
    li   $v0, 4
    syscall
    
    # if (scanf("%d", &aiCount)!=1){ return 0; }
    li   $v0, 5             # syscall 5: read_int
    syscall
    move $s1, $v0           # s1 = aiCount
    
    # if (aiCount==0) { printf("Bye!\n"); return 0; }
    bnez $s1, main_check_ai_count
    la   $a0, str_bye
    li   $v0, 4
    syscall
    j    main_exit_0
    
main_check_ai_count:
    # if (aiCount<2 || aiCount>4)
    li   $t0, 2
    blt  $s1, $t0, main_ai_invalid
    li   $t0, 4
    bgt  $s1, $t0, main_ai_invalid
    
main_clear_line:
    # int ch; while ((ch=getchar())!='\n' && ch!=EOF);
    li   $v0, 12            # syscall 12: read_char
    syscall
    li   $t0, '\n'
    beq  $v0, $t0, main_setup
    li   $t0, -1            # EOF
    beq  $v0, $t0, main_setup
    j    main_clear_line
    
main_ai_invalid:
    la   $a0, str_err_2_4
    li   $v0, 4
    syscall
    j    main_clear_line

main_setup:
    # memset(&G, 0, sizeof(G));
    li   $t0, 291           # 1164 bytes / 4 = 291 words
    li   $t1, 0             # i = 0
main_memset_loop:
    sll  $t2, $t1, 2        # i * 4
    add  $t3, $s0, $t2      # &G[i]
    sw   $zero, 0($t3)
    addi $t1, $t1, 1
    blt  $t1, $t0, main_memset_loop
    
    # setup_players(&G, aiCount);
    move $a0, $s0
    move $a1, $s1
    jal  setup_players
    
    # deal(&G);
    move $a0, $s0
    jal  deal
    
    # printf("\nDealing complete. %s starts (has 3C).\n", ...);
    la   $a0, str_deal_1
    li   $v0, 4
    syscall
    
    lw   $t0, 1052($s0)     # G->currentPlayer
    lw   $t1, SIZEOF_PLAYER
    mul  $t1, $t0, $t1
    add  $t1, $s0, $t1
    add  $t1, $t1, 8        # &G->P[currentPlayer]
    la   $a0, 0($t1)        # name
    li   $v0, 4
    syscall 
    
    la   $a0, str_deal_2
    li   $v0, 4
    syscall

    # --- Game loop ---
main_game_loop_start:
    # while (!everyone_finished(&G))
    move $a0, $s0
    jal  everyone_finished
    bnez $v0, main_game_loop_end
    
    # Get current player
    lw   $t0, 1052($s0)     # t0 = G->currentPlayer
    
    # Get &G->P[G->currentPlayer]
    lw   $t1, SIZEOF_PLAYER
    mul  $t1, $t0, $t1
    add  $t2, $s0, $t1
    add  $t2, $t2, 8        # t2 = &G->P[currentPlayer]
    
    # if (G.P[G.currentPlayer].out) { next_alive_player(&G); continue; }
    lw   $t3, 200($t2)      # G->P[p].out
    bnez $t3, main_game_loop_player_out
    
    # if (!G.autoFinishMode && G.currentPlayer==G.humanIndex)
    lw   $t3, 1132($s0)     # G->autoFinishMode
    bnez $t3, main_game_loop_ai_turn
    lw   $t4, 4($s0)        # G->humanIndex
    bne  $t0, $t4, main_game_loop_ai_turn
    
main_game_loop_human_turn:
    # if (!human_turn(&G)) break; // EOF
    move $a0, $s0
    jal  human_turn
    bnez $v0, main_game_loop_post_turn
    j    main_game_loop_end # EOF or error in human_turn
    
main_game_loop_ai_turn:
    # ai_turn(&G, G.currentPlayer);
    move $a0, $s0
    move $a1, $t0           # a1 = G.currentPlayer
    jal  ai_turn
    j    main_game_loop_post_turn
    
main_game_loop_player_out:
    move $a0, $s0
    jal  next_alive_player
    j    main_game_loop_start

main_game_loop_post_turn:
    # if (G.trickJustEnded) { G.trickJustEnded = 0; }
    lw   $t0, 1160($s0)     # G.trickJustEnded(Line 5388)
    beq  $t0, $zero, main_game_loop_next_player
    sw   $zero, 1160($s0)
    j    main_game_loop_start
    
main_game_loop_next_player:
    # else { next_alive_player(&G); }
    move $a0, $s0
    jal  next_alive_player
    j    main_game_loop_start

main_game_loop_end:
    # finalize_last_place(&G);
    move $a0, $s0
    jal  finalize_last_place
    
    # show_results(&G);
    move $a0, $s0
    jal  show_results

    # printf("Play again? (y/n): ");
    la   $a0, str_play_again
    li   $v0, 4
    syscall
    
    # char buf[16]; if (!fgets(buf,sizeof(buf),stdin)) break;
    addi $a0, $sp, 1164    # &buf
    li   $a1, 16            # sizeof(buf)
    li   $v0, 8             # read_string
    syscall
    
    # if (tolower((unsigned char)buf[0])!='y') break;
    lb   $t0, 1164($sp)     # buf[0]
    
    # tolower:
    li   $t1, 'A'
    blt  $t0, $t1, main_tolower_skip
    li   $t1, 'Z'
    bgt  $t0, $t1, main_tolower_skip
    addi $t0, $t0, 32       # c += 32
main_tolower_skip:
    
    li   $t1, 'y'
    bne  $t0, $t1, main_quit_no_msg
    
    # printf("\n");
    la   $a0, newline
    li   $v0, 4
    syscall
    
    j    main_loop_start

main_quit_no_msg:
    j    main_exit_0

main_exit_0:
    # --- Epilogue ---
    lw   $ra, 1188($sp)
    lw   $s0, 1180($sp)
    lw   $s1, 1184($sp)
    addi $sp, $sp, 1192
    
    li   $v0, 0             # return 0
    li   $v0, 10            # syscall 10: exit
    syscall
