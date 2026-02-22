using IncidentManagementService as service from '../../srv/service';
annotate service.Incidents with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'ID',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Category',
                Value : Category,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status_code',
                Value : Status_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'AssignedTo_ID',
                Value : AssignedTo_ID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'AssignmentGroup',
                Value : AssignmentGroup,
            },
            {
                $Type : 'UI.DataField',
                Label : 'CreatedOn',
                Value : CreatedOn,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Priority_code',
                Value : Priority_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SLAStatus_code',
                Value : SLAStatus_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'LastUpdatedOn',
                Value : LastUpdatedOn,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Age',
                Value : Age,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Summary',
                Value : Summary,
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
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'ID',
            Value : ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Category',
            Value : Category,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status_code',
            Value : Status_code,
        },
        {
            $Type : 'UI.DataField',
            Label : 'AssignedTo_ID',
            Value : AssignedTo_ID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'AssignmentGroup',
            Value : AssignmentGroup,
        },
    ],
);

annotate service.Incidents with {
    AssignedTo @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Users',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : AssignedTo_ID,
                ValueListProperty : 'ID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Username',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'FullName',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Email',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Role',
            },
        ],
    }
};

