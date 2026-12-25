@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Insp Lot Serial Number'
@ObjectModel.dataCategory: #VALUE_HELP
@ObjectModel.representativeKey: 'SerialNumber'
@Search.searchable: true
define view entity zi_srno_lot_vh
  as select distinct from I_InspLotSerialNumber
{
      @Search.defaultSearchElement: true
      @EndUserText.label: 'Serial Number'
  key SerialNumber

}
