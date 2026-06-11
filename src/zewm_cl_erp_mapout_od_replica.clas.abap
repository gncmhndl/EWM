class ZEWM_CL_ERP_MAPOUT_OD_REPLICA definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces /SCWM/IF_EX_MAPOUT_OD_REPLICA .
protected section.
private section.
ENDCLASS.



CLASS ZEWM_CL_ERP_MAPOUT_OD_REPLICA IMPLEMENTATION.


  method /SCWM/IF_EX_MAPOUT_OD_REPLICA~MAPOUT.
  endmethod.
ENDCLASS.
