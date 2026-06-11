*class YEWM_HELPER definition
*  public
*  final
*  create public .
*
*public section.
*protected section.
*private section.
*ENDCLASS.
*
*
*
*CLASS YEWM_HELPER IMPLEMENTATION.
*ENDCLASS.
class ZEWM_HELPER definition
  public
  final
  create public .

  """D_MGENCMAH 28.08.2025 Mert Gençmahandalı Solvia"""
public section.

  types:
    BEGIN OF ty_shrink_consumption,
        aufnr        TYPE aufnr,
        idnrk        TYPE matnr,
        charg        TYPE /scwm/de_charg,
        unit         TYPE /scwm/de_unit,
        quan         TYPE /scwm/de_quantity,
        lgpla        TYPE /scwm/lgpla,
        huident      TYPE /scwm/huident,
        werks        TYPE werks_d,
        lgort        TYPE lgort_d,
        c_type       TYPE char1,
        grund        TYPE mb_grbew,
        posting_date TYPE budat,
        header_txt   TYPE bktxt,
        kostl        TYPE kostl,
        bwart        TYPE bwart,
      END OF ty_shrink_consumption .
  types:
    BEGIN OF ty_ltap_check,
        charge_check TYPE abap_bool.
        INCLUDE TYPE /scwm/ltap.
    TYPES:  END OF ty_ltap_check .
  types:
    ty_t_ltap_check TYPE TABLE OF ty_ltap_check WITH EMPTY KEY .
*  types:
*    ty_t_stage_to_create TYPE TABLE OF  zewm_st0030 WITH EMPTY KEY .
  types:
    BEGIN OF ty_z62_consumption,
        lgnum        TYPE /scwm/lgnum,
        aufnr        TYPE aufnr,
        idnrk        TYPE matnr,
        charg        TYPE /scwm/de_charg,
        unit         TYPE /scwm/de_unit,
        quan         TYPE /scwm/de_quantity,
        lgpla        TYPE /scwm/lgpla,
        move_type    TYPE bwart,
        grund        TYPE mb_grbew,
        posting_date TYPE budat,
        header_txt   TYPE bktxt,
        huident      TYPE /scwm/huident,
*        cat          TYPE /scwm/de_cat,
      END OF ty_z62_consumption .
  types:
    ty_t_z62_consumption TYPE TABLE OF ty_z62_consumption WITH EMPTY KEY .
  types:
    BEGIN OF ty_fg_gr_rvs,
        mblnr TYPE mblnr,
        mjahr TYPE mjahr,
        budat TYPE budat,
      END OF ty_fg_gr_rvs .
  types:
    BEGIN OF ty_fg_gı_rvs,
        mblnr TYPE mblnr,
        mjahr TYPE mjahr,
        budat TYPE budat,
      END OF ty_fg_gı_rvs .
  types:
    BEGIN OF ty_scwm_plant,
        plant      TYPE werks_d,
        plant_text TYPE /scwm/de_rf_text,
      END OF ty_scwm_plant .
  types:
    ty_t_scwm_plant TYPE TABLE OF ty_scwm_plant WITH EMPTY KEY .
  types:
    BEGIN OF ty_mm_wh,
        mm_wh      TYPE lgort_d,
        mm_wh_text TYPE /scwm/de_rf_text,
        werks      TYPE werks_d,
      END OF ty_mm_wh .
  types:
    ty_t_mm_wh TYPE TABLE OF ty_mm_wh WITH EMPTY KEY .
  types:
    BEGIN OF ty_ewm_wh,
        ewm_wh      TYPE lgort_d,
        ewm_wh_text TYPE /scwm/de_rf_text,
        werks       TYPE werks_d,
      END OF ty_ewm_wh .
  types:
    ty_t_ewm_wh TYPE TABLE OF ty_ewm_wh WITH EMPTY KEY .
  types:
    BEGIN OF ty_scwm_warehouse_list,
        mm_wh_list  TYPE ty_t_mm_wh,
        ewm_wh_list TYPE ty_t_ewm_wh,
      END OF ty_scwm_warehouse_list .
  types:
    BEGIN OF ty_key,
        order_number TYPE bapi_order_key-order_number,
        quan         TYPE /scwm/de_ui_quan,
        charg        TYPE /scwm/de_charg,
        huident      TYPE /scwm/de_huident,
        lgnum        TYPE /scwm/lgnum,
      END OF ty_key .
  types:
    ty_t_key TYPE TABLE OF ty_key WITH EMPTY KEY .
  types:
    BEGIN OF ty_prod_consumption,
        lgnum        TYPE  /scwm/lgnum,
        aufnr        TYPE aufnr,
        idnrk        TYPE matnr,
        charg        TYPE /scwm/de_charg,
        unit         TYPE /scwm/de_unit,
        quan         TYPE /scwm/de_quantity,
        lgpla        TYPE /scwm/lgpla,
        c_type       TYPE char1,
        grund        TYPE mb_grbew,
        posting_date TYPE budat,
        header_txt   TYPE bktxt,
        huident      TYPE /scwm/huident,
      END OF ty_prod_consumption .
  types:
    ty_t_prod_consumption TYPE TABLE OF ty_prod_consumption WITH EMPTY KEY .
  types:
    BEGIN OF ty_prod_consumption_index,
        index        TYPE int4,
        lgnum        TYPE  /scwm/lgnum,
        aufnr        TYPE aufnr,
        idnrk        TYPE matnr,
        charg        TYPE /scwm/de_charg,
        unit         TYPE /scwm/de_unit,
        quan         TYPE /scwm/de_quantity,
        lgpla        TYPE /scwm/lgpla,
        c_type       TYPE char1,
        grund        TYPE mb_grbew,
        posting_date TYPE budat,
        header_txt   TYPE bktxt,
        huident      TYPE /scwm/huident,
      END OF ty_prod_consumption_index .
  types:
    ty_t_prod_consumption_ind TYPE TABLE OF ty_prod_consumption_index WITH EMPTY KEY .
  types:
    BEGIN OF ty_prod_consumption_return,
        index        TYPE int4,
        tanum        TYPE /scwm/tanum,
        lgnum        TYPE /scwm/lgnum,
        aufnr        TYPE aufnr,
        idnrk        TYPE matnr,
        charg        TYPE /scwm/de_charg,
        unit         TYPE /scwm/de_unit,
        quan         TYPE /scwm/de_quantity,
        lgpla        TYPE /scwm/lgpla,
        c_type       TYPE char1,
        grund        TYPE mb_grbew,
        posting_date TYPE budat,
        header_txt   TYPE bktxt,
        huident      TYPE /scwm/huident,
        gm_head_ret  TYPE bapi2017_gm_head_ret,
        bapirettab   TYPE bapiret2_tab,
      END OF ty_prod_consumption_return .
  types:
    ty_t_prod_consumption_return TYPE TABLE OF ty_prod_consumption_return WITH EMPTY KEY .
  types:
    BEGIN OF ty_repack_stock,
        aufnr        TYPE  aufnr,
        pmat         TYPE  /scwm/de_pmat,
        lgnum        TYPE  /scwm/lgnum,
        procty       TYPE  /scwm/de_procty,
        huident      TYPE  /scwm/huident,
        dest_lgpla   TYPE  /scwm/lgpla,
        src_lgpla    TYPE  /scwm/lgpla,
        charg        TYPE  /scwm/de_charg,
        matnr        TYPE  matnr,
        quan         TYPE  /scwm/s_quan,
        stock_docno  TYPE bapi_order_header1-sales_order,
        stock_itmno  TYPE bapi_order_header1-sales_order_item,
        stock_doccat TYPE /scwm/de_stock_doccat,
        owner        TYPE /scwm/de_owner,
        guid_hu      TYPE /scwm/hu_ident-guid_hu,
        drum         TYPE abap_bool,
        print        TYPE abap_bool,
      END OF ty_repack_stock .
  types:
    BEGIN OF ty_data,
        matid TYPE /scwm/de_matid,
        lgpla TYPE /scwm/lgpla,
        quan  TYPE /scwm/de_ui_quan,
        charg TYPE charg_d,
        maktx TYPE /scwm/de_ui_maktx,
      END OF ty_data .
  types:
    BEGIN OF ty_packaging_material_data,
        matnr TYPE matnr,
        hutyp TYPE cifhutyp,
        vhart TYPE vhiart,
      END OF ty_packaging_material_data .
  types:
    ty_t_data TYPE TABLE OF ty_data WITH EMPTY KEY .
  types:
    BEGIN OF ty_pallet_tank_data,
        idnrk      TYPE /scwm/de_matid,
        maktx      TYPE maktx,
        werks      TYPE werks_d,
        lgort      TYPE lgort_d,
        lgpla      TYPE /scwm/lgpla,
        meins      TYPE /scwm/de_base_uom,
        charg      TYPE /scwm/de_charg,
        total_quan TYPE /scwm/de_avlquan,
      END OF ty_pallet_tank_data .
  types:
    ty_t_pallet_tank_data TYPE TABLE OF ty_pallet_tank_data WITH EMPTY KEY .
  types:
    BEGIN OF ty_batch_data,
        matnr TYPE matnr,
        maktx TYPE maktx,
        quan  TYPE /scwm/de_avlquan,
        charg TYPE /scwm/de_charg,
      END OF ty_batch_data .
  types:
    ty_t_batch_data TYPE TABLE OF ty_batch_data WITH EMPTY KEY .
  types:
    BEGIN OF ty_gm_create ,
        rdoccat    TYPE  /scwm/de_doccat,
        rdocid     TYPE  /scwm/de_docid,
        ritmid     TYPE  /scwm/de_itmid,
        procty     TYPE   /scwm/de_procty,
        BEGIN OF loc,
          lgtyp TYPE  /scwm/lgtyp,
          lgpla TYPE  /scwm/lgpla,
        END OF loc,
        guid_hu    TYPE   /scwm/guid_hu,
        huident    TYPE   /scwm/de_huident,
        BEGIN OF source_s,
          matid    TYPE /scwm/de_matid,
          batchid  TYPE  /scwm/de_batchid,
          cat      TYPE  /lime/stock_category,
          owner    TYPE  /scwm/de_owner,
          entitled TYPE  /scwm/de_entitled,
        END OF source_s,
        t_quan     TYPE   /scwm/tt_quan,
        t_param    TYPE   /lime/t_param,
        prod_order TYPE   /scwm/de_prod_order,
        matnr      TYPE   matnr,
      END OF ty_gm_create .
  types:
    ty_t_gm_item TYPE TABLE OF ty_gm_create WITH EMPTY KEY .
  types:
    BEGIN OF ty_gm_create_rvs ,
        rdoccat    TYPE  /scwm/de_doccat,
        rdocid     TYPE  /scwm/de_docid,
        ritmid     TYPE  /scwm/de_itmid,
        procty     TYPE   /scwm/de_procty,
        BEGIN OF loc,
          lgtyp TYPE  /scwm/lgtyp,
          lgpla TYPE  /scwm/lgpla,
        END OF loc,
        guid_hu    TYPE   /scwm/guid_hu,
        huident    TYPE   /scwm/de_huident,
        BEGIN OF dest_s,
          matid    TYPE /scwm/de_matid,
          batchid  TYPE  /scwm/de_batchid,
          cat      TYPE  /lime/stock_category,
          owner    TYPE  /scwm/de_owner,
          entitled TYPE  /scwm/de_entitled,
        END OF dest_s,
        t_quan     TYPE   /scwm/tt_quan,
        t_param    TYPE   /lime/t_param,
        prod_order TYPE   /scwm/de_prod_order,
        matnr      TYPE   matnr,
      END OF ty_gm_create_rvs .
  types:
    ty_t_gm_item_rvs TYPE TABLE OF ty_gm_create_rvs WITH EMPTY KEY .
  types:
    BEGIN OF ty_huident_data,
        handling_unit TYPE /scwm/de_huident,
        return        TYPE bapiret2,
      END OF ty_huident_data .
  types:
    BEGIN OF ty_stock_change,
        lgpla      TYPE /scwm/lgpla,
        src_charg  TYPE /scwm/de_charg,
        dest_charg TYPE /scwm/de_charg,
        matnr      TYPE matnr,
      END OF ty_stock_change .
  types:
    ty_t_stock_change TYPE TABLE OF ty_stock_change WITH EMPTY KEY .
  types:
    BEGIN OF ty_bapi_gm_item_create,
        reserv_no  TYPE  rsnum,
        res_item   TYPE  rspos,
        res_type   TYPE  rsart,
        material   TYPE  matnr18,
        batch      TYPE  charg_d,
        plant      TYPE  werks_d,
        stge_loc   TYPE  lgort_d,
        stck_type  TYPE  mb_insmk,
        entry_qnt  TYPE  erfmg,
        entry_uom  TYPE  erfme,
        orderid    TYPE  aufnr,
        move_type  TYPE  bwart,
        move_plant TYPE  umwrk,
        move_stloc TYPE  umlgo,
        move_batch TYPE  umcha,
        move_reas  TYPE  mb_grbew,
        costcenter TYPE kostl,
      END OF ty_bapi_gm_item_create .
  types:
    ty_t_bapi_gm_item_create TYPE TABLE OF ty_bapi_gm_item_create WITH EMPTY KEY .
  types:
    BEGIN OF ty_bapi_gm_item_create_rvs,
        reserv_no  TYPE  rsnum,
        res_item   TYPE  rspos,
        res_type   TYPE  rsart,
        material   TYPE  matnr18,
        batch      TYPE  charg_d,
        plant      TYPE  werks_d,
        stge_loc   TYPE  lgort_d,
        stck_type  TYPE  mb_insmk,
        entry_qnt  TYPE  erfmg,
        entry_uom  TYPE  erfme,
        orderid    TYPE  aufnr,
        move_type  TYPE  bwart,
        move_plant TYPE  umwrk,
        move_stloc TYPE  umlgo,
        move_batch TYPE  umcha,
        move_reas  TYPE  mb_grbew,
        xstob      TYPE xstob,
      END OF ty_bapi_gm_item_create_rvs .
  types:
    ty_t_bapi_gm_item_create_rvs TYPE TABLE OF ty_bapi_gm_item_create_rvs WITH EMPTY KEY .
  types:
    ty_t_bapi_order_component TYPE TABLE OF bapi_order_component WITH EMPTY KEY .
  types:
    BEGIN OF ty_hu_exid,
        hu_exid TYPE /scwm/s_mfg_rcv_hu_exp-hu_exid,
      END OF ty_hu_exid .
  types:
    tt_hu_exit TYPE TABLE OF /scwm/s_mfg_rcv_hu_exp WITH EMPTY KEY .
  types:
    BEGIN OF ty_get_lgpla,
        werks TYPE werks_d,
        prvbe TYPE /scwm/de_prvbe,
      END OF ty_get_lgpla .
  types:
    tt_get_lgpla TYPE TABLE OF ty_get_lgpla WITH EMPTY KEY .
  types:
    BEGIN OF ty_lgpla,
        werks TYPE werks_d,
        prvbe TYPE /scwm/de_prvbe,
        lgpla TYPE /scwm/t333_nlpla,
      END OF ty_lgpla .
  types:
    tt_lgpla TYPE TABLE OF ty_lgpla WITH EMPTY KEY .
  types:
    BEGIN OF ty_get_warehouse_task_import,
        matnr TYPE matnr,
        lgpla TYPE /scwm/lgpla,
      END OF ty_get_warehouse_task_import .
  types:
    tt_get_warehouse_task_import TYPE TABLE OF ty_get_warehouse_task_import WITH EMPTY KEY .
  types:
    BEGIN OF ty_get_warehouse_task_export,
        matnr            TYPE matnr,
        lgpla            TYPE /scwm/lgpla,
        open_qty_crnt    TYPE /scwm/ltap_vsolm,
        open_qty_past    TYPE /scwm/ltap_vsolm,
        ex_open_qty_crnt TYPE /scwm/ltap_vsolm,
        ex_open_qty_past TYPE /scwm/ltap_vsolm,
      END OF ty_get_warehouse_task_export .
  types:
    tt_get_warehouse_task_export TYPE TABLE OF ty_get_warehouse_task_export WITH EMPTY KEY .
  types:
    BEGIN OF ty_ordim_o_cond,
        matnr      TYPE matnr,
        matid      TYPE /scwm/de_matid,
        lgnum      TYPE /scwm/t333-lgnum,
        nlpla      TYPE /scwm/t333-nlpla,
        procty     TYPE /scwm/t333-procty,
        start_date TYPE datum,
        end_date   TYPE datum,
      END OF ty_ordim_o_cond .
  types:
    tt_ordim_o_cond TYPE TABLE OF ty_ordim_o_cond WITH EMPTY KEY .
  types:
    BEGIN OF ty_avaiable_stock,
        werks TYPE werks_d,
        lgort TYPE lgort_d,
        matnr TYPE /scmb/mdl_product_no,
        charg TYPE /scwm/de_charg,
        quan  TYPE /scwm/de_ui_quan,
        meins TYPE /scwm/de_base_uom,
      END OF ty_avaiable_stock .
  types:
    tt_avaiable_stock TYPE TABLE OF ty_avaiable_stock WITH EMPTY KEY .
  types:
    BEGIN OF ty_stage_to_create,
        werks TYPE werks_d,
        matnr TYPE matnr,
        charg TYPE charg_d,
        lgpla TYPE /scwm/lgpla,
        menge TYPE menge_d,
        meins TYPE meins,
        who   TYPE /scwm/de_who,
        tanum TYPE /scwm/tanum,
        tapos TYPE /scwm/tapos,
