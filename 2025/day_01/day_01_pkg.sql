-- =============================================================================
-- Package: DAY_01_PKG
-- Purpose: Solutions for Advent of Code 2025 - Day 1
-- =============================================================================

CREATE OR REPLACE PACKAGE day_01_pkg AS
    -- Public execution methods
    FUNCTION solve_part1 RETURN VARCHAR2;
    FUNCTION solve_part2 RETURN VARCHAR2;
END day_01_pkg;
/

CREATE OR REPLACE PACKAGE BODY day_01_pkg AS

    -- Constant for the current year and day
    c_year CONSTANT NUMBER := 2025;
    c_day  CONSTANT NUMBER := 1;

    -- =========================================================================
    -- Part 1 Solution
    -- =========================================================================
    FUNCTION solve_part1 RETURN VARCHAR2 IS
        v_lines  aoc_helper_pkg.t_array;
        v_result NUMBER := 0;
    BEGIN
        -- 1. Load the input data from the text file into memory
        v_lines := aoc_helper_pkg.read_lines(p_year => c_year, p_day => c_day);
        
        -- 2. Process the data
        -- (This is just a template loop. Replace with actual Day 1 logic)
        FOR i IN 1 .. v_lines.count LOOP
            IF v_lines(i) IS NOT NULL THEN
                -- Example: convert string to number and add it
                -- v_result := v_result + TO_NUMBER(v_lines(i));
                NULL; 
            END IF;
        END LOOP;

        RETURN TO_CHAR(v_result);
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 'Error Part 1: ' || SQLERRM;
    END solve_part1;

    -- =========================================================================
    -- Part 2 Solution
    -- =========================================================================
    FUNCTION solve_part2 RETURN VARCHAR2 IS
        v_lines  aoc_helper_pkg.t_array;
        v_result NUMBER := 0;
    BEGIN
        -- 1. Load the input data
        v_lines := aoc_helper_pkg.read_lines(p_year => c_year, p_day => c_day);
        
        -- 2. Process the data for the more complex Part 2 twist
        FOR i IN 1 .. v_lines.count LOOP
            NULL; -- Replace with actual Part 2 logic
        END LOOP;

        RETURN TO_CHAR(v_result);
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 'Error Part 2: ' || SQLERRM;
    END solve_part2;

END day_01_pkg;
/
