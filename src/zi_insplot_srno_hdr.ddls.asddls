@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inspection Lot Srno Report Hdr Interface'
define root view entity ZI_INSPLOT_SRNO_HDR
  as select from    I_InspectionLot      as Lot
      inner join      ZI_INSPLOT_ALL_KEYS  as SrnoLots
      on Lot.InspectionLot = SrnoLots.InspectionLot
    left outer join ZI_INSPLOT_PARAM     as Param
      on Lot.Material = Param.Material
      
          left outer join ZI_INSPLOT_LOT_QTY as Qty
      on Lot.InspectionLot = Qty.InspectionLot  
      
          left outer join I_Product as Prod
      on Lot.Material = Prod.Product
      
    left outer join I_ProductPlantBasic  as ppb
      on  ppb.Product = Lot.Material
      and ppb.Plant   = Lot.Plant

    // cancelled lots (object status I0224) -> excluded, see WHERE below
    left outer join I_InspectionLotStatus1 as Canc
      on  Canc.InspectionLot = Lot.InspectionLot
      and Canc.StatusCode    = 'I0224'

  composition [0..*] of ZI_INSPLOT_SRNO_ITEM as _SerialNumbers
{
  key Lot.InspectionLot,
      Lot.Plant,
      Lot.InspectionLotType,
      Lot.Material,
      Prod.Product,
      Lot.Batch,
      Lot.InspectionLotCreatedOn,
      Lot.InspectionLotStartDate,
      Lot.InspectionLotQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      Lot.InspectionLotQuantity,

      // ---- usage decision quantities (I_InspectionLot)
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      Lot.InspLotQtyToFree,                 // Good Qty
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      Lot.InspLotQtyToBlocked,              // Blocked Qty
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      Lot.InspLotQtyToScrap,                // Scrap Qty
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      Lot.InspLotQtyToBePosted,             // Pending Qty
      @EndUserText.label: 'Testing Parameters'
      case
        when Param.FirstParameter = Param.LastParameter
          then cast( Param.FirstParameter as abap.char(90) )
        else cast( concat_with_space( concat( Param.FirstParameter, ',' ),
                                      Param.LastParameter, 1 ) as abap.char(90) )
      end as InspectionSpecificationText,
      
            @UI.lineItem: [{ position: 110 }]  @EndUserText.label: 'Ultrasonic Test'
      Qty.UtQty,
      @UI.lineItem: [{ position: 120 }]  @EndUserText.label: 'Temperature Cycle Test'
      Qty.TtQty,
      @UI.lineItem: [{ position: 130 }]  @EndUserText.label: 'Mechanical Test'
      Qty.MtQty,
            @EndUserText.label: 'Tensile Test'
      Qty.TensQty,
      @UI.lineItem: [{ position: 140 }]  @EndUserText.label: 'Internal Pressure Test'
      Qty.IptQty,
      @UI.lineItem: [{ position: 150 }]  @EndUserText.label: 'Bending Test'
      Qty.BntQty,
      @UI.lineItem: [{ position: 160 }]  @EndUserText.label: 'Beam Test'
      Qty.BmtQty,
      @UI.lineItem: [{ position: 170 }]  @EndUserText.label: 'Electrical & Ultrasonic Test'
      Qty.EleUsQty,
      @UI.lineItem: [{ position: 180 }]  @EndUserText.label: 'High Frequency Test'
      Qty.HfQty,
      @UI.lineItem: [{ position: 190 }]  @EndUserText.label: 'Mechanical Disc'
      Qty.MechDiscQty,
      @UI.lineItem: [{ position: 200 }]  @EndUserText.label: 'Electrical Disc'
      Qty.ElecDiscQty,
      @UI.lineItem: [{ position: 210 }]  @EndUserText.label: 'Dye Penetrant Test'
      Qty.DptQty,
      @UI.lineItem: [{ position: 220 }]  @EndUserText.label: 'Dimensional & Visual Inspection'
      Qty.DimVisQty,
      
                  cast( case Prod.ProductGroup
              when 'H150' then 'Solid Core (Cutshell)'
              when 'H139' then 'Solid Core (Assembly)'
              when 'H151' then 'Railway (Cutshell)'
              when 'H140' then 'Railway (Assembly)'
              when 'H152' then 'Hollow (Cutshell)'
              when 'H141' then 'Hollow (Assembly)'
              when 'H148' then 'Long Rod (Cutshell)'
              when 'H137' then 'Long Rod (Assembly)'
              when 'H149' then 'Disc (Kiln Shell)'
              when 'H138' then 'Disc (Assembly)'
              else 'Others'
            end as abap.char(25) ) as Category,
                       cast( case
              when Prod.ProductGroup = 'H150'
               and ( ppb.ProductionSupervisor = 'ZP8' or ppb.ProductionSupervisor = 'YP8' ) then 'H150'
              when Prod.ProductGroup = 'H151'
               and ( ppb.ProductionSupervisor = 'ZP8' or ppb.ProductionSupervisor = 'YP8' ) then 'H151'
              when Prod.ProductGroup = 'H152'
               and ( ppb.ProductionSupervisor = 'ZP8' or ppb.ProductionSupervisor = 'YP8' ) then 'H152'
              when Prod.ProductGroup = 'H150'
                or Prod.ProductGroup = 'H151'
                or Prod.ProductGroup = 'H152' then 'OTHER'
              else Prod.ProductGroup
            end as abap.char(9) ) as ProductGroup,

      // ---- Unit (same as the Serial No. Inspection Report): storage location -> OLD / NEW
      case
        when Lot.InspectionLotStorageLocation = 'CSO1' or Lot.InspectionLotStorageLocation = 'DRO1'
          or Lot.InspectionLotStorageLocation = 'FGO1' or Lot.InspectionLotStorageLocation = 'KLO1'
          or Lot.InspectionLotStorageLocation = 'PMO1' or Lot.InspectionLotStorageLocation = 'RJO1'
          or Lot.InspectionLotStorageLocation = 'RWO1' or Lot.InspectionLotStorageLocation = 'SFO1'
          or Lot.InspectionLotStorageLocation = 'SPO1' or Lot.InspectionLotStorageLocation = 'SRO1'
        then cast( 'OLD' as abap.char(9) )
        when Lot.InspectionLotStorageLocation = 'CSN1' or Lot.InspectionLotStorageLocation = 'DRN1'
          or Lot.InspectionLotStorageLocation = 'FGN1' or Lot.InspectionLotStorageLocation = 'KLN1'
          or Lot.InspectionLotStorageLocation = 'PMN1' or Lot.InspectionLotStorageLocation = 'RJN1'
          or Lot.InspectionLotStorageLocation = 'RWN1' or Lot.InspectionLotStorageLocation = 'SFN1'
          or Lot.InspectionLotStorageLocation = 'SPN1' or Lot.InspectionLotStorageLocation = 'SRN1'
        then cast( 'NEW' as abap.char(9) )
        else cast( 'OTHER' as abap.char(9) )
      end                                                       as StorLocVersion,

      _SerialNumbers
}
where Canc.InspectionLot is null          // cancelled lots (status I0224) are not shown
