#include <ruby.h>
#include "stringify_target.h"

VALUE
stt_any_method(VALUE klass)
{
    return rb_str_new_cstr("from target");
}

void
Init_stringify_target(void)
{
#ifdef HAVE_RB_EXT_RACTOR_SAFE
    rb_ext_ractor_safe(true);
#endif
    VALUE mod = rb_define_module("StringifyTarget");
    rb_define_singleton_method(mod, "any_method", stt_any_method, 0);
}
