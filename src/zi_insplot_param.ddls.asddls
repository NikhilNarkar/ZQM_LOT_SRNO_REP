@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Testing Parameter per Material'
define view entity ZI_INSPLOT_PARAM
  as select from I_InspPlnMatlAssgmtVersion_2 as ver
    inner join   I_InspPlanOpCharcVersion_2   as chr
      on ver.InspectionPlanGroup = chr.InspectionPlanGroup
{
  key ver.Material,
      min( chr.InspectionSpecificationText )            as FirstParameter,
      max( chr.InspectionSpecificationText )            as LastParameter,
      count( distinct chr.InspectionSpecificationText ) as ParameterCount
}
group by ver.Material
