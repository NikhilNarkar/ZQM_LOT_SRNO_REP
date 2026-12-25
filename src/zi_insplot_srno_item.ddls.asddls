@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inspection Lot Srno Report Itm Interface'
define view entity ZI_INSPLOT_SRNO_ITEM
  as select from I_InspLotSerialNumber as Srno

  association to parent ZI_INSPLOT_SRNO_HDR as _Header
    on $projection.InspectionLot = _Header.InspectionLot
{
  key Srno.InspectionLot,
  key Srno.SerialNumber,
      Srno.Plant,
      Srno.InspectionLotType,

      _Header
}