*        text  TYPE zewm_st0030-text,
      END OF ty_stage_to_create .
  types:
    tt_stage_to_create TYPE TABLE OF ty_stage_to_create WITH EMPTY KEY .
  types:
    BEGIN OF ty_gr_prod_wo_hu_rvs,
        plant              TYPE werks_d,
        manufacturingorder TYPE aufnr,
        lgpla              TYPE /scwm/lgpla,
        material           TYPE matnr,
        batch              TYPE charg_d,
        cat                TYPE /lime/stock_category,
        quantity           TYPE lmnga,
        meins              TYPE lagme,
        storagelocation    TYPE lgort_d,
        manufacturedate    TYPE hsdat,
        reference          TYPE xblnr,
        bwart              TYPE bwart,
        reservation_number TYPE rsnum,
        reservation_item   TYPE rspos,
        mvt_ind            TYPE kzbew,
        materialdocument   TYPE mblnr,
      END OF ty_gr_prod_wo_hu_rvs .
  types:
    ty_t_gr_prod_wo_hu_rv TYPE TABLE OF ty_gr_prod_wo_hu_rvs WITH EMPTY KEY .
  types:
    BEGIN OF ty_gr_prod_wo_hu_rvs_4_pp,
        materialdocument    TYPE mblnr,
        matdocumentyear     TYPE mjahr,
        goodsmvt_pstng_date TYPE budat,
      END OF ty_gr_prod_wo_hu_rvs_4_pp .

  constants SC_STAGE_LOC_D005 type /SCWM/TMAPSTLOC-STGE_LOC value 'D005' ##NO_TEXT.
  class-data SV_LGNUM type /SCWM/LGNUM .
  class-data MS_REPACK_STOCK type TY_REPACK_STOCK .
  data MO_LOG type ref to IF_RECA_MESSAGE_LIST .

  methods CONSTRUCTOR .
  methods GET_OWN_LOGICAL_SYSTEM
    returning
      value(RV_OWN_LOGICAL_SYSTEM) type TBDLS-LOGSYS .
  methods SCWM_WAVE_SAVE
    returning
      value(RT_WAVE_SAVE_BAPIRET) type BAPIRET2_T .
  methods SCWM_RESOURCE_MEMORY
    importing
      !IV_UNAME type SY-UNAME
    returning
      value(RS_RSRC) type /SCWM/RSRC .
  methods GET_EWM_TANK_STOCK
    importing
      !IV_LGPLA type /SCWM/LGPLA
      !IV_AUFNR type AUFNR
    exporting
      !ET_DATA type TY_T_DATA
      !ES_RETURN type BAPIRET2 .
  methods SCWM_CLEANUP .
  methods SCWM_WAVE_ITEMS_UNASSIGN
    importing
      !IT_WAVE_UNASSIGN type /SCWM/TT_WAVE_ITM
    exporting
      !ET_ITM_UNASS type /SCWM/TT_WAVEWHRITM
      !ET_WAVEHDR type /SCWM/TT_WAVEHDR_INT
      !ET_WAVEITM type /SCWM/TT_WAVEITM_INT
      !ET_DLV_HEADER type /SCWM/DLV_HEADER_OUT_PRD_TAB
      !ET_DLV_ITEM type /SCWM/DLV_ITEM_OUT_PRD_TAB
      !ET_BAPIRET type BAPIRET2_T
      !EV_SEVERITY type BAPI_MTYPE .
  methods SCWM_WAVE_CREATE_EXT
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_RDOCCAT type /SCWM/DE_DOCCAT
      !IT_WAVE_CREATE type /SCWM/TT_WAVECREATE
    exporting
      !ET_WAVEHDR type /SCWM/TT_WAVEHDR_INT
      !ET_BAPIRET type BAPIRET2_T
      !EV_SEVERITY type BAPI_MTYPE .
  methods ERPWHNUM_TO_WHWHNUM
    importing
      !IV_ERPLOGSYS type SLD_BSKEY
      !IV_WHNUMERP type SLD_BSKEY
    returning
      value(RV_LGNUM) type /SCWM/LGNUM .
  methods WMEWHNUM_TO_ERPWHNUM
    importing
      !IV_ERPLOGSYS type SLD_BSKEY
      !IV_WHNUMERP type SLD_BSKEY
    returning
      value(RV_LGNUM) type /SCWM/DE_LGNUMERP .
  methods GET_EWM_PALLET_TANK_DATA
    importing
      !IV_TB_TANK type /SCWM/DE_HUIDENT
      !IV_AUFNR type AUFNR
      !IV_IDNRK type /SCWM/DE_MATID
      !IV_TB_FLAG type ABAP_BOOL
    exporting
      !ES_RETURN type BAPIRET2
      !ET_DATA type TY_T_PALLET_TANK_DATA .
  methods REPACK_STOCK
    importing
      !IV_SRC_LGPLA type /SCWM/LGPLA
      !IV_LGNUM type /SCWM/LGNUM
      !IV_QUAN type /SCWM/DE_QUANTITY
      !IV_CHARG type /SCWM/DE_CHARG
      !IV_MATNR type MATNR
      !IV_DEST_HANDLING_UNIT type /SCWM/DE_HUIDENT
      !IV_UNIT type /SCWM/DE_UNIT
      !IV_PROCTY type /SCWM/DE_PROCTY optional
    exporting
      !ES_RETURN type BAPIRET2 .
  methods GET_EWM_BATCH_DATA
    importing
      !IV_LGPLA type /SCWM/LGPLA
      !IV_MATID type /SCWM/DE_MATID
      !IV_QUAN type /SCWM/DE_AVLQUAN
    exporting
      !ET_BATCH_DATA type TY_T_BATCH_DATA
      !ES_RETURN type BAPIRET2 .
  class-methods GET_INSTANCE
    returning
      value(RO_HELPER) type ref to zewm_helper .
  methods SCWM_TO_CREATE
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_UPDATE_TASK type /SCWM/RL03AVERBU default 'X'
      !IV_COMMIT_WORK type /SCWM/RL03ACOMIT default 'X'
      !IV_WTCODE type /SCWM/DE_WTCODE
      !IV_BNAME type /SCWM/LVS_BNAME default SY-UNAME
      !IS_RFC_QUEUE type /SCWM/S_RFC_QUEUE
      !IT_CREATE type /SCWM/TT_TO_CREATE_INT
      !IT_CREATE_EXC type /SCWM/TT_CONF_EXC
      !IV_PROCESSOR_DET type XFELD default SPACE
    exporting
      !EV_TANUM type /SCWM/TANUM
      !ET_LTAP_VB type /SCWM/TT_LTAP_VB
      !ET_SERID type /SCWM/TT_TO_SERID
      !ET_BAPIRET type BAPIRETTAB
      !EV_SEVERITY type BAPI_MTYPE .
*  methods STOCK_CHANGE
*    importing
*      !IT_DATA type ZEWM_TT0010
*      !IV_LGNUM type /SCWM/LGNUM optional
*    returning
*      value(RT_RETURN) type BAPIRET2_T .
  methods PRD_EWM_GI
    importing
      !IT_LGPLA_R type /SCWM/TT_LGPLA_R optional
      !IT_CHARG_R type /SCWM/TT_CHARG_R
      !IT_MATNR_R type /SCWM/TT_MATNR_R
      !IT_HUIDENT_R type /SCWM/TT_HUIDENT_R optional
      !IV_MOVEMENT_TYPE type BWART
      !IV_QUAN type /SCWM/DE_UI_QUAN
      !IV_PROD_ORDER type /SCWM/DE_PROD_ORDER
      !IV_GM_CODE type GM_CODE
      !IV_PSTNG_DATE type BUDAT optional
      !IV_HEADER_TXT type BKTXT optional
      !IV_GRUND type MB_GRBEW optional
      !IV_LGNUM type /SCWM/LGNUM
    returning
      value(RT_RETURN) type BAPIRET2_T .
  methods SCWM_HU_SELECT_GEN
    importing
      !IT_PACK_MAT type RSELOPTION optional
      !IR_HANDLING_UNIT type RSELOPTION optional
    exporting
      !ET_HUHDR type /SCWM/TT_HUHDR_INT
      !ET_RETURN type BAPIRET2_T
      !EV_RC_SEVERITY type BAPI_MTYPE
      !ET_GUID_HU type /SCWM/TT_GUID_HU .
  methods HU_CREATE
    importing
      !IV_PMAT type /SCWM/DE_PMAT
      !IV_LGNUM type /SCWM/LGNUM
      !IV_LGPLA type /SCWM/LGPLA
      !IV_COMMIT type ABAP_BOOL default ABAP_TRUE
      !IV_PROCTY type /SCWM/DE_PROCTY optional
      !IV_HUIDENT type /SCWM/HUIDENT optional
    exporting
      !ES_RETURN type BAPIRET2
      !ES_HU_HEADER type /SCWM/S_HUHDR_INT .
  methods SCWM_GET_LIST_PMAT
    importing
      !IS_MFG_RCV_HU type /SCWM/S_RF_MFG_RCV_HU optional
      !IS_MFG_RCV_WC type /SCWM/S_RF_MFG_RCV_WC optional
    exporting
      !ET_LIST_PMAT type /SCWM/TT_RF_MFG_LIST
      !ET_LIST_HUTYP type /SCWM/TT_RF_MFG_LIST .
  methods CHECK_P_MATERIAL
    importing
      !IV_PMAT type /SCWM/DE_PMAT
    returning
      value(RS_P_MAT_DATA) type TY_PACKAGING_MATERIAL_DATA .
  methods CHECK_LGPLA
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_LGPLA type /SCWM/LGPLA
    exporting
      !ES_LAGP_INT type /SCWM/S_LAGP_INT
      !ES_LAGP type /SCWM/LAGP
      !EV_GUID_LOC type /SCWM/GUID_LOC
      !EV_MESSAGE type BAPI_MSG
      !EV_HUOBL type /SCWM/DE_HU_OBLIGATORY .
  methods CHECK_WAREHOUSE_NUMBER
    importing
      !IV_LGNUM type /SCWM/LGNUM
    returning
      value(RV_MESSAGE) type BAPI_MSG .
  methods CREATE_HU_NUMBER_GET_NEXT
    importing
      !IV_LGNUM type /SCWM/LGNUM
    returning
      value(ES_HUIDENT_DATA) type TY_HUIDENT_DATA .
  methods IS_PROD_ORDER_RELEATED_WH
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_PROD_ORDER type AUFNR
    returning
      value(RS_MESSAGE) type BAPIRET2 .
  methods HUHEADER_READ
    importing
      !IV_GUID_HU type /SCWM/GUID_HU optional
      !IV_HUIDENT type /SCWM/HUIDENT optional
      !IV_DB_SELECT type CHAR1 default 'X'
      !IV_NOBUFF type XFELD default SPACE
      !IV_LOCK type CHAR1 default SPACE
    exporting
      !ES_HUHEADER type /SCWM/S_HUHDR_INT
      !ET_HUREF type /SCWM/TT_HUREF_INT
      !ET_HUIDENT type /SCWM/TT_IDENT_INT
      !ET_HUHEADER type /SCWM/TT_HUHDR_INT
    exceptions
      NOT_FOUND
      INPUT
      ERROR
      DELETED .
  methods HU_READ
    importing
      !IV_DB_SELECT type CHAR1 default 'A'
      !IV_TOP type XFELD default SPACE
      !IV_LOCK type ENQMODE default SPACE
      !IV_MAT_CUM type CHAR1 default SPACE
      !IV_GUID_HU type /SCWM/GUID_HU optional
      !IV_LGNUM type /SCWM/LGNUM optional
      !IV_HUIDENT type /SCWM/HUIDENT optional
    exporting
      !EV_MIX type XFELD
      !ES_HUHDR type /SCWM/S_HUHDR_INT
      !ET_HUHDR type /SCWM/TT_HUHDR_INT
      !ET_IDENT type /SCWM/TT_IDENT_INT
      !ET_HUREF type /SCWM/TT_HUREF_INT
      !ET_HUTREE type /SCWM/TT_HUTREE
      !ET_HUITM type /SCWM/TT_HUITM_INT
    exceptions
      DELETED
      NOT_FOUND
      ERROR .
  methods HU_READ_WITH_EXCEPTIONS
    importing
      !IV_DB_SELECT type CHAR1 default 'A'
      !IV_TOP type XFELD default SPACE
      !IV_LOCK type ENQMODE default SPACE
      !IV_MAT_CUM type CHAR1 default SPACE
      !IV_GUID_HU type /SCWM/GUID_HU optional
      !IV_LGNUM type /SCWM/LGNUM optional
      !IV_HUIDENT type /SCWM/HUIDENT optional
    exporting
      !EV_MIX type XFELD
      !ES_HUHDR type /SCWM/S_HUHDR_INT
      !ET_HUHDR type /SCWM/TT_HUHDR_INT
      !ET_IDENT type /SCWM/TT_IDENT_INT
      !ET_HUREF type /SCWM/TT_HUREF_INT
      !ET_HUTREE type /SCWM/TT_HUTREE
      !ET_HUITM type /SCWM/TT_HUITM_INT
    exceptions
      DELETED
      NOT_FOUND
      ERROR .
  methods PACK_STOCK
    importing
      !IS_PACK_STOCK type TY_REPACK_STOCK
      !IV_PRINTER type CR_PDEST optional
    exporting
      !ES_RETURN type BAPIRET2
      !EV_HANDLING_UNIT type /SCWM/HUIDENT .
  methods HU_DELETE
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_COMMIT type ABAP_BOOL default ABAP_TRUE
      !IV_PROCTY type /SCWM/DE_PROCTY optional
      !IV_HUIDENT type /SCWM/HUIDENT
    returning
      value(ES_RETURN) type BAPIRET2 .
  class-methods CONVERT_SYMESSAGE2BAPIRET2
    returning
      value(RS_RETURN) type BAPIRET2 .
  methods DOCNO_2_DOCID
    importing
      !IT_DOCNO type /SCWM/DLV_DOCNO_TAB
    returning
      value(RT_MAPPING) type /SCWM/DLV_PRD_MAP_TAB .
  methods DOCID_2_DOCNO
    importing
      !IV_DOCCAT type /SCDL/DL_DOCCAT
      !IT_DOCID type /SCWM/DLV_DOCID_TAB
    returning
      value(RT_MAPPING) type /SCWM/DLV_PRD_MAP_TAB .
  methods TO_CREATE
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_UPDATE_TASK type /SCWM/RL03AVERBU default 'X'
      !IV_COMMIT_WORK type /SCWM/RL03ACOMIT default 'X'
      !IV_WTCODE type /SCWM/DE_WTCODE optional
      !IV_BNAME type /SCWM/LVS_BNAME default SY-UNAME
      !IS_RFC_QUEUE type /SCWM/S_RFC_QUEUE optional
      !IT_CREATE type /SCWM/TT_TO_CREATE_INT optional
      !IT_CREATE_EXC type /SCWM/TT_CONF_EXC optional
      !IV_PROCESSOR_DET type XFELD default SPACE
    exporting
      !EV_TANUM type /SCWM/TANUM
      !ET_LTAP_VB type /SCWM/TT_LTAP_VB
      !ET_SERID type /SCWM/TT_TO_SERID
      !ET_BAPIRET type BAPIRETTAB
      !EV_SEVERITY type BAPI_MTYPE .
  methods GET_SCWM_PLANT
    returning
      value(ET_SCWM_PLANT) type TY_T_SCWM_PLANT .
  methods GET_WAREHOUSE_LIST
    returning
      value(RS_WAREHOUSE_LIST) type TY_SCWM_WAREHOUSE_LIST .
  methods GET_DEST_PSA_LGPLA
    importing
      value(IT_DATA) type TT_GET_LGPLA
    returning
      value(RT_DATA) type TT_LGPLA .
*  methods STAGE_TO_CREATE
*    importing
*      !IT_DATA type TY_T_STAGE_TO_CREATE
*      !IV_JOB type ABAP_BOOL optional
*    exporting
*      !ET_MESSAGE type BAPIRET2_T
*      !ET_DATA type TT_STAGE_TO_CREATE .
*  methods STAGE_TO_CREATE_BATCH
*    importing
*      !IT_DATA type TY_T_STAGE_TO_CREATE
*      !IV_JOB type ABAP_BOOL optional
*    exporting
*      !ET_MESSAGE type BAPIRET2_T
*      !ET_DATA type TT_STAGE_TO_CREATE .
  methods PACK_HU
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_DST_HU type /SCWM/HUIDENT
      !IV_SRC_HU type /SCWM/HUIDENT
      !IV_PROCTY type /SCWM/DE_PROCTY default 'Z340'
      !IV_QUEUE type ABAP_BOOL optional
    returning
      value(ET_RETURN) type BAPIRETTAB .
  methods HU_IDENTS_SET
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IT_IDENT type /SCWM/TT_IDENT_INT
    returning
      value(ET_RETURN) type BAPIRETTAB .
  methods HU_IDENTS_REMOVE
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IT_IDENT type /SCWM/TT_IDENT_INT
    returning
      value(ET_RETURN) type BAPIRETTAB .
  methods GET_WAREHOUSE_TASK
    importing
      !IV_WERKS type WERKS_D
      !IV_START_DATE type DATUM
      !IV_END_DATE type DATUM
      !IT_DATA type TT_GET_WAREHOUSE_TASK_IMPORT
    exporting
      !ET_DATA type TT_GET_WAREHOUSE_TASK_EXPORT .
  methods STORAGE_DETERMINATION
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_CAT type /SCWM/DE_CAT
    exporting
      !EV_ENTITLED type /SCWM/DE_ENTITLED
      !EV_WERK type WERKS_D
      !EV_LGORT type LGORT_D .
  methods GET_WH_NUMBER
    importing
      !IV_WERKS type WERKS_D
      !IV_LGORT type LGORT_D
    returning
      value(RV_WH_NO) type /SCWM/LGNUM .
  methods CHECK_LGPLA_MULTI
    importing
      !IT_LGPLA type /SCWM/TT_LAGP_KEY
    exporting
      !ET_LAGP type /SCWM/TT_LAGP
      !ET_LAGP_INT type /SCWM/TT_LAGP_INT .
  methods GET_AVAILABLE_STOCK
    importing
      !IV_WERKS type WERKS_D
      !IV_LGORT type LGORT_D
      !IV_MATNR type MATNR
      !IV_CHARG type CHARG_D
      !IV_CATLOCN type /SCWM/DE_CATLOCN
    exporting
      !ES_RETURN type RECAMSG
      !ET_DATA type TT_AVAIABLE_STOCK .
  methods SHRINK_CONSUMPTION
    importing
      !IS_SHRINK_CONSUMPTION type TY_SHRINK_CONSUMPTION
    exporting
      !ET_RETURN type BAPIRET2_T
      !ES_GM_HEAD_RET type BAPI2017_GM_HEAD_RET .
  PROTECTED SECTION.
