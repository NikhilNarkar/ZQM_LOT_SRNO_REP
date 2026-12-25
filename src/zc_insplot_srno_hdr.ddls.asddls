@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inspection Lot Serial Number Report'
@UI.headerInfo: { typeName: 'Inspection Lot', typeNamePlural: 'Inspection Lots',
                  title: { type: #STANDARD, value: 'InspectionLot' },
                  description: { type: #STANDARD, value: 'Material' } }
@UI.selectionVariant: [
  { qualifier: 'SCC', text: 'Solid Core (Cutshell)', filter: 'ProductGroup EQ ''H150''' },
  { qualifier: 'SCA', text: 'Solid Core (Assembly)', filter: 'ProductGroup EQ ''H139''' },
  { qualifier: 'RWC', text: 'Railway (Cutshell)',    filter: 'ProductGroup EQ ''H151''' },
  { qualifier: 'RWA', text: 'Railway (Assembly)',    filter: 'ProductGroup EQ ''H140''' },
  { qualifier: 'HLC', text: 'Hollow (Cutshell)',     filter: 'ProductGroup EQ ''H152''' },
  { qualifier: 'HLA', text: 'Hollow (Assembly)',     filter: 'ProductGroup EQ ''H141''' },
  { qualifier: 'LRC', text: 'Long Rod (Cutshell)',   filter: 'ProductGroup EQ ''H148''' },
  { qualifier: 'LRA', text: 'Long Rod (Assembly)',   filter: 'ProductGroup EQ ''H137''' },
  { qualifier: 'DSC', text: 'Disc (Kiln Shell)',     filter: 'ProductGroup EQ ''H149''' },
  { qualifier: 'DSA', text: 'Disc (Assembly)',       filter: 'ProductGroup EQ ''H138''' }
]
@UI.presentationVariant: [
  { qualifier: 'SCC', visualizations: [{ type: #AS_LINEITEM, qualifier: 'SCC' }] },
  { qualifier: 'SCA', visualizations: [{ type: #AS_LINEITEM, qualifier: 'SCA' }] },
  { qualifier: 'RWC', visualizations: [{ type: #AS_LINEITEM, qualifier: 'RWC' }] },
  { qualifier: 'RWA', visualizations: [{ type: #AS_LINEITEM, qualifier: 'RWA' }] },
  { qualifier: 'HLC', visualizations: [{ type: #AS_LINEITEM, qualifier: 'HLC' }] },
  { qualifier: 'HLA', visualizations: [{ type: #AS_LINEITEM, qualifier: 'HLA' }] },
  { qualifier: 'LRC', visualizations: [{ type: #AS_LINEITEM, qualifier: 'LRC' }] },
  { qualifier: 'LRA', visualizations: [{ type: #AS_LINEITEM, qualifier: 'LRA' }] },
  { qualifier: 'DSC', visualizations: [{ type: #AS_LINEITEM, qualifier: 'DSC' }] },
  { qualifier: 'DSA', visualizations: [{ type: #AS_LINEITEM, qualifier: 'DSA' }] }
]
@UI.selectionPresentationVariant: [
  { qualifier: 'SCC', text: 'Solid Core (Cutshell)', selectionVariantQualifier: 'SCC', presentationVariantQualifier: 'SCC' },
  { qualifier: 'SCA', text: 'Solid Core (Assembly)', selectionVariantQualifier: 'SCA', presentationVariantQualifier: 'SCA' },
  { qualifier: 'RWC', text: 'Railway (Cutshell)',    selectionVariantQualifier: 'RWC', presentationVariantQualifier: 'RWC' },
  { qualifier: 'RWA', text: 'Railway (Assembly)',    selectionVariantQualifier: 'RWA', presentationVariantQualifier: 'RWA' },
  { qualifier: 'HLC', text: 'Hollow (Cutshell)',     selectionVariantQualifier: 'HLC', presentationVariantQualifier: 'HLC' },
  { qualifier: 'HLA', text: 'Hollow (Assembly)',     selectionVariantQualifier: 'HLA', presentationVariantQualifier: 'HLA' },
  { qualifier: 'LRC', text: 'Long Rod (Cutshell)',   selectionVariantQualifier: 'LRC', presentationVariantQualifier: 'LRC' },
  { qualifier: 'LRA', text: 'Long Rod (Assembly)',   selectionVariantQualifier: 'LRA', presentationVariantQualifier: 'LRA' },
  { qualifier: 'DSC', text: 'Disc (Kiln Shell)',     selectionVariantQualifier: 'DSC', presentationVariantQualifier: 'DSC' },
  { qualifier: 'DSA', text: 'Disc (Assembly)',       selectionVariantQualifier: 'DSA', presentationVariantQualifier: 'DSA' }
]
define root view entity ZC_INSPLOT_SRNO_HDR
  as projection on ZI_INSPLOT_SRNO_HDR
{
      @UI.facet: [
        { id: 'HeaderDetails', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
          label: 'Inspection Lot Details', position: 10 },
        { id: 'SerialNumbers', purpose: #STANDARD, type: #LINEITEM_REFERENCE,
          label: 'Serial Numbers', position: 20, targetElement: '_SerialNumbers' }
      ]
      @UI.selectionField: [{ position: 10 }]
      @UI.identification: [{ position: 10 }]
      @UI.lineItem: [{ position: 10 },
        { position: 10, qualifier: 'SCC' }, { position: 10, qualifier: 'SCA' }, { position: 10, qualifier: 'RWC' },
        { position: 10, qualifier: 'RWA' }, { position: 10, qualifier: 'HLC' }, { position: 10, qualifier: 'HLA' },
        { position: 10, qualifier: 'LRC' }, { position: 10, qualifier: 'LRA' }, { position: 10, qualifier: 'DSC' },
        { position: 10, qualifier: 'DSA' }]
      @EndUserText.label: 'Inspection Lot'
  key InspectionLot,

      @UI.selectionField: [{ position: 20 }]
      @UI.identification: [{ position: 20 }]
      @UI.lineItem: [{ position: 20 },
        { position: 20, qualifier: 'SCC' }, { position: 20, qualifier: 'SCA' }, { position: 20, qualifier: 'RWC' },
        { position: 20, qualifier: 'RWA' }, { position: 20, qualifier: 'HLC' }, { position: 20, qualifier: 'HLA' },
        { position: 20, qualifier: 'LRC' }, { position: 20, qualifier: 'LRA' }, { position: 20, qualifier: 'DSC' },
        { position: 20, qualifier: 'DSA' }]
      @EndUserText.label: 'Plant'
      Plant,

      @UI.selectionField: [{ position: 30 }]
      @UI.identification: [{ position: 30 }]
      @UI.lineItem: [{ position: 30 },
        { position: 30, qualifier: 'SCC' }, { position: 30, qualifier: 'SCA' }, { position: 30, qualifier: 'RWC' },
        { position: 30, qualifier: 'RWA' }, { position: 30, qualifier: 'HLC' }, { position: 30, qualifier: 'HLA' },
        { position: 30, qualifier: 'LRC' }, { position: 30, qualifier: 'LRA' }, { position: 30, qualifier: 'DSC' },
        { position: 30, qualifier: 'DSA' }]
      @EndUserText.label: 'Inspection Type'
      InspectionLotType,

      @UI.selectionField: [{ position: 40 }]
      @UI.identification: [{ position: 40 }]
      @UI.lineItem: [{ position: 40 },
        { position: 40, qualifier: 'SCC' }, { position: 40, qualifier: 'SCA' }, { position: 40, qualifier: 'RWC' },
        { position: 40, qualifier: 'RWA' }, { position: 40, qualifier: 'HLC' }, { position: 40, qualifier: 'HLA' },
        { position: 40, qualifier: 'LRC' }, { position: 40, qualifier: 'LRA' }, { position: 40, qualifier: 'DSC' },
        { position: 40, qualifier: 'DSA' }]
      @EndUserText.label: 'Material'
      Material,

      @UI.selectionField: [{ position: 50 }]
      @UI.identification: [{ position: 50 }]
      @UI.lineItem: [{ position: 50 },
        { position: 50, qualifier: 'SCC' }, { position: 50, qualifier: 'SCA' }, { position: 50, qualifier: 'RWC' },
        { position: 50, qualifier: 'RWA' }, { position: 50, qualifier: 'HLC' }, { position: 50, qualifier: 'HLA' },
        { position: 50, qualifier: 'LRC' }, { position: 50, qualifier: 'LRA' }, { position: 50, qualifier: 'DSC' },
        { position: 50, qualifier: 'DSA' }]
      @EndUserText.label: 'Batch'
      Batch,

      @UI.identification: [{ position: 60 }]
      @UI.lineItem: [{ position: 60 },
        { position: 60, qualifier: 'SCC' }, { position: 60, qualifier: 'SCA' }, { position: 60, qualifier: 'RWC' },
        { position: 60, qualifier: 'RWA' }, { position: 60, qualifier: 'HLC' }, { position: 60, qualifier: 'HLA' },
        { position: 60, qualifier: 'LRC' }, { position: 60, qualifier: 'LRA' }, { position: 60, qualifier: 'DSC' },
        { position: 60, qualifier: 'DSA' }]
      @EndUserText.label: 'Lot Quantity'
      InspectionLotQuantity,

      @UI.identification: [{ position: 61 }]
      @UI.lineItem: [{ position: 61 },
        { position: 61, qualifier: 'SCC' }, { position: 61, qualifier: 'SCA' }, { position: 61, qualifier: 'RWC' },
        { position: 61, qualifier: 'RWA' }, { position: 61, qualifier: 'HLC' }, { position: 61, qualifier: 'HLA' },
        { position: 61, qualifier: 'LRC' }, { position: 61, qualifier: 'LRA' }, { position: 61, qualifier: 'DSC' },
        { position: 61, qualifier: 'DSA' }]
      @EndUserText.label: 'Good Qty'
      InspLotQtyToFree,

      @UI.identification: [{ position: 62 }]
      @UI.lineItem: [{ position: 62 },
        { position: 62, qualifier: 'SCC' }, { position: 62, qualifier: 'SCA' }, { position: 62, qualifier: 'RWC' },
        { position: 62, qualifier: 'RWA' }, { position: 62, qualifier: 'HLC' }, { position: 62, qualifier: 'HLA' },
        { position: 62, qualifier: 'LRC' }, { position: 62, qualifier: 'LRA' }, { position: 62, qualifier: 'DSC' },
        { position: 62, qualifier: 'DSA' }]
      @EndUserText.label: 'Blocked Qty'
      InspLotQtyToBlocked,

      @UI.identification: [{ position: 63 }]
      @UI.lineItem: [{ position: 63 },
        { position: 63, qualifier: 'SCC' }, { position: 63, qualifier: 'SCA' }, { position: 63, qualifier: 'RWC' },
        { position: 63, qualifier: 'RWA' }, { position: 63, qualifier: 'HLC' }, { position: 63, qualifier: 'HLA' },
        { position: 63, qualifier: 'LRC' }, { position: 63, qualifier: 'LRA' }, { position: 63, qualifier: 'DSC' },
        { position: 63, qualifier: 'DSA' }]
      @EndUserText.label: 'Scrap Qty'
      InspLotQtyToScrap,

      @UI.identification: [{ position: 64 }]
      @UI.lineItem: [{ position: 64 },
        { position: 64, qualifier: 'SCC' }, { position: 64, qualifier: 'SCA' }, { position: 64, qualifier: 'RWC' },
        { position: 64, qualifier: 'RWA' }, { position: 64, qualifier: 'HLC' }, { position: 64, qualifier: 'HLA' },
        { position: 64, qualifier: 'LRC' }, { position: 64, qualifier: 'LRA' }, { position: 64, qualifier: 'DSC' },
        { position: 64, qualifier: 'DSA' }]
      @EndUserText.label: 'Pending Qty'
      InspLotQtyToBePosted,
      
            @UI.selectionField: [{ position: 70 }]
      @EndUserText.label: 'Product Group'
      ProductGroup,

      @UI.hidden: true
      InspectionLotQuantityUnit,

      @UI.selectionField: [{ position: 60 }]
      @UI.identification: [{ position: 70 }]
      @UI.lineItem: [{ position: 70 },
        { position: 70, qualifier: 'SCC' }, { position: 70, qualifier: 'SCA' }, { position: 70, qualifier: 'RWC' },
        { position: 70, qualifier: 'RWA' }, { position: 70, qualifier: 'HLC' }, { position: 70, qualifier: 'HLA' },
        { position: 70, qualifier: 'LRC' }, { position: 70, qualifier: 'LRA' }, { position: 70, qualifier: 'DSC' },
        { position: 70, qualifier: 'DSA' }]
      @Consumption.filter: { selectionType: #INTERVAL, multipleSelections: false }
      @EndUserText.label: 'Created On'
      InspectionLotCreatedOn,

      @UI.identification: [{ position: 80 }]
      @EndUserText.label: 'Start Date'
      InspectionLotStartDate,

      @UI.hidden: true
      Category,

      @UI.selectionField: [{ position: 65 }]
      @UI.identification: [{ position: 65 }]
      @UI.lineItem: [{ position: 65 },
        { position: 65, qualifier: 'SCC' }, { position: 65, qualifier: 'SCA' }, { position: 65, qualifier: 'RWC' },
        { position: 65, qualifier: 'RWA' }, { position: 65, qualifier: 'HLC' }, { position: 65, qualifier: 'HLA' },
        { position: 65, qualifier: 'LRC' }, { position: 65, qualifier: 'LRA' }, { position: 65, qualifier: 'DSC' },
        { position: 65, qualifier: 'DSA' }]
      @EndUserText.label: 'Unit'
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZVH_FG_INSP', element: 'StorageLocationVersion' } }]
      StorLocVersion,

      @UI.lineItem: [{ position: 100, qualifier: 'SCC' }, { position: 100, qualifier: 'RWC' },
                     { position: 100, qualifier: 'LRC' }]
      UtQty,
      @UI.lineItem: [{ position: 110, qualifier: 'SCC' }, { position: 110, qualifier: 'RWC' }]
      TtQty,
      @UI.lineItem: [{ position: 120, qualifier: 'RWA' }]
      MtQty,
      @UI.lineItem: [{ position: 125, qualifier: 'LRA' }]
      TensQty,
      @UI.lineItem: [{ position: 130, qualifier: 'HLA' }]
      IptQty,
      @UI.lineItem: [{ position: 140, qualifier: 'HLA' }]
      BmtQty,
      @UI.lineItem: [{ position: 150, qualifier: 'SCA' }, { position: 150, qualifier: 'HLA' }]
      BntQty,
      @UI.lineItem: [{ position: 160, qualifier: 'HLA' }]
      EleUsQty,
      @UI.lineItem: [{ position: 170, qualifier: 'DSC' }]
      HfQty,
      @UI.lineItem: [{ position: 180, qualifier: 'DSA' }]
      MechDiscQty,
      @UI.lineItem: [{ position: 190, qualifier: 'DSA' }]
      ElecDiscQty,
      @UI.lineItem: [{ position: 200, qualifier: 'SCA' }, { position: 200, qualifier: 'RWA' },
                     { position: 200, qualifier: 'HLC' }, { position: 200, qualifier: 'HLA' },
                     { position: 200, qualifier: 'LRA' }, { position: 200, qualifier: 'DSA' }]
      DimVisQty,
      @UI.lineItem: [{ position: 210, qualifier: 'HLA' }]
      DptQty,

      @UI.selectionField: [{ position: 15, element: '_SerialNumbers.SerialNumber' }]
      _SerialNumbers : redirected to composition child ZC_INSPLOT_SRNO_ITEM
}
