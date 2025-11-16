// test_ut_main.c
// Simple unit test runner for ut_main.c (placed in same directory)

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif
#include "list.h"
#include "set.h"
#ifdef __cplusplus
}
#endif

/* Simple test runner */
static int tests_run = 0;
static int tests_failed = 0;

#define ASSERT(cond, msg) \
    do { if (!(cond)) { fprintf(stderr, "Assertion failed: %s\n", msg); return 1; } } while (0)

static void run_test(int (*test)(void), const char *name) {
    tests_run++;
    int r = test();
    if (r == 0) {
        printf("[PASS] %s\n", name);
    } else {
        printf("[FAIL] %s\n", name);
        tests_failed++;
    }
}

/* match function for ints */
static int match_data(const void *d1, const void *d2) {
    return (*(int*)d1 == *(int*)d2) ? 1 : 0;
}

/* ---------- List tests ---------- */

static int test_list_init_and_ins_rem(void) {
    List list;
    list_init(&list, NULL);
    ASSERT(list_size(&list) == 0, "list should start empty");

    int a = 1, b = 2, c = 3;
    /* insert a at head */
    ASSERT(list_ins_next(&list, NULL, &a) == 0, "insert head failed");
    ASSERT(list_size(&list) == 1, "size should be 1 after one insert");
    ASSERT(list_data(list_head(&list)) == &a, "head data should be &a");
    ASSERT(list_data(list_tail(&list)) == &a, "tail data should be &a");

    /* insert b after tail */
    ASSERT(list_ins_next(&list, list_tail(&list), &b) == 0, "insert tail failed");
    ASSERT(list_size(&list) == 2, "size should be 2 after two inserts");
    ASSERT(list_data(list_tail(&list)) == &b, "tail data should be &b");

    /* insert c after head (between a and b) */
    ASSERT(list_ins_next(&list, list_head(&list), &c) == 0, "insert middle failed");
    ASSERT(list_size(&list) == 3, "size should be 3 after three inserts");

    /* traverse and check order: a, c, b */
    ListElmt *it = list_head(&list);
    ASSERT(it != NULL && list_data(it) == &a, "first element should be a");
    it = list_next(it);
    ASSERT(it != NULL && list_data(it) == &c, "second element should be c");
    it = list_next(it);
    ASSERT(it != NULL && list_data(it) == &b, "third element should be b");
    it = list_next(it);
    ASSERT(it == NULL, "no more elements");

    /* remove head (a) */
    void *data = NULL;
    ASSERT(list_rem_next(&list, NULL, &data) == 0, "remove head failed");
    ASSERT(data == &a, "removed data should be &a");
    ASSERT(list_size(&list) == 2, "size should be 2 after remove");

    list_destroy(&list);
    ASSERT(list_size(&list) == 0, "list destroyed should have size 0");
    return 0;
}

static int test_list_remove_from_empty(void) {
    List list;
    list_init(&list, NULL);
    void *data = NULL;
    /* removing from empty list should return -1 per implementation */
    ASSERT(list_rem_next(&list, NULL, &data) == -1, "removing from empty list must fail");
    list_destroy(&list);
    return 0;
}

/* ---------- Set tests ---------- */

static int test_set_insert_and_member(void) {
    Set s;
    set_init(&s, match_data, NULL);
    ASSERT(set_size(&s) == 0, "set should start empty");

    int v1 = 1, v2 = 2, v2dup = 2;
    ASSERT(set_insert(&s, &v1) == 0, "insert v1 failed");
    ASSERT(set_size(&s) == 1, "size should be 1 after insert v1");
    ASSERT(set_insert(&s, &v2) == 0, "insert v2 failed");
    ASSERT(set_size(&s) == 2, "size should be 2 after insert v2");

    /* duplicate insert should return non-zero and not increase size */
    int rdup = set_insert(&s, &v2dup);
    ASSERT(rdup != 0, "duplicate insert should indicate failure (non-zero)");
    ASSERT(set_size(&s) == 2, "size should remain 2 after duplicate insert");

    /* membership checks */
    ASSERT(set_is_member(&s, &v1) == 1, "v1 should be a member");
    ASSERT(set_is_member(&s, &v2) == 1, "v2 should be a member");
    int v3 = 3;
    ASSERT(set_is_member(&s, &v3) == 0, "v3 should not be a member");

    set_destroy(&s);
    return 0;
}