private section.

  constants SC_ITEMTYPE_GEN type /SCDL/DL_ITEMTYPE value '****' ##NO_TEXT.
  constants SC_NEXT_HU type NROBJ value '/SCWM/HUID' ##NO_TEXT.
  constants:
    BEGIN OF sc_range,
        BEGIN OF option,
          wmegc_option_eq TYPE s_option VALUE 'EQ', "equal
          wmegc_option_ne TYPE s_option VALUE 'NE', "not equal
          wmegc_option_bt TYPE s_option VALUE 'BT', "between
          wmegc_option_nb TYPE s_option VALUE 'NB', "not between
          wmegc_option_le TYPE s_option VALUE 'LE', "less equal
          wmegc_option_ge TYPE s_option VALUE 'GE', "greater equal
          wmegc_option_lt TYPE s_option VALUE 'LT', "less
          wmegc_option_gt TYPE s_option VALUE 'GT', "greater
          wmegc_option_cp TYPE s_option VALUE 'CP', "contains pattern
          wmegc_option_np TYPE s_option VALUE 'NP', "does not contain pattern
        END OF option,
        BEGIN OF sign,
          wmegc_sign_inclusive TYPE s_sign VALUE 'I',
          wmegc_sign_exclusive TYPE s_sign VALUE 'E',
        END OF sign,
      END OF sc_range .
  constants:
    BEGIN OF sc_message,
        message_class TYPE msgid VALUE 'yewm',
        BEGIN OF types,
          success   TYPE msgty VALUE 'S',
          warning   TYPE msgty VALUE 'W',
          error     TYPE msgty VALUE 'E',
          error_all TYPE char3 VALUE 'EAX',
        END OF types,
      END OF sc_message .
  constants:
    BEGIN OF sc_pc_c_type,
        coupling_tank_consumption TYPE char1 VALUE '1',
        psa_consumption           TYPE char1 VALUE '2',
        tank_consumption          TYPE char1 VALUE '3',
        uncountable_consumption   TYPE char1 VALUE '4',
        hu_consumption            TYPE char1 VALUE '5',
        z61_consumption           TYPE char1 VALUE '6',
      END OF sc_pc_c_type .
  data MV_OWN_LOGICAL_SYSTEM type TBDLS-LOGSYS .
  class-data SO_MYSELF type ref to ZEWM_HELPER .

  methods _GET_REFERANCE_DOC_INFO
    importing
      !IT_MATNR_R type /SCWM/TT_MATNR_R
      !IV_PROD_ORDER type /SCWM/DE_PROD_ORDER
      !IV_LGNUM type /SCWM/LGNUM optional
    exporting
      !ET_HEADERS type /SCWM/DLV_HEADER_OUT_PRD_TAB
      !ET_ITEMS type /SCWM/DLV_ITEM_OUT_PRD_TAB .
  methods _HU_INIT
    importing
      !IV_PROCTY type /SCWM/DE_PROCTY optional
      !IV_LGNUM type /SCWM/LGNUM
      !IO_WM_PACK type ref to /SCWM/CL_WM_PACKING
    returning
      value(RS_RETURN) type BAPIRET2 .
  methods _HU_SAVE
    importing
      !IV_COMMIT type ABAP_BOOL default ABAP_TRUE
      !IO_WM_PACK type ref to /SCWM/CL_WM_PACKING
    returning
      value(RS_RETURN) type BAPIRET2 .
  methods _SCWM_WAVE_CLEANUP
    importing
      value(IV_LGNUM) type /SCWM/LGNUM optional .
  methods _SCWM_GET_PYHSICAL_STOCK
    importing
      !IT_LGPLA_R type /SCWM/TT_LGPLA_R
      !IT_CHARG_R type /SCWM/TT_CHARG_R
      !IT_MATNR_R type /SCWM/TT_MATNR_R
      !IV_LGNUM type /SCWM/LGNUM optional
    exporting
      !ET_STOCK_MON type /SCWM/TT_STOCK_MON
      !EV_ERROR type XFELD .
  methods _SCWM_STOCK_CHANGE
    importing
      !IS_HEADER type /SCWM/S_GMHEADER
      !IT_ITEM type /SCWM/TT_SPITEM
    exporting
      !ET_BAPIRET type BAPIRET2_T
      !EV_TANUM_GM type /SCWM/TANUM .
  methods _BAPI_PROCORD_GET_DETAIL
    importing
      !IV_NUMBER type AUFNR
      !IS_ORDER_OBJECTS type BAPI_PI_ORDER_OBJECTS
    exporting
      !ES_RETURN type BAPIRET2
      !ET_COMPONENT type TY_T_BAPI_ORDER_COMPONENT
      !ET_POSITION type /IBPP/R3_ORDER_ITEMS_T
      !ET_HEADER type /IBPP/R3_ORDER_HEADER_T .
  methods _CHECK_PACK_STOCK_MAND_FIELDS
    importing
      !IS_PACK_STOCK type TY_REPACK_STOCK
    returning
      value(RS_RETURN) type BAPIRET2 .
  methods _GET_ERP_STOCK_TYPE
    importing
      !IV_LGNUM type /SCWM/LGNUM
      !IV_CAT type /SCWM/DE_CAT
    returning
      value(RS_TCAT) type /SCWM/TCAT .
  methods _CHECK_GRUND
    importing
      !IV_GRUND type MB_GRBEW
    returning
      value(RV_GRUND) type MB_GRBEW .
  methods _GET_PMAT_CONST_4_PACK
    returning
      value(RV_PMAT) type /SCWM/DE_PMAT .
  methods _HU_CONSUMPTION
    importing
      !IS_PRODUCTION_CONSUPTION type TY_PROD_CONSUMPTION
    exporting
      !ES_EWM_GM_ITEM type TY_GM_CREATE
      !ES_ERP_GM_ITEM type TY_BAPI_GM_ITEM_CREATE
      !ES_RETURN type RECAMSG .
*  methods _GET_PRINTER
*    importing
*      !IS_DATA type ZPP_ST0060
*    exporting
*      !EV_PDEST type CR_PDEST .
  methods _NUMBER_GET_NEXT
    returning
      value(RV_NUMBER) type NUMC10 .
  methods _NUMBER_GET_NEXT_PROD_LOG
    returning
      value(RV_NUMBER) type NUMC10 .
ENDCLASS.



CLASS ZEWM_HELPER IMPLEMENTATION.


  METHOD CHECK_LGPLA.
    CALL FUNCTION '/SCWM/LAGP_READ_SINGLE'
      EXPORTING
        iv_lgnum      = iv_lgnum
        iv_lgpla      = iv_lgpla
      IMPORTING
        ev_guid_loc   = ev_guid_loc
        es_lagp       = es_lagp
        es_lagp_int   = es_lagp_int
      EXCEPTIONS
        wrong_input   = 1
        not_found     = 2
        enqueue_error = 3
        OTHERS        = 4.
    IF sy-subrc <> 0.
      ev_message = convert_symessage2bapiret2( )-message.
    ENDIF.

    SELECT SINGLE huobl
      FROM /scwm/t331
      INTO @ev_huobl
     WHERE lgnum = @iv_lgnum
       AND lgtyp = @es_lagp-lgtyp.
  ENDMETHOD.


  METHOD CHECK_LGPLA_MULTI.
    CALL FUNCTION '/SCWM/LAGP_READ_MULTI'
      EXPORTING
        it_lgpla        = it_lgpla
        iv_enqueue_mode = wmegc_enqueue_strong
      IMPORTING
        et_lagp         = et_lagp
        et_lagp_int     = et_lagp_int
      EXCEPTIONS
        wrong_input     = 1
        not_found       = 2
        enqueue_error   = 3
        OTHERS          = 4.
    IF sy-subrc <> 0.
* Implement suitable error handling here
    ENDIF.

  ENDMETHOD.


  METHOD CHECK_P_MATERIAL.
    SELECT SINGLE matnr,
                  hutyp,
                  vhart
      FROM mara
     WHERE matnr = @iv_pmat
       AND vhart IS NOT INITIAL
      INTO @rs_p_mat_data.
  ENDMETHOD.


  METHOD CHECK_WAREHOUSE_NUMBER.
    SELECT COUNT(*)
     FROM /scwm/tmapwhnum
    WHERE erpbskey = @me->mv_own_logical_system
      AND whnumwme = @iv_lgnum.
    IF sy-subrc <> 0.
      MESSAGE e018(yewm) INTO rv_message.
    ENDIF.
  ENDMETHOD.


  METHOD CONSTRUCTOR.
    """D_MGENCMAH 28.08.2025 Mert Gençmahandalı Solvia"""
*    scwm_cleanup( ).
    DATA(ls_rsrc) = me->scwm_resource_memory( sy-uname ).
    me->sv_lgnum  = ls_rsrc-lgnum.
    mv_own_logical_system = get_own_logical_system( ).

*    me->mo_log  = yewm_cl_log_helper=>get_application_logger( iv_external_id = |{ sy-datum DATE = ENVIRONMENT } - { sy-uzeit TIME = ENVIRONMENT }| ).

  ENDMETHOD.


  METHOD CONVERT_SYMESSAGE2BAPIRET2.

    CLEAR: rs_return.

    CALL FUNCTION 'BALW_BAPIRETURN_GET2'
      EXPORTING
        type   = sy-msgty
        cl     = sy-msgid
        number = sy-msgno
        par1   = sy-msgv1
        par2   = sy-msgv2
        par3   = sy-msgv3
        par4   = sy-msgv4
      IMPORTING
        return = rs_return.

  ENDMETHOD.


  METHOD CREATE_HU_NUMBER_GET_NEXT.

    scwm_cleanup( ).

    DATA(lv_lgnum_check) = check_warehouse_number( iv_lgnum ).

    IF lv_lgnum_check IS NOT INITIAL.
      es_huident_data = VALUE #( return-type      = sc_message-types-error
                                 return-message   = lv_lgnum_check ).
      RETURN.
    ENDIF.

    DATA(lv_next_hu_no) = VALUE char20( ).
    CALL FUNCTION 'NUMBER_GET_NEXT'
      EXPORTING
        nr_range_nr             = '02'
        object                  = sc_next_hu
        quantity                = '1'
        subobject               = iv_lgnum
      IMPORTING
        number                  = lv_next_hu_no
      EXCEPTIONS
        interval_not_found      = 1
        number_range_not_intern = 2
        object_not_found        = 3
        quantity_is_0           = 4
        quantity_is_not_1       = 5
        interval_overflow       = 6
        buffer_overflow         = 7
        OTHERS                  = 8.
    IF sy-subrc <> 0.
      es_huident_data-return = CORRESPONDING #( convert_symessage2bapiret2( ) ).
      RETURN.
    ENDIF.

    CHECK lv_next_hu_no IS NOT INITIAL.

    MESSAGE i017(yewm) INTO DATA(lv_message_017).
    es_huident_data = VALUE #( handling_unit = CONV #( lv_next_hu_no )
                               return        = VALUE #( type    = sc_message-types-success
                                                        message = lv_message_017 ) ).


  ENDMETHOD.


  METHOD DOCID_2_DOCNO.
    /scwm/cl_dlv_management_prd=>get_instance( )->map_docid_to_docno( EXPORTING
                                                                       iv_doccat  = iv_doccat
                                                                       it_docid   = it_docid
                                                                      IMPORTING
                                                                       et_mapping = rt_mapping ).
  ENDMETHOD.


  METHOD DOCNO_2_DOCID.

    /scwm/cl_dlv_management_prd=>get_instance( )->map_docno_to_docid( EXPORTING
                                                                       it_docno   = it_docno
                                                                     IMPORTING
                                                                       et_mapping = rt_mapping ).
  ENDMETHOD.


  METHOD ERPWHNUM_TO_WHWHNUM.
    TRY.
        /scwm/cl_erp_int_conf=>get_instance( )->erpwhnum_to_wmewhnum(
            EXPORTING
              iv_erplogsys = CONV #( iv_erplogsys )
              iv_whnumerp  = CONV #( iv_whnumerp )
            IMPORTING
              ev_whnumwme = rv_lgnum ).
      CATCH /scwm/cx_map.
        RETURN.
    ENDTRY.
  ENDMETHOD.


  METHOD GET_AVAILABLE_STOCK.

    DATA(lt_stock_mon) = VALUE /scwm/tt_stock_mon( ).

    SELECT SINGLE lgnum,
                  avlgrp
      FROM /scwm/tmapstloc
     WHERE plant    EQ @iv_werks
       AND stge_loc EQ @iv_lgort
       AND logsys   EQ @mv_own_logical_system
      INTO @DATA(ls_tmapstloc).

    SELECT SINGLE cat
      FROM /scwm/tcat
     WHERE lgnum   EQ @ls_tmapstloc-lgnum
       AND avlgrp  EQ @ls_tmapstloc-avlgrp
       AND catlocn EQ @iv_catlocn
      INTO @DATA(lv_cat).

    IF ls_tmapstloc IS INITIAL.
      MESSAGE s138(yewm) INTO DATA(lv_tmapstloc_info).
      es_return = VALUE recamsg( msgty  = 'E'
                                 msgid  = 'yewm'
                                 msgno  = '138'
                                 msgv1  = lv_tmapstloc_info ).
    ENDIF.

    DATA(lo_mon_stock) = NEW /scwm/cl_mon_stock( ls_tmapstloc-lgnum ).

    IF iv_charg IS INITIAL.

      lo_mon_stock->get_available_stock( EXPORTING
                                                   it_matnr_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                              option = sc_range-option-wmegc_option_eq
                                                                              low    = iv_matnr ) )
                                                   it_cat_r      = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                              option = sc_range-option-wmegc_option_eq
                                                                              low    = lv_cat ) )
                                                 IMPORTING
                                                   et_stock_mon  = lt_stock_mon
                                                   ev_error      = DATA(lv_error) ).

    ELSE.

      lo_mon_stock->get_available_stock( EXPORTING
                                               it_charg_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                          option = sc_range-option-wmegc_option_eq
                                                                          low    = iv_charg ) )
                                               it_matnr_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                          option = sc_range-option-wmegc_option_eq
                                                                          low    = iv_matnr ) )
                                               it_cat_r      = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                          option = sc_range-option-wmegc_option_eq
                                                                          low    = lv_cat ) )
                                             IMPORTING
                                               et_stock_mon  = lt_stock_mon
                                               ev_error      = lv_error ).

    ENDIF.

    IF lt_stock_mon IS INITIAL.
      MESSAGE s139(yewm) INTO DATA(lv_stock_info).
      es_return = VALUE recamsg( msgty  = 'E'
                                 msgid  = 'yewm'
                                 msgno  = '139'
                                 msgv1  = lv_stock_info ).
    ENDIF.

    LOOP AT lt_stock_mon ASSIGNING FIELD-SYMBOL(<fs_stock_mon_group>) GROUP BY ( matnr = <fs_stock_mon_group>-matnr
                                                                                 charg = <fs_stock_mon_group>-charg ).
      APPEND INITIAL LINE TO et_data ASSIGNING FIELD-SYMBOL(<fs_data>).
      <fs_data>-werks = iv_werks.
      <fs_data>-lgort = iv_lgort.
      <fs_data>-matnr = <fs_stock_mon_group>-matnr.
      <fs_data>-charg = <fs_stock_mon_group>-charg.
      LOOP AT GROUP <fs_stock_mon_group> ASSIGNING FIELD-SYMBOL(<fs_stock_mon>).
        <fs_data>-quan  += <fs_stock_mon>-quan.
        <fs_data>-meins  = <fs_stock_mon>-meins.
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.


  METHOD GET_DEST_PSA_LGPLA.

    "LOOP.
