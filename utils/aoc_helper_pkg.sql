-- =============================================================================
-- Package: AOC_HELPER_PKG
-- Purpose: Utility functions to read Advent of Code puzzle inputs.
-- =============================================================================

CREATE OR REPLACE PACKAGE aoc_helper_pkg AS
    -- Define a collection type to hold rows of text
    TYPE t_array IS TABLE OF VARCHAR2(32767);

    -- Reads a file and returns an array of lines
    FUNCTION read_lines(
        p_year     IN NUMBER,
        p_day      IN NUMBER,
        p_filename IN VARCHAR2 DEFAULT 'input.txt'
    ) RETURN t_array;

    -- Reads a file and returns a single large CLOB
    FUNCTION read_clob(
        p_year     IN NUMBER,
        p_day      IN NUMBER,
        p_filename IN VARCHAR2 DEFAULT 'input.txt'
    ) RETURN CLOB;

END aoc_helper_pkg;
/

CREATE OR REPLACE PACKAGE BODY aoc_helper_pkg AS

    -- The directory object created in setup_schema.sql
    c_dir CONSTANT VARCHAR2(30) := 'AOC_DIR';

    FUNCTION read_lines(
        p_year     IN NUMBER,
        p_day      IN NUMBER,
        p_filename IN VARCHAR2 DEFAULT 'input.txt'
    ) RETURN t_array 
    IS
        v_file   UTL_FILE.file_type;
        v_line   VARCHAR2(32767);
        v_lines  t_array := t_array();
        v_path   VARCHAR2(100);
    BEGIN
        -- Format path: e.g., '2025/day_01/input.txt'
        v_path := TO_CHAR(p_year) || '/day_' || TO_CHAR(p_day, 'FM00') || '/' || p_filename;

        BEGIN
            v_file := UTL_FILE.fopen(c_dir, v_path, 'R', 32767);
        EXCEPTION
            WHEN UTL_FILE.invalid_path OR UTL_FILE.invalid_operation THEN
                raise_application_error(-20001, 'Could not open file: ' || c_dir || '/' || v_path);
        END;

        -- Loop through file and append to collection
        LOOP
            BEGIN
                UTL_FILE.get_line(v_file, v_line, 32767);
                v_lines.extend;
                v_lines(v_lines.count) := v_line;
            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                    EXIT; -- End of file
            END;
        END LOOP;

        UTL_FILE.fclose(v_file);
        RETURN v_lines;
    EXCEPTION
        WHEN OTHERS THEN
            IF UTL_FILE.is_open(v_file) THEN
                UTL_FILE.fclose(v_file);
            END IF;
            RAISE;
    END read_lines;

    FUNCTION read_clob(
        p_year     IN NUMBER,
        p_day      IN NUMBER,
        p_filename IN VARCHAR2 DEFAULT 'input.txt'
    ) RETURN CLOB 
    IS
        v_file   BFILE;
        v_clob   CLOB;
        v_dest_offset INTEGER := 1;
        v_src_offset  INTEGER := 1;
        v_lang_ctx    INTEGER := DBMS_LOB.default_lang_ctx;
        v_warning     INTEGER;
        v_path        VARCHAR2(100);
    BEGIN
        v_path := TO_CHAR(p_year) || '/day_' || TO_CHAR(p_day, 'FM00') || '/' || p_filename;
        
        DBMS_LOB.createtemporary(v_clob, TRUE);
        v_file := BFILENAME(c_dir, v_path);
        
        DBMS_LOB.fileopen(v_file, DBMS_LOB.file_readonly);
        
        DBMS_LOB.loadclobfromfile(
            dest_lob     => v_clob,
            src_bfile    => v_file,
            amount       => DBMS_LOB.lobmaxsize,
            dest_offset  => v_dest_offset,
            src_offset   => v_src_offset,
            bfile_csid   => DBMS_LOB.default_csid,
            lang_context => v_lang_ctx,
            warning      => v_warning
        );
        
        DBMS_LOB.fileclose(v_file);
        RETURN v_clob;
    EXCEPTION
        WHEN OTHERS THEN
            IF DBMS_LOB.fileisopen(v_file) = 1 THEN
                DBMS_LOB.fileclose(v_file);
            END IF;
            RAISE;
    END read_clob;

END aoc_helper_pkg;
/
