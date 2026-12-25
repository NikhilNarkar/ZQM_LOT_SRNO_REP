@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Distinct Serialized Inspection Lots'
define view entity ZI_INSPLOT_SRNO_KEYS
  as select distinct from I_InspLotSerialNumber
{
  key InspectionLot
}
