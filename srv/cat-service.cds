using CP as db from '../db/data-model';


service CatalogService {
    entity Customers  as projection on db.CUSTOMERS;
    entity Products   as projection on db.PRODUCTS;

    @odata.draft.enabled
    entity Orders     as  projection on db.Orders;

    entity OrderItems as projection on db.OrderItems;

}
