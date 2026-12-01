#include "ruby.h"

#define init(n) {void Init_##n(VALUE mod); Init_##n(mod);}

void
Init_class(void)
{
#ifdef HAVE_RB_EXT_RACTOR_SAFE
    rb_ext_ractor_safe(true);
#endif
    VALUE mBug = rb_define_module("Bug");
    VALUE mod = rb_define_module_under(mBug, "Class");
    rb_define_class_under(mod, "TestClassDefinedInC", rb_cObject);
    TEST_INIT_FUNCS(init);
}
