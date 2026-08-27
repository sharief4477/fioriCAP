using CatalogService as service from '../../srv/cat-service';
annotate service.Orders with @(
    UI.DataPoint #Price : {
        $Type : 'UI.DataPointType',
        Value : NET_AMOUNT,
        Title : '{i18n>NET_AMOUNT}',
    },
    UI.HeaderFacets : [
        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'HeaderPriceFacet',
            Target : '@UI.DataPoint#Price',
        }
    ],

    //Object page field group
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : '{i18n>ORDER_NO}',
                Value : ORDER_NO,
            },
             {
            $Type : 'UI.DataFieldForAnnotation',
            Target : 'CUSTOMER/@Communication.Contact',
             Label : '{i18n>CUSTOMER_NAME}'
        },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>CUSTOMER_EMAIL}',
                Value : CUSTOMER.EMAIL,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>ORDER_DATE}',
                Value : ORDER_DATE,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>STATUS}',
                Value : STATUS,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>REGION}',
                Value : REGION,
            },
            // {
            //     $Type : 'UI.DataField',
            //     Label : '{i18n>NET_AMOUNT}',
            //     Value : NET_AMOUNT,
            // },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>CURRENCY}',
                Value : CURRENCY,
            },
        ],
    },
    //Sections
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : '{i18n>GeneralInformation}',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID: 'Items',
            Label:'{i18n>Items}',
            Target:'ITEMS/@UI.LineItem'
        }
    ],
    //Table columns
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : '{i18n>ORDER_NO}',
            Value : ORDER_NO,
        },
         {
            $Type : 'UI.DataField',
            Label : '{i18n>CUSTOMER_NAME}',
            Value : CUSTOMER.NAME,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>ORDER_DATE}',
            Value : ORDER_DATE,
            ![@UI.Importance] : #High
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>STATUS}',
            Value : STATUS,
            ![@HTML5.LinkTarget]: '_blank',
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>REGION}',
            Value : REGION,
        },
          {
            $Type : 'UI.DataField',
            Label : '{i18n>NET_AMOUNT}',
            Value : NET_AMOUNT
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>CURRENCY}',
            Value : CURRENCY
        },
         {
    $Type   : 'UI.DataFieldForAction',
      ID      : 'EditAction',
Criticality : #Negative,
    Action  : 'CatalogService.draftEdit',
    Label   : '',
    IconUrl : 'sap-icon://edit',
    Inline  : true
}
        
    ],
    //Filter bar selections
    UI.SelectionFields:[STATUS,REGION,CUSTOMER_ID,ORDER_DATE],
    //Object page header
    UI.HeaderInfo:{
        TypeName       : '{i18n>Order}',
        TypeNamePlural : '{i18n>Orders}',
        Title          : { Value: ORDER_NO },
        Description    : { Value: STATUS }
    },
   
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>TableView}',
    },
);

annotate service.Orders with {
    ORDER_NO @Common.Label : '{i18n>ORDER_NO}'  @title : '{i18n>ORDER_NO}';
    STATUS         @Common.Label : '{i18n>STATUS}'         @title : '{i18n>STATUS}';
    REGION         @Common.Label : '{i18n>REGION}'         @title : '{i18n>REGION}';
    ORDER_DATE     @Common.Label : '{i18n>ORDER_DATE}'     @title : '{i18n>ORDER_DATE}';
    NET_AMOUNT     @Common.Label : '{i18n>NET_AMOUNT}'     @title : '{i18n>NET_AMOUNT}';
    CURRENCY       @Common.Label : '{i18n>CURRENCY}'       @title : '{i18n>CURRENCY}';
};

