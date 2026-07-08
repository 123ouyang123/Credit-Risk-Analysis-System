create database if not exists  credit_risk_db;
use credit_risk_db;

-- 贷款申请表
create table loan_applications(
    id int auto_increment primary key,
    person_age int,
    person_income int,
    person_home_ownership varchar(20),
    person_emp_length float,
    loan_intent varchar(30),
    loan_grade varchar(5),
    loan_amnt int,
    loan_int_rate float,
    loan_status int,         -- 违约状态
    cb_person_default_on_file varchar(5)     -- 是否有历史违约记录
);


-- 计算不同贷款等级的违约率
select
    loan_grade,
    count(*) as total_count,
    sum(loan_status) as default_count,
    round(avg(loan_status)*100,2) as default_rate_pct from loan_applications group by loan_grade order by loan_grade;
-- 找出每个贷款用途中金额最高的前3名申请人
select * from(
    select
        loan_intent,person_income,loan_amnt,
        dense_rank() over (partition by loan_intent order by loan_amnt desc) as rnk from loan_applications) t where rnk <=3;


select * from loan_applications;
