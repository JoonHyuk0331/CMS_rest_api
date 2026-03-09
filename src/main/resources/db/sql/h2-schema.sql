-- 유저 테이블
create table users
(
    id                 bigint primary key      not null auto_increment,
    username           varchar(50)             not null unique,
    password           varchar(255)            not null,
    role               varchar(20)             not null, -- ADMIN, USER
    created_date       timestamp default now() not null,
    last_modified_date timestamp
);

-- 콘텐츠 테이블
create table contents
(
    id                 bigint primary key      not null auto_increment,
    title              varchar(100)            not null,
    description        text,
    view_count         bigint                  not null default 0,
    created_date       timestamp default now(),
    created_by         varchar(50)             not null,
    last_modified_date timestamp,
    last_modified_by   varchar(50)
);