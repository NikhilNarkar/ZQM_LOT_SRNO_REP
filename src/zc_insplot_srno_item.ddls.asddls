@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inspection Lot Serial Numbers'
@UI.headerInfo: {
  typeName: 'Serial Number',
  typeNamePlural: 'Serial Numbers',
  title: { type: #STANDARD, value: 'SerialNumber' }
}
define view entity ZC_INSPLOT_SRNO_ITEM
  as projection on ZI_INSPLOT_SRNO_ITEM
{
      @UI.lineItem: [{ position: 10, label: 'Inspection Lot' }]
      @EndUserText.label: 'Inspection Lot'
  key InspectionLot,

@UI.lineItem: [{ position: 20, label: 'Serial Number' }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'zi_srno_lot_vh', element: 'SerialNumber' }
      }]
      @EndUserText.label: 'Serial Number'
  key SerialNumber,

      @UI.lineItem: [{ position: 30, label: 'Inspection Type' }]
      @EndUserText.label: 'Inspection Type'
      InspectionLotType,

      @UI.lineItem: [{ position: 40, label: 'Plant' }]
      @EndUserText.label: 'Plant'
      Plant,

      _Header : redirected to parent ZC_INSPLOT_SRNO_HDR
}
