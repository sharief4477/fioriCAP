using CatalogService as service from '../../srv/cat-service';
annotate service.Orders with @(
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
                $Type : 'UI.DataField',
                Label : '{i18n>CUSTOMER_NAME}',
                Value : CUSTOMER_NAME,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>CUSTOMER_EMAIL}',
                Value : CUSTOMER_EMAIL,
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
            {
                $Type : 'UI.DataField',
                Label : '{i18n>NET_AMOUNT}',
                Value : NET_AMOUNT,
            },
            {
                $Type : 'UI.DataField',
                Label : '{i18n>CURRENCY}',
                Value : CURRENCY,
            },
        ],
    },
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
           $Type : 'UI.DataFieldWithUrl',
            Label : '{i18n>CUSTOMER_NAME}',
            Value : CUSTOMER_NAME,
            Url   : 'https://www.sap.com',
	       ![@HTML5.LinkTarget]: '_blank',
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>CUSTOMER_EMAIL}',
            Value : CUSTOMER_EMAIL,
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
          {
            $Type : 'UI.DataField',
            Label : '{i18n>NET_AMOUNT}',
            Value : NET_AMOUNT
        },
         {
    $Type   : 'UI.DataFieldForAction',
      ID      : 'EditAction',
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
    CUSTOMER_NAME  @Common.Label : '{i18n>CUSTOMER_NAME}'  @title : '{i18n>CUSTOMER_NAME}';
    CUSTOMER_EMAIL @Common.Label : '{i18n>CUSTOMER_EMAIL}' @title : '{i18n>CUSTOMER_EMAIL}';
    STATUS         @Common.Label : '{i18n>STATUS}'         @title : '{i18n>STATUS}';
    REGION         @Common.Label : '{i18n>REGION}'         @title : '{i18n>REGION}';
    CUSTOMER_ID    @Common.Label : '{i18n>CUSTOMER_ID}'    @title : '{i18n>CUSTOMER_ID}';
    ORDER_DATE     @Common.Label : '{i18n>ORDER_DATE}'     @title : '{i18n>ORDER_DATE}';
    NET_AMOUNT     @Common.Label : '{i18n>NET_AMOUNT}'     @title : '{i18n>NET_AMOUNT}';
    CURRENCY       @Common.Label : '{i18n>CURRENCY}'       @title : '{i18n>CURRENCY}';
};

//Object page  - Line items table
annotate service.OrderItems with @(
      UI.LineItem: [
        { Value: PRODUCT_ID, Label: '{i18n>PRODUCT_ID}' },
        { Value: QUANTITY,   Label: '{i18n>QUANTITY}' },
        { Value: UNIT_PRICE, Label: '{i18n>UNIT_PRICE}' },
        { Value: NET_AMOUNT, Label: '{i18n>NET_AMOUNT}' }
    ]
);


annotate service.Orders with {
    CUSTOMER @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Customers',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : CUSTOMER_EMAIL,
                ValueListProperty : 'EMAIL',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'NAME',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'PHONE',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'COUNTRY',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'REGION',
            },
        ],
    }
};

//To support in line editing
annotate service.Orders with @odata.draft.bypass;

//Create Dialog
annotate service.Orders with @(
    UI.FieldGroup#CreationParameters: {
        $Type : 'UI.FieldGroupType',
        Data: [
            {Value : CUSTOMER_NAME, Label : 'ffgg'},
            {Value: CUSTOMER_EMAIL,Label : '{i18n>CUSTOMER_EMAIL}'},
            { Value: STATUS ,Label : '{i18n>STATUS}'},
            { Value: NET_AMOUNT ,Label : '{i18n>NET_AMOUNT}'},
            { Value: ORDER_DATE , Label : '{i18n>ORDER_DATE}'},
            { Value: REGION,Label : '{i18n>REGION}' },
            { Value: CURRENCY , Label : '{i18n>CURRENCY}'}
        ]
    }
);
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
            Label : '{i18n>Currency1}',
        },
        {
            $Type : 'UI.DataField',
            Value : CATEGORY,
            Label : '{i18n>Category}',
        },
    ],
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
    },
);