*
*    IF line_exists( it_data[ prvbe = abap_false ] ) OR
*       line_exists( it_data[ werks = abap_false ] ).
*      " MESSAGE e096(yewm).
*      RETURN.
*    ENDIF.
*
*    DATA(lv_logical_system) = get_own_logical_system( ).
*
*    IF it_data IS NOT INITIAL.
*
*      SELECT psa,
*             lgnum,
*             prvbe,
*             werks
*        FROM /scwm/tmappsa
*         FOR ALL ENTRIES IN @it_data
*       WHERE prvbe    EQ @it_data-prvbe
*         AND werks    EQ @it_data-werks
*         AND logsys   EQ @lv_logical_system
*        INTO TABLE @DATA(lt_tmmappsa).
*
*      IF lt_tmmappsa IS INITIAL.
*        "MESSAGE e093(yewm).
*        RETURN.
*      ENDIF.
*
*      IF lt_tmmappsa IS NOT INITIAL.
*
*        LOOP AT it_data ASSIGNING FIELD-SYMBOL(<fs_data>).
*          DATA(lv_prvbe) = VALUE #( lt_tmmappsa[ prvbe = <fs_data>-prvbe ]-prvbe OPTIONAL ).
*          IF lv_prvbe IS INITIAL.
*            CONTINUE.
*            "   MESSAGE e097(yewm) WITH <fs_data>-werks <fs_data>-prvbe.
*          ENDIF.
*        ENDLOOP.
*
*        SELECT psa,
*               warehouse_number,
*               procty
*          FROM zewm_t0002
*           FOR ALL ENTRIES IN @lt_tmmappsa
*         WHERE psa              EQ @lt_tmmappsa-psa
*           AND warehouse_number EQ @lt_tmmappsa-lgnum
*          INTO TABLE @DATA(lt_zewmt0002).
*
*      ENDIF.
*
*      IF lt_zewmt0002 IS INITIAL.
*        " MESSAGE e094(yewm).
*        RETURN.
*      ENDIF.
*
*      LOOP AT lt_tmmappsa ASSIGNING FIELD-SYMBOL(<fs_tmmappsa>).
*        DATA(lv_psa) = VALUE #( lt_zewmt0002[ psa = <fs_tmmappsa>-psa ]-psa OPTIONAL ).
*        IF lv_psa IS INITIAL.
*          " MESSAGE e098(yewm) WITH <fs_tmmappsa>-lgnum <fs_tmmappsa>-prvbe.
*          CONTINUE.
*        ENDIF.
*      ENDLOOP.
*
*      SELECT lgnum,
*             procty,
*             nlpla
*        FROM /scwm/t333
*         FOR ALL ENTRIES IN @lt_zewmt0002
*       WHERE lgnum  EQ @lt_zewmt0002-warehouse_number
*         AND procty EQ @lt_zewmt0002-procty
*        INTO TABLE @DATA(lt_scwmt333).
*
*      IF lt_scwmt333 IS INITIAL.
*        "MESSAGE e095(yewm).
*        RETURN.
*      ENDIF.
*
*      LOOP AT lt_zewmt0002 ASSIGNING FIELD-SYMBOL(<fs_zewmt0002>).
*        DATA(lv_procty) = VALUE #( lt_scwmt333[ procty = <fs_zewmt0002>-procty ]-procty OPTIONAL ).
*        IF lv_procty IS INITIAL.
*          "MESSAGE e099(yewm) WITH <fs_zewmt0002>-warehouse_number <fs_zewmt0002>-procty.
*          CONTINUE.
*        ENDIF.
*      ENDLOOP.
*
*      LOOP AT it_data ASSIGNING FIELD-SYMBOL(<fs_data_input>).
*
*        DATA(ls_tmmappsa)  = VALUE #( lt_tmmappsa[ prvbe = <fs_data_input>-prvbe
*                                                   werks = <fs_data_input>-werks ] OPTIONAL ).
*
*        DATA(ls_zewmt0002) = VALUE #( lt_zewmt0002[ psa              = ls_tmmappsa-psa
*                                                    warehouse_number = ls_tmmappsa-lgnum ] OPTIONAL ).
*
*        DATA(lv_nlpla)     = VALUE #( lt_scwmt333[ lgnum  = ls_zewmt0002-warehouse_number
*                                                   procty = ls_zewmt0002-procty ]-nlpla OPTIONAL ).
*
*        IF ls_tmmappsa-prvbe IS NOT INITIAL
*       AND ls_tmmappsa-werks IS NOT INITIAL.
*
*          APPEND INITIAL LINE TO rt_data ASSIGNING FIELD-SYMBOL(<fs_out_data>).
*
*          <fs_out_data>-lgpla = lv_nlpla.
*          <fs_out_data>-prvbe = ls_tmmappsa-prvbe.
*          <fs_out_data>-werks = ls_tmmappsa-werks.
*
*        ENDIF.
*
*      ENDLOOP.
*
*    ENDIF.

  ENDMETHOD.


  METHOD GET_EWM_BATCH_DATA.


    SELECT /scwm/aqua~quan,
           /scwm/aqua~charg,
           /scwm/aqua~wdatu,
           mara~matnr,
           makt~maktx
      FROM /scwm/aqua

      INNER JOIN mara ON mara~scm_matid_guid16 EQ /scwm/aqua~matid

      LEFT  JOIN makt ON makt~matnr            EQ mara~matnr AND
                         makt~spras            EQ @sy-langu

      INTO TABLE @DATA(lt_data)

      WHERE /scwm/aqua~lgpla                   EQ @iv_lgpla AND
            /scwm/aqua~lgnum                   EQ @sv_lgnum AND
            mara~scm_matid_guid16              EQ @iv_matid

      ORDER BY /scwm/aqua~wdatu.


    DATA(lv_total_quan) = VALUE /scwm/de_avlquan( ).
    DATA(lv_quan)       = iv_quan.
    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<fs_data>) GROUP BY ( matnr = <fs_data>-matnr
                                                                 charg = <fs_data>-charg
                                                                 wdatu = <fs_data>-wdatu  ).

      " Grup toplamını REDUCE ile hesapla
      DATA(lv_grp_quan) = REDUCE /scwm/de_avlquan(
                            INIT x = CONV /scwm/de_avlquan( '' )
                             FOR <fs_grp_data> IN GROUP <fs_data>
                            NEXT x = x + <fs_grp_data>-quan ).

      " Eğer ihtiyaç zaten karşılandıysa dış loopu kır
      IF lv_total_quan >= lv_quan.
        EXIT.
      ENDIF.

      " Gruplardan alınacak miktarı hesapla (kalan kadar al)
      DATA(lv_add_quan) = COND /scwm/de_avlquan( WHEN lv_total_quan + lv_grp_quan > lv_quan
                                                 THEN lv_quan - lv_total_quan
                                                 ELSE lv_grp_quan ).

      lv_total_quan += lv_add_quan.

      APPEND VALUE #( matnr = <fs_data>-matnr
                      maktx = <fs_data>-maktx
                      quan  = lv_add_quan
                      charg = <fs_data>-charg ) TO et_batch_data.

    ENDLOOP.

    IF et_batch_data IS INITIAL.""stock bulunamadı
      MESSAGE e001(yewm) INTO DATA(lv_message_001).""stock bulunamadı
      es_return = VALUE #( type       = sc_message-types-success
                           id         = sc_message-message_class
                           number     = '001'
                           message    = lv_message_001 ).
    ENDIF.

  ENDMETHOD.


  METHOD GET_EWM_PALLET_TANK_DATA.

    DATA(lv_clause) = COND string( WHEN iv_tb_flag EQ abap_true
                                   THEN |HUIDENT EQ @IV_TB_TANK |
                                   ELSE |MATID EQ @IV_IDNRK AND LGPLA EQ @IV_TB_TANK | ).

    DATA(lo_ui_stock_field) = NEW /scwm/cl_ui_stock_fields( ).

*    SELECT matid,
*           lgpla,
*           unit,
*           charg,
*           quan
*      FROM  /scwm/aqua
*      INTO TABLE @DATA(lt_huident)
*      WHERE (lv_clause) AND
*            lgnum = @sv_lgnum.
    IF iv_tb_flag = abap_true.
      DATA(lv_huident) = |{ iv_tb_tank ALPHA = IN }|.
      SELECT matid,
             lgpla,
             unit,
             charg,
             quan
        FROM /scwm/aqua
        INTO TABLE @DATA(lt_huident)
        WHERE huident = @lv_huident
          AND lgnum   = @sv_lgnum.
    ELSE.
      DATA(lv_matid) = iv_idnrk.
      DATA(lv_lgpla) = iv_tb_tank.
      SELECT matid,
             lgpla,
             unit,
             charg,
             quan
        FROM /scwm/aqua
        INTO TABLE @lt_huident
        WHERE matid = @lv_matid
          AND lgpla = @lv_lgpla
          AND lgnum = @sv_lgnum.
    ENDIF.

    DATA(lv_mat_id) = VALUE #( lt_huident[ 1 ]-matid OPTIONAL ).

    lo_ui_stock_field->get_matkey_by_id(
      EXPORTING
        iv_matid = lv_mat_id                 " Material GUIDs with Conversion Exit
      IMPORTING
        ev_matnr = DATA(lv_matnr) ).

    IF lt_huident IS NOT INITIAL.
      SELECT                                       "#EC CI_NO_TRANSFORM
        makt~maktx,
        mara~scm_matid_guid16
        FROM makt

        LEFT JOIN mara ON mara~matnr EQ makt~matnr

        FOR ALL ENTRIES IN @lt_huident

        WHERE mara~scm_matid_guid16  EQ @lt_huident-matid AND
              makt~spras             EQ @sy-langu

        INTO TABLE @DATA(lt_matnr_descr).
    ENDIF.

    _bapi_procord_get_detail( EXPORTING
                                iv_number        = iv_aufnr
                                is_order_objects = VALUE #( components = abap_true )
                              IMPORTING
                                es_return        = DATA(ls_return)
                                et_component     = DATA(lt_component) ).

    IF NOT line_exists( lt_component[ material = lv_matnr ] ).
      MESSAGE e053(yewm) WITH lv_matnr iv_aufnr INTO DATA(lv_message_053).
      es_return = VALUE #( type       = sc_message-types-error
                           id         = sc_message-message_class
                           number     = '053'
                           message    = lv_message_053 ).
    ENDIF.


    LOOP AT  lt_huident ASSIGNING FIELD-SYMBOL(<fs_huident>) GROUP BY ( matid = <fs_huident>-matid
                                                                        charg = <fs_huident>-charg ).
      DATA(lv_total_quan) = VALUE /scwm/de_avlquan( ).
      LOOP AT GROUP <fs_huident> ASSIGNING FIELD-SYMBOL(<fs_grp_huident>).
        lv_total_quan = lv_total_quan + <fs_grp_huident>-quan.
      ENDLOOP.

      APPEND VALUE #( idnrk      = <fs_huident>-matid
                      maktx      = VALUE #( lt_matnr_descr[ scm_matid_guid16 = <fs_huident>-matid ]-maktx OPTIONAL )
                      werks      = VALUE #( lt_component[ material = lv_matnr ]-prod_plant OPTIONAL )
                      lgort      = VALUE #( lt_component[ material = lv_matnr ]-storage_location OPTIONAL )
                      lgpla      = <fs_huident>-lgpla
                      meins      = <fs_huident>-unit
                      charg      = <fs_huident>-charg
                      total_quan = lv_total_quan ) TO et_data.
    ENDLOOP.

    IF et_data IS INITIAL.

      MESSAGE e001(yewm) INTO DATA(lv_message_001).""stock bulunamadı
      es_return = VALUE #( type       = sc_message-types-error
                           id         = sc_message-message_class
                           number     = '001'
                           message    = lv_message_001 ).
    ENDIF.

  ENDMETHOD.


  METHOD GET_EWM_TANK_STOCK.

    DATA(lo_mon_stock) = NEW /scwm/cl_mon_stock( me->sv_lgnum ).

    lo_mon_stock->get_available_stock( EXPORTING
                                        it_lgpla_r       = VALUE #( ( sign   = 'I'
                                                                      option = 'EQ'
                                                                      low    = iv_lgpla ) )
                                       IMPORTING
                                        et_stock_mon     = DATA(lt_stock_mon)
                                        ev_error         = DATA(lv_error) ).

    MESSAGE e001(yewm) INTO DATA(lv_message_001).""stock bulunamadı

    IF lt_stock_mon IS INITIAL OR lv_error EQ abap_true .
      es_return = VALUE #( type       = sc_message-types-success
                           id         = sc_message-message_class
                           number     = '001'
                           message    = lv_message_001 ).
      RETURN.
    ENDIF.

    me->_bapi_procord_get_detail(
      EXPORTING
        iv_number        = iv_aufnr
        is_order_objects = VALUE #( components = abap_true )
      IMPORTING
        es_return        = DATA(ls_return)
        et_component     = DATA(lt_component)  ).

    IF ls_return-type CA sc_message-types-error_all.

      es_return = VALUE #( type       = ls_return-type
                           id         = ls_return-id
                           number     = ls_return-number
                           message    = ls_return-message ).
      RETURN.
    ENDIF.

    DATA(lt_data) = VALUE me->ty_t_data( ).
    LOOP AT lt_stock_mon ASSIGNING FIELD-SYMBOL(<fs_stock_mon>) GROUP BY ( charg = <fs_stock_mon>-charg
                                                                           matid = <fs_stock_mon>-matid ).

      DATA(ls_component) = VALUE #( lt_component[ material_long = <fs_stock_mon>-matnr ] OPTIONAL ).

      CHECK ls_component IS NOT INITIAL.

      DATA(lv_total_quan) = VALUE /scwm/de_ui_quan( ).
      LOOP AT GROUP <fs_stock_mon> ASSIGNING FIELD-SYMBOL(<fs_groupped_data>).
        lv_total_quan = lv_total_quan +  <fs_groupped_data>-quan.
      ENDLOOP.

      APPEND VALUE #(  matid = <fs_stock_mon>-matid
                       lgpla = <fs_stock_mon>-lgpla
                       quan  = lv_total_quan
                       charg = <fs_stock_mon>-charg
                       maktx = <fs_stock_mon>-maktx ) TO et_data.

    ENDLOOP.

    IF et_data IS INITIAL.""stock bulunamadı
      es_return = VALUE #( type       = sc_message-types-success
                           id         = sc_message-message_class
                           number     = '001'
                           message    = lv_message_001 ).
    ENDIF.

  ENDMETHOD.


  METHOD GET_INSTANCE.
    IF so_myself IS INITIAL.
      ro_helper = so_myself = NEW #( ).
    ELSE.
      ro_helper = so_myself.
    ENDIF.
  ENDMETHOD.


  METHOD GET_OWN_LOGICAL_SYSTEM.
    CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
      IMPORTING
        own_logical_system             = rv_own_logical_system
      EXCEPTIONS
        own_logical_system_not_defined = 1.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
  ENDMETHOD.


  METHOD GET_SCWM_PLANT.
    SELECT DISTINCT plant,
                    t001w~name1 AS plant_text
      FROM /scwm/tmapstloc
      LEFT JOIN t001w ON t001w~werks EQ /scwm/tmapstloc~plant
     WHERE lgnum  = @sv_lgnum
       AND logsys = @mv_own_logical_system
      INTO TABLE    @et_scwm_plant.
  ENDMETHOD.


  METHOD GET_WAREHOUSE_LIST.
    SELECT DISTINCT t320~lgort  AS ewm_wh,
                    t001l~lgobe AS ewm_wh_text,
                    t320~werks
      FROM t001l
     INNER JOIN t320 ON t320~werks EQ t001l~werks
                    AND t320~lgort EQ t001l~lgort
     WHERE t320~werks IS NOT INITIAL
      INTO TABLE @rs_warehouse_list-ewm_wh_list.

    SELECT DISTINCT
           t001l~lgort AS mm_wh,
           t001l~lgobe AS mm_wh_text,
           t001l~werks
      FROM t001l
      WHERE NOT EXISTS ( SELECT 1
                           FROM @rs_warehouse_list-ewm_wh_list AS ewm_list
                          WHERE ewm_list~werks  = t001l~werks
                            AND ewm_list~ewm_wh = t001l~lgort )
      INTO TABLE @rs_warehouse_list-mm_wh_list.
  ENDMETHOD.


  METHOD GET_WAREHOUSE_TASK.

*    TYPES: BEGIN OF ty_input_data,
*             matnr      TYPE matnr,
*             lgpla      TYPE lgpla,
*             werks      TYPE werks_d,
*             start_date TYPE datum,
*             end_data   TYPE datum,
*           END OF ty_input_data,
*           tt_input_data TYPE TABLE OF ty_input_data WITH EMPTY KEY.
*
*    IF it_data IS INITIAL.
*      "MESSAGE e096(yewm).
*      RETURN.
*    ENDIF.
*
*    DATA(lt_data) = VALUE tt_input_data( ).
*
*    lt_data = CORRESPONDING #( it_data ).
*
*    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<fs_data_input>).
*      IF <fs_data_input>-matnr      IS INITIAL OR
*         <fs_data_input>-lgpla      IS INITIAL.
*        "MESSAGE e096(yewm).
*        CONTINUE.
*      ENDIF.
*      <fs_data_input>-werks      = iv_werks.
*      <fs_data_input>-start_date = iv_start_date.
*      <fs_data_input>-end_data   = iv_end_date.
*    ENDLOOP.
*
*    DATA(lv_logical_system) = get_own_logical_system( ).
*
*    SELECT tmapstloc~lgnum,
*           tmapstloc~plant,
*           tmapstloc~stge_loc,
*           tmapstloc~logsys,
*           data~lgpla
*      FROM /scwm/tmapstloc AS tmapstloc
*      JOIN @lt_data AS data ON data~werks EQ tmapstloc~plant
*       AND tmapstloc~stge_loc EQ @sc_stage_loc_d005
*       AND tmapstloc~logsys   EQ @lv_logical_system
*      INTO TABLE @DATA(lt_tmapstloc).
*
*    IF lt_tmapstloc IS INITIAL.
*      "MESSAGE e104(yewm).
*      RETURN.
*    ENDIF.
*
*    SELECT DISTINCT lagp~lgpla
*      FROM /scwm/lagp AS lagp
*      JOIN @it_data AS data ON data~lgpla EQ lagp~lgpla
*      INTO TABLE @DATA(lt_lgpla).
*
*    IF lt_lgpla IS INITIAL.
*      "MESSAGE e105(yewm).
*      RETURN.
*    ENDIF.
*
*    SELECT /scwm/t333~procty,
*           /scwm/t333~lgnum,
*           /scwm/t333~nlpla
*      FROM /scwm/t333
*      JOIN @lt_tmapstloc AS tmapstloc ON tmapstloc~lgnum EQ /scwm/t333~lgnum
*                                     AND tmapstloc~lgpla EQ /scwm/t333~nlpla
*      INTO TABLE @DATA(lt_scwmt333).
*
*    IF lt_scwmt333 IS INITIAL.
*      "MESSAGE e103(yewm).
*      RETURN.
*    ENDIF.
*
*    DATA(lt_ordim_o_cond) = VALUE tt_ordim_o_cond( ).
*    DATA(lo_stock_fields) = NEW /scwm/cl_ui_stock_fields( ).
*
*    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<fs_data>).
*
*      DATA(ls_tmapstloc) = VALUE #( lt_tmapstloc[ plant = <fs_data>-werks
*                                                  lgpla = <fs_data>-lgpla ] OPTIONAL ).
*
*      DATA(ls_t333) = VALUE #( lt_scwmt333[ lgnum = ls_tmapstloc-lgnum
*                                            nlpla = ls_tmapstloc-lgpla  ] OPTIONAL ).
*
*      DATA(lv_matid) = lo_stock_fields->get_matid_by_no( iv_matnr = <fs_data>-matnr ).
*
*      IF lv_matid IS INITIAL.
*        "MESSAGE e101(yewm).
*        CONTINUE.
*      ENDIF.
*
*      APPEND VALUE #( matnr      = <fs_data>-matnr
*                      matid      = lv_matid
*                      lgnum      = ls_t333-lgnum
*                      nlpla      = ls_t333-nlpla
*                      procty     = ls_t333-procty
*                      start_date = iv_start_date
*                      end_date   = iv_end_date ) TO lt_ordim_o_cond.
*
*    ENDLOOP.
*
*    SELECT /scwm/ordim_o~matid,
*           /scwm/ordim_o~lgnum,
*           /scwm/ordim_o~nlpla,
*           /scwm/ordim_o~procty,
*           /scwm/ordim_o~created_at,
*      SUM( /scwm/ordim_o~vsolm ) AS vsolm
*      FROM /scwm/ordim_o
*      JOIN @lt_ordim_o_cond AS data ON data~matid  EQ /scwm/ordim_o~matid
*                                   AND data~lgnum  EQ /scwm/ordim_o~lgnum
*                                   AND data~nlpla  EQ /scwm/ordim_o~nlpla
*                                   AND data~procty EQ /scwm/ordim_o~procty
*     GROUP BY /scwm/ordim_o~matid,
*              /scwm/ordim_o~lgnum,
*              /scwm/ordim_o~nlpla,
*              /scwm/ordim_o~procty,
*              /scwm/ordim_o~created_at
*     ORDER BY /scwm/ordim_o~created_at
*      INTO TABLE @DATA(lt_ordim_o).
*
*    IF lt_ordim_o IS NOT INITIAL.
*
*      LOOP AT lt_ordim_o ASSIGNING FIELD-SYMBOL(<fs_ordim_o>) GROUP BY ( matid  = <fs_ordim_o>-matid
*                                                                         lgnum  = <fs_ordim_o>-lgnum
*                                                                         nlpla  = <fs_ordim_o>-nlpla
*                                                                         procty = <fs_ordim_o>-procty ).
*
*        DATA(ls_ordim_o_cond) = VALUE #( lt_ordim_o_cond[ matid  = <fs_ordim_o>-matid
*                                                          lgnum  = <fs_ordim_o>-lgnum
*                                                          nlpla  = <fs_ordim_o>-nlpla
*                                                          procty = <fs_ordim_o>-procty ] OPTIONAL ).
*
*        DATA(lv_created_at) = VALUE char19( ).
*
*        CALL FUNCTION 'CONVERSION_EXIT_TSTWH_OUTPUT'
*          EXPORTING
*            input  = <fs_ordim_o>-created_at
*          IMPORTING
*            output = lv_created_at.
*
*        DATA(lv_date) = |{ lv_created_at+6(4) }{ lv_created_at+3(2) }{ lv_created_at(2) }|.
*
*        IF iv_end_date LT lv_date.
*          MESSAGE w100(yewm) WITH lv_date INTO DATA(lv_message_date).
*          CONTINUE.
*        ENDIF.
*
*        APPEND INITIAL LINE TO et_data ASSIGNING FIELD-SYMBOL(<fs_export_data>).
*
*        LOOP AT GROUP <fs_ordim_o> ASSIGNING FIELD-SYMBOL(<fs_vsolm>).
*          IF ls_ordim_o_cond-start_date GT lv_date.
*            <fs_export_data>-open_qty_past += <fs_vsolm>-vsolm.
*          ELSE.
*            <fs_export_data>-open_qty_crnt += <fs_vsolm>-vsolm.
*          ENDIF.
*        ENDLOOP.
*
*        <fs_export_data>-lgpla = <fs_ordim_o>-nlpla.
*        <fs_export_data>-matnr = ls_ordim_o_cond-matnr.
*
*      ENDLOOP.


