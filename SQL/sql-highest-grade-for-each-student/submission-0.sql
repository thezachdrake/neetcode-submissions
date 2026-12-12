-- Write your query below

SELECT student_id, MIN(exam_id) as exam_id, score
FROM (
    SELECT student_id, exam_id, score, MAX(score) OVER (
    PARTITION BY student_id
    ) as max_score
    FROM exam_results
) as t
WHERE score = max_score
GROUP BY student_id, score
ORDER BY student_id;