-- 教务管理系统数据库初始化脚本

-- 创建数据库
CREATE DATABASE IF NOT EXISTS education_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE education_db;

-- 创建学生表
CREATE TABLE IF NOT EXISTS students (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    student_no VARCHAR(20) UNIQUE NOT NULL COMMENT '学号',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    gender VARCHAR(10) NOT NULL COMMENT '性别',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    address VARCHAR(100) COMMENT '地址',
    birthday DATE NOT NULL COMMENT '生日',
    class_no VARCHAR(20) COMMENT '班级',
    major VARCHAR(100) COMMENT '专业',
    status VARCHAR(20) NOT NULL COMMENT '状态',
    create_time DATE NOT NULL COMMENT '创建时间',
    INDEX idx_student_no (student_no),
    INDEX idx_name (name),
    INDEX idx_class_no (class_no),
    INDEX idx_major (major)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='学生表';

-- 创建教师表
CREATE TABLE IF NOT EXISTS teachers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    teacher_no VARCHAR(20) UNIQUE NOT NULL COMMENT '工号',
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    gender VARCHAR(10) NOT NULL COMMENT '性别',
    email VARCHAR(100) COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    address VARCHAR(100) COMMENT '地址',
    birthday DATE NOT NULL COMMENT '生日',
    title VARCHAR(50) COMMENT '职称',
    department VARCHAR(50) COMMENT '部门',
    education VARCHAR(100) COMMENT '学历',
    status VARCHAR(20) NOT NULL COMMENT '状态',
    create_time DATE NOT NULL COMMENT '创建时间',
    INDEX idx_teacher_no (teacher_no),
    INDEX idx_name (name),
    INDEX idx_department (department),
    INDEX idx_title (title)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='教师表';

-- 创建课程表
CREATE TABLE IF NOT EXISTS courses (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    course_no VARCHAR(20) UNIQUE NOT NULL COMMENT '课程编号',
    course_name VARCHAR(100) NOT NULL COMMENT '课程名称',
    description VARCHAR(500) COMMENT '课程描述',
    credit DECIMAL(3,1) NOT NULL COMMENT '学分',
    hours INT NOT NULL COMMENT '学时',
    course_type VARCHAR(20) COMMENT '课程类型',
    department VARCHAR(50) COMMENT '部门',
    status VARCHAR(20) COMMENT '状态',
    max_students INT NOT NULL COMMENT '最大学生数',
    INDEX idx_course_no (course_no),
    INDEX idx_course_name (course_name),
    INDEX idx_department (department),
    INDEX idx_course_type (course_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='课程表';

-- 创建成绩表
CREATE TABLE IF NOT EXISTS scores (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '主键ID',
    student_id BIGINT NOT NULL COMMENT '学生ID',
    course_id BIGINT NOT NULL COMMENT '课程ID',
    teacher_id BIGINT NOT NULL COMMENT '教师ID',
    score DECIMAL(5,2) NOT NULL COMMENT '成绩',
    semester VARCHAR(20) COMMENT '学期',
    remark VARCHAR(500) COMMENT '备注',
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE CASCADE,
    INDEX idx_student_id (student_id),
    INDEX idx_course_id (course_id),
    INDEX idx_teacher_id (teacher_id),
    INDEX idx_semester (semester),
    UNIQUE KEY uk_student_course (student_id, course_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='成绩表';

-- 插入示例学生数据
INSERT INTO students (student_no, name, gender, email, phone, address, birthday, class_no, major, status, create_time) VALUES
('2024001', '张三', '男', 'zhangsan@example.com', '13800138001', '北京市朝阳区', '2002-03-15', '计科1班', '计算机科学与技术', '在读', CURDATE()),
('2024002', '李四', '女', 'lisi@example.com', '13800138002', '北京市海淀区', '2002-05-20', '计科1班', '计算机科学与技术', '在读', CURDATE()),
('2024003', '王五', '男', 'wangwu@example.com', '13800138003', '北京市西城区', '2002-08-10', '软工1班', '软件工程', '在读', CURDATE()),
('2024004', '赵六', '女', 'zhaoliu@example.com', '13800138004', '北京市东城区', '2002-11-25', '软工1班', '软件工程', '在读', CURDATE()),
('2024005', '钱七', '男', 'qianqi@example.com', '13800138005', '北京市丰台区', '2002-02-18', '计科2班', '计算机科学与技术', '在读', CURDATE());

-- 插入示例教师数据
INSERT INTO teachers (teacher_no, name, gender, email, phone, address, birthday, title, department, education, status, create_time) VALUES
('T001', '刘教授', '男', 'liu@example.com', '13900139001', '北京市海淀区', '1975-06-12', '教授', '计算机学院', '博士', '在职', CURDATE()),
('T002', '陈副教授', '女', 'chen@example.com', '13900139002', '北京市朝阳区', '1980-09-18', '副教授', '计算机学院', '博士', '在职', CURDATE()),
('T003', '杨讲师', '男', 'yang@example.com', '13900139003', '北京市西城区', '1988-04-22', '讲师', '软件学院', '硕士', '在职', CURDATE()),
('T004', '周讲师', '女', 'zhou@example.com', '13900139004', '北京市东城区', '1990-07-30', '讲师', '软件学院', '硕士', '在职', CURDATE()),
('T005', '吴助教', '男', 'wu@example.com', '13900139005', '北京市丰台区', '1995-01-15', '助教', '计算机学院', '硕士', '在职', CURDATE());

-- 插入示例课程数据
INSERT INTO courses (course_no, course_name, description, credit, hours, course_type, department, status, max_students) VALUES
('CS001', 'Java程序设计', '学习Java编程语言基础和应用', 3.0, 48, '必修', '计算机学院', '开课', 60),
('CS002', '数据结构', '学习常用数据结构和算法', 4.0, 64, '必修', '计算机学院', '开课', 60),
('CS003', '数据库原理', '学习关系型数据库理论和应用', 3.5, 56, '必修', '计算机学院', '开课', 50),
('CS004', '操作系统', '学习操作系统原理和设计', 4.0, 64, '必修', '计算机学院', '开课', 50),
('CS005', '计算机网络', '学习计算机网络协议和架构', 3.0, 48, '必修', '软件学院', '开课', 60),
('SE001', '软件工程', '学习软件开发过程和方法', 3.0, 48, '必修', '软件学院', '开课', 60),
('SE002', 'Web开发技术', '学习Web前端和后端开发', 3.0, 48, '选修', '软件学院', '开课', 40),
('SE003', '人工智能导论', '学习人工智能基础知识', 2.0, 32, '选修', '计算机学院', '开课', 40);

-- 插入示例成绩数据
INSERT INTO scores (student_id, course_id, teacher_id, score, semester, remark) VALUES
(1, 1, 1, 85.5, '2024-2025-1', '表现良好'),
(1, 2, 2, 78.0, '2024-2025-1', NULL),
(1, 3, 3, 92.0, '2024-2025-1', '优秀'),
(2, 1, 1, 88.0, '2024-2025-1', NULL),
(2, 2, 2, 82.5, '2024-2025-1', NULL),
(2, 4, 1, 75.0, '2024-2025-1', NULL),
(3, 5, 4, 90.0, '2024-2025-1', '优秀'),
(3, 6, 3, 85.0, '2024-2025-1', NULL),
(4, 5, 4, 87.5, '2024-2025-1', NULL),
(4, 7, 5, 79.0, '2024-2025-1', NULL),
(5, 3, 3, 93.5, '2024-2025-1', '优秀'),
(5, 8, 1, 86.0, '2024-2025-1', NULL);
