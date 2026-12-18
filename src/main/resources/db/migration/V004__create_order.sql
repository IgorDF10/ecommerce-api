create table orders (
    id bigint generated always as identity primary key,
    user_id bigint not null references users(id),
    status varchar(20) not null,
    created_at timestamptz not null default current_timestamp,
    total decimal(10,2) not null default 0
);