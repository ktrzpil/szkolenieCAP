using TravelService as service from '../../srv/service';
annotate service.Trips with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'tripNumber',
                Value : tripNumber,
            },
            {
                $Type : 'UI.DataField',
                Label : 'status_code',
                Value : status_code,
                Criticality : status.criticality,
                CriticalityRepresentation : #WithIcon,
            },
            {
                $Type : 'UI.DataField',
                Label : 'purpose',
                Value : purpose,
            },
            {
                $Type : 'UI.DataField',
                Label : 'startDate',
                Value : startDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'endDate',
                Value : endDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'isAbroad',
                Value : isAbroad,
            },
            {
                $Type : 'UI.DataField',
                Label : 'settlementCurrency_code',
                Value : settlementCurrency_code,
            },
            {
                $Type : 'UI.DataField',
                Value : employee_ID,
                Label : 'employee_ID',
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Expenses',
            ID : 'Expenses',
            Target : 'expenses/@UI.LineItem#Expenses',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Cost Assignments',
            ID : 'CostAssignments',
            Target : 'costAssignments/@UI.LineItem#CostAssignments',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Test grfiki',
            ID : 'Testgrfiki',
            Target : '@UI.FieldGroup#Testgrfiki',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Attachments',
            ID : 'Attachemnts',
            Target : '@UI.FieldGroup#Attachemnts',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'tripNumber',
            Value : tripNumber,
        },
        {
            $Type : 'UI.DataField',
            Label : 'status_code',
            Value : status_code,
            Criticality : status.criticality,
        },
        {
            $Type : 'UI.DataField',
            Label : 'purpose',
            Value : purpose,
        },
        {
            $Type : 'UI.DataField',
            Label : 'startDate',
            Value : startDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'endDate',
            Value : endDate,
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'TravelService.EntityContainer/settleApproved',
            Label : 'settleApproved',
        },
    ],
    UI.SelectionFields : [
        isAbroad,
    ],
    UI.HeaderInfo : {
        TypeImageUrl : 'sap-icon://flight',
        TypeName : '',
        TypeNamePlural : '',
    },
    UI.FieldGroup #Testgrfiki : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.DataPoint #rating : {
        $Type : 'UI.DataPointType',
        Value : tripNumber,
        Title : 'tripNumber',
        TargetValue : 5,
        Visualization : #Rating,
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'tripNumber',
            Target : '@UI.DataPoint#rating',
        },
    ],
    UI.Identification : [
        {
            $Type : 'UI.DataFieldForActionGroup',
            Actions : [
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.approve',
                    Label : '{i18n>Approve}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.reject',
                    Label : '{i18n>Reject}',
                },
                {
                    $Type : 'UI.DataFieldForAction',
                    Action : 'TravelService.submit',
                    Label : '{i18n>Submit}',
                },
            ],
            ID : 'StatusUpdate',
            Label : 'Status Update',
        },
    ],
    UI.FieldGroup #Attachemnts : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : receipt,
                Label : 'receipt',
            },
        ],
    },
);

annotate service.Trips with {
    employee @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Employees',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : employee_ID,
                    ValueListProperty : 'ID',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'employeeNumber',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'name',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'email',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : employee.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

annotate service.Trips with {
    isAbroad @Common.Label : '{i18n>Isabroad}'
};

annotate service.Expenses with @(
    UI.LineItem #Expenses : [
        {
            $Type : 'UI.DataField',
            Value : amount,
            Label : 'amount',
        },
        {
            $Type : 'UI.DataField',
            Value : currency_code,
        },
        {
            $Type : 'UI.DataField',
            Value : description,
            Label : 'description',
        },
        {
            $Type : 'UI.DataField',
            Value : trip.expenses.expenseDate,
            Label : 'expenseDate',
        },
        {
            $Type : 'UI.DataField',
            Value : trip.expenses.expenseType,
            Label : 'expenseType',
        },
        {
            $Type : 'UI.DataField',
            Value : trip.expenses.modifiedAt,
        },
        {
            $Type : 'UI.DataField',
            Value : trip.expenses.modifiedBy,
        },
        {
            $Type : 'UI.DataField',
            Value : attachment,
            Label : 'attachment',
        },
    ],
    UI.Facets : [
        
    ],
    UI.FieldGroup #Attachment : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.TripCostAssignments with @(
    UI.LineItem #CostAssignments : [
        {
            $Type : 'UI.DataField',
            Value : costCenter_ID,
            Label : 'costCenter_ID',
        },
        {
            $Type : 'UI.DataField',
            Value : createdBy,
        },
        {
            $Type : 'UI.DataField',
            Value : modifiedBy,
        },
        {
            $Type : 'UI.DataField',
            Value : trip_ID,
            Label : 'trip_ID',
        },
    ]
);

annotate service.TripCostAssignments with {
    trip @Common.FieldControl : #ReadOnly
};

annotate service.Employees with {
    ID @(
        Common.Text : name,
        Common.Text.@UI.TextArrangement : #TextOnly,
)};

annotate service.Trips with {
    settlementCurrency @Common.ValueListWithFixedValues : true
};

annotate service.Trips with {
    status @(
        Common.Text : status.name,
        Common.Text.@UI.TextArrangement : #TextOnly,
    )
};

