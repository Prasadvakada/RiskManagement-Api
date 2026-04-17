using {riskmanagement as rm} from '../db/schema';
 
@path: 'service/risk'
 
service RiskService {
 
    @odata.draft.enabled
    entity Risks       as
        projection on rm.Risks {
            *,
          virtual null as statusCriticality : Integer
        };
 
    annotate Risks with @odata.draft.enabled;
 
    //@odata.draft.enabled
    entity Mitigations as projection on rm.Mitigations;
 
    annotate Mitigations with @odata.draft.enabled;
 
}


annotate RiskService.Mitigations with @(UI:{
   HeaderInfo                  : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'Mitigations',
        TypeNamePlural: 'Mitigations',
    },
    LineItem                    : [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: descr
        },
        {
            $Type: 'UI.DataField',
            Value: owner
        },
        {
            $Type: 'UI.DataField',
            Value: timeline
        },
 
    ],
    FieldGroup #AdminData       : {
        $Type: 'UI.FieldGroupType',
        Label: 'Admin Information',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdBy
            },
            {
                $Type: 'UI.DataField',
                Value: createdAt
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy
            },
            {
                $Type: 'UI.DataField',
                Value: IsActiveEntity
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedAt
            }
        ]
    },
    FieldGroup #BasicData       : {
        $Type: 'UI.FieldGroupType',
        Label: 'Basic Information',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: ID
            },
            {
                $Type: 'UI.DataField',
                Value: descr
            },
            {
                $Type: 'UI.DataField',
                Value: owner
            },
            {
                $Type: 'UI.DataField',
                Value: timeline
            }
        ]
    },
    Facets                      : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Admin Information',
            Target: '@UI.FieldGroup#AdminData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Basic Information',
            Target: '@UI.FieldGroup#BasicData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Risk Services',
            Target: 'risks/@UI.LineItem'
        },
    ]
 
});
 
annotate RiskService.Risks with @(UI: {
    HeaderInfo                  : {
        $Type         : 'UI.HeaderInfoType',
        TypeName      : 'RiskServices',
        TypeNamePlural: 'RiskServices',
    },
    LineItem                    : [
        {
            $Type: 'UI.DataField',
            Value: ID
        },
        {
            $Type: 'UI.DataField',
            Value: title
        },
        {
            $Type: 'UI.DataField',
            Value: owner
        },
        {
            $Type      : 'UI.DataField',
            Value      : prio_code,
            Criticality: statusCriticality
        },
        {
            $Type: 'UI.DataField',
            Value: impact
        }
    ],
    FieldGroup #AdminData       : {
        $Type: 'UI.FieldGroupType',
        Label: 'Dimensions',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: createdBy
            },
            {
                $Type: 'UI.DataField',
                Value: createdAt
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedBy
            },
            {
                $Type: 'UI.DataField',
                Value: IsActiveEntity
            },
            {
                $Type: 'UI.DataField',
                Value: modifiedAt
            }
        ]
    },
    FieldGroup #BasicInformation: {
        $Type: 'UI.FieldGroupType',
        Label: 'Dimensions',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: title,
                Label : 'Title'
            },
            {
                $Type: 'UI.DataField',
                Value: owner,
                Label : 'Owner'
            },
            {
                $Type: 'UI.DataField',
                Value: prio_code,
                Label : 'Prio_Code',
                Criticality : statusCriticality
            },
            {
                $Type: 'UI.DataField',
                Value: descr,
                Label : 'Description'
            },
            {
                $Type: 'UI.DataField',
                Value: impact,
                Label : 'Impact'
            },
        ]
    },
    Facets                      : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Admin Information',
            Target: '@UI.FieldGroup#AdminData'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Basic Information',
            Target: '@UI.FieldGroup#BasicInformation'
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Mitigation Information',
            Target: 'miti/@UI.FieldGroup#BasicData'
        },
    ]
});