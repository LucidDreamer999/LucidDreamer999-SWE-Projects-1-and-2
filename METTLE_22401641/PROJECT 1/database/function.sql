CREATE OR REPLACE FUNCTION cpen_dept.get_outstanding_fees_json()
RETURNS json AS $$
DECLARE result json;
BEGIN
    SELECT json_agg(
        json_build_object(
            'student_id', s.student_id,
            'index_number', s.index_number,
            'full_name', s.first_name || ' ' || s.last_name,
            'year_level', s.year_level,
            'total_fees_billed', COALESCE(fs.total_amount, 0),
            'total_fees_paid', COALESCE(SUM(p.amount_paid), 0),
            'outstanding_balance', COALESCE(fs.total_amount, 0) - COALESCE(SUM(p.amount_paid), 0)
        )
    ) INTO result
    FROM cpen_dept.students s
    LEFT JOIN cpen_dept.fee_structures fs ON s.year_level = fs.year_level
    LEFT JOIN cpen_dept.fee_payments p ON s.student_id = p.student_id
    GROUP BY s.student_id, s.index_number, s.first_name, s.last_name, s.year_level, fs.total_amount;

    RETURN COALESCE(result, '[]'::json);
END;
$$ LANGUAGE plpgsql;