*      SELECT zewm_t0006~werks,
*             zewm_t0006~matnr,
*             zewm_t0006~lgpla,
*             SUM( zewm_t0006~menge_remaining ) AS menge
*        FROM zewm_t0006
*
*       INNER JOIN @it_data AS data ON data~matnr EQ zewm_t0006~matnr
*                                  AND data~lgpla EQ zewm_t0006~lgpla
*
*       WHERE zewm_t0006~werks = @iv_werks
*         AND menge_remaining  IS NOT INITIAL
*         AND zewm_t0006~andat LT @iv_start_date
*       GROUP BY zewm_t0006~werks, zewm_t0006~matnr,zewm_t0006~lgpla
*        INTO TABLE @DATA(lt_hzredm_past).

*      SELECT zewm_t0006~werks,
*             zewm_t0006~matnr,
*             zewm_t0006~lgpla,
*             SUM( zewm_t0006~menge_remaining ) AS menge
*        FROM zewm_t0006
*
*        INNER JOIN @it_data AS data ON data~matnr EQ zewm_t0006~matnr
*                                   AND data~lgpla EQ zewm_t0006~lgpla
*
*        WHERE zewm_t0006~werks = @iv_werks
*          AND menge_remaining  IS NOT INITIAL
*          AND zewm_t0006~andat GE @iv_start_date
*          AND zewm_t0006~andat LT @iv_end_date
*        GROUP BY zewm_t0006~werks, zewm_t0006~matnr,zewm_t0006~lgpla
*        INTO TABLE @DATA(lt_hzredm_current).
*
*      LOOP AT et_data ASSIGNING FIELD-SYMBOL(<fs_data_ex>).
*
*        <fs_data_ex>-ex_open_qty_crnt = VALUE #( lt_hzredm_current[ lgpla = <fs_data_ex>-lgpla
*                                                                    matnr = <fs_data_ex>-matnr ]-menge OPTIONAL ).
*
*        <fs_data_ex>-ex_open_qty_past = VALUE #( lt_hzredm_past[ lgpla = <fs_data_ex>-lgpla
*                                                                 matnr = <fs_data_ex>-matnr ]-menge OPTIONAL ).
*
*      ENDLOOP.

