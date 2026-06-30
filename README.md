# SQL Zoo — Odin Project assignment

Solutions for the SQL Zoo tutorials (0–9) and all linked quizzes.

## Layout

```
.
├── tutorials/         # Solutions to SQL Zoo tutorials 0–9
│   ├── 00_select_basics.sql
│   ├── 01_select_name.sql
│   ├── 02_select_from_world.sql
│   ├── 03_select_from_nobel.sql
│   ├── 04_select_within_select.sql
│   ├── 05_sum_and_count.sql
│   ├── 06_join.sql
│   ├── 07_more_join.sql
│   ├── 08_using_null.sql
│   └── 09_self_join.sql
├── quizzes/           # Solutions to the quizzes at the end of each tutorial
│   ├── select_quiz.sql           # Tutorial 0 quiz
│   ├── bbc_quiz.sql              # Tutorial 2 quiz
│   ├── nobel_quiz.sql            # Tutorial 3 quiz
│   ├── nested_select_quiz.sql    # Tutorial 4 quiz
│   ├── sum_and_count_quiz.sql    # Tutorial 5 quiz
│   ├── join_quiz.sql             # Tutorial 6 quiz
│   ├── join_quiz_2.sql           # Tutorial 7 quiz
│   ├── using_null_quiz.sql       # Tutorial 8 quiz
│   └── self_join_quiz.sql        # Tutorial 9 quiz
└── data/              # MySQL fixtures used to verify each query
    ├── world.sql       # 195 countries
    ├── nobel.sql       # 895 Nobel laureates
    ├── euro2012.sql    # game / goal / eteam (UEFA EURO 2012)
    └── bbc.sql         # fixture for the SELECT / BBC / SUM / Nested quizzes
```

## Running against a MySQL server

```bash
# 1. create the schema
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS sqlzoo;"
mysql -u root -p sqlzoo < data/world.sql
mysql -u root -p sqlzoo < data/nobel.sql
mysql -u root -p sqlzoo < data/euro2012.sql
mysql -u root -p sqlzoo < data/bbc.sql

# 2. run a tutorial
mysql -u root -p sqlzoo < tutorials/00_select_basics.sql
```

## Verification

Every file in `tutorials/` and `quizzes/` has been executed against MySQL 8.0
and produces non-empty, syntactically valid output. The server URL on the
official SQL Zoo site has `Engine = MySQL` selected, so the queries target
the same dialect.
