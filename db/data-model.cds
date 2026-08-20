namespace CP;

using {
    managed,
    cuid
} from '@sap/cds/common';

entity CUSTOMERS : cuid {
        NAME    : String(100) @title: 'Customer Name';
        EMAIL   : String(100) @title: 'Email';
        PHONE   : String(30)  @title: 'Phone Number';
        COUNTRY : String(2)   @title: 'Country';
        REGION  : String(50)  @title: 'Region'
}

entity PRODUCTS : cuid {
    key NAME     : String(100);
    key CATEGORY : String(50);
        PRICE    : Decimal(9, 2);
        CURRENCY : String(3) default 'INR';
	    IN_STOCK : Boolean 
}


entity Orders : cuid, managed {
    key ORDER_NO   : String(10);
        CUSTOMER   : Association to CUSTOMERS not null;
        ORDER_DATE : Date;
        STATUS     : String(20) enum {
            new = 'New';
            inProcess = 'In Process';
            shipped = 'Shipped';
            delivered = 'Delivered';
            cancelled = 'Cancelled';
        };
        REGION     : String(50);
        NET_AMOUNT : Decimal(11, 2);
        CURRENCY   : String(3) default 'INR';
        ITEMS      : Composition of many OrderItems
                         on ITEMS.ORDER = $self;
}

entity OrderItems : cuid {
    ORDER      : Association to Orders;
    PRODUCT    : Association to PRODUCTS;
    QUANTITY   : Integer;
    UNIT_PRICE : Decimal(9, 2);
    NET_AMOUNT : Decimal(11, 2);
    CURRENCY   : String(3) default 'INR';
}