*    ENDIF.
*
*    SELECT zewm_t0006~werks,
*           zewm_t0006~matnr,
*           zewm_t0006~lgpla,
*           SUM( zewm_t0006~menge_remaining ) AS menge
*      FROM zewm_t0006
*
*     INNER JOIN @it_data AS data ON data~matnr EQ zewm_t0006~matnr
*                                AND data~lgpla EQ zewm_t0006~lgpla
*
*     WHERE zewm_t0006~werks = @iv_werks
*       AND menge_remaining  IS NOT INITIAL
*       AND zewm_t0006~andat LT @iv_start_date
*     GROUP BY zewm_t0006~werks, zewm_t0006~matnr,zewm_t0006~lgpla
*      INTO TABLE @DATA(lt_hzredm_past).
*
*    SELECT zewm_t0006~werks,
*           zewm_t0006~matnr,
*           zewm_t0006~lgpla,
*           SUM( zewm_t0006~menge_remaining ) AS menge
*      FROM zewm_t0006
*
*     INNER JOIN @it_data AS data ON data~matnr EQ zewm_t0006~matnr
*                                AND data~lgpla EQ zewm_t0006~lgpla
*
*     WHERE zewm_t0006~werks = @iv_werks
*       AND menge_remaining  IS NOT INITIAL
*       AND zewm_t0006~andat GE @iv_start_date
*       AND zewm_t0006~andat LT @iv_end_date
*     GROUP BY zewm_t0006~werks, zewm_t0006~matnr,zewm_t0006~lgpla
*     INTO TABLE @DATA(lt_hzredm_current).
*
*
*    SELECT *
*      FROM zpp_t0036
*     WHERE werks = @iv_werks
*      INTO TABLE @DATA(lt_stage_wh_determination).
*
*    LOOP AT et_data ASSIGNING FIELD-SYMBOL(<fs_data_ex>).
*
*      IF line_exists( lt_stage_wh_determination[ type = '03' ] ).
*
*        <fs_data_ex>-ex_open_qty_crnt = VALUE #( lt_hzredm_current[ lgpla = <fs_data_ex>-lgpla
*                                                                    matnr = <fs_data_ex>-matnr ]-menge OPTIONAL ).
*
*        <fs_data_ex>-ex_open_qty_past = VALUE #( lt_hzredm_past[ lgpla = <fs_data_ex>-lgpla
*                                                                 matnr = <fs_data_ex>-matnr ]-menge OPTIONAL ).
*      ELSE.
*        CONTINUE.
*      ENDIF.
*
*
*    ENDLOOP.
*
*    LOOP AT it_data ASSIGNING FIELD-SYMBOL(<fs_no_open_task>).
*
*      DATA(lv_matnr) = VALUE #( et_data[ matnr = <fs_no_open_task>-matnr ]-matnr OPTIONAL ).
*
*      IF lv_matnr IS NOT INITIAL.
*        CONTINUE.
*      ENDIF.
*
*
*
*      APPEND INITIAL LINE TO et_data ASSIGNING FIELD-SYMBOL(<fs_export_no_open_task>).
*
*      <fs_export_no_open_task>-lgpla = <fs_no_open_task>-lgpla.
*      <fs_export_no_open_task>-matnr = <fs_no_open_task>-matnr.
*
*      IF line_exists( lt_stage_wh_determination[ type = '03' ] ).
*        <fs_export_no_open_task>-ex_open_qty_crnt = VALUE #( lt_hzredm_current[ lgpla = <fs_no_open_task>-lgpla
*                                                                        matnr = <fs_no_open_task>-matnr ]-menge OPTIONAL ).
*
*        <fs_export_no_open_task>-ex_open_qty_past = VALUE #( lt_hzredm_past[ lgpla = <fs_no_open_task>-lgpla
*                                                                             matnr = <fs_no_open_task>-matnr ]-menge OPTIONAL ).
*      ENDIF.
*
*
*      IF <fs_export_no_open_task>-open_qty_crnt     IS INITIAL AND <fs_export_no_open_task>-open_qty_past    IS INITIAL
*      AND <fs_export_no_open_task>-ex_open_qty_crnt IS INITIAL AND <fs_export_no_open_task>-ex_open_qty_past IS INITIAL.
*        DELETE et_data INDEX sy-tabix.
*        CONTINUE.
*      ENDIF.
*
*    ENDLOOP.

  ENDMETHOD.


  METHOD GET_WH_NUMBER.
    SELECT SINGLE lgnum
      FROM /scwm/tmapstloc
     WHERE plant    EQ @iv_werks
       AND stge_loc EQ @iv_lgort
       AND logsys   EQ @mv_own_logical_system
      INTO @rv_wh_no.
  ENDMETHOD.


  METHOD HUHEADER_READ.

    CALL FUNCTION '/SCWM/HUHEADER_READ'
      EXPORTING
        iv_appl      = 'WME'
        iv_guid_hu   = iv_guid_hu
        iv_huident   = iv_huident
        iv_db_select = iv_db_select
        iv_nobuff    = iv_nobuff
        iv_lock      = iv_lock
      IMPORTING
        es_huheader  = es_huheader
        et_huref     = et_huref
        et_huident   = et_huident
        et_huheader  = et_huheader
      EXCEPTIONS
        not_found    = 1
        input        = 2
        error        = 3
        deleted      = 4
        OTHERS       = 5.
    IF sy-subrc <> 0.
      DATA(ls_error) =  convert_symessage2bapiret2( )-message.
    ENDIF.
  ENDMETHOD.


  METHOD HU_CREATE.

    scwm_cleanup( ).

    DATA(lo_stock_fields) = NEW /scwm/cl_ui_stock_fields( ).

    /scwm/cl_wm_packing=>get_instance( IMPORTING eo_instance = DATA(lo_wm_packıng) ).

    es_return = _hu_init( io_wm_pack = lo_wm_packıng
                          iv_procty  = COND #( WHEN iv_procty IS SUPPLIED THEN iv_procty
                                               ELSE 'Z340' )
                          iv_lgnum   = iv_lgnum  ).

    lo_wm_packıng->/scwm/if_pack_bas~create_hu( EXPORTING  iv_pmat    = lo_stock_fields->get_matid_by_no( iv_pmat )
                                                           i_location = CONV #( iv_lgpla )
                                                           iv_huident = iv_huident
                                                RECEIVING  es_huhdr   = es_hu_header
                                                EXCEPTIONS error      = 1
                                                           OTHERS     = 2 ).
    IF sy-subrc <> 0.
      lo_wm_packıng->go_log->get_last_message_complete( EXPORTING iv_msg_type = 'E'
                                                        IMPORTING ev_msg      = es_return ).
      RETURN.
    ENDIF.

    CHECK iv_commit EQ abap_true.

    es_return = _hu_save( iv_commit  = iv_commit
                          io_wm_pack = lo_wm_packing ).

    CHECK es_hu_header-huident IS NOT INITIAL AND es_return-type NE sc_message-types-error.

    MESSAGE s017(yewm) INTO DATA(lv_message).

    es_return = VALUE #( type       = sy-msgty
                         id         = sy-msgid
                         number     = sy-msgno
                         message    = lv_message
                         message_v1 = sy-msgv1
                         message_v2 = sy-msgv2
                         message_v3 = sy-msgv3
                         message_v4 = sy-msgv4 ).

  ENDMETHOD.


  METHOD HU_DELETE.

    scwm_cleanup( ).

    DATA(lo_stock_fields) = NEW /scwm/cl_ui_stock_fields( ).

    /scwm/cl_wm_packing=>get_instance( IMPORTING eo_instance = DATA(lo_wm_packıng) ).

    es_return = _hu_init( io_wm_pack = lo_wm_packıng
                          iv_procty  = COND #( WHEN iv_procty IS SUPPLIED THEN iv_procty
                                               ELSE 'Z340' )
                          iv_lgnum   = iv_lgnum  ).

    huheader_read( EXPORTING
                     iv_huident   = iv_huident
                   IMPORTING
                     es_huheader  = DATA(ls_hu_header)
                   EXCEPTIONS
                     not_found    = 1
                     input        = 2
                     error        = 3
                     deleted      = 4
                     OTHERS       = 5 ).
    IF sy-subrc <> 0.
      es_return-message =  convert_symessage2bapiret2( )-message.
      RETURN.
    ENDIF.

    lo_wm_packıng->/scwm/if_pack_bas~delete_hu( EXPORTING
                                                  iv_hu  = ls_hu_header-guid_hu
                                                EXCEPTIONS
                                                  error  = 1
                                                  OTHERS = 2 ).
    IF sy-subrc <> 0.
      lo_wm_packıng->go_log->get_last_message_complete( EXPORTING
                                                         iv_msg_type = 'E'
                                                       IMPORTING
                                                         ev_msg      = es_return  ).
      RETURN.
    ENDIF.

    CHECK iv_commit EQ abap_true.

    es_return = _hu_save( iv_commit  = iv_commit
                          io_wm_pack = lo_wm_packing ).

    MESSAGE s044(yewm) WITH iv_huident INTO DATA(lv_message_017).

    es_return = VALUE #( type    = sc_message-types-success
                         message = lv_message_017 ) .
  ENDMETHOD.


  METHOD HU_IDENTS_REMOVE.
    DATA:
      lo_hu_pack TYPE REF TO /scwm/cl_wm_packing,
      lt_ident   TYPE /scwm/tt_ident_int.


    /scwm/cl_tm=>cleanup( iv_lgnum   = iv_lgnum
                          iv_hu_appl = wmegc_huappl_wme ).

    CALL FUNCTION '/SCWM/TO_INIT_NEW'
      EXPORTING
        iv_lgnum = iv_lgnum.

    lo_hu_pack = NEW /scwm/cl_wm_packing( ).

    lo_hu_pack->init( EXPORTING  iv_lgnum = iv_lgnum
                      EXCEPTIONS error    = 1 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
      INTO DATA(lv_error_message).
      APPEND INITIAL LINE TO et_return ASSIGNING FIELD-SYMBOL(<fs_return>).
      <fs_return>-id         = sy-msgid.
      <fs_return>-number     = sy-msgno.
      <fs_return>-type       = sy-msgty.
      <fs_return>-message_v1 = sy-msgv1.
      <fs_return>-message_v2 = sy-msgv2.
      <fs_return>-message_v3 = sy-msgv3.
      <fs_return>-message_v4 = sy-msgv4.
      <fs_return>-message    = lv_error_message.

      RETURN.
    ENDIF.

    LOOP AT it_ident INTO DATA(ls_ident)
                     GROUP BY ( guid_hu = ls_ident-guid_hu )
                     ASSIGNING FIELD-SYMBOL(<fs_group>).

      CALL FUNCTION '/SCWM/HU_READ'
        EXPORTING
          iv_appl    = wmegc_huappl_wme
          iv_lgnum   = iv_lgnum
          iv_guid_hu = <fs_group>-guid_hu
        IMPORTING
          et_ident   = lt_ident
        EXCEPTIONS
          deleted    = 1
          not_found  = 2
          error      = 3
          OTHERS     = 4.

      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

      lo_hu_pack->get_hu( EXPORTING  iv_guid_hu = <fs_group>-guid_hu
                                     iv_lock    = abap_true
                          IMPORTING  es_huhdr   = DATA(ls_hu_header)
                          EXCEPTIONS not_found  = 1
                                     OTHERS     = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

      LOOP AT GROUP <fs_group> ASSIGNING FIELD-SYMBOL(<fs_member>).

        lo_hu_pack->/scwm/if_pack_bas~hu_ident_remove(
          EXPORTING
            iv_guid_hu = <fs_member>-guid_hu
            iv_idart   = <fs_member>-idart
          EXCEPTIONS
            error      = 1
            OTHERS     = 2
        ).
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
          INTO lv_error_message.
          APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
          <fs_return>-id         = sy-msgid.
          <fs_return>-number     = sy-msgno.
          <fs_return>-type       = sy-msgty.
          <fs_return>-message_v1 = sy-msgv1.
          <fs_return>-message_v2 = sy-msgv2.
          <fs_return>-message_v3 = sy-msgv3.
          <fs_return>-message_v4 = sy-msgv4.
          <fs_return>-message    = lv_error_message.

          CONTINUE.
        ENDIF.

      ENDLOOP.

      lo_hu_pack->/scwm/if_pack_bas~save(
        EXPORTING
          iv_commit = 'X'
          iv_wait   = 'X'
        EXCEPTIONS
          error     = 1
          OTHERS    = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD HU_IDENTS_SET.
    DATA:
      lo_hu_pack TYPE REF TO /scwm/cl_wm_packing,
      lt_ident   TYPE /scwm/tt_ident_int.


    /scwm/cl_tm=>cleanup( iv_lgnum   = iv_lgnum
                          iv_hu_appl = wmegc_huappl_wme ).

    CALL FUNCTION '/SCWM/TO_INIT_NEW'
      EXPORTING
        iv_lgnum = iv_lgnum.

    lo_hu_pack = NEW /scwm/cl_wm_packing( ).

    lo_hu_pack->init( EXPORTING  iv_lgnum = iv_lgnum
                      EXCEPTIONS error    = 1 ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
      WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
      INTO DATA(lv_error_message).
      APPEND INITIAL LINE TO et_return ASSIGNING FIELD-SYMBOL(<fs_return>).
      <fs_return>-id         = sy-msgid.
      <fs_return>-number     = sy-msgno.
      <fs_return>-type       = sy-msgty.
      <fs_return>-message_v1 = sy-msgv1.
      <fs_return>-message_v2 = sy-msgv2.
      <fs_return>-message_v3 = sy-msgv3.
      <fs_return>-message_v4 = sy-msgv4.
      <fs_return>-message    = lv_error_message.

      RETURN.
    ENDIF.

    LOOP AT it_ident INTO DATA(ls_ident)
                     GROUP BY ( guid_hu = ls_ident-guid_hu )
                     ASSIGNING FIELD-SYMBOL(<fs_group>).

      CALL FUNCTION '/SCWM/HU_READ'
        EXPORTING
          iv_appl    = wmegc_huappl_wme
          iv_lgnum   = iv_lgnum
          iv_guid_hu = <fs_group>-guid_hu
        IMPORTING
          et_ident   = lt_ident
        EXCEPTIONS
          deleted    = 1
          not_found  = 2
          error      = 3
          OTHERS     = 4.

      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

      lo_hu_pack->get_hu( EXPORTING  iv_guid_hu = <fs_group>-guid_hu
                                     iv_lock    = abap_true
                          IMPORTING  es_huhdr   = DATA(ls_hu_header)
                          EXCEPTIONS not_found  = 1
                                     OTHERS     = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

      LOOP AT GROUP <fs_group> ASSIGNING FIELD-SYMBOL(<fs_member>).

        lo_hu_pack->/scwm/if_pack_bas~hu_ident_set(
          EXPORTING
            iv_guid_hu = <fs_member>-guid_hu
            iv_huident = <fs_member>-huident
            iv_idart   = <fs_member>-idart
          EXCEPTIONS
            error      = 1
            OTHERS     = 2 ).
        IF sy-subrc <> 0.
          MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
          INTO lv_error_message.
          APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
          <fs_return>-id         = sy-msgid.
          <fs_return>-number     = sy-msgno.
          <fs_return>-type       = sy-msgty.
          <fs_return>-message_v1 = sy-msgv1.
          <fs_return>-message_v2 = sy-msgv2.
          <fs_return>-message_v3 = sy-msgv3.
          <fs_return>-message_v4 = sy-msgv4.
          <fs_return>-message    = lv_error_message.

          CONTINUE.
        ENDIF.

      ENDLOOP.

      lo_hu_pack->/scwm/if_pack_bas~save(
        EXPORTING
          iv_commit = 'X'
          iv_wait   = 'X'
        EXCEPTIONS
          error     = 1
          OTHERS    = 2 ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
        INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-number     = sy-msgno.
        <fs_return>-type       = sy-msgty.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.

        CONTINUE.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD HU_READ.
    CLEAR:ev_mix, es_huhdr, et_huhdr,
          et_ident, et_huref,et_huref,
          et_hutree, et_huitm.
    CALL FUNCTION '/SCWM/HU_READ'
      EXPORTING
        iv_appl      = 'WME'
        iv_db_select = iv_db_select
        iv_top       = iv_top
        iv_lock      = iv_lock
        iv_mat_cum   = iv_mat_cum
        iv_guid_hu   = iv_guid_hu
        iv_lgnum     = iv_lgnum
        iv_huident   = iv_huident
      IMPORTING
        ev_mix       = ev_mix
        es_huhdr     = es_huhdr
        et_huhdr     = et_huhdr
        et_ident     = et_ident
        et_huref     = et_huref
        et_hutree    = et_hutree
        et_huitm     = et_huitm
      EXCEPTIONS
        deleted      = 1
        not_found    = 2
        error        = 3
        OTHERS       = 4.
    IF sy-subrc <> 0.
*      CASE sy-subrc.
*        WHEN 1.
*          RAISE deleted.
*        WHEN 2.
*          RAISE not_found.
*        WHEN 3.
*          RAISE error.
*        WHEN OTHERS.
*      ENDCASE.
    ENDIF.
  ENDMETHOD.


  METHOD HU_READ_WITH_EXCEPTIONS.
    CLEAR:ev_mix, es_huhdr, et_huhdr,
          et_ident, et_huref,et_huref,
          et_hutree, et_huitm.
    CALL FUNCTION '/SCWM/HU_READ'
      EXPORTING
        iv_appl      = 'WME'
        iv_db_select = iv_db_select
        iv_top       = iv_top
        iv_lock      = iv_lock
        iv_mat_cum   = iv_mat_cum
        iv_guid_hu   = iv_guid_hu
        iv_lgnum     = iv_lgnum
        iv_huident   = iv_huident
      IMPORTING
        ev_mix       = ev_mix
        es_huhdr     = es_huhdr
        et_huhdr     = et_huhdr
        et_ident     = et_ident
        et_huref     = et_huref
        et_hutree    = et_hutree
        et_huitm     = et_huitm
      EXCEPTIONS
        deleted      = 1
        not_found    = 2
        error        = 3
        OTHERS       = 4.
    IF sy-subrc <> 0.
      CASE sy-subrc.
        WHEN 1.
          RAISE deleted.
        WHEN 2.
          RAISE not_found.
        WHEN 3.
          RAISE error.
        WHEN OTHERS.
      ENDCASE.
    ENDIF.
  ENDMETHOD.


  METHOD IS_PROD_ORDER_RELEATED_WH.

    DATA(ls_order_objects) = VALUE bapi_pi_order_objects( header    = abap_true
                                                          positions = abap_true ).

    _bapi_procord_get_detail( EXPORTING
                                iv_number        =  iv_prod_order
                                is_order_objects =  ls_order_objects
                              IMPORTING
                                es_return        = DATA(ls_return)
                                et_position      = DATA(lt_positions)
                                et_header        = DATA(lt_header) ).

    IF ls_return-type EQ sc_message-types-error.
      rs_message = CORRESPONDING #( ls_return ).
      RETURN.
    ENDIF.

    DATA(lv_erpwhnum) = wmewhnum_to_erpwhnum( iv_erplogsys = get_own_logical_system( )
                                              iv_whnumerp  = CONV #( iv_lgnum ) ).

    DATA(ls_position) = VALUE #( lt_positions[ order_number = iv_prod_order ] OPTIONAL ).

    SELECT COUNT(*)
      FROM t320
     WHERE werks = @ls_position-plan_plant
       AND lgort = @ls_position-storage_location
       AND lgnum = @lv_erpwhnum.
    IF sy-subrc NE 0.
      MESSAGE e021(yewm) WITH iv_prod_order INTO DATA(lv_message_021).
      rs_message = VALUE #( type       = sc_message-types-error
                            id         = sc_message-message_class
                            number     = '021'
                            message    = lv_message_021
                            message_v1 = iv_prod_order ).
    ENDIF.

  ENDMETHOD.


  METHOD PACK_HU.

    scwm_cleanup( ).

    SELECT SINGLE guid_hu                               "#EC CI_NOORDER
      FROM /scwm/huhdr
     WHERE lgnum   = @iv_lgnum
       AND huident = @iv_dst_hu
      INTO @DATA(lv_dst_guid_hu).
    IF sy-subrc IS NOT INITIAL.
      IF iv_queue EQ abap_true.
        MESSAGE e075(yewm) WITH 'DESTINATION_HUIDENT'.
      ELSE.
        MESSAGE e075(yewm) WITH 'DESTINATION_HUIDENT' INTO DATA(lv_error_message).
        APPEND INITIAL LINE TO et_return ASSIGNING FIELD-SYMBOL(<fs_return>).
        <fs_return>-id         = sy-msgid.
        <fs_return>-type       = sy-msgty.
        <fs_return>-number     = sy-msgno.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.
        RETURN.
      ENDIF.
    ENDIF.

    SELECT SINGLE guid_hu                               "#EC CI_NOORDER
      FROM /scwm/huhdr
     WHERE lgnum   = @iv_lgnum
       AND huident = @iv_src_hu
      INTO @DATA(lv_src_guid_hu).
    IF sy-subrc IS NOT INITIAL.
      IF iv_queue EQ abap_true.
        MESSAGE e075(yewm) WITH 'SOURCE_HUIDENT'.
      ELSE.
        MESSAGE e075(yewm) WITH 'SOURCE_HUIDENT' INTO lv_error_message.
        APPEND INITIAL LINE TO et_return ASSIGNING <fs_return>.
        <fs_return>-id         = sy-msgid.
        <fs_return>-type       = sy-msgty.
        <fs_return>-number     = sy-msgno.
        <fs_return>-message_v1 = sy-msgv1.
        <fs_return>-message_v2 = sy-msgv2.
        <fs_return>-message_v3 = sy-msgv3.
        <fs_return>-message_v4 = sy-msgv4.
        <fs_return>-message    = lv_error_message.
        RETURN.
      ENDIF.
    ENDIF.

    CALL FUNCTION '/SCWM/TO_INIT_NEW'
      EXPORTING
        iv_lgnum = iv_lgnum.

*    /scwm/cl_wm_packing=>set_global_fields( iv_lgnum = iv_lgnum ).
    /scwm/cl_wm_packing=>get_instance( IMPORTING eo_instance = DATA(lo_wm_pack) ).

    lo_wm_pack->init( EXPORTING  iv_lgnum               = iv_lgnum
                                 iv_procty              = iv_procty
                                 iv_execute_whr_cleanup = 'X'
                      EXCEPTIONS error                  = 1
                                 OTHERS                 = 2 ).
    IF sy-subrc <> 0.
      IF iv_queue EQ abap_true.
        TRY.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          CATCH cx_root.
            lo_wm_pack->go_log->get_last_message_complete( IMPORTING ev_msg = DATA(ls_return) ).
            MESSAGE ID ls_return-id TYPE ls_return-type NUMBER ls_return-number
            WITH ls_return-message_v1 ls_return-message_v2 ls_return-message_v3 ls_return-message_v4.
        ENDTRY.
      ELSE.
        et_return = lo_wm_pack->go_log->get_prot( ).
        DELETE et_return WHERE type CA 'SWI'.
        RETURN.
      ENDIF.
    ENDIF.

    lo_wm_pack->/scwm/if_pack_bas~pack_hu(
      EXPORTING
        iv_source_hu = lv_src_guid_hu
        iv_dest_hu   = lv_dst_guid_hu
*       iv_row       = iv_row
      EXCEPTIONS
        error        = 1
        OTHERS       = 2
    ).
    IF sy-subrc IS NOT INITIAL.
      IF iv_queue EQ abap_true.
        TRY.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          CATCH cx_root.
            lo_wm_pack->go_log->get_last_message_complete( IMPORTING ev_msg = ls_return ).
            MESSAGE ID ls_return-id TYPE ls_return-type NUMBER ls_return-number
            WITH ls_return-message_v1 ls_return-message_v2 ls_return-message_v3 ls_return-message_v4.
        ENDTRY.
      ELSE.
        et_return = lo_wm_pack->go_log->get_prot( ).
        DELETE et_return WHERE type CA 'SWI'.
        RETURN.
      ENDIF.
    ENDIF.

    lo_wm_pack->save( EXPORTING  iv_commit = abap_true
                                 iv_wait   = abap_true
                      EXCEPTIONS error     = 1
                                 OTHERS    = 2 ).
    IF sy-subrc <> 0.
      IF iv_queue EQ abap_true.
        TRY.
            MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
          CATCH cx_root.
            lo_wm_pack->go_log->get_last_message_complete( IMPORTING ev_msg = ls_return ).
            MESSAGE ID ls_return-id TYPE ls_return-type NUMBER ls_return-number
            WITH ls_return-message_v1 ls_return-message_v2 ls_return-message_v3 ls_return-message_v4.
        ENDTRY.
      ELSE.
        et_return = lo_wm_pack->go_log->get_prot( ).
        DELETE et_return WHERE type CA 'SWI'.
        RETURN.
      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD PACK_STOCK.

    es_return = _check_pack_stock_mand_fields( is_pack_stock ).

    CHECK NOT es_return-type = sc_message-types-error.

    IF is_pack_stock-drum EQ abap_true.
      DATA(lv_pmat) =  _get_pmat_const_4_pack( ).
    ENDIF.

    hu_create( EXPORTING
                 iv_pmat      = COND #( WHEN is_pack_stock-drum IS NOT INITIAL THEN lv_pmat ELSE is_pack_stock-pmat )
                 iv_lgnum     = is_pack_stock-lgnum
                 iv_lgpla     = is_pack_stock-dest_lgpla
                 iv_commit    = abap_true
                 iv_procty    = is_pack_stock-procty
                 iv_huident   = is_pack_stock-huident
               IMPORTING
                 es_return    = es_return
                 es_hu_header = DATA(ls_hu_header) ).

    ev_handling_unit = ls_hu_header-huident.

    CHECK es_return-type NE sc_message-types-error.

    repack_stock( EXPORTING
                   iv_src_lgpla          = is_pack_stock-src_lgpla
                   iv_lgnum              = is_pack_stock-lgnum
                   iv_quan               = is_pack_stock-quan-quan
                   iv_charg              = is_pack_stock-charg
                   iv_matnr              = is_pack_stock-matnr
                   iv_dest_handling_unit = ls_hu_header-huident
                   iv_unit               = is_pack_stock-quan-unit
                   iv_procty             = is_pack_stock-procty
                 IMPORTING
                   es_return             = es_return ).
*
*    CHECK is_pack_stock-print EQ abap_true.
*
*    DATA(ls_pack_stock) = is_pack_stock.
*    ls_pack_stock-huident = ev_handling_unit.
*    ls_pack_stock-drum    = abap_true.
*
*    DATA(ls_printer) = VALUE zpp_st0060( ).
*
*    _print_domestic_label(
*        is_pack_stock = ls_pack_stock
*        iv_printer    = iv_printer ).

  ENDMETHOD.


  METHOD PRD_EWM_GI.

*    DATA(lo_get_pyhsical_stock) = NEW /scwm/cl_mon_stock( me->sv_lgnum ).
*    DATA(lo_stock_fields)       = NEW /scwm/cl_ui_stock_fields( ).
*
*    lo_get_pyhsical_stock->get_physical_stock(
*      EXPORTING
*        it_charg_r        = it_charg_r
*        it_lgpla_r        = it_lgpla_r
*        it_matnr_r        = it_matnr_r
*        it_huident_r      = it_huident_r
*      IMPORTING
*        et_stock_mon      = DATA(lt_stock_mon)
*        ev_error          = DATA(lv_error)  ).
*
*    IF lt_stock_mon IS INITIAL OR lv_error IS NOT INITIAL.
*      MESSAGE e001(yewm) INTO DATA(lv_message_001)."stok bulunamadı
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '001'
*                      message    = lv_message_001 ) TO rt_return.
*      RETURN.
*    ENDIF.
*
*    me->_bapi_procord_get_detail(
*      EXPORTING
*        iv_number        = iv_prod_order
*        is_order_objects = VALUE #( components = abap_true )
*      IMPORTING
*        es_return        = DATA(ls_return)
*        et_component     = DATA(lt_component)  ).
*
*    me->_get_referance_doc_info( EXPORTING
*                                   it_matnr_r    = it_matnr_r
*                                   iv_prod_order = iv_prod_order
*                                 IMPORTING
*                                   et_headers    = DATA(lt_dlv_headers)
*                                   et_items      = DATA(lt_dlv_items) ).
*
*    SELECT DISTINCT /scwm/tcat~cat,
*                    /scwm/tcat~lgnum,
*                    /scwm/tcat~catlocn
*
*      FROM @lt_stock_mon AS stock_mon ##ITAB_KEY_IN_SELECT
*
*      INNER JOIN /scwm/tcat ON /scwm/tcat~lgnum EQ stock_mon~lgnum AND "#EC CI_BUFFJOIN
*                               /scwm/tcat~cat   EQ stock_mon~cat
*
*      INTO TABLE @DATA(lt_tcat).
*
*    DATA(lv_total_mon_quan) = REDUCE #( INIT x = 0
*                                        FOR ls_stock_mon IN lt_stock_mon  NEXT
*                                        x = x + ls_stock_mon-quan ).
*
*    IF lv_total_mon_quan LT iv_quan.
*      MESSAGE e007(yewm) INTO DATA(lv_message_007) WITH lv_total_mon_quan.
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '007'
*                      message_v1 = lv_total_mon_quan
*                      message    = lv_message_007 ) TO rt_return.
*      RETURN.
*    ENDIF.
*
*    IF iv_grund IS NOT INITIAL.
*      SELECT SINGLE grund                               "#EC CI_NOORDER
*        FROM t157d
*       WHERE bwart = @iv_movement_type
*         AND grund = @iv_grund
*        INTO @DATA(lv_grund).
*    ENDIF.
*
*    DATA(lt_gmitem)         = VALUE me->ty_t_gm_item( ).
*    DATA(lt_gm_item_create) = VALUE me->ty_t_bapi_gm_item_create( ).
*    DATA(lv_total_quan)     = VALUE /scwm/de_avlquan( ).
*    DATA(lv_quan)           = iv_quan.
*    LOOP AT lt_stock_mon ASSIGNING FIELD-SYMBOL(<fs_mon_stock>).
*
*      IF lv_total_quan >= lv_quan.
*        EXIT.
*      ENDIF.
*
*      DATA(lv_add_quan) = COND /scwm/de_avlquan( WHEN lv_total_quan + <fs_mon_stock>-quan > lv_quan
*                                                 THEN lv_quan - lv_total_quan
*                                                 ELSE <fs_mon_stock>-quan ).
*
*      lv_total_quan += lv_add_quan.
*
*      DATA(ls_dlv_items) = VALUE #( lt_dlv_items[ docid = VALUE #( lt_dlv_headers[ 1 ]-docid OPTIONAL ) ] OPTIONAL ).
*
*      APPEND VALUE #( rdoccat    = ls_dlv_items-doccat
*                      rdocid     = ls_dlv_items-docid
*                      ritmid     = ls_dlv_items-itemid
*
*                      source_s   = VALUE #( cat      = <fs_mon_stock>-cat
*                                            owner    = <fs_mon_stock>-entitled
*                                            entitled = <fs_mon_stock>-entitled
*                                            batchid  = <fs_mon_stock>-batchid )
*
*                      loc        = VALUE #( lgpla    = <fs_mon_stock>-lgpla
*                                            lgtyp    = <fs_mon_stock>-lgtyp )
*
*                      huident    = <fs_mon_stock>-huident
*                      guid_hu    = <fs_mon_stock>-guid_parent
*                      prod_order = iv_prod_order
*                      matnr      = <fs_mon_stock>-matnr
*
*                      t_quan     = VALUE #( ( unit = <fs_mon_stock>-meins
*                                              quan = COND #( WHEN <fs_mon_stock>-quan >= lv_quan
*                                                             THEN lv_quan
*                                                             ELSE <fs_mon_stock>-quan ) ) )      ) TO lt_gmitem.
*
*      DATA(ls_component) = VALUE #( lt_component[ material = <fs_mon_stock>-matnr ] OPTIONAL ).
*      DATA(lv_catlocn)   = VALUE #( lt_tcat[ lgnum = <fs_mon_stock>-lgnum cat = <fs_mon_stock>-cat ]-catlocn OPTIONAL ).
*
*      IF lv_catlocn NE 'FF'.
*        APPEND VALUE #( type       = sc_message-types-error
*                        id         = sc_message-message_class
*                        number     = '006' ) TO rt_return.
*        RETURN.
*      ENDIF.
*
*      DATA(ls_item_refdoc) = VALUE #( ls_dlv_items-refdoc[ 1 ] OPTIONAL ).
*
*
*      APPEND VALUE #( reserv_no  = ls_item_refdoc-refdocno
*                      res_item   = ls_item_refdoc-refitemno
*
*                      material   = <fs_mon_stock>-matnr
*                      batch      = lo_stock_fields->get_batchno_by_id( <fs_mon_stock>-batchid )
*                      plant      = ls_component-prod_plant
*                      stge_loc   = ls_component-storage_location
*                      stck_type  = lv_catlocn
*                      move_type  = iv_movement_type
*                      entry_qnt  = COND #( WHEN <fs_mon_stock>-quan >= lv_quan
*                                           THEN lv_quan
*                                           ELSE <fs_mon_stock>-quan )
*                      entry_uom  = <fs_mon_stock>-meins
*                      orderid    = iv_prod_order
*                      move_reas  = COND #( WHEN iv_grund IS NOT INITIAL THEN lv_grund )  ) TO lt_gm_item_create.
*
*    ENDLOOP.
*
*    IF lt_gm_item_create IS INITIAL OR lt_gmitem IS INITIAL.
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '006' ) TO rt_return.
*      RETURN.
*    ENDIF.
*
*    rt_return = me->_production_consumption( iv_lgnum               = iv_lgnum
*                                             iv_gm_code             = iv_gm_code
*                                             it_ewm_gm_item         = lt_gmitem
*                                             it_erp_gm_item_create  = lt_gm_item_create
*                                             iv_pstng_date          = iv_pstng_date
*                                             iv_header_txt          = iv_header_txt   ).

  ENDMETHOD.


  METHOD REPACK_STOCK.

    scwm_cleanup( ).

    DATA(lo_ui_stock_fields) = NEW /scwm/cl_ui_stock_fields( ).

    check_lgpla(  EXPORTING
                   iv_lgnum    = iv_lgnum
                   iv_lgpla    = iv_src_lgpla
                 IMPORTING
                   es_lagp     = DATA(ls_lagp)
                   ev_message  = DATA(lv_lpgpla_message) ).
    IF lv_lpgpla_message IS NOT INITIAL.
      es_return = VALUE #( message    = lv_lpgpla_message
                           type       = sc_message-types-error ).
      RETURN.
    ENDIF.

    DATA(lv_matid) = lo_ui_stock_fields->get_matid_by_no( iv_matnr ).

    SELECT SINGLE quan,
                  guid_stock
      FROM /scwm/aqua
     WHERE charg  = @iv_charg
       AND lgnum  = @iv_lgnum
       AND lgpla  = @iv_src_lgpla
       AND matid  = @lv_matid
       AND lgtyp  = @ls_lagp-lgtyp
      INTO @DATA(ls_aqua).

    IF iv_quan GT ls_aqua-quan.
      MESSAGE e038(yewm) WITH iv_quan ls_aqua-quan INTO DATA(lv_quan_message).
      es_return = VALUE #( message    = lv_quan_message
                           type       = sc_message-types-error
                           id         = sc_message-message_class
                           number     = '038'
                           message_v1 = iv_quan
                           message_v2 = ls_aqua-quan ).
      RETURN.
    ENDIF.

    SELECT SINGLE guid_hu                               "#EC CI_NOORDER
      FROM /scwm/huhdr
     WHERE lgnum   = @iv_lgnum
       AND huident = @iv_dest_handling_unit
      INTO @DATA(lv_guid_hu).

    CALL FUNCTION '/SCWM/TO_INIT_NEW'
      EXPORTING
        iv_lgnum = iv_lgnum.

