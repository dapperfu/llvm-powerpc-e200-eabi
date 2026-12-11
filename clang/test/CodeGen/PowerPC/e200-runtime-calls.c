// REQUIRES: powerpc-registered-target
// Verifies: IRS034
// Compiled code calls runtime functions only by the names of the LLVM
// compiler runtime interface (compiler-rt/lib/builtins: 64-bit integer
// arithmetic, double-precision arithmetic, comparison and conversion, and the
// __atomic_* functions of atomic.c) and the C functions memcpy, memmove,
// memset and memcmp. The qualification program below uses each kind of
// operation; at -O0, -O2 and -Os every undefined symbol of the object must be
// in allowed.txt, and the expected calls must be present.

// RUN: rm -rf %t && split-file %s %t && cd %t
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -ffreestanding -Wno-atomic-alignment -O0 -c q.c -o q0.o
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -ffreestanding -Wno-atomic-alignment -O2 -c q.c -o q2.o
// RUN: %clang --target=powerpc-unknown-eabi -mcpu=e200z4251n3 -ffreestanding -Wno-atomic-alignment -Os -c q.c -o qs.o
// RUN: llvm-nm -u --format=just-symbols q0.o > u0.txt
// RUN: llvm-nm -u --format=just-symbols q2.o > u2.txt
// RUN: llvm-nm -u --format=just-symbols qs.o > us.txt
// RUN: not grep -v -x -F -f allowed.txt u0.txt
// RUN: not grep -v -x -F -f allowed.txt u2.txt
// RUN: not grep -v -x -F -f allowed.txt us.txt
// RUN: FileCheck %s < u0.txt
// RUN: FileCheck %s < u2.txt
// RUN: FileCheck %s < us.txt

// CHECK-DAG: __adddf3
// CHECK-DAG: __subdf3
// CHECK-DAG: __muldf3
// CHECK-DAG: __divdf3
// CHECK-DAG: __eqdf2
// CHECK-DAG: __ltdf2
// CHECK-DAG: __unorddf2
// CHECK-DAG: __extendsfdf2
// CHECK-DAG: __truncdfsf2
// CHECK-DAG: __fixdfsi
// CHECK-DAG: __fixdfdi
// CHECK-DAG: __fixunsdfsi
// CHECK-DAG: __fixunsdfdi
// CHECK-DAG: __fixsfdi
// CHECK-DAG: __floatsidf
// CHECK-DAG: __floatdidf
// CHECK-DAG: __floatundidf
// CHECK-DAG: __floatdisf
// CHECK-DAG: __divdi3
// CHECK-DAG: __udivdi3
// CHECK-DAG: __moddi3
// CHECK-DAG: __umoddi3
// CHECK-DAG: __atomic_fetch_add_8
// CHECK-DAG: memcpy
// CHECK-DAG: memmove
// CHECK-DAG: memset
// CHECK-DAG: memcmp

//--- q.c
void *memcpy(void*,const void*,unsigned);void *memmove(void*,const void*,unsigned);void *memset(void*,int,unsigned);int memcmp(const void*,const void*,unsigned);
typedef unsigned long long u64; typedef long long s64;
s64 sdiv(s64 a, s64 b){return a/b;} u64 udiv(u64 a,u64 b){return a/b;}
s64 smod(s64 a, s64 b){return a%b;} u64 umod(u64 a,u64 b){return a%b;}
s64 mul(s64 a,s64 b){return a*b;} s64 shl(s64 a,int n){return a<<n;} s64 shr(s64 a,int n){return a>>n;} u64 lshr(u64 a,int n){return a>>n;}
int sdiv32(int a,int b){return a/b;}
double dadd(double a,double b){return a+b;} double dmul(double a,double b){return a*b;} double ddiv(double a,double b){return a/b;} double dsub(double a,double b){return a-b;}
float fadd(float a,float b){return a+b;} float fdiv(float a,float b){return a/b;}
int dlt(double a,double b){return a<b;} int deq(double a,double b){return a==b;} int dun(double a,double b){return __builtin_isunordered(a,b);}
int flt(float a,float b){return a<b;}
double i2d(int i){return i;} double l2d(s64 i){return i;} double u2d(u64 i){return i;} int d2i(double d){return d;} s64 d2l(double d){return d;} u64 d2u(double d){return d;}
float l2f(s64 i){return i;} s64 f2l(float f){return f;} double f2d(float f){return f;} float d2f(double d){return d;}
unsigned u32(double d){return d;}
int ai; s64 al;
int afetch(int v){return __atomic_fetch_add(&ai,v,__ATOMIC_SEQ_CST);}
s64 afetch64(s64 v){return __atomic_fetch_add(&al,v,__ATOMIC_SEQ_CST);}
int acas(int e,int d){return __atomic_compare_exchange_n(&ai,&e,d,0,__ATOMIC_SEQ_CST,__ATOMIC_SEQ_CST);}
struct big{char b[100];} gb;
void cp(struct big *p){*p=gb;} void mv(void*d,const void*s,unsigned n){memmove(d,s,n);} void st(void*d,unsigned n){memset(d,0,n);} int cmp(const void*a,const void*b,unsigned n){return memcmp(a,b,n);}
void cpn(void*d,const void*s,unsigned n){memcpy(d,s,n);}

//--- allowed.txt
__adddf3
__subdf3
__muldf3
__divdf3
__negdf2
__eqdf2
__nedf2
__ltdf2
__ledf2
__gtdf2
__gedf2
__unorddf2
__extendsfdf2
__truncdfsf2
__fixdfsi
__fixdfdi
__fixunsdfsi
__fixunsdfdi
__fixsfdi
__fixunssfdi
__floatsidf
__floatunsidf
__floatdidf
__floatundidf
__floatdisf
__floatundisf
__divdi3
__udivdi3
__moddi3
__umoddi3
__muldi3
__ashldi3
__ashrdi3
__lshrdi3
__cmpdi2
__ucmpdi2
__atomic_load_1
__atomic_store_1
__atomic_exchange_1
__atomic_compare_exchange_1
__atomic_fetch_add_1
__atomic_fetch_sub_1
__atomic_fetch_and_1
__atomic_fetch_or_1
__atomic_fetch_xor_1
__atomic_load_2
__atomic_store_2
__atomic_exchange_2
__atomic_compare_exchange_2
__atomic_fetch_add_2
__atomic_fetch_sub_2
__atomic_fetch_and_2
__atomic_fetch_or_2
__atomic_fetch_xor_2
__atomic_load_4
__atomic_store_4
__atomic_exchange_4
__atomic_compare_exchange_4
__atomic_fetch_add_4
__atomic_fetch_sub_4
__atomic_fetch_and_4
__atomic_fetch_or_4
__atomic_fetch_xor_4
__atomic_load_8
__atomic_store_8
__atomic_exchange_8
__atomic_compare_exchange_8
__atomic_fetch_add_8
__atomic_fetch_sub_8
__atomic_fetch_and_8
__atomic_fetch_or_8
__atomic_fetch_xor_8
__atomic_load
__atomic_store
__atomic_exchange
__atomic_compare_exchange
memcpy
memmove
memset
memcmp
