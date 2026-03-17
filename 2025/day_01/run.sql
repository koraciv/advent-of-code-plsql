-- =============================================================================
-- Script: run.sql
-- Purpose: Executes Day 1 solutions and outputs the results and execution time.
-- =============================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED;
SET TIMING OFF;

DECLARE
    v_start_time NUMBER;
    v_end_time   NUMBER;
    v_answer     VARCHAR2(4000);
BEGIN
    DBMS_OUTPUT.PUT_LINE('🎄 Advent of Code 2025 - Day 1 🎄');
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');

    -- Run Part 1
    v_start_time := DBMS_UTILITY.GET_TIME;
    v_answer := day_01_pkg.solve_part1();
    v_end_time := DBMS_UTILITY.GET_TIME;
    
    DBMS_OUTPUT.PUT_LINE('Part 1 Answer: ' || v_answer);
    DBMS_OUTPUT.PUT_LINE('Part 1 Time  : ' || TO_CHAR((v_end_time - v_start_time) / 100, 'FM990.00') || ' seconds');
    DBMS_OUTPUT.PUT_LINE('-----------------------------------');

    -- Run Part 2
    v_start_time := DBMS_UTILITY.GET_TIME;
    v_answer := day_01_pkg.solve_part2();
    v_end_time := DBMS_UTILITY.GET_TIME;
    
    DBMS_OUTPUT.PUT_LINE('Part 2 Answer: ' || v_answer);
    DBMS_OUTPUT.PUT_LINE('Part 2 Time  : ' || TO_CHAR((v_end_time - v_start_time) / 100, 'FM990.00') || ' seconds');
    DBMS_OUTPUT.PUT_LINE('===================================');
END;
/