static int test_set_remove_behavior(void) {
    Set s;
    set_init(&s, match_data, NULL);
    int v1 = 1, v2 = 2;
    ASSERT(set_insert(&s, &v1) == 0, "insert v1 failed");
    ASSERT(set_insert(&s, &v2) == 0, "insert v2 failed");
    ASSERT(set_size(&s) == 2, "size must be 2 before remove");

    /* prepare key to remove (value 2) -- set_remove expects *data to be key */
    int key = 2;
    void *p = &key;
    ASSERT(set_remove(&s, (void**)&p) == 0, "set_remove should succeed for existing key");
    /* after removal p should point to stored element (address of v2) */
    ASSERT(*(int*)p == 2, "removed value must equal 2");
    ASSERT(set_size(&s) == 1, "size should be 1 after remove");

    /* removing a non-existing key should return -1 */
    int key_non = 99;
    void *p2 = &key_non;
    ASSERT(set_remove(&s, (void**)&p2) == -1, "set_remove should fail for non-existing key");

    set_destroy(&s);
    return 0;
}

static int test_set_union_intersection_difference(void) {
    Set s1, s2;
    set_init(&s1, match_data, NULL);
    set_init(&s2, match_data, NULL);

    int a = 1, b = 2, c = 3, d = 4;
    ASSERT(set_insert(&s1, &a) == 0, "insert a into s1");
    ASSERT(set_insert(&s1, &b) == 0, "insert b into s1");
    ASSERT(set_insert(&s1, &c) == 0, "insert c into s1");

    ASSERT(set_insert(&s2, &b) == 0, "insert b into s2");
    ASSERT(set_insert(&s2, &c) == 0, "insert c into s2");
    ASSERT(set_insert(&s2, &d) == 0, "insert d into s2");

    /* union */
    Set su;
    ASSERT(set_union(&su, &s1, &s2) == 0, "set_union failed");
    ASSERT(set_size(&su) == 4, "union size must be 4");
    int one = 1, two = 2, three = 3, four = 4;
    ASSERT(set_is_member(&su, &one), "1 should be in union");
    ASSERT(set_is_member(&su, &two), "2 should be in union");
    ASSERT(set_is_member(&su, &three), "3 should be in union");
    ASSERT(set_is_member(&su, &four), "4 should be in union");
    set_destroy(&su);

    /* intersection */
    Set si;
    ASSERT(set_intersection(&si, &s1, &s2) == 0, "set_intersection failed");
    ASSERT(set_size(&si) == 2, "intersection size must be 2");
    ASSERT(set_is_member(&si, &two), "2 should be in intersection");
    ASSERT(set_is_member(&si, &three), "3 should be in intersection");
    set_destroy(&si);

    /* difference s1 - s2 */
    Set sd;
    ASSERT(set_difference(&sd, &s1, &s2) == 0, "set_difference failed");
    ASSERT(set_size(&sd) == 1, "difference size must be 1");
    ASSERT(set_is_member(&sd, &one), "1 should be in difference");
    set_destroy(&sd);

    set_destroy(&s1);
    set_destroy(&s2);
    return 0;
}

static int test_set_subset_and_equal(void) {
    Set s1, s2;
    set_init(&s1, match_data, NULL);
    set_init(&s2, match_data, NULL);

    int v1 = 1, v2 = 2;
    ASSERT(set_insert(&s1, &v1) == 0, "insert v1 into s1");
    ASSERT(set_insert(&s1, &v2) == 0, "insert v2 into s1");

    ASSERT(set_insert(&s2, &v1) == 0, "insert v1 into s2");
    ASSERT(set_insert(&s2, &v2) == 0, "insert v2 into s2");

    ASSERT(set_is_equal(&s1, &s2) == 1, "identical sets must be equal");
    /* s3 is subset of s1 */
    Set s3;
    set_init(&s3, match_data, NULL);
    ASSERT(set_insert(&s3, &v1) == 0, "insert v1 into s3");
    ASSERT(set_is_subset(&s3, &s1) == 1, "s3 must be subset of s1");
    ASSERT(set_is_subset(&s1, &s3) == 0, "s1 is not subset of smaller s3");

    set_destroy(&s1);
    set_destroy(&s2);
    set_destroy(&s3);
    return 0;
}

/* ---------- main ---------- */
static void run_all_tests(void) {
    printf("Running unit tests\n");

    run_test(test_list_init_and_ins_rem, "List: init/insert/remove");
    run_test(test_list_remove_from_empty, "List: remove from empty");
    run_test(test_set_insert_and_member, "Set: insert and membership");
    run_test(test_set_remove_behavior, "Set: remove behavior");
    run_test(test_set_union_intersection_difference, "Set: union/intersection/difference");
    run_test(test_set_subset_and_equal, "Set: subset and equal");

    printf("\nTests run so far: %d, Failures so far: %d\n", tests_run, tests_failed);
    /* 不回傳值，結果會累計到全域 tests_run/tests_failed */
}

/* main: run only the set_insert/member-focused tests */
int main(void) {
    /* Run the full test suite defined above */
    run_all_tests();
    printf("\nFinal summary: Tests run: %d, Failures: %d\n", tests_run, tests_failed);
    return tests_failed;
}