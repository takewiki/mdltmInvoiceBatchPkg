

#' erp备份表
#'
#'
#' @param erp_token
#'
#' @return
#' @export
#'
#' @examples
#' InvoiceBatch_tm_bak()
InvoiceBatch_tm_bak <- function(erp_token) {
  sql=paste0("insert into rds_erp_src_t_InvoiceBatch_ar_BAK
SELECT  org.fnumber,a.FBILLNO,b.FSEQ,
b.F_RDS_InvoiceBatch  as F_RDS_InvoiceBatch,
c.FInvoiceBatch as FInvoiceBatch_new,getdate() as  FUPDATETIME
 from t_AR_receivable a
inner join t_AR_receivableEntry b on a.fid=b.fid
inner join T_ORG_ORGANIZATIONS org on a.FSALEORGID=org.FORGID
inner join rds_erp_src_t_InvoiceBatch_ar c on org.fnumber= c.FORGNUMBER and  a.FBILLNO=c.FBILLNO and b.FSEQ=c.FSEQ")
  res <-tsda::sql_insert2(token =erp_token ,sql_str = sql)

  return(res)

}

#' erp更新销售订单业务组
#'
#'
#' @param erp_token
#'
#' @return
#' @export
#'
#' @examples
#' InvoiceBatch_tm_update()
InvoiceBatch_tm_update <- function(erp_token) {
  sql=paste0("exec rds_proc_InvoiceBatch_ar_update
")


  res <-tsda::sql_update2(token =erp_token ,sql_str = sql)


  return(res)

}


#' erp删除清空表
#'
#'
#' @param erp_token
#'
#' @return
#' @export
#'
#' @examples
#' InvoiceBatch_tm_delete()
InvoiceBatch_tm_delete <- function(erp_token) {
  sql=paste0("
truncate table rds_erp_src_t_InvoiceBatch_ar")
  res <-tsda::sql_delete2(token =erp_token , sql_str = sql)

  return(res)

}

