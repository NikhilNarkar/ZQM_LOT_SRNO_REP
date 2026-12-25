@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Insp Qty per Lot, Parameter wise'
// Railway / Disc / Long Rod : Insp Qty = sum of the partial samples (I_InspectionSubset short numeric key)
// Solid Core / Hollow       : Insp Qty = number of valid result values (as before)
define view entity ZI_INSPLOT_LOT_QTY
  as select from ZI_INSPLOT_CHAR_QTY
{
  key InspectionLot,

      sum( case when ParamText like 'ULTRASONIC TEST%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as UtQty,

      sum( case when ParamText like 'TEMPERATURE CYCLE%' or ParamText like 'TEMEPERATURE CYCLE%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as TtQty,

      sum( case when ParamText like 'MECHANICAL TEST%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as MtQty,

      sum( case when ParamText like 'INTERNAL PRESSURE%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as IptQty,

      sum( case when ParamText like 'BENDING TEST%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as BntQty,

      sum( case when ParamText like 'BEAM TEST%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as BmtQty,

      sum( case when ParamText like 'ELECTRICAL & ULTRASONIC%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as EleUsQty,

      sum( case when ParamText like 'HIGH FREQUENCY%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as HfQty,

      sum( case when ParamText like 'MECHANICAL DISC%' or ParamText like 'MECHANICALDISC%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as MechDiscQty,

      sum( case when ParamText like 'ELECTRICAL DISC%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as ElecDiscQty,

      sum( case when ParamText like 'DYE PENETRANT%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as DptQty,

      sum( case when ParamText like 'TENSILE%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as TensQty,

      sum( case when ParamText like 'DIMENSIONAL%'
                then case when ProductGroup = 'H140' or ProductGroup = 'H151'      // Railway  (Assembly / Cutshell)
                      or ProductGroup = 'H138' or ProductGroup = 'H149'      // Disc     (Assembly / Kiln Shell)
                      or ProductGroup = 'H137' or ProductGroup = 'H148'      // Long Rod (Assembly / Cutshell)
                    then coalesce( SubsetQty, ValidQty )
                    else ValidQty end end )        as DimVisQty
}
group by InspectionLot
