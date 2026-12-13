-- Q1
CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

-- Q3
INSERT INTO departments (name) VALUES
    ('営業'),
    ('開発'),
    ('経理'),
    ('人事'),
    ('情報システム');

INSERT INTO people (name, email, department_id, age, gender) VALUES
    ('佐藤健一', 'sato@gizumo.jp', 1, 35, 1),
    ('鈴木美咲', 'suzuki.misaki@gizumo.jp', 1, 28, 2),
    ('高橋翔太', 'takahashi@gizumo.jp', 1, 45, 1),
    ('伊藤あかり', 'ito@gizumo.jp', 2, 26, 2),
    ('渡辺大輔', 'watanabe@gizumo.jp', 2, 38, 1),
    ('山本さくら', 'yamamoto@gizumo.jp', 2, 31, 2),
    ('中村拓也', 'nakamura@gizumo.jp', 2, 29, 1),
    ('小林恵子', 'kobayashi@gizumo.jp', 3, 52, 2),
    ('加藤直樹', 'kato@gizumo.jp', 4, 47, 1),
    ('吉田結衣', 'yoshida@gizumo.jp', 5, 24, 2);

INSERT INTO reports (person_id, content) VALUES
    (27, '新規顧客への提案資料を作成し、訪問の約束を取り付けました。'),
    (27, '既存顧客を訪問し、追加注文の相談を受けました。'),
    (28, '見積書を3件作成し、顧客へ送付しました。'),
    (30, 'ログイン画面の不具合を修正し、テストを完了しました。'),
    (30, '新しい機能の設計書を作成し、レビューを依頼しました。'),
    (31, 'データベースの移行作業を行い、動作確認をしました。'),
    (32, '画面デザインの修正を行い、チームで確認しました。'),
    (34, '月末の請求処理を完了し、帳簿を締めました。'),
    (36, '社内ネットワークの点検を行い、異常がないことを確認しました。'),
    (2, '会議資料の作成と、議事録の共有を行いました。');

-- Q4
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 1 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 5 WHERE person_id = 6;

-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
-- peopleテーブルから、department_idカラムの値が1のレコードについて、
-- name、email、ageの3つのカラムを取得し、
-- created_atカラムの昇順（古い順）に並べ替えるSQL文である。

-- Q7
SELECT name FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
   OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8
SELECT p.name, p.age
FROM people p
JOIN departments d ON p.department_id = d.department_id
WHERE d.name = '営業'
ORDER BY p.age ASC;

-- Q9
SELECT AVG(p.age) AS average_age
FROM people p
JOIN departments d ON p.department_id = d.department_id
WHERE d.name = '開発' AND p.gender = 2;

-- Q10
SELECT p.name, d.name AS department_name, r.content
FROM people p
JOIN departments d ON p.department_id = d.department_id
JOIN reports r ON p.person_id = r.person_id;

-- Q11
SELECT p.name
FROM people p
LEFT JOIN reports r ON p.person_id = r.person_id
WHERE r.report_id IS NULL;