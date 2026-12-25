@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Insp Qty per Lot Characteristic'
define view entity ZI_INSPLOT_CHAR_QTY
  as select from    I_InspectionCharacteristic as chr
    inner join      I_InspectionResult         as res  on  res.InspectionLot               = chr.InspectionLot
                                                       and res.InspPlanOperationInternalID = chr.InspPlanOperationInternalID
                                                       and res.InspectionCharacteristic    = chr.InspectionCharacteristic
    inner join      I_InspectionLot            as lot  on  lot.InspectionLot = chr.InspectionLot
    inner join      I_Product                  as prod on  prod.Product      = lot.Material
    // partial samples of the operation (200 / 150 / 100 pcs ...)
    left outer join I_InspectionSubset         as sub  on  sub.InspectionLot               = chr.InspectionLot
                                                       and sub.InspPlanOperationInternalID = chr.InspPlanOperationInternalID
{
  key chr.InspectionLot,
  key chr.InspPlanOperationInternalID,
  key chr.InspectionCharacteristic,
      upper( chr.InspectionCharacteristicText )                              as ParamText,
      prod.ProductGroup,
      // number of valid result values (used for Solid Core / Hollow)
      max( cast( res.InspResultValidValuesNumber as abap.dec(15,0) ) )      as ValidQty,
      // sum of the partial inspected qty (used for Railway / Disc / Long Rod)
      sum( cast( sub.InspSubsetShortNumericKey as abap.dec(15,0) ) )        as SubsetQty
}
group by chr.InspectionLot,
         chr.InspPlanOperationInternalID,
         chr.InspectionCharacteristic,
         chr.InspectionCharacteristicText,
         prod.ProductGroup
