do $$
begin
    begin

        drop table if exists receipts cascade;
        drop sequence if exists seq_receipts cascade;

    end;



    -- Создание таблицы
    begin

        create sequence seq_receipts;

        create table receipts
        (
            id                  bigint default nextval('public.seq_receipts') not null,
            product_id          bigint not null,
            uom_id 				bigint not null,
            category_id   		bigint not null,
            supplier_id         bigint not null,
            quantity            numeric(18,4) not null,
            amount              numeric(18,2) not null,
            created_at          timestamp default now(),
            period_id           bigint not null
        );
        alter sequence seq_receipts owned by receipts.id;
        comment on table receipts is 'Закупка продукции';
        comment on column receipts.id is 'Код закупки';
        comment on column receipts.product_id is 'Код номенклатуры';
        comment on column receipts.uom_id  is 'Код единицы измерения';
        comment on column receipts.category_id is 'Код группы номенклатуры';
        comment on column receipts.supplier_id is 'Код поставщика';
        comment on column receipts.quantity is 'Количество закупленного товара в базовой единице измерения';
        comment on column receipts.amount is 'Сумма закупки';
        comment on column receipts.created_at is 'Дата вставки записи';
        comment on column receipts.period_id is 'Код периода временного отрезка закупки';

    end;



 -- Связи

    begin

        alter table receipts add constraint pk_receipts primary key (id);
        comment on constraint pk_receipts on receipts is 'Первичный ключ закупки';

        alter table receipts add constraint fk_receipts_product
            foreign key (product_id) references dim_products (id);
        comment on constraint fk_receipts_product on receipts is 'Связь закупки с ресурсом номенклатуры';

        alter table receipts add constraint fk_receipts_measurement_unit
            foreign key (uom_id ) references dim_measurement_units (id);
        comment on constraint fk_receipts_measurement_unit on receipts is 'Связь закупки с ресурсом единиц измерения';

        alter table receipts add constraint fk_receipts_product_group
            foreign key (category_id) references dim_product_groups (id);
        comment on constraint fk_receipts_product_group on receipts is 'Связь закупки с ресурсом групп номенклатуры';

        alter table receipts add constraint fk_receipts_vendor
            foreign key (supplier_id) references dim_vendors (id);
        comment on constraint fk_receipts_vendor on receipts is 'Связь закупки с ресурсом поставщиков';

        alter table receipts add constraint fk_receipts_time
            foreign key (period_id) references dim_time (id);
        comment on constraint fk_receipts_time on receipts is 'Связь закупки с ресурсом времени';

    end;

end $$;