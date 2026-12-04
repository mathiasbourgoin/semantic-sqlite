#include <caml/mlvalues.h>

/* Defined by vec1.c when it is compiled with -DVEC1_STATIC: registers Vec1
   with sqlite3_auto_extension. */
int sqlite3_vec1_extra_init(const char *);

CAMLprim value semantic_sqlite_vec1_static_register(value unit) {
  (void)unit;
  return Val_int(sqlite3_vec1_extra_init(0));
}
