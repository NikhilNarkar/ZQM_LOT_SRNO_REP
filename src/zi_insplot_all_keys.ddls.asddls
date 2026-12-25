@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inspection Lots - SRNO and DRI'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_INSPLOT_ALL_KEYS
  as select from ZI_INSPLOT_SRNO_KEYS
{
  key InspectionLot
}
union
select from ZI_DRI_INSP_RAW
{
  key InspectionLot
}