//Object page  - Order items table
annotate service.OrderItems with @(
      UI.LineItem: [
        { 
            $Type : 'UI.DataField',
            Value : PRODUCT_ID, 
            Label : '{i18n>PRODUCT_ID}' 
        },
        { 
            $Type : 'UI.DataField',
            Value : QUANTITY,   
            Label : '{i18n>QUANTITY}' 
        },
        { 
            $Type : 'UI.DataField',
            Value : UNIT_PRICE, 
            Label : '{i18n>UNIT_PRICE}' 
        },
        { 
            $Type : 'UI.DataField',
            Value : NET_AMOUNT, 
            Label : '{i18n>NET_AMOUNT}' 
        }
    ]
);
//Product Value list
annotate service.OrderItems with {
    PRODUCT @(
        Common.Label          : '{i18n>PRODUCT_ID}',
        Common.Text           : PRODUCT.NAME,
        Common.TextArrangement: #TextFirst,
        Common.ValueList      : {
            $Type          : 'Common.ValueListType',
            CollectionPath : 'Products',
            Parameters     : [
                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : PRODUCT_ID,
                    ValueListProperty : 'ID'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'NAME'
                },
                {
                    $Type             : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'CATEGORY'
                },
                                {
                    $Type             : 'Common.ValueListParameterInOut',
                    LocalDataProperty : UNIT_PRICE,
                    ValueListProperty : 'PRICE'
                }
            ]
        }
    );
};

//Customer value list
annotate service.Orders with {
    CUSTOMER @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Customers',
        Parameters : [
            { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: CUSTOMER_ID, ValueListProperty: 'ID' },
            { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: CUSTOMER_EMAIL, ValueListProperty: 'EMAIL' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'NAME' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'PHONE' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'COUNTRY' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'REGION' },
        ],
    }
};

//Side Effect for netamount
// annotate service.Orders with @(
//     Common.SideEffects#RegionStatus : {
//         SourceProperties : [REGION],
//         TargetProperties : [STATUS]
//     }
// );


annotate service.Orders with @(
    Common.SideEffects#RegionStatus : {
        SourceEntities : [Orders],
        TargetProperties : [STATUS]
    }
);

//To support in line editing
// annotate service.Orders with @odata.draft.bypass;

//Create Dialog
annotate service.Orders with @(
    UI.FieldGroup#CreationParameters: {
        $Type : 'UI.FieldGroupType',
        Data: [
             { Value: CUSTOMER_ID, Label : '{i18n>CUSTOMER_ID}' },
            { Value: STATUS ,Label : '{i18n>STATUS}'},
            { Value: NET_AMOUNT ,Label : '{i18n>NET_AMOUNT}'},
            { Value: ORDER_DATE , Label : '{i18n>ORDER_DATE}'},
            { Value: REGION,Label : '{i18n>REGION}' },
            { Value: CURRENCY , Label : '{i18n>CURRENCY}'}
        ]
    }
);

//View in List Report
annotate service.Products with @(
    UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : NAME,
            Label : '{i18n>Name1}',
        },
        {
            $Type : 'UI.DataField',
            Value : PRICE,
            Label : '{i18n>Price}',
        },
        {
            $Type : 'UI.DataField',
            Value : CURRENCY,
            Label : '{i18n>CURRENCY}',
        },
        {
            $Type : 'UI.DataField',
            Value : CATEGORY,
            Label : '{i18n>Category}',
        },
        {
            $Type : 'UI.DataField',
            Value : IN_STOCK,
            Label : '{i18n>IN_STOCK}',
            ![@UI.Hidden] : true 
        },
    ],
     UI.SelectionFields:[NAME],
    //View
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
            SortOrder : [
                {
                    $Type : 'Common.SortOrderType',
                    Property : NAME,
                    Descending : false,
                },
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : '{i18n>Products}',
    }
);


annotate service.Customers with @(
    Communication.Contact : {
        $Type : 'Communication.ContactType',
        fn    : NAME,
        email : [
            { $Type: 'Communication.EmailAddressType', type: #work, address: EMAIL }
        ],
        tel : [
            { $Type: 'Communication.PhoneNumberType', type: #work, uri: PHONE }
        ],
        adr : [
            { $Type: 'Communication.AddressType', type: #work, country: COUNTRY, region: REGION }
        ]
    }
){
    EMAIL @Common.FieldControl : #ReadOnly;
};