*    /scwm/cl_wm_packing=>set_global_fields( iv_lgnum = iv_lgnum ).
    /scwm/cl_wm_packing=>get_instance(  IMPORTING eo_instance = DATA(lo_wm_pack) ).

    lo_wm_pack->init( EXPORTING
                        iv_lgnum               = iv_lgnum
                        iv_procty              = COND #( WHEN iv_procty IS SUPPLIED THEN iv_procty
                                                         ELSE 'Z340')
                        iv_execute_whr_cleanup = 'X'
                      EXCEPTIONS
                        error                  = 1
                        OTHERS                 = 2 ).
    IF sy-subrc <> 0.
      lo_wm_pack->go_log->get_last_message_complete( EXPORTING
                                                       iv_msg_type = 'E'
                                                     IMPORTING
                                                       ev_msg      = es_return ).
      RETURN.
    ENDIF.

    lo_wm_pack->get_hu( EXPORTING
                          iv_guid_hu = ls_lagp-guid_hu
                          iv_lock    = abap_true
                        IMPORTING
                          es_huhdr   = DATA(ls_hu_header)
                          et_huitm   = DATA(lt_huitm)
                        EXCEPTIONS
                          not_found  = 1
                          OTHERS     = 2 ).

    lo_wm_pack->repack_stock( EXPORTING
                                iv_dest_hu    = lv_guid_hu
                                iv_source_hu  = ls_lagp-guid_hu
                                iv_stock_guid = ls_aqua-guid_stock
                                is_quantity   = VALUE #( quan = iv_quan unit = iv_unit )
                              IMPORTING
                                es_quantity   =  DATA(ls_quantity)
                              EXCEPTIONS
                                error         = 1
                                OTHERS        = 2 ).

    IF sy-subrc <> 0.
      lo_wm_pack->go_log->get_last_message_complete( EXPORTING iv_msg_type = 'E'
                                                     IMPORTING ev_msg      = es_return ).
      RETURN.
    ENDIF.

    lo_wm_pack->save( EXPORTING iv_commit = abap_true
                                iv_wait   = abap_true
                      EXCEPTIONS
                        error     = 1
                        OTHERS    = 2 ).
    IF sy-subrc <> 0.
      lo_wm_pack->go_log->get_last_message_complete( EXPORTING iv_msg_type = 'E'
                                                     IMPORTING ev_msg      = es_return ).
      RETURN.
    ENDIF.

    DATA(lt_bapiret_tab)  = lo_wm_pack->go_log->get_prot( )."""""debug check""""
  ENDMETHOD.


  METHOD SCWM_CLEANUP.
    /scwm/cl_tm=>cleanup( ).
  ENDMETHOD.


  METHOD SCWM_GET_LIST_PMAT.
    DATA(lo_pmat_hutyp_data) = /scwm/cl_rf_mfg_rcv=>get_instance( ).

    lo_pmat_hutyp_data->get_list_pmat_hutyp( EXPORTING
                                               is_mfg_rcv_hu = is_mfg_rcv_hu
                                               is_mfg_rcv_wc = is_mfg_rcv_wc
                                             IMPORTING
                                               et_list_pmat  = et_list_pmat
                                               et_list_hutyp = et_list_hutyp ).
  ENDMETHOD.


  METHOD SCWM_HU_SELECT_GEN.

    scwm_cleanup( ).

    CALL FUNCTION '/SCWM/HU_SELECT_GEN'
      EXPORTING
        iv_lgnum      = me->sv_lgnum
        ir_pmat       = it_pack_mat
        ir_huident    = ir_handling_unit
      IMPORTING
        et_bapiret    = et_return
        e_rc_severity = ev_rc_severity
        et_huhdr      = et_huhdr
        et_guid_hu    = et_guid_hu
      EXCEPTIONS
        wrong_input   = 1
        not_possible  = 2
        error         = 3
        OTHERS        = 4.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDMETHOD.


  METHOD SCWM_RESOURCE_MEMORY.
    CALL FUNCTION '/SCWM/RSRC_RESOURCE_MEMORY'
      EXPORTING
        iv_uname = iv_uname
      CHANGING
        cs_rsrc  = rs_rsrc.
  ENDMETHOD.


  METHOD SCWM_TO_CREATE.
    CALL FUNCTION '/SCWM/TO_CREATE'
      EXPORTING
        iv_lgnum         = iv_lgnum
        iv_update_task   = iv_update_task
        iv_commit_work   = iv_commit_work
        iv_wtcode        = iv_wtcode
        iv_bname         = iv_bname
        is_rfc_queue     = is_rfc_queue
        it_create        = it_create
        it_create_exc    = it_create_exc
        iv_processor_det = iv_processor_det
      IMPORTING
        ev_tanum         = ev_tanum
        et_ltap_vb       = et_ltap_vb
        et_serid         = et_serid
        et_bapiret       = et_bapiret
        ev_severity      = ev_severity.
  ENDMETHOD.


  METHOD SCWM_WAVE_CREATE_EXT.
    _scwm_wave_cleanup( me->sv_lgnum ).
    CALL FUNCTION '/SCWM/WAVE_CREATE_EXT'
      EXPORTING
        iv_lgnum       = iv_lgnum
        iv_rdoccat     = /scdl/if_dl_doc_c=>sc_doccat_out_prd
        it_wave_create = it_wave_create
      IMPORTING
        et_wavehdr     = et_wavehdr
        et_bapiret     = et_bapiret
        ev_severity    = ev_severity.
  ENDMETHOD.


  METHOD SCWM_WAVE_ITEMS_UNASSIGN.

    /scwm/cl_log=>get_instance( IMPORTING eo_instance = DATA(lo_log) ).
    lo_log->init( ).

    me->_scwm_wave_cleanup( ).

    CALL FUNCTION '/SCWM/WAVE_ITEMS_UNASSIGN'
      EXPORTING
        io_log                = lo_log
        it_wave_unass         = it_wave_unassign
        iv_check_optimization = abap_true
      IMPORTING
        et_itm_unass          = et_itm_unass
        et_wavehdr            = et_wavehdr
        et_waveitm            = et_waveitm
        et_dlv_header         = et_dlv_header
        et_dlv_item           = et_dlv_item
        et_bapiret            = et_bapiret
        ev_severity           = ev_severity.

  ENDMETHOD.


  METHOD SCWM_WAVE_SAVE.
    CALL FUNCTION '/SCWM/WAVE_SAVE'
      EXPORTING
        iv_update_task = 'X'
        iv_commit_work = abap_true
      IMPORTING
        et_bapiret     = rt_wave_save_bapiret.
  ENDMETHOD.


  METHOD SHRINK_CONSUMPTION.

