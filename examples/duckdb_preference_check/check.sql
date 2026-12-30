WITH pairs AS (
  SELECT
    trim(coalesce(chosen, '')) AS chosen_text,
    trim(coalesce(rejected, '')) AS rejected_text
  FROM read_json_auto('pairs.jsonl', format = 'newline_delimited')
)
SELECT
  count(*) AS rows,
  count(*) FILTER (
    WHERE chosen_text <> '' AND rejected_text <> ''
  ) AS complete_pairs,
  count(*) FILTER (
    WHERE chosen_text = '' OR rejected_text = ''
  ) AS incomplete_pairs
FROM pairs;
