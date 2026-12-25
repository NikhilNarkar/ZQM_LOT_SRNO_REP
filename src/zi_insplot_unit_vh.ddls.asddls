@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Unit value help (NEW / OLD)'
@ObjectModel.resultSet.sizeCategory: #XS          // shown as a dropdown
define view entity ZI_INSPLOT_UNIT_VH
  as select distinct from ZI_INSPLOT_SRNO_HDR
{
      @EndUserText.label: 'Unit'
  key StorLocVersion
}
where StorLocVersion = 'NEW' or StorLocVersion = 'OLD'
