#include "ruby.h"

#define init(n) {void Init_string_##n(VALUE klass); Init_string_##n(klass);}

void
Init_string(void)
{
#ifdef HAVE_RB_EXT_RACTOR_SAFE
    rb_ext_ractor_safe(true);
#endif
    VALUE mBug = rb_define_module("Bug");
    VALUE klass = rb_define_class_under(mBug, "String", rb_cString);
    TEST_INIT_FUNCS(init);
}
