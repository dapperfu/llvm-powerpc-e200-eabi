// REQUIRES: powerpc-registered-target
// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 -std=c++17 \
// RUN:   -fcxx-exceptions -fexceptions -emit-llvm -o - %s | FileCheck %s
// RUN: %clang_cc1 -triple powerpc-unknown-eabi -target-cpu e200z4251n3 -std=c++17 \
// RUN:   -fno-rtti -emit-llvm -o - %s -DNO_EH | FileCheck %s --check-prefix=OFF
//
// C++ code follows the Itanium C++ ABI: name mangling, virtual tables with
// offset-to-top and type information, virtual calls through the table,
// guarded initialisation of local statics, type information objects and
// exceptions through __cxa_throw and __gxx_personality_v0. Exceptions and
// type information can each be disabled.
/* Verifies: IRS035 */
/* Verifies: SRS112 */

struct Base {
  virtual int get(int) const;
  virtual ~Base();
};
struct Derived : Base {
  int get(int) const override;
};
int Derived::get(int a) const { return a; }

// CHECK-DAG: @_ZTV7Derived = {{.*}}{ [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTI7Derived, ptr @_ZNK7Derived3getEi,
// CHECK-DAG: @_ZTI7Derived = {{.*}}@_ZTVN10__cxxabiv120__si_class_type_infoE
// CHECK-DAG: @_ZTS7Derived = {{.*}}c"7Derived\00"
// CHECK-DAG: @_ZGVZ6once_vvE1s = {{.*}}global i64 0
// OFF-NOT:   @_ZTI7Derived
// OFF-NOT:   __gxx_personality_v0
// OFF-NOT:   __cxa_throw

// CHECK-LABEL: define{{.*}} i32 @_Z4callRK4Basei(
// CHECK:       %vtable = load ptr
// CHECK:       getelementptr inbounds i8, ptr %vtable, i32 0
// CHECK:       call{{.*}} i32 %
int call(const Base &b, int a) { return b.get(a); }

int make(int);
// CHECK-LABEL: define{{.*}} i32 @_Z6once_vv(
// CHECK:       call i32 @__cxa_guard_acquire(ptr @_ZGVZ6once_vvE1s)
int once_v() {
  static int s = make(1);
  return s;
}

#ifndef NO_EH
// CHECK-LABEL: define{{.*}} void @_Z5raisei({{.*}} personality ptr @__gxx_personality_v0
// CHECK:       call ptr @__cxa_allocate_exception(i32 4)
// CHECK:       invoke void @__cxa_throw(ptr {{.*}}, ptr @_ZTIi, ptr null)
// CHECK:       landingpad
void raise(int a) {
  try {
    throw a;
  } catch (long) {
  }
}
#endif
