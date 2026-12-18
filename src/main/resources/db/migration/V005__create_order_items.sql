create table order_items (
    id bigint generated always as identity primary key,
    order_id bigint not null references orders(id),
    product_id bigint not null references products(id),
    quantity integer not null,
    unit_price_at_purchase decimal(10,2) not null,
    product_name_at_purchase varchar(100) not null,
    unique (order_id, product_id)
);