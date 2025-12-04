create database test_db;
USE test_db;
CREATE TABLE patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(20) UNIQUE NOT NULL,       -- 身份證字號
    password VARCHAR(7) NOT NULL,              -- 出生日期（民國格式）
    name VARCHAR(50),                           -- 姓名
    dob DATE,                                   -- 生日
    gender VARCHAR(10),                         -- 性別
    contact VARCHAR(20),                        -- 聯絡方式
    height DECIMAL(5,2),                        -- 身高
    weight DECIMAL(5,2),                        -- 體重
    medical_history TEXT,                       -- 特殊病史
    blood_type VARCHAR(5),                      -- 血型
    allergies TEXT,                             -- 過敏原
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP -- 建立時間
);
CREATE TABLE appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    department VARCHAR(50),
    doctor_name VARCHAR(50),
    appointment_date DATE,
    appointment_time TIME,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);
INSERT INTO patients (username, password, name, dob, gender, contact, height, weight, medical_history, blood_type, allergies)
VALUES
    ('A123456789', '1100101', '王大明', '2021-01-01', '男性', '0912-345-678', 175, 70, '高血壓', 'O型', '花生'),
    ('B223456782', '0910315', '李小華', '2002-03-15', '女性', '0987-654-321', 160, 50, '無', 'A型', '無'),
    ('C123456783', '0750725', '張三豐', '1986-07-25', '男性', '0933-789-456', 180, 85, '糖尿病', 'B型', '海鮮'),
    ('D223456784', '0801212', '陳美麗', '1991-12-12', '女性', '0921-876-543', 165, 55, '無', 'AB型', '塵蟎'),
    ('E123456785', '1020410', '劉小康', '2013-04-10', '男性', '0910-123-456', 120, 35, '氣喘', 'O型', '無'),
    ('F123456786', '0850508', '周志強', '1996-05-08', '男性', '0955-789-321', 170, 68, '心臟病', 'B型', '無'),
    ('G223456787', '1001123', '林月娥', '2011-11-23', '女性', '0918-456-789', 150, 42, '無', 'A型', '堅果'),
    ('H123456788', '0930809', '李建華', '2004-08-09', '男性', '0934-678-123', 178, 80, '肝炎', 'O型', '無'),
    ('I223456789', '0770219', '張麗芬', '1988-02-19', '女性', '0922-789-456', 155, 60, '胃潰瘍', 'B型', '無'),
    ('J123456780', '0890618', '吳宗憲', '2000-06-18', '男性', '0915-345-678', 165, 58, '無', 'AB型', '花生');

INSERT INTO appointments (patient_id, department, doctor_name, appointment_date, appointment_time)
VALUES
    (1, '心臟科', '鄭心真', '2024-12-25', '10:00:00'),
    (2, '腸胃科', '李腸胃', '2024-12-26', '14:30:00'),
    (3, '復健科', '周復勇', '2024-12-27', '09:00:00'),
    (4, '皮膚科', '周皮美', '2024-12-28', '11:00:00'),
    (5, '耳鼻喉科', '王小明', '2024-12-29', '08:30:00'),
    (6, '骨科', '林骨強', '2024-12-30', '13:45:00'),
    (7, '胸腔科', '曾胸泰', '2024-12-31', '15:00:00'),
    (8, '牙科', '林牙醫', '2025-01-02', '09:15:00'),
    (9, '神經內科', '曾神經', '2025-01-03', '10:30:00'),
    (10, '一般內科', '方內正', '2025-01-04', '11:45:00');