*    CLEAR: es_gm_head_ret, et_return.
*
*    DATA(ls_ewm_gm_item) = VALUE ty_gm_create( ).
*    DATA(ls_erp_gm_item) = VALUE ty_bapi_gm_item_create( ).
*
*    DATA(lv_lgnum) = get_wh_number( iv_werks = is_shrink_consumption-werks
*                                    iv_lgort = is_shrink_consumption-lgort ).
*
*    DATA(lo_get_pyhsical_stock) = NEW /scwm/cl_mon_stock( lv_lgnum ).
*    DATA(lo_stock_fields)       = NEW /scwm/cl_ui_stock_fields( ).
*
*    hu_read( EXPORTING iv_lgnum     = lv_lgnum
*                       iv_huident   = is_shrink_consumption-huident
*             IMPORTING et_huitm     = DATA(lt_hu_items) ).
*
*
*
*    lo_get_pyhsical_stock->get_available_stock( EXPORTING
*                                                 it_charg_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
*                                                                            option = sc_range-option-wmegc_option_eq
*                                                                            low    = is_shrink_consumption-charg ) )
*
*                                                 it_lgpla_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
*                                                                            option = sc_range-option-wmegc_option_eq
*                                                                            low    = is_shrink_consumption-lgpla ) )
*
*                                                 it_matnr_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
*                                                                            option = sc_range-option-wmegc_option_eq
*                                                                            low    = is_shrink_consumption-idnrk ) )
*
*                                                 it_cat_r      = VALUE #( FOR ls_huitem
*                                                                           IN lt_hu_items ( sign   = sc_range-sign-wmegc_sign_inclusive
*                                                                                            option = sc_range-option-wmegc_option_eq
*                                                                                            low    = ls_huitem-cat ) )
*
*                                                 it_huident_r  = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
*                                                                            option = sc_range-option-wmegc_option_eq
*                                                                            low    = is_shrink_consumption-huident ) )
*
*                                               importing
*                                                 et_stock_mon  = DATA(lt_stock_mon)
*                                                 ev_error      = DATA(lv_error)  ).
*
*
*
*    IF lt_stock_mon IS INITIAL OR lv_error IS NOT INITIAL.
*      MESSAGE e001(yewm) INTO DATA(lv_message_001).
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '001'
*                      message    = lv_message_001 ) TO et_return.
*      RETURN.
*    ENDIF.
*
*
*    LOOP AT lt_stock_mon ASSIGNING FIELD-SYMBOL(<fs_stock_mon>).
*
*      hu_read( EXPORTING
*                iv_lgnum     = <fs_stock_mon>-lgnum
*                iv_guid_hu   = <fs_stock_mon>-guid_parent
*                iv_huident   = <fs_stock_mon>-huident
*              IMPORTING
*                es_huhdr     = DATA(ls_hu_hdr) ).
*    ENDLOOP.
*
*
*    DATA(ls_stock_mon) = VALUE #( lt_stock_mon[ charg = is_shrink_consumption-charg ] OPTIONAL ).
*
*    IF ls_stock_mon-quan LT is_shrink_consumption-quan.
*
*      MESSAGE e038(yewm) INTO DATA(lv_message_038).
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '038'
*                      message_v1 = ls_stock_mon-quan
*                      message_v2 = is_shrink_consumption-quan
*                      message    = lv_message_038 ) TO et_return.
*      RETURN.
*    ENDIF.
*
*
*
**    IF is_shrink_consumption-grund IS NOT INITIAL.
**      DATA(lv_grund) =  _check_grund( is_shrink_consumption-grund ).
**    ENDIF.
*
*
*    DATA(ls_erp_stock_type) =  me->_get_erp_stock_type( iv_lgnum = lv_lgnum
*                                                        iv_cat   = ls_stock_mon-cat ).
*
*
*    IF ls_erp_stock_type-catlocn NE 'FF'.
*
*      MESSAGE e038(yewm) INTO DATA(lv_message_006).
*      APPEND VALUE #( type       = sc_message-types-error
*                      id         = sc_message-message_class
*                      number     = '006'
*                      message    = lv_message_006 ) TO et_return.
*      RETURN.
*    ENDIF.
*
*
*    ls_ewm_gm_item = VALUE #( huident    = ls_stock_mon-huident
*                              guid_hu    = ls_stock_mon-guid_parent
*
*                              source_s   = VALUE #( cat      = ls_stock_mon-cat
*                                                    owner    = ls_stock_mon-entitled
*                                                    entitled = ls_stock_mon-entitled
*                                                    batchid  = ls_stock_mon-batchid )
*
*                              loc        = VALUE #( lgpla    = ls_stock_mon-lgpla
*                                                    lgtyp    = ls_stock_mon-lgtyp )
*
*                              prod_order = is_shrink_consumption-aufnr
*                              matnr      = ls_stock_mon-matnr
*
*                              t_quan     = VALUE #( ( unit = ls_stock_mon-meins
*                                                      quan = is_shrink_consumption-quan ) )   ).
*
*
*
*    ls_erp_gm_item =  VALUE #( material   = ls_stock_mon-matnr
*                               batch      = lo_stock_fields->get_batchno_by_id( ls_stock_mon-batchid )
*                               plant      = is_shrink_consumption-werks
*                               stge_loc   = is_shrink_consumption-lgort
*                               stck_type  = ls_erp_stock_type-catlocn
*                               move_type  = is_shrink_consumption-bwart
*                               entry_qnt  = is_shrink_consumption-quan
*                               entry_uom  = is_shrink_consumption-unit
*                               orderid    = is_shrink_consumption-aufnr
*                               move_reas  = is_shrink_consumption-grund
*                               costcenter = is_shrink_consumption-kostl ).
*
*
*    """"""
*
*    me->_ewm_gm_create( EXPORTING
*                         iv_lgnum   = lv_lgnum
*                         iv_procty  = 'Y220'
*                         it_gm_item = VALUE #( (  ls_ewm_gm_item ) )
*                       IMPORTING
*                         et_return  = DATA(lt_return_gm_create)
*                         ev_tanum   = DATA(lv_tanum)
*                         et_gmitem  = DATA(lt_gmitem)
*                         et_results = DATA(lt_results) ).
*
*    et_return = lt_return_gm_create.
*
*    LOOP AT lt_return_gm_create TRANSPORTING NO FIELDS WHERE type CA sc_message-types-error_all.
*      RETURN.
*    ENDLOOP.
*
*    me->_erp_gm_create( EXPORTING
*                          iv_lgnum          = lv_lgnum
*                          iv_tanum          = lv_tanum
*                          it_goodsmvt_items = VALUE #( ( ls_erp_gm_item ) )
*                          iv_gm_code        = '03'
*                          iv_pstng_date     = is_shrink_consumption-posting_date
*                          iv_header_txt     = is_shrink_consumption-header_txt
*                        IMPORTING
*                          es_gm_headret     = es_gm_head_ret
*                          et_return         = DATA(lt_return_bapi_item) ).
*
*    APPEND LINES OF lt_return_bapi_item[] TO et_return.
*
*    IF et_return IS INITIAL AND sy-msgid IS NOT INITIAL.
*      APPEND convert_symessage2bapiret2( ) TO et_return.
*    ENDIF.
*
*    LOOP AT et_return TRANSPORTING NO FIELDS WHERE type CA sc_message-types-error_all.
*      CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
*      DELETE et_return WHERE type EQ sc_message-types-success.
*      RETURN.
*    ENDLOOP.


  ENDMETHOD.


  METHOD STORAGE_DETERMINATION.
    SELECT SINGLE /scwm/tmapstloc~plant,
                 stge_loc,
                 entitled
      FROM /scwm/tcat
     INNER JOIN  /scwm/tmapstloc ON /scwm/tcat~lgnum      = /scwm/tmapstloc~lgnum
                                AND /scwm/tcat~avlgrp     = /scwm/tmapstloc~avlgrp
     INNER JOIN /scwm/tmapplant  ON /scwm/tmapstloc~plant = /scwm/tmapplant~plant
     WHERE /scwm/tcat~lgnum    = @iv_lgnum
       AND /scwm/tcat~cat      = @iv_cat
      INTO @DATA(ls_stock_type).

    ev_werk     = ls_stock_type-plant.
    ev_lgort    = ls_stock_type-stge_loc.
    ev_entitled = ls_stock_type-entitled.
  ENDMETHOD.


  METHOD TO_CREATE.
    CLEAR: ev_tanum, et_ltap_vb, et_serid, et_bapiret, ev_severity.
    CALL FUNCTION '/SCWM/TO_CREATE'
      EXPORTING
        iv_lgnum         = iv_lgnum
        iv_update_task   = iv_update_task
        iv_commit_work   = iv_commit_work
        iv_wtcode        = iv_wtcode
        iv_bname         = iv_bname
        is_rfc_queue     = is_rfc_queue
        it_create        = it_create
        it_create_exc    = it_create_exc
        iv_processor_det = iv_processor_det
      IMPORTING
        ev_tanum         = ev_tanum
        et_ltap_vb       = et_ltap_vb
        et_serid         = et_serid
        et_bapiret       = et_bapiret
        ev_severity      = ev_severity.
  ENDMETHOD.


  METHOD WMEWHNUM_TO_ERPWHNUM.
    TRY.
        /scwm/cl_erp_int_conf=>get_instance( )->wmewhnum_to_erpwhnum(
          EXPORTING
            iv_erpbskey   =  CONV #( iv_erplogsys )
            iv_whnumwme   =  CONV #( iv_whnumerp )
          IMPORTING
            ev_whnumerp   = rv_lgnum ).
      CATCH /scwm/cx_mapout.
    ENDTRY.
  ENDMETHOD.


  METHOD _BAPI_PROCORD_GET_DETAIL.
    CALL FUNCTION 'BAPI_PROCORD_GET_DETAIL'
      EXPORTING
        number        = iv_number
        order_objects = is_order_objects
      IMPORTING
        return        = es_return
      TABLES
        component     = et_component
        position      = et_position
        header        = et_header.
  ENDMETHOD.


  METHOD _CHECK_GRUND.
    SELECT SINGLE grund                                 "#EC CI_NOORDER
      FROM t157d
     WHERE bwart = '261'
       AND grund = @iv_grund
      INTO @rv_grund.
  ENDMETHOD.


  METHOD _CHECK_PACK_STOCK_MAND_FIELDS.
    DATA: lr_descr   TYPE REF TO cl_abap_structdescr.

    lr_descr ?= cl_abap_typedescr=>describe_by_data( zewm_helper=>ms_repack_stock ).

    LOOP AT lr_descr->components ASSIGNING FIELD-SYMBOL(<fs_comp>) WHERE name NE 'PROCTY'
                                                                     AND name NE 'HUIDENT'
                                                                     AND name NE 'DRUM'
                                                                     AND name NE 'STOCK_DOCNO'
                                                                     AND name NE 'STOCK_ITMNO'
                                                                     AND name NE 'STOCK_DOCCAT'
                                                                     AND name NE 'OWNER'
                                                                     AND name NE 'GUID_HU'
                                                                     AND name NE 'PRINT'.
      IF is_pack_stock-(<fs_comp>-name) IS INITIAL.

        """drum dolu ise p mat zorunluluğu olmaz""
        CHECK NOT ( is_pack_stock-drum  IS NOT INITIAL AND <fs_comp>-name EQ 'PMAT') .

        CHECK NOT ( is_pack_stock-print IS NOT INITIAL AND <fs_comp>-name EQ 'AUFNR') .

        MESSAGE e040(yewm) WITH <fs_comp>-name INTO DATA(lv_fields_check_message).
        rs_return = VALUE #( type       = sc_message-types-error
                             id         = sc_message-message_class
                             number     = '040'
                             message    = lv_fields_check_message
                             message_v1 = <fs_comp>-name ).
        RETURN.
      ENDIF.

      IF <fs_comp>-name EQ 'QUAN'.
        IF is_pack_stock-quan-quan IS INITIAL OR is_pack_stock-quan-unit IS INITIAL.
          MESSAGE e040(yewm) WITH <fs_comp>-name INTO lv_fields_check_message.
          rs_return = VALUE #( type       = sc_message-types-error
                               id         = sc_message-message_class
                               number     = '040'
                               message    = lv_fields_check_message
                               message_v1 = <fs_comp>-name ).
          RETURN.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.


  METHOD _GET_ERP_STOCK_TYPE.
    SELECT SINGLE /scwm/tcat~lgnum,
                  /scwm/tcat~cat,
                  /scwm/tcat~catlocn
      FROM /scwm/tcat
     WHERE lgnum = @iv_lgnum
       AND cat   = @iv_cat
      INTO CORRESPONDING FIELDS OF @rs_tcat.
  ENDMETHOD.


  METHOD _GET_PMAT_CONST_4_PACK.
    SELECT SINGLE low
      FROM tvarvc
     WHERE name EQ 'DRUM_P_MAT'
      INTO @DATA(lv_low).

    CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
      EXPORTING
        input  = lv_low
      IMPORTING
        output = rv_pmat.
  ENDMETHOD.


  METHOD _GET_REFERANCE_DOC_INFO.
    DATA(ls_read_options) = VALUE /scwm/dlv_query_contr_str( data_retrival_only      = abap_true
                                                             mix_in_object_instances = abap_true
                                                             item_part_select        = abap_true ).

    DATA(lt_selection) = VALUE /scwm/dlv_selection_tab( FOR ls_matnr_r IN it_matnr_r ( fieldname = /scdl/if_dl_logfname_c=>sc_productno_i
                                                                                       sign      = ls_matnr_r-sign
                                                                                       option    = ls_matnr_r-option
                                                                                       low       = ls_matnr_r-low
                                                                                       high      = ls_matnr_r-high ) ).

    APPEND VALUE #( fieldname = /scdl/if_dl_logfname_c=>sc_refdocno_ppo_h
                    sign      = wmegc_sign_inclusive
                    option    = wmegc_option_eq
                    low       = iv_prod_order ) TO lt_selection.

    DATA(ls_include_data) = VALUE /scwm/dlv_query_incl_str_prd( ).
    DATA(ls_exclude_data) = VALUE /scwm/dlv_query_excl_str( ).
    CLEAR: ls_exclude_data WITH abap_true.
    CLEAR: ls_exclude_data-head_all, ls_exclude_data-item_all,
           ls_exclude_data-item_refdoc.
    TRY.
        /scwm/cl_dlv_management_prd=>get_instance( )->query( EXPORTING
                                                              iv_whno          = COND #( WHEN iv_lgnum IS NOT INITIAL
                                                                                         THEN iv_lgnum
                                                                                         ELSE me->sv_lgnum )
                                                              iv_doccat        = wmegc_doccat_pwr
                                                              is_read_options  = ls_read_options
                                                              it_selection     = lt_selection
                                                              is_include_data  = ls_include_data
                                                              is_exclude_data  = ls_exclude_data
                                                             IMPORTING
                                                              et_headers       = et_headers
                                                              et_items         = et_items
                                                              eo_message       = DATA(eo_message) ).
      CATCH /scdl/cx_delivery INTO DATA(lx_delivery).
    ENDTRY.
  ENDMETHOD.


  METHOD _HU_CONSUMPTION.

    CLEAR: es_erp_gm_item, es_ewm_gm_item, es_return.

    DATA(lo_get_pyhsical_stock) = NEW /scwm/cl_mon_stock( is_production_consuption-lgnum ).
    DATA(lo_stock_fields)       = NEW /scwm/cl_ui_stock_fields( ).

    lo_get_pyhsical_stock->get_available_stock( EXPORTING
                                                 it_charg_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                            option = sc_range-option-wmegc_option_eq
                                                                            low    = is_production_consuption-charg ) )

                                                 it_lgpla_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                            option = sc_range-option-wmegc_option_eq
                                                                            low    = is_production_consuption-lgpla ) )

                                                 it_matnr_r    = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                            option = sc_range-option-wmegc_option_eq
                                                                            low    = is_production_consuption-idnrk ) )

                                                 it_cat_r      = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                            option = sc_range-option-wmegc_option_eq
                                                                            low    = 'F5' ) )

                                                 it_huident_r  = VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                                            option = sc_range-option-wmegc_option_eq
                                                                            low    = is_production_consuption-huident ) )

                                               IMPORTING
                                                 et_stock_mon  = DATA(lt_stock_mon)
                                                 ev_error      = DATA(lv_error)  ).

    IF lt_stock_mon IS INITIAL OR lv_error IS NOT INITIAL.
      mo_log->add( EXPORTING
                      is_message = VALUE #( msgty = sc_message-types-error
                                         msgid = sc_message-message_class
                                         msgno = '001')
                   IMPORTING
                     es_message = es_return ).
      RETURN.
    ENDIF.

    LOOP AT lt_stock_mon ASSIGNING FIELD-SYMBOL(<fs_stock_mon>).

      hu_read( EXPORTING
                iv_lgnum     = <fs_stock_mon>-lgnum
                iv_guid_hu   = <fs_stock_mon>-guid_parent
                iv_huident   = <fs_stock_mon>-huident
              IMPORTING
                es_huhdr     = DATA(ls_hu_hdr) ).
    ENDLOOP.

    DATA(ls_stock_mon) = VALUE #( lt_stock_mon[ charg = is_production_consuption-charg ] OPTIONAL ).

    IF ls_stock_mon-quan LT is_production_consuption-quan.
      DATA(lv_stock_quan) = CONV char50( ls_stock_mon-quan ).
      DATA(lv_cons_quan)  = CONV char50( is_production_consuption-quan ).

      CONDENSE: lv_stock_quan , lv_cons_quan.

      mo_log->add( EXPORTING
                    is_message = VALUE #( msgty = sc_message-types-error
                                          msgid = sc_message-message_class
                                          msgno = '174'
                                          msgv1 = |{ is_production_consuption-idnrk ALPHA = OUT }|
                                          msgv2 = lv_stock_quan
                                          msgv3 = lv_cons_quan )
                   IMPORTING
                    es_message = es_return ).
      RETURN.
    ENDIF.

    _get_referance_doc_info( EXPORTING
                              iv_lgnum      = is_production_consuption-lgnum
                              it_matnr_r    =  VALUE #( ( sign   = sc_range-sign-wmegc_sign_inclusive
                                                          option = sc_range-option-wmegc_option_eq
                                                          low    = is_production_consuption-idnrk ) )
                              iv_prod_order = is_production_consuption-aufnr
                            IMPORTING
                              et_headers    = DATA(lt_dlv_headers)
                              et_items      = DATA(lt_dlv_items) ).

    DATA(ls_dlv_items) = VALUE #( lt_dlv_items[ docid = VALUE #( lt_dlv_headers[ 1 ]-docid OPTIONAL ) ] OPTIONAL ).

    me->_bapi_procord_get_detail( EXPORTING
                                   iv_number        = is_production_consuption-aufnr
                                   is_order_objects = VALUE #( components = abap_true )
                                  IMPORTING
                                   es_return        = DATA(ls_return)
                                   et_component     = DATA(lt_component) ).

    DATA(ls_component) = VALUE #( lt_component[ material = ls_stock_mon-matnr ] OPTIONAL ).

    DATA(ls_erp_stock_type) =  me->_get_erp_stock_type( iv_lgnum = is_production_consuption-lgnum
                                                        iv_cat   = ls_stock_mon-cat ).

    IF is_production_consuption-grund IS NOT INITIAL.
      DATA(lv_grund) =  _check_grund( is_production_consuption-grund ).
    ENDIF.

    IF ls_erp_stock_type-catlocn NE 'FF'.
      mo_log->add( EXPORTING
                      is_message = VALUE #( msgty = sc_message-types-error
                                            msgid = sc_message-message_class
                                            msgno = '006')
                   IMPORTING
                     es_message = es_return ).
      RETURN.
    ENDIF.

    es_ewm_gm_item = VALUE #( rdoccat    = ls_dlv_items-doccat
                              rdocid     = ls_dlv_items-docid
                              ritmid     = ls_dlv_items-itemid

                              huident    = ls_stock_mon-huident
                              guid_hu    = ls_stock_mon-guid_parent

                              source_s   = VALUE #( cat      = ls_stock_mon-cat
                                                    owner    = ls_stock_mon-entitled
                                                    entitled = ls_stock_mon-entitled
                                                    batchid  = ls_stock_mon-batchid )

                              loc        = VALUE #( lgpla    = ls_stock_mon-lgpla
                                                    lgtyp    = ls_stock_mon-lgtyp )

                              prod_order = is_production_consuption-aufnr
                              matnr      = ls_stock_mon-matnr

                              t_quan     = VALUE #( ( unit = ls_stock_mon-meins
                                                      quan = is_production_consuption-quan ) )   ).

    DATA(ls_item_refdoc) = VALUE #( ls_dlv_items-refdoc[ 1 ] OPTIONAL ).

    es_erp_gm_item =  VALUE #( reserv_no  = ls_item_refdoc-refdocno
                               res_item   = ls_item_refdoc-refitemno
                               material   = ls_stock_mon-matnr
                               batch      = lo_stock_fields->get_batchno_by_id( ls_stock_mon-batchid )
                               plant      = ls_component-prod_plant
                               stge_loc   = ls_component-storage_location
                               stck_type  = ls_erp_stock_type-catlocn
                               move_type  = '261'
                               entry_qnt  = is_production_consuption-quan
                               entry_uom  = ls_stock_mon-meins
                               orderid    = is_production_consuption-aufnr
                               move_reas  = lv_grund ).
  ENDMETHOD.


  METHOD _HU_INIT.

    scwm_cleanup( ).

    DATA(lv_lgnum_check) = check_warehouse_number( iv_lgnum ).

    IF lv_lgnum_check IS NOT INITIAL.
      rs_return = VALUE #( type      = sc_message-types-error
                           message   = lv_lgnum_check ).
      RETURN.
    ENDIF.

    io_wm_pack->init( EXPORTING
                        iv_lgnum  = iv_lgnum
                        iv_procty = iv_procty
                      EXCEPTIONS
                        error     = 1                " Error, see log
                        OTHERS    = 2 ).
    IF sy-subrc <> 0.
      rs_return = /scwm/cl_pack_view=>msg_error( ).
      RETURN.
    ENDIF.

    CALL FUNCTION '/SCWM/TO_INIT_NEW'
      EXPORTING
        iv_lgnum = iv_lgnum.

  ENDMETHOD.


  METHOD _HU_SAVE.
    io_wm_pack->/scwm/if_pack_bas~save( EXPORTING
                                           iv_commit = iv_commit
                                           iv_wait   = 'X'
                                         EXCEPTIONS
                                           error     = 1
                                           OTHERS    = 2 ).
    IF sy-subrc <> 0.
      rs_return = /scwm/cl_pack_view=>msg_error( ).
    ENDIF.
  ENDMETHOD.


  METHOD _NUMBER_GET_NEXT.

    CALL FUNCTION 'NUMBER_GET_NEXT'
      EXPORTING
        nr_range_nr             = '01'
        object                  = 'ZEWM_001'
      IMPORTING
        number                  = rv_number
      EXCEPTIONS
        interval_not_found      = 1
        number_range_not_intern = 2
        object_not_found        = 3
        quantity_is_0           = 4
        quantity_is_not_1       = 5
        interval_overflow       = 6
        buffer_overflow         = 7
        OTHERS                  = 8.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.

  ENDMETHOD.


  METHOD _NUMBER_GET_NEXT_PROD_LOG.

    CALL FUNCTION 'NUMBER_GET_NEXT'
      EXPORTING
        nr_range_nr             = '01'
        object                  = 'ZEWM_002'
      IMPORTING
        number                  = rv_number
      EXCEPTIONS
        interval_not_found      = 1
        number_range_not_intern = 2
        object_not_found        = 3
        quantity_is_0           = 4
        quantity_is_not_1       = 5
        interval_overflow       = 6
        buffer_overflow         = 7
        OTHERS                  = 8.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
              WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO DATA(lv_dummy).
    ENDIF.

  ENDMETHOD.


  METHOD _SCWM_GET_PYHSICAL_STOCK.

    DATA(lo_get_pyhsical_stock) = NEW /scwm/cl_mon_stock( COND /scwm/lgnum( WHEN iv_lgnum IS SUPPLIED THEN iv_lgnum
                                                                            ELSE me->sv_lgnum ) ).

    lo_get_pyhsical_stock->get_physical_stock(
      EXPORTING
        it_charg_r        = it_charg_r
        it_lgpla_r        = it_lgpla_r
        it_matnr_r        = it_matnr_r
      IMPORTING
        et_stock_mon      = et_stock_mon
        ev_error          = ev_error  ).

  ENDMETHOD.


  METHOD _SCWM_STOCK_CHANGE.
    DATA(lv_severity) = VALUE bapi_mtype( ).
    CALL FUNCTION '/SCWM/STOCK_CHANGE'
      EXPORTING
        is_header   = is_header
        it_item     = it_item
      IMPORTING
        et_bapiret  = et_bapiret
        ev_tanum_gm = ev_tanum_gm
        ev_severity = lv_severity.
    IF lv_severity CA sc_message-types-error_all.
      ROLLBACK WORK.                                   "#EC CI_ROLLBACK
      /scwm/cl_tm=>cleanup( ).
    ELSE.
      COMMIT WORK AND WAIT.
      /scwm/cl_tm=>cleanup( ).
    ENDIF.

  ENDMETHOD.


  METHOD _SCWM_WAVE_CLEANUP.
    CALL FUNCTION '/SCWM/WAVE_CLEANUP'
      EXPORTING
        iv_lgnum   = iv_lgnum
        iv_rdoccat = 'PDO'.
  ENDMETHOD.
ENDCLASS.
