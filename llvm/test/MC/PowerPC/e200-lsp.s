// RUN: llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z425n3 --show-encoding %s | FileCheck %s
// RUN: not llvm-mc -triple powerpc-unknown-eabi -mcpu=e200z710n3 %s 2>&1 | FileCheck %s --check-prefix=NOLSP

// CHECK: zvaddih 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x00]
         zvaddih 3, 4, 1
// NOLSP: {{.*}}zvaddih
// CHECK: zvsubifh 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x01]
         zvsubifh 3, 4, 1
// NOLSP: {{.*}}zvsubifh
// CHECK: zvaddh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x04]
         zvaddh 3, 4, 5
// NOLSP: {{.*}}zvaddh
// CHECK: zvsubfh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x05]
         zvsubfh 3, 4, 5
// NOLSP: {{.*}}zvsubfh
// CHECK: zvaddsubfh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x06]
         zvaddsubfh 3, 4, 5
// NOLSP: {{.*}}zvaddsubfh
// CHECK: zvsubfaddh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x07]
         zvsubfaddh 3, 4, 5
// NOLSP: {{.*}}zvsubfaddh
// CHECK: zvaddhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x0c]
         zvaddhx 3, 4, 5
// NOLSP: {{.*}}zvaddhx
// CHECK: zvsubfhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x0d]
         zvsubfhx 3, 4, 5
// NOLSP: {{.*}}zvsubfhx
// CHECK: zvaddsubfhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x0e]
         zvaddsubfhx 3, 4, 5
// NOLSP: {{.*}}zvaddsubfhx
// CHECK: zvsubfaddhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x0f]
         zvsubfaddhx 3, 4, 5
// NOLSP: {{.*}}zvsubfaddhx
// CHECK: zaddwus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x10]
         zaddwus 3, 4, 5
// NOLSP: {{.*}}zaddwus
// CHECK: zsubfwus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x11]
         zsubfwus 3, 4, 5
// NOLSP: {{.*}}zsubfwus
// CHECK: zaddwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x12]
         zaddwss 3, 4, 5
// NOLSP: {{.*}}zaddwss
// CHECK: zsubfwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x13]
         zsubfwss 3, 4, 5
// NOLSP: {{.*}}zsubfwss
// CHECK: zvaddhus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x14]
         zvaddhus 3, 4, 5
// NOLSP: {{.*}}zvaddhus
// CHECK: zvsubfhus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x15]
         zvsubfhus 3, 4, 5
// NOLSP: {{.*}}zvsubfhus
// CHECK: zvaddhss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x16]
         zvaddhss 3, 4, 5
// NOLSP: {{.*}}zvaddhss
// CHECK: zvsubfhss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x17]
         zvsubfhss 3, 4, 5
// NOLSP: {{.*}}zvsubfhss
// CHECK: zvaddsubfhss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1a]
         zvaddsubfhss 3, 4, 5
// NOLSP: {{.*}}zvaddsubfhss
// CHECK: zvsubfaddhss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1b]
         zvsubfaddhss 3, 4, 5
// NOLSP: {{.*}}zvsubfaddhss
// CHECK: zvaddhxss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1c]
         zvaddhxss 3, 4, 5
// NOLSP: {{.*}}zvaddhxss
// CHECK: zvsubfhxss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1d]
         zvsubfhxss 3, 4, 5
// NOLSP: {{.*}}zvsubfhxss
// CHECK: zvaddsubfhxss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1e]
         zvaddsubfhxss 3, 4, 5
// NOLSP: {{.*}}zvaddsubfhxss
// CHECK: zvsubfaddhxss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x1f]
         zvsubfaddhxss 3, 4, 5
// NOLSP: {{.*}}zvsubfaddhxss
// CHECK: zaddheuw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x20]
         zaddheuw 3, 4, 5
// NOLSP: {{.*}}zaddheuw
// CHECK: zsubfheuw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x21]
         zsubfheuw 3, 4, 5
// NOLSP: {{.*}}zsubfheuw
// CHECK: zaddhesw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x22]
         zaddhesw 3, 4, 5
// NOLSP: {{.*}}zaddhesw
// CHECK: zsubfhesw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x23]
         zsubfhesw 3, 4, 5
// NOLSP: {{.*}}zsubfhesw
// CHECK: zaddhouw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x24]
         zaddhouw 3, 4, 5
// NOLSP: {{.*}}zaddhouw
// CHECK: zsubfhouw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x25]
         zsubfhouw 3, 4, 5
// NOLSP: {{.*}}zsubfhouw
// CHECK: zaddhosw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x26]
         zaddhosw 3, 4, 5
// NOLSP: {{.*}}zaddhosw
// CHECK: zsubfhosw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x27]
         zsubfhosw 3, 4, 5
// NOLSP: {{.*}}zsubfhosw
// CHECK: zvmergehih 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x2c]
         zvmergehih 3, 4, 5
// NOLSP: {{.*}}zvmergehih
// CHECK: zvmergeloh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x2d]
         zvmergeloh 3, 4, 5
// NOLSP: {{.*}}zvmergeloh
// CHECK: zvmergehiloh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x2e]
         zvmergehiloh 3, 4, 5
// NOLSP: {{.*}}zvmergehiloh
// CHECK: zvmergelohih 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x2f]
         zvmergelohih 3, 4, 5
// NOLSP: {{.*}}zvmergelohih
// CHECK: zvcmpgthu 1, 4, 5
// CHECK-SAME: encoding: [0x10,0x84,0x2a,0x30]
         zvcmpgthu 1, 4, 5
// NOLSP: {{.*}}zvcmpgthu
// CHECK: zvcmpgths 1, 4, 5
// CHECK-SAME: encoding: [0x10,0xa4,0x2a,0x30]
         zvcmpgths 1, 4, 5
// NOLSP: {{.*}}zvcmpgths
// CHECK: zvcmplthu 1, 4, 5
// CHECK-SAME: encoding: [0x10,0x84,0x2a,0x31]
         zvcmplthu 1, 4, 5
// NOLSP: {{.*}}zvcmplthu
// CHECK: zvcmplths 1, 4, 5
// CHECK-SAME: encoding: [0x10,0xa4,0x2a,0x31]
         zvcmplths 1, 4, 5
// NOLSP: {{.*}}zvcmplths
// CHECK: zvcmpeqh 1, 4, 5
// CHECK-SAME: encoding: [0x10,0x84,0x2a,0x32]
         zvcmpeqh 1, 4, 5
// NOLSP: {{.*}}zvcmpeqh
// CHECK: zpkswgshfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x38]
         zpkswgshfrs 3, 4, 5
// NOLSP: {{.*}}zpkswgshfrs
// CHECK: zpkswgswfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x39]
         zpkswgswfrs 3, 4, 5
// NOLSP: {{.*}}zpkswgswfrs
// CHECK: zvpkshgwshfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3a]
         zvpkshgwshfrs 3, 4, 5
// NOLSP: {{.*}}zvpkshgwshfrs
// CHECK: zvpkswshfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3b]
         zvpkswshfrs 3, 4, 5
// NOLSP: {{.*}}zvpkswshfrs
// CHECK: zvpkswuhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3c]
         zvpkswuhs 3, 4, 5
// NOLSP: {{.*}}zvpkswuhs
// CHECK: zvpkswshs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3d]
         zvpkswshs 3, 4, 5
// NOLSP: {{.*}}zvpkswshs
// CHECK: zvpkuwuhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3e]
         zvpkuwuhs 3, 4, 5
// NOLSP: {{.*}}zvpkuwuhs
// CHECK: zvsplatih 3, 1
// CHECK-SAME: encoding: [0x10,0x61,0x02,0x3f]
         zvsplatih 3, 1
// NOLSP: {{.*}}zvsplatih
// CHECK: zvsplatfih 3, 1
// CHECK-SAME: encoding: [0x10,0x61,0x0a,0x3f]
         zvsplatfih 3, 1
// NOLSP: {{.*}}zvsplatfih
// CHECK: zcntlsw 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x3f]
         zcntlsw 3, 4
// NOLSP: {{.*}}zcntlsw
// CHECK: zvcntlzh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x32,0x3f]
         zvcntlzh 3, 4
// NOLSP: {{.*}}zvcntlzh
// CHECK: zvcntlsh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x3a,0x3f]
         zvcntlsh 3, 4
// NOLSP: {{.*}}zvcntlsh
// CHECK: znegws 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x4a,0x3f]
         znegws 3, 4
// NOLSP: {{.*}}znegws
// CHECK: zvnegh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x52,0x3f]
         zvnegh 3, 4
// NOLSP: {{.*}}zvnegh
// CHECK: zvneghs 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x5a,0x3f]
         zvneghs 3, 4
// NOLSP: {{.*}}zvneghs
// CHECK: zvnegho 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x62,0x3f]
         zvnegho 3, 4
// NOLSP: {{.*}}zvnegho
// CHECK: zvneghos 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x6a,0x3f]
         zvneghos 3, 4
// NOLSP: {{.*}}zvneghos
// CHECK: zrndwh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x82,0x3f]
         zrndwh 3, 4
// NOLSP: {{.*}}zrndwh
// CHECK: zrndwhss 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x8a,0x3f]
         zrndwhss 3, 4
// NOLSP: {{.*}}zrndwhss
// CHECK: zvabsh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xa2,0x3f]
         zvabsh 3, 4
// NOLSP: {{.*}}zvabsh
// CHECK: zvabshs 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xaa,0x3f]
         zvabshs 3, 4
// NOLSP: {{.*}}zvabshs
// CHECK: zabsw 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xb2,0x3f]
         zabsw 3, 4
// NOLSP: {{.*}}zabsw
// CHECK: zabsws 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xba,0x3f]
         zabsws 3, 4
// NOLSP: {{.*}}zabsws
// CHECK: zsatswuw 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xc2,0x3f]
         zsatswuw 3, 4
// NOLSP: {{.*}}zsatswuw
// CHECK: zsatuwsw 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xca,0x3f]
         zsatuwsw 3, 4
// NOLSP: {{.*}}zsatuwsw
// CHECK: zsatswuh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xd2,0x3f]
         zsatswuh 3, 4
// NOLSP: {{.*}}zsatswuh
// CHECK: zsatswsh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xda,0x3f]
         zsatswsh 3, 4
// NOLSP: {{.*}}zsatswsh
// CHECK: zvsatshuh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xe2,0x3f]
         zvsatshuh 3, 4
// NOLSP: {{.*}}zvsatshuh
// CHECK: zvsatuhsh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xea,0x3f]
         zvsatuhsh 3, 4
// NOLSP: {{.*}}zvsatuhsh
// CHECK: zsatuwuh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xf2,0x3f]
         zsatuwuh 3, 4
// NOLSP: {{.*}}zsatuwuh
// CHECK: zsatuwsh 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0xfa,0x3f]
         zsatuwsh 3, 4
// NOLSP: {{.*}}zsatuwsh
// CHECK: zsatsduw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x60]
         zsatsduw 3, 4, 5
// NOLSP: {{.*}}zsatsduw
// CHECK: zsatsdsw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x61]
         zsatsdsw 3, 4, 5
// NOLSP: {{.*}}zsatsdsw
// CHECK: zsatuduw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x62]
         zsatuduw 3, 4, 5
// NOLSP: {{.*}}zsatuduw
// CHECK: zvselh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x64]
         zvselh 3, 4, 5
// NOLSP: {{.*}}zvselh
// CHECK: zbrminc 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x68]
         zbrminc 3, 4, 5
// NOLSP: {{.*}}zbrminc
// CHECK: zcircinc 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x69]
         zcircinc 3, 4, 5
// NOLSP: {{.*}}zcircinc
// CHECK: zdivwsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x6b]
         zdivwsf 3, 4, 5
// NOLSP: {{.*}}zdivwsf
// CHECK: zvsrhu 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x70]
         zvsrhu 3, 4, 5
// NOLSP: {{.*}}zvsrhu
// CHECK: zvsrhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x71]
         zvsrhs 3, 4, 5
// NOLSP: {{.*}}zvsrhs
// CHECK: zvsrhiu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x72]
         zvsrhiu 3, 4, 1
// NOLSP: {{.*}}zvsrhiu
// CHECK: zvsrhis 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x73]
         zvsrhis 3, 4, 1
// NOLSP: {{.*}}zvsrhis
// CHECK: zvslh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x74]
         zvslh 3, 4, 5
// NOLSP: {{.*}}zvslh
// CHECK: zvrlh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x75]
         zvrlh 3, 4, 5
// NOLSP: {{.*}}zvrlh
// CHECK: zvslhi 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x76]
         zvslhi 3, 4, 1
// NOLSP: {{.*}}zvslhi
// CHECK: zvrlhi 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x77]
         zvrlhi 3, 4, 1
// NOLSP: {{.*}}zvrlhi
// CHECK: zvslhus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x78]
         zvslhus 3, 4, 5
// NOLSP: {{.*}}zvslhus
// CHECK: zvslhss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x79]
         zvslhss 3, 4, 5
// NOLSP: {{.*}}zvslhss
// CHECK: zvslhius 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x7a]
         zvslhius 3, 4, 1
// NOLSP: {{.*}}zvslhius
// CHECK: zvslhiss 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x7b]
         zvslhiss 3, 4, 1
// NOLSP: {{.*}}zvslhiss
// CHECK: zslwus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x7c]
         zslwus 3, 4, 5
// NOLSP: {{.*}}zslwus
// CHECK: zslwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2a,0x7d]
         zslwss 3, 4, 5
// NOLSP: {{.*}}zslwss
// CHECK: zslwius 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x7e]
         zslwius 3, 4, 1
// NOLSP: {{.*}}zslwius
// CHECK: zslwiss 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0a,0x7f]
         zslwiss 3, 4, 1
// NOLSP: {{.*}}zslwiss
// CHECK: zaddwgui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x60]
         zaddwgui 3, 4, 5
// NOLSP: {{.*}}zaddwgui
// CHECK: zsubfwgui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x61]
         zsubfwgui 3, 4, 5
// NOLSP: {{.*}}zsubfwgui
// CHECK: zaddd 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x62]
         zaddd 3, 4, 5
// NOLSP: {{.*}}zaddd
// CHECK: zsubfd 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x63]
         zsubfd 3, 4, 5
// NOLSP: {{.*}}zsubfd
// CHECK: zvaddsubfw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x64]
         zvaddsubfw 3, 4, 5
// NOLSP: {{.*}}zvaddsubfw
// CHECK: zvsubfaddw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x65]
         zvsubfaddw 3, 4, 5
// NOLSP: {{.*}}zvsubfaddw
// CHECK: zvaddw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x66]
         zvaddw 3, 4, 5
// NOLSP: {{.*}}zvaddw
// CHECK: zvsubfw 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x67]
         zvsubfw 3, 4, 5
// NOLSP: {{.*}}zvsubfw
// CHECK: zaddwgsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x68]
         zaddwgsi 3, 4, 5
// NOLSP: {{.*}}zaddwgsi
// CHECK: zsubfwgsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x69]
         zsubfwgsi 3, 4, 5
// NOLSP: {{.*}}zsubfwgsi
// CHECK: zadddss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6a]
         zadddss 3, 4, 5
// NOLSP: {{.*}}zadddss
// CHECK: zsubfdss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6b]
         zsubfdss 3, 4, 5
// NOLSP: {{.*}}zsubfdss
// CHECK: zvaddsubfwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6c]
         zvaddsubfwss 3, 4, 5
// NOLSP: {{.*}}zvaddsubfwss
// CHECK: zvsubfaddwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6d]
         zvsubfaddwss 3, 4, 5
// NOLSP: {{.*}}zvsubfaddwss
// CHECK: zvaddwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6e]
         zvaddwss 3, 4, 5
// NOLSP: {{.*}}zvaddwss
// CHECK: zvsubfwss 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x6f]
         zvsubfwss 3, 4, 5
// NOLSP: {{.*}}zvsubfwss
// CHECK: zaddwgsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x70]
         zaddwgsf 3, 4, 5
// NOLSP: {{.*}}zaddwgsf
// CHECK: zsubfwgsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x71]
         zsubfwgsf 3, 4, 5
// NOLSP: {{.*}}zsubfwgsf
// CHECK: zadddus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x72]
         zadddus 3, 4, 5
// NOLSP: {{.*}}zadddus
// CHECK: zsubfdus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x73]
         zsubfdus 3, 4, 5
// NOLSP: {{.*}}zsubfdus
// CHECK: zvaddwus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x76]
         zvaddwus 3, 4, 5
// NOLSP: {{.*}}zvaddwus
// CHECK: zvsubfwus 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x77]
         zvsubfwus 3, 4, 5
// NOLSP: {{.*}}zvsubfwus
// CHECK: zvunpkhgwsf 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x04,0x78]
         zvunpkhgwsf 3, 4
// NOLSP: {{.*}}zvunpkhgwsf
// CHECK: zvunpkhsf 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x0c,0x78]
         zvunpkhsf 3, 4
// NOLSP: {{.*}}zvunpkhsf
// CHECK: zvunpkhui 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x14,0x78]
         zvunpkhui 3, 4
// NOLSP: {{.*}}zvunpkhui
// CHECK: zvunpkhsi 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x1c,0x78]
         zvunpkhsi 3, 4
// NOLSP: {{.*}}zvunpkhsi
// CHECK: zunpkwgsf 3, 4
// CHECK-SAME: encoding: [0x10,0x64,0x24,0x78]
         zunpkwgsf 3, 4
// NOLSP: {{.*}}zunpkwgsf
// CHECK: zvdotphgwasmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x88]
         zvdotphgwasmf 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmf
// CHECK: zvdotphgwasmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x89]
         zvdotphgwasmfr 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmfr
// CHECK: zvdotphgwasmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x8a]
         zvdotphgwasmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmfaa
// CHECK: zvdotphgwasmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x8b]
         zvdotphgwasmfraa 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmfraa
// CHECK: zvdotphgwasmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x8c]
         zvdotphgwasmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmfan
// CHECK: zvdotphgwasmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x8d]
         zvdotphgwasmfran 3, 4, 5
// NOLSP: {{.*}}zvdotphgwasmfran
// CHECK: zvmhulgwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x90]
         zvmhulgwsmf 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmf
// CHECK: zvmhulgwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x91]
         zvmhulgwsmfr 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfr
// CHECK: zvmhulgwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x92]
         zvmhulgwsmfaa 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfaa
// CHECK: zvmhulgwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x93]
         zvmhulgwsmfraa 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfraa
// CHECK: zvmhulgwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x94]
         zvmhulgwsmfan 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfan
// CHECK: zvmhulgwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x95]
         zvmhulgwsmfran 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfran
// CHECK: zvmhulgwsmfanp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x96]
         zvmhulgwsmfanp 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfanp
// CHECK: zvmhulgwsmfranp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x97]
         zvmhulgwsmfranp 3, 4, 5
// NOLSP: {{.*}}zvmhulgwsmfranp
// CHECK: zmhegwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x98]
         zmhegwsmf 3, 4, 5
// NOLSP: {{.*}}zmhegwsmf
// CHECK: zmhegwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x99]
         zmhegwsmfr 3, 4, 5
// NOLSP: {{.*}}zmhegwsmfr
// CHECK: zmhegwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x9a]
         zmhegwsmfaa 3, 4, 5
// NOLSP: {{.*}}zmhegwsmfaa
// CHECK: zmhegwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x9b]
         zmhegwsmfraa 3, 4, 5
// NOLSP: {{.*}}zmhegwsmfraa
// CHECK: zmhegwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x9c]
         zmhegwsmfan 3, 4, 5
// NOLSP: {{.*}}zmhegwsmfan
// CHECK: zmhegwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0x9d]
         zmhegwsmfran 3, 4, 5
// NOLSP: {{.*}}zmhegwsmfran
// CHECK: zvdotphxgwasmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xa8]
         zvdotphxgwasmf 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmf
// CHECK: zvdotphxgwasmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xa9]
         zvdotphxgwasmfr 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmfr
// CHECK: zvdotphxgwasmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xaa]
         zvdotphxgwasmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmfaa
// CHECK: zvdotphxgwasmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xab]
         zvdotphxgwasmfraa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmfraa
// CHECK: zvdotphxgwasmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xac]
         zvdotphxgwasmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmfan
// CHECK: zvdotphxgwasmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xad]
         zvdotphxgwasmfran 3, 4, 5
// NOLSP: {{.*}}zvdotphxgwasmfran
// CHECK: zvmhllgwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb0]
         zvmhllgwsmf 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmf
// CHECK: zvmhllgwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb1]
         zvmhllgwsmfr 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfr
// CHECK: zvmhllgwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb2]
         zvmhllgwsmfaa 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfaa
// CHECK: zvmhllgwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb3]
         zvmhllgwsmfraa 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfraa
// CHECK: zvmhllgwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb4]
         zvmhllgwsmfan 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfan
// CHECK: zvmhllgwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb5]
         zvmhllgwsmfran 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfran
// CHECK: zvmhllgwsmfanp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb6]
         zvmhllgwsmfanp 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfanp
// CHECK: zvmhllgwsmfranp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb7]
         zvmhllgwsmfranp 3, 4, 5
// NOLSP: {{.*}}zvmhllgwsmfranp
// CHECK: zmheogwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb8]
         zmheogwsmf 3, 4, 5
// NOLSP: {{.*}}zmheogwsmf
// CHECK: zmheogwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xb9]
         zmheogwsmfr 3, 4, 5
// NOLSP: {{.*}}zmheogwsmfr
// CHECK: zmheogwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xba]
         zmheogwsmfaa 3, 4, 5
// NOLSP: {{.*}}zmheogwsmfaa
// CHECK: zmheogwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xbb]
         zmheogwsmfraa 3, 4, 5
// NOLSP: {{.*}}zmheogwsmfraa
// CHECK: zmheogwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xbc]
         zmheogwsmfan 3, 4, 5
// NOLSP: {{.*}}zmheogwsmfan
// CHECK: zmheogwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xbd]
         zmheogwsmfran 3, 4, 5
// NOLSP: {{.*}}zmheogwsmfran
// CHECK: zvdotphgwssmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xc8]
         zvdotphgwssmf 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmf
// CHECK: zvdotphgwssmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xc9]
         zvdotphgwssmfr 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmfr
// CHECK: zvdotphgwssmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xca]
         zvdotphgwssmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmfaa
// CHECK: zvdotphgwssmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xcb]
         zvdotphgwssmfraa 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmfraa
// CHECK: zvdotphgwssmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xcc]
         zvdotphgwssmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmfan
// CHECK: zvdotphgwssmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xcd]
         zvdotphgwssmfran 3, 4, 5
// NOLSP: {{.*}}zvdotphgwssmfran
// CHECK: zvmhuugwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd0]
         zvmhuugwsmf 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmf
// CHECK: zvmhuugwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd1]
         zvmhuugwsmfr 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfr
// CHECK: zvmhuugwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd2]
         zvmhuugwsmfaa 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfaa
// CHECK: zvmhuugwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd3]
         zvmhuugwsmfraa 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfraa
// CHECK: zvmhuugwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd4]
         zvmhuugwsmfan 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfan
// CHECK: zvmhuugwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd5]
         zvmhuugwsmfran 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfran
// CHECK: zvmhuugwsmfanp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd6]
         zvmhuugwsmfanp 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfanp
// CHECK: zvmhuugwsmfranp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd7]
         zvmhuugwsmfranp 3, 4, 5
// NOLSP: {{.*}}zvmhuugwsmfranp
// CHECK: zmhogwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd8]
         zmhogwsmf 3, 4, 5
// NOLSP: {{.*}}zmhogwsmf
// CHECK: zmhogwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xd9]
         zmhogwsmfr 3, 4, 5
// NOLSP: {{.*}}zmhogwsmfr
// CHECK: zmhogwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xda]
         zmhogwsmfaa 3, 4, 5
// NOLSP: {{.*}}zmhogwsmfaa
// CHECK: zmhogwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xdb]
         zmhogwsmfraa 3, 4, 5
// NOLSP: {{.*}}zmhogwsmfraa
// CHECK: zmhogwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xdc]
         zmhogwsmfan 3, 4, 5
// NOLSP: {{.*}}zmhogwsmfan
// CHECK: zmhogwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xdd]
         zmhogwsmfran 3, 4, 5
// NOLSP: {{.*}}zmhogwsmfran
// CHECK: zvmhxlgwsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf0]
         zvmhxlgwsmf 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmf
// CHECK: zvmhxlgwsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf1]
         zvmhxlgwsmfr 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfr
// CHECK: zvmhxlgwsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf2]
         zvmhxlgwsmfaa 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfaa
// CHECK: zvmhxlgwsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf3]
         zvmhxlgwsmfraa 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfraa
// CHECK: zvmhxlgwsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf4]
         zvmhxlgwsmfan 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfan
// CHECK: zvmhxlgwsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf5]
         zvmhxlgwsmfran 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfran
// CHECK: zvmhxlgwsmfanp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf6]
         zvmhxlgwsmfanp 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfanp
// CHECK: zvmhxlgwsmfranp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2c,0xf7]
         zvmhxlgwsmfranp 3, 4, 5
// NOLSP: {{.*}}zvmhxlgwsmfranp
// CHECK: zmhegui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x00]
         zmhegui 3, 4, 5
// NOLSP: {{.*}}zmhegui
// CHECK: zvdotphgaui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x01]
         zvdotphgaui 3, 4, 5
// NOLSP: {{.*}}zvdotphgaui
// CHECK: zmheguiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x02]
         zmheguiaa 3, 4, 5
// NOLSP: {{.*}}zmheguiaa
// CHECK: zvdotphgauiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x03]
         zvdotphgauiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgauiaa
// CHECK: zmheguian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x04]
         zmheguian 3, 4, 5
// NOLSP: {{.*}}zmheguian
// CHECK: zvdotphgauian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x05]
         zvdotphgauian 3, 4, 5
// NOLSP: {{.*}}zvdotphgauian
// CHECK: zmhegsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x08]
         zmhegsi 3, 4, 5
// NOLSP: {{.*}}zmhegsi
// CHECK: zvdotphgasi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x09]
         zvdotphgasi 3, 4, 5
// NOLSP: {{.*}}zvdotphgasi
// CHECK: zmhegsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x0a]
         zmhegsiaa 3, 4, 5
// NOLSP: {{.*}}zmhegsiaa
// CHECK: zvdotphgasiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x0b]
         zvdotphgasiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgasiaa
// CHECK: zmhegsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x0c]
         zmhegsian 3, 4, 5
// NOLSP: {{.*}}zmhegsian
// CHECK: zvdotphgasian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x0d]
         zvdotphgasian 3, 4, 5
// NOLSP: {{.*}}zvdotphgasian
// CHECK: zmhegsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x10]
         zmhegsui 3, 4, 5
// NOLSP: {{.*}}zmhegsui
// CHECK: zvdotphgasui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x11]
         zvdotphgasui 3, 4, 5
// NOLSP: {{.*}}zvdotphgasui
// CHECK: zmhegsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x12]
         zmhegsuiaa 3, 4, 5
// NOLSP: {{.*}}zmhegsuiaa
// CHECK: zvdotphgasuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x13]
         zvdotphgasuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgasuiaa
// CHECK: zmhegsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x14]
         zmhegsuian 3, 4, 5
// NOLSP: {{.*}}zmhegsuian
// CHECK: zvdotphgasuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x15]
         zvdotphgasuian 3, 4, 5
// NOLSP: {{.*}}zvdotphgasuian
// CHECK: zmhegsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x18]
         zmhegsmf 3, 4, 5
// NOLSP: {{.*}}zmhegsmf
// CHECK: zvdotphgasmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x19]
         zvdotphgasmf 3, 4, 5
// NOLSP: {{.*}}zvdotphgasmf
// CHECK: zmhegsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x1a]
         zmhegsmfaa 3, 4, 5
// NOLSP: {{.*}}zmhegsmfaa
// CHECK: zvdotphgasmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x1b]
         zvdotphgasmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgasmfaa
// CHECK: zmhegsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x1c]
         zmhegsmfan 3, 4, 5
// NOLSP: {{.*}}zmhegsmfan
// CHECK: zvdotphgasmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x1d]
         zvdotphgasmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphgasmfan
// CHECK: zmheogui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x20]
         zmheogui 3, 4, 5
// NOLSP: {{.*}}zmheogui
// CHECK: zvdotphxgaui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x21]
         zvdotphxgaui 3, 4, 5
// NOLSP: {{.*}}zvdotphxgaui
// CHECK: zmheoguiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x22]
         zmheoguiaa 3, 4, 5
// NOLSP: {{.*}}zmheoguiaa
// CHECK: zvdotphxgauiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x23]
         zvdotphxgauiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgauiaa
// CHECK: zmheoguian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x24]
         zmheoguian 3, 4, 5
// NOLSP: {{.*}}zmheoguian
// CHECK: zvdotphxgauian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x25]
         zvdotphxgauian 3, 4, 5
// NOLSP: {{.*}}zvdotphxgauian
// CHECK: zmheogsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x28]
         zmheogsi 3, 4, 5
// NOLSP: {{.*}}zmheogsi
// CHECK: zvdotphxgasi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x29]
         zvdotphxgasi 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasi
// CHECK: zmheogsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x2a]
         zmheogsiaa 3, 4, 5
// NOLSP: {{.*}}zmheogsiaa
// CHECK: zvdotphxgasiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x2b]
         zvdotphxgasiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasiaa
// CHECK: zmheogsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x2c]
         zmheogsian 3, 4, 5
// NOLSP: {{.*}}zmheogsian
// CHECK: zvdotphxgasian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x2d]
         zvdotphxgasian 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasian
// CHECK: zmheogsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x30]
         zmheogsui 3, 4, 5
// NOLSP: {{.*}}zmheogsui
// CHECK: zvdotphxgasui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x31]
         zvdotphxgasui 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasui
// CHECK: zmheogsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x32]
         zmheogsuiaa 3, 4, 5
// NOLSP: {{.*}}zmheogsuiaa
// CHECK: zvdotphxgasuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x33]
         zvdotphxgasuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasuiaa
// CHECK: zmheogsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x34]
         zmheogsuian 3, 4, 5
// NOLSP: {{.*}}zmheogsuian
// CHECK: zvdotphxgasuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x35]
         zvdotphxgasuian 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasuian
// CHECK: zmheogsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x38]
         zmheogsmf 3, 4, 5
// NOLSP: {{.*}}zmheogsmf
// CHECK: zvdotphxgasmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x39]
         zvdotphxgasmf 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasmf
// CHECK: zmheogsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x3a]
         zmheogsmfaa 3, 4, 5
// NOLSP: {{.*}}zmheogsmfaa
// CHECK: zvdotphxgasmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x3b]
         zvdotphxgasmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasmfaa
// CHECK: zmheogsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x3c]
         zmheogsmfan 3, 4, 5
// NOLSP: {{.*}}zmheogsmfan
// CHECK: zvdotphxgasmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x3d]
         zvdotphxgasmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphxgasmfan
// CHECK: zmhogui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x40]
         zmhogui 3, 4, 5
// NOLSP: {{.*}}zmhogui
// CHECK: zvdotphgsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x41]
         zvdotphgsui 3, 4, 5
// NOLSP: {{.*}}zvdotphgsui
// CHECK: zmhoguiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x42]
         zmhoguiaa 3, 4, 5
// NOLSP: {{.*}}zmhoguiaa
// CHECK: zvdotphgsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x43]
         zvdotphgsuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgsuiaa
// CHECK: zmhoguian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x44]
         zmhoguian 3, 4, 5
// NOLSP: {{.*}}zmhoguian
// CHECK: zvdotphgsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x45]
         zvdotphgsuian 3, 4, 5
// NOLSP: {{.*}}zvdotphgsuian
// CHECK: zmhogsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x48]
         zmhogsi 3, 4, 5
// NOLSP: {{.*}}zmhogsi
// CHECK: zvdotphgssi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x49]
         zvdotphgssi 3, 4, 5
// NOLSP: {{.*}}zvdotphgssi
// CHECK: zmhogsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x4a]
         zmhogsiaa 3, 4, 5
// NOLSP: {{.*}}zmhogsiaa
// CHECK: zvdotphgssiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x4b]
         zvdotphgssiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgssiaa
// CHECK: zmhogsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x4c]
         zmhogsian 3, 4, 5
// NOLSP: {{.*}}zmhogsian
// CHECK: zvdotphgssian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x4d]
         zvdotphgssian 3, 4, 5
// NOLSP: {{.*}}zvdotphgssian
// CHECK: zmhogsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x50]
         zmhogsui 3, 4, 5
// NOLSP: {{.*}}zmhogsui
// CHECK: zvdotphgssui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x51]
         zvdotphgssui 3, 4, 5
// NOLSP: {{.*}}zvdotphgssui
// CHECK: zmhogsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x52]
         zmhogsuiaa 3, 4, 5
// NOLSP: {{.*}}zmhogsuiaa
// CHECK: zvdotphgssuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x53]
         zvdotphgssuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgssuiaa
// CHECK: zmhogsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x54]
         zmhogsuian 3, 4, 5
// NOLSP: {{.*}}zmhogsuian
// CHECK: zvdotphgssuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x55]
         zvdotphgssuian 3, 4, 5
// NOLSP: {{.*}}zvdotphgssuian
// CHECK: zmhogsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x58]
         zmhogsmf 3, 4, 5
// NOLSP: {{.*}}zmhogsmf
// CHECK: zvdotphgssmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x59]
         zvdotphgssmf 3, 4, 5
// NOLSP: {{.*}}zvdotphgssmf
// CHECK: zmhogsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x5a]
         zmhogsmfaa 3, 4, 5
// NOLSP: {{.*}}zmhogsmfaa
// CHECK: zvdotphgssmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x5b]
         zvdotphgssmfaa 3, 4, 5
// NOLSP: {{.*}}zvdotphgssmfaa
// CHECK: zmhogsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x5c]
         zmhogsmfan 3, 4, 5
// NOLSP: {{.*}}zmhogsmfan
// CHECK: zvdotphgssmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x5d]
         zvdotphgssmfan 3, 4, 5
// NOLSP: {{.*}}zvdotphgssmfan
// CHECK: zmwgui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x60]
         zmwgui 3, 4, 5
// NOLSP: {{.*}}zmwgui
// CHECK: zmwguiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x62]
         zmwguiaa 3, 4, 5
// NOLSP: {{.*}}zmwguiaa
// CHECK: zmwguiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x63]
         zmwguiaas 3, 4, 5
// NOLSP: {{.*}}zmwguiaas
// CHECK: zmwguian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x64]
         zmwguian 3, 4, 5
// NOLSP: {{.*}}zmwguian
// CHECK: zmwguians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x65]
         zmwguians 3, 4, 5
// NOLSP: {{.*}}zmwguians
// CHECK: zmwgsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x68]
         zmwgsi 3, 4, 5
// NOLSP: {{.*}}zmwgsi
// CHECK: zmwgsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x6a]
         zmwgsiaa 3, 4, 5
// NOLSP: {{.*}}zmwgsiaa
// CHECK: zmwgsiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x6b]
         zmwgsiaas 3, 4, 5
// NOLSP: {{.*}}zmwgsiaas
// CHECK: zmwgsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x6c]
         zmwgsian 3, 4, 5
// NOLSP: {{.*}}zmwgsian
// CHECK: zmwgsians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x6d]
         zmwgsians 3, 4, 5
// NOLSP: {{.*}}zmwgsians
// CHECK: zmwgsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x70]
         zmwgsui 3, 4, 5
// NOLSP: {{.*}}zmwgsui
// CHECK: zmwgsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x72]
         zmwgsuiaa 3, 4, 5
// NOLSP: {{.*}}zmwgsuiaa
// CHECK: zmwgsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x73]
         zmwgsuiaas 3, 4, 5
// NOLSP: {{.*}}zmwgsuiaas
// CHECK: zmwgsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x74]
         zmwgsuian 3, 4, 5
// NOLSP: {{.*}}zmwgsuian
// CHECK: zmwgsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x75]
         zmwgsuians 3, 4, 5
// NOLSP: {{.*}}zmwgsuians
// CHECK: zmwgsmf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x78]
         zmwgsmf 3, 4, 5
// NOLSP: {{.*}}zmwgsmf
// CHECK: zmwgsmfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x79]
         zmwgsmfr 3, 4, 5
// NOLSP: {{.*}}zmwgsmfr
// CHECK: zmwgsmfaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x7a]
         zmwgsmfaa 3, 4, 5
// NOLSP: {{.*}}zmwgsmfaa
// CHECK: zmwgsmfraa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x7b]
         zmwgsmfraa 3, 4, 5
// NOLSP: {{.*}}zmwgsmfraa
// CHECK: zmwgsmfan 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x7c]
         zmwgsmfan 3, 4, 5
// NOLSP: {{.*}}zmwgsmfan
// CHECK: zmwgsmfran 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x7d]
         zmwgsmfran 3, 4, 5
// NOLSP: {{.*}}zmwgsmfran
// CHECK: zvmhului 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x80]
         zvmhului 3, 4, 5
// NOLSP: {{.*}}zvmhului
// CHECK: zvmhuluiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x82]
         zvmhuluiaa 3, 4, 5
// NOLSP: {{.*}}zvmhuluiaa
// CHECK: zvmhuluiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x83]
         zvmhuluiaas 3, 4, 5
// NOLSP: {{.*}}zvmhuluiaas
// CHECK: zvmhuluian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x84]
         zvmhuluian 3, 4, 5
// NOLSP: {{.*}}zvmhuluian
// CHECK: zvmhuluians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x85]
         zvmhuluians 3, 4, 5
// NOLSP: {{.*}}zvmhuluians
// CHECK: zvmhuluianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x86]
         zvmhuluianp 3, 4, 5
// NOLSP: {{.*}}zvmhuluianp
// CHECK: zvmhuluianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x87]
         zvmhuluianps 3, 4, 5
// NOLSP: {{.*}}zvmhuluianps
// CHECK: zvmhulsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x88]
         zvmhulsi 3, 4, 5
// NOLSP: {{.*}}zvmhulsi
// CHECK: zvmhulsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8a]
         zvmhulsiaa 3, 4, 5
// NOLSP: {{.*}}zvmhulsiaa
// CHECK: zvmhulsiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8b]
         zvmhulsiaas 3, 4, 5
// NOLSP: {{.*}}zvmhulsiaas
// CHECK: zvmhulsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8c]
         zvmhulsian 3, 4, 5
// NOLSP: {{.*}}zvmhulsian
// CHECK: zvmhulsians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8d]
         zvmhulsians 3, 4, 5
// NOLSP: {{.*}}zvmhulsians
// CHECK: zvmhulsianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8e]
         zvmhulsianp 3, 4, 5
// NOLSP: {{.*}}zvmhulsianp
// CHECK: zvmhulsianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x8f]
         zvmhulsianps 3, 4, 5
// NOLSP: {{.*}}zvmhulsianps
// CHECK: zvmhulsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x90]
         zvmhulsui 3, 4, 5
// NOLSP: {{.*}}zvmhulsui
// CHECK: zvmhulsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x92]
         zvmhulsuiaa 3, 4, 5
// NOLSP: {{.*}}zvmhulsuiaa
// CHECK: zvmhulsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x93]
         zvmhulsuiaas 3, 4, 5
// NOLSP: {{.*}}zvmhulsuiaas
// CHECK: zvmhulsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x94]
         zvmhulsuian 3, 4, 5
// NOLSP: {{.*}}zvmhulsuian
// CHECK: zvmhulsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x95]
         zvmhulsuians 3, 4, 5
// NOLSP: {{.*}}zvmhulsuians
// CHECK: zvmhulsuianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x96]
         zvmhulsuianp 3, 4, 5
// NOLSP: {{.*}}zvmhulsuianp
// CHECK: zvmhulsuianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x97]
         zvmhulsuianps 3, 4, 5
// NOLSP: {{.*}}zvmhulsuianps
// CHECK: zvmhulsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x98]
         zvmhulsf 3, 4, 5
// NOLSP: {{.*}}zvmhulsf
// CHECK: zvmhulsfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x99]
         zvmhulsfr 3, 4, 5
// NOLSP: {{.*}}zvmhulsfr
// CHECK: zvmhulsfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9a]
         zvmhulsfaas 3, 4, 5
// NOLSP: {{.*}}zvmhulsfaas
// CHECK: zvmhulsfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9b]
         zvmhulsfraas 3, 4, 5
// NOLSP: {{.*}}zvmhulsfraas
// CHECK: zvmhulsfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9c]
         zvmhulsfans 3, 4, 5
// NOLSP: {{.*}}zvmhulsfans
// CHECK: zvmhulsfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9d]
         zvmhulsfrans 3, 4, 5
// NOLSP: {{.*}}zvmhulsfrans
// CHECK: zvmhulsfanps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9e]
         zvmhulsfanps 3, 4, 5
// NOLSP: {{.*}}zvmhulsfanps
// CHECK: zvmhulsfranps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0x9f]
         zvmhulsfranps 3, 4, 5
// NOLSP: {{.*}}zvmhulsfranps
// CHECK: zvmhllui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa0]
         zvmhllui 3, 4, 5
// NOLSP: {{.*}}zvmhllui
// CHECK: zvmhlluiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa2]
         zvmhlluiaa 3, 4, 5
// NOLSP: {{.*}}zvmhlluiaa
// CHECK: zvmhlluiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa3]
         zvmhlluiaas 3, 4, 5
// NOLSP: {{.*}}zvmhlluiaas
// CHECK: zvmhlluian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa4]
         zvmhlluian 3, 4, 5
// NOLSP: {{.*}}zvmhlluian
// CHECK: zvmhlluians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa5]
         zvmhlluians 3, 4, 5
// NOLSP: {{.*}}zvmhlluians
// CHECK: zvmhlluianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa6]
         zvmhlluianp 3, 4, 5
// NOLSP: {{.*}}zvmhlluianp
// CHECK: zvmhlluianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa7]
         zvmhlluianps 3, 4, 5
// NOLSP: {{.*}}zvmhlluianps
// CHECK: zvmhllsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xa8]
         zvmhllsi 3, 4, 5
// NOLSP: {{.*}}zvmhllsi
// CHECK: zvmhllsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xaa]
         zvmhllsiaa 3, 4, 5
// NOLSP: {{.*}}zvmhllsiaa
// CHECK: zvmhllsiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xab]
         zvmhllsiaas 3, 4, 5
// NOLSP: {{.*}}zvmhllsiaas
// CHECK: zvmhllsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xac]
         zvmhllsian 3, 4, 5
// NOLSP: {{.*}}zvmhllsian
// CHECK: zvmhllsians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xad]
         zvmhllsians 3, 4, 5
// NOLSP: {{.*}}zvmhllsians
// CHECK: zvmhllsianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xae]
         zvmhllsianp 3, 4, 5
// NOLSP: {{.*}}zvmhllsianp
// CHECK: zvmhllsianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xaf]
         zvmhllsianps 3, 4, 5
// NOLSP: {{.*}}zvmhllsianps
// CHECK: zvmhllsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb0]
         zvmhllsui 3, 4, 5
// NOLSP: {{.*}}zvmhllsui
// CHECK: zvmhllsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb2]
         zvmhllsuiaa 3, 4, 5
// NOLSP: {{.*}}zvmhllsuiaa
// CHECK: zvmhllsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb3]
         zvmhllsuiaas 3, 4, 5
// NOLSP: {{.*}}zvmhllsuiaas
// CHECK: zvmhllsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb4]
         zvmhllsuian 3, 4, 5
// NOLSP: {{.*}}zvmhllsuian
// CHECK: zvmhllsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb5]
         zvmhllsuians 3, 4, 5
// NOLSP: {{.*}}zvmhllsuians
// CHECK: zvmhllsuianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb6]
         zvmhllsuianp 3, 4, 5
// NOLSP: {{.*}}zvmhllsuianp
// CHECK: zvmhllsuianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb7]
         zvmhllsuianps 3, 4, 5
// NOLSP: {{.*}}zvmhllsuianps
// CHECK: zvmhllsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb8]
         zvmhllsf 3, 4, 5
// NOLSP: {{.*}}zvmhllsf
// CHECK: zvmhllsfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xb9]
         zvmhllsfr 3, 4, 5
// NOLSP: {{.*}}zvmhllsfr
// CHECK: zvmhllsfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xba]
         zvmhllsfaas 3, 4, 5
// NOLSP: {{.*}}zvmhllsfaas
// CHECK: zvmhllsfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xbb]
         zvmhllsfraas 3, 4, 5
// NOLSP: {{.*}}zvmhllsfraas
// CHECK: zvmhllsfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xbc]
         zvmhllsfans 3, 4, 5
// NOLSP: {{.*}}zvmhllsfans
// CHECK: zvmhllsfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xbd]
         zvmhllsfrans 3, 4, 5
// NOLSP: {{.*}}zvmhllsfrans
// CHECK: zvmhllsfanps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xbe]
         zvmhllsfanps 3, 4, 5
// NOLSP: {{.*}}zvmhllsfanps
// CHECK: zvmhllsfranps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xbf]
         zvmhllsfranps 3, 4, 5
// NOLSP: {{.*}}zvmhllsfranps
// CHECK: zvmhuuui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc0]
         zvmhuuui 3, 4, 5
// NOLSP: {{.*}}zvmhuuui
// CHECK: zvmhuuuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc2]
         zvmhuuuiaa 3, 4, 5
// NOLSP: {{.*}}zvmhuuuiaa
// CHECK: zvmhuuuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc3]
         zvmhuuuiaas 3, 4, 5
// NOLSP: {{.*}}zvmhuuuiaas
// CHECK: zvmhuuuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc4]
         zvmhuuuian 3, 4, 5
// NOLSP: {{.*}}zvmhuuuian
// CHECK: zvmhuuuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc5]
         zvmhuuuians 3, 4, 5
// NOLSP: {{.*}}zvmhuuuians
// CHECK: zvmhuuuianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc6]
         zvmhuuuianp 3, 4, 5
// NOLSP: {{.*}}zvmhuuuianp
// CHECK: zvmhuuuianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc7]
         zvmhuuuianps 3, 4, 5
// NOLSP: {{.*}}zvmhuuuianps
// CHECK: zvmhuusi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xc8]
         zvmhuusi 3, 4, 5
// NOLSP: {{.*}}zvmhuusi
// CHECK: zvmhuusiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xca]
         zvmhuusiaa 3, 4, 5
// NOLSP: {{.*}}zvmhuusiaa
// CHECK: zvmhuusiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xcb]
         zvmhuusiaas 3, 4, 5
// NOLSP: {{.*}}zvmhuusiaas
// CHECK: zvmhuusian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xcc]
         zvmhuusian 3, 4, 5
// NOLSP: {{.*}}zvmhuusian
// CHECK: zvmhuusians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xcd]
         zvmhuusians 3, 4, 5
// NOLSP: {{.*}}zvmhuusians
// CHECK: zvmhuusianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xce]
         zvmhuusianp 3, 4, 5
// NOLSP: {{.*}}zvmhuusianp
// CHECK: zvmhuusianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xcf]
         zvmhuusianps 3, 4, 5
// NOLSP: {{.*}}zvmhuusianps
// CHECK: zvmhuusui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd0]
         zvmhuusui 3, 4, 5
// NOLSP: {{.*}}zvmhuusui
// CHECK: zvmhuusuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd2]
         zvmhuusuiaa 3, 4, 5
// NOLSP: {{.*}}zvmhuusuiaa
// CHECK: zvmhuusuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd3]
         zvmhuusuiaas 3, 4, 5
// NOLSP: {{.*}}zvmhuusuiaas
// CHECK: zvmhuusuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd4]
         zvmhuusuian 3, 4, 5
// NOLSP: {{.*}}zvmhuusuian
// CHECK: zvmhuusuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd5]
         zvmhuusuians 3, 4, 5
// NOLSP: {{.*}}zvmhuusuians
// CHECK: zvmhuusuianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd6]
         zvmhuusuianp 3, 4, 5
// NOLSP: {{.*}}zvmhuusuianp
// CHECK: zvmhuusuianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd7]
         zvmhuusuianps 3, 4, 5
// NOLSP: {{.*}}zvmhuusuianps
// CHECK: zvmhuusf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd8]
         zvmhuusf 3, 4, 5
// NOLSP: {{.*}}zvmhuusf
// CHECK: zvmhuusfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xd9]
         zvmhuusfr 3, 4, 5
// NOLSP: {{.*}}zvmhuusfr
// CHECK: zvmhuusfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xda]
         zvmhuusfaas 3, 4, 5
// NOLSP: {{.*}}zvmhuusfaas
// CHECK: zvmhuusfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xdb]
         zvmhuusfraas 3, 4, 5
// NOLSP: {{.*}}zvmhuusfraas
// CHECK: zvmhuusfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xdc]
         zvmhuusfans 3, 4, 5
// NOLSP: {{.*}}zvmhuusfans
// CHECK: zvmhuusfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xdd]
         zvmhuusfrans 3, 4, 5
// NOLSP: {{.*}}zvmhuusfrans
// CHECK: zvmhuusfanps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xde]
         zvmhuusfanps 3, 4, 5
// NOLSP: {{.*}}zvmhuusfanps
// CHECK: zvmhuusfranps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xdf]
         zvmhuusfranps 3, 4, 5
// NOLSP: {{.*}}zvmhuusfranps
// CHECK: zvmhxlui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe0]
         zvmhxlui 3, 4, 5
// NOLSP: {{.*}}zvmhxlui
// CHECK: zvmhxluiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe2]
         zvmhxluiaa 3, 4, 5
// NOLSP: {{.*}}zvmhxluiaa
// CHECK: zvmhxluiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe3]
         zvmhxluiaas 3, 4, 5
// NOLSP: {{.*}}zvmhxluiaas
// CHECK: zvmhxluian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe4]
         zvmhxluian 3, 4, 5
// NOLSP: {{.*}}zvmhxluian
// CHECK: zvmhxluians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe5]
         zvmhxluians 3, 4, 5
// NOLSP: {{.*}}zvmhxluians
// CHECK: zvmhxluianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe6]
         zvmhxluianp 3, 4, 5
// NOLSP: {{.*}}zvmhxluianp
// CHECK: zvmhxluianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe7]
         zvmhxluianps 3, 4, 5
// NOLSP: {{.*}}zvmhxluianps
// CHECK: zvmhxlsi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xe8]
         zvmhxlsi 3, 4, 5
// NOLSP: {{.*}}zvmhxlsi
// CHECK: zvmhxlsiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xea]
         zvmhxlsiaa 3, 4, 5
// NOLSP: {{.*}}zvmhxlsiaa
// CHECK: zvmhxlsiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xeb]
         zvmhxlsiaas 3, 4, 5
// NOLSP: {{.*}}zvmhxlsiaas
// CHECK: zvmhxlsian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xec]
         zvmhxlsian 3, 4, 5
// NOLSP: {{.*}}zvmhxlsian
// CHECK: zvmhxlsians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xed]
         zvmhxlsians 3, 4, 5
// NOLSP: {{.*}}zvmhxlsians
// CHECK: zvmhxlsianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xee]
         zvmhxlsianp 3, 4, 5
// NOLSP: {{.*}}zvmhxlsianp
// CHECK: zvmhxlsianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xef]
         zvmhxlsianps 3, 4, 5
// NOLSP: {{.*}}zvmhxlsianps
// CHECK: zvmhxlsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf0]
         zvmhxlsui 3, 4, 5
// NOLSP: {{.*}}zvmhxlsui
// CHECK: zvmhxlsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf2]
         zvmhxlsuiaa 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuiaa
// CHECK: zvmhxlsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf3]
         zvmhxlsuiaas 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuiaas
// CHECK: zvmhxlsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf4]
         zvmhxlsuian 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuian
// CHECK: zvmhxlsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf5]
         zvmhxlsuians 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuians
// CHECK: zvmhxlsuianp 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf6]
         zvmhxlsuianp 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuianp
// CHECK: zvmhxlsuianps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf7]
         zvmhxlsuianps 3, 4, 5
// NOLSP: {{.*}}zvmhxlsuianps
// CHECK: zvmhxlsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf8]
         zvmhxlsf 3, 4, 5
// NOLSP: {{.*}}zvmhxlsf
// CHECK: zvmhxlsfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xf9]
         zvmhxlsfr 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfr
// CHECK: zvmhxlsfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xfa]
         zvmhxlsfaas 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfaas
// CHECK: zvmhxlsfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xfb]
         zvmhxlsfraas 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfraas
// CHECK: zvmhxlsfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xfc]
         zvmhxlsfans 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfans
// CHECK: zvmhxlsfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xfd]
         zvmhxlsfrans 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfrans
// CHECK: zvmhxlsfanps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xfe]
         zvmhxlsfanps 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfanps
// CHECK: zvmhxlsfranps 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2d,0xff]
         zvmhxlsfranps 3, 4, 5
// NOLSP: {{.*}}zvmhxlsfranps
// CHECK: zmheui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x00]
         zmheui 3, 4, 5
// NOLSP: {{.*}}zmheui
// CHECK: zmheuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x02]
         zmheuiaa 3, 4, 5
// NOLSP: {{.*}}zmheuiaa
// CHECK: zmheuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x03]
         zmheuiaas 3, 4, 5
// NOLSP: {{.*}}zmheuiaas
// CHECK: zmheuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x04]
         zmheuian 3, 4, 5
// NOLSP: {{.*}}zmheuian
// CHECK: zmheuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x05]
         zmheuians 3, 4, 5
// NOLSP: {{.*}}zmheuians
// CHECK: zmhesi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x08]
         zmhesi 3, 4, 5
// NOLSP: {{.*}}zmhesi
// CHECK: zmhesiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x0a]
         zmhesiaa 3, 4, 5
// NOLSP: {{.*}}zmhesiaa
// CHECK: zmhesiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x0b]
         zmhesiaas 3, 4, 5
// NOLSP: {{.*}}zmhesiaas
// CHECK: zmhesian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x0c]
         zmhesian 3, 4, 5
// NOLSP: {{.*}}zmhesian
// CHECK: zmhesians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x0d]
         zmhesians 3, 4, 5
// NOLSP: {{.*}}zmhesians
// CHECK: zmhesui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x10]
         zmhesui 3, 4, 5
// NOLSP: {{.*}}zmhesui
// CHECK: zmhesuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x12]
         zmhesuiaa 3, 4, 5
// NOLSP: {{.*}}zmhesuiaa
// CHECK: zmhesuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x13]
         zmhesuiaas 3, 4, 5
// NOLSP: {{.*}}zmhesuiaas
// CHECK: zmhesuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x14]
         zmhesuian 3, 4, 5
// NOLSP: {{.*}}zmhesuian
// CHECK: zmhesuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x15]
         zmhesuians 3, 4, 5
// NOLSP: {{.*}}zmhesuians
// CHECK: zmhesf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x18]
         zmhesf 3, 4, 5
// NOLSP: {{.*}}zmhesf
// CHECK: zmhesfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x19]
         zmhesfr 3, 4, 5
// NOLSP: {{.*}}zmhesfr
// CHECK: zmhesfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x1a]
         zmhesfaas 3, 4, 5
// NOLSP: {{.*}}zmhesfaas
// CHECK: zmhesfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x1b]
         zmhesfraas 3, 4, 5
// NOLSP: {{.*}}zmhesfraas
// CHECK: zmhesfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x1c]
         zmhesfans 3, 4, 5
// NOLSP: {{.*}}zmhesfans
// CHECK: zmhesfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x1d]
         zmhesfrans 3, 4, 5
// NOLSP: {{.*}}zmhesfrans
// CHECK: zmheoui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x20]
         zmheoui 3, 4, 5
// NOLSP: {{.*}}zmheoui
// CHECK: zmheouiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x22]
         zmheouiaa 3, 4, 5
// NOLSP: {{.*}}zmheouiaa
// CHECK: zmheouiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x23]
         zmheouiaas 3, 4, 5
// NOLSP: {{.*}}zmheouiaas
// CHECK: zmheouian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x24]
         zmheouian 3, 4, 5
// NOLSP: {{.*}}zmheouian
// CHECK: zmheouians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x25]
         zmheouians 3, 4, 5
// NOLSP: {{.*}}zmheouians
// CHECK: zmheosi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x28]
         zmheosi 3, 4, 5
// NOLSP: {{.*}}zmheosi
// CHECK: zmheosiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x2a]
         zmheosiaa 3, 4, 5
// NOLSP: {{.*}}zmheosiaa
// CHECK: zmheosiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x2b]
         zmheosiaas 3, 4, 5
// NOLSP: {{.*}}zmheosiaas
// CHECK: zmheosian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x2c]
         zmheosian 3, 4, 5
// NOLSP: {{.*}}zmheosian
// CHECK: zmheosians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x2d]
         zmheosians 3, 4, 5
// NOLSP: {{.*}}zmheosians
// CHECK: zmheosui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x30]
         zmheosui 3, 4, 5
// NOLSP: {{.*}}zmheosui
// CHECK: zmheosuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x32]
         zmheosuiaa 3, 4, 5
// NOLSP: {{.*}}zmheosuiaa
// CHECK: zmheosuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x33]
         zmheosuiaas 3, 4, 5
// NOLSP: {{.*}}zmheosuiaas
// CHECK: zmheosuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x34]
         zmheosuian 3, 4, 5
// NOLSP: {{.*}}zmheosuian
// CHECK: zmheosuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x35]
         zmheosuians 3, 4, 5
// NOLSP: {{.*}}zmheosuians
// CHECK: zmheosf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x38]
         zmheosf 3, 4, 5
// NOLSP: {{.*}}zmheosf
// CHECK: zmheosfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x39]
         zmheosfr 3, 4, 5
// NOLSP: {{.*}}zmheosfr
// CHECK: zmheosfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x3a]
         zmheosfaas 3, 4, 5
// NOLSP: {{.*}}zmheosfaas
// CHECK: zmheosfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x3b]
         zmheosfraas 3, 4, 5
// NOLSP: {{.*}}zmheosfraas
// CHECK: zmheosfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x3c]
         zmheosfans 3, 4, 5
// NOLSP: {{.*}}zmheosfans
// CHECK: zmheosfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x3d]
         zmheosfrans 3, 4, 5
// NOLSP: {{.*}}zmheosfrans
// CHECK: zmhoui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x40]
         zmhoui 3, 4, 5
// NOLSP: {{.*}}zmhoui
// CHECK: zmhouiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x42]
         zmhouiaa 3, 4, 5
// NOLSP: {{.*}}zmhouiaa
// CHECK: zmhouiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x43]
         zmhouiaas 3, 4, 5
// NOLSP: {{.*}}zmhouiaas
// CHECK: zmhouian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x44]
         zmhouian 3, 4, 5
// NOLSP: {{.*}}zmhouian
// CHECK: zmhouians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x45]
         zmhouians 3, 4, 5
// NOLSP: {{.*}}zmhouians
// CHECK: zmhosi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x48]
         zmhosi 3, 4, 5
// NOLSP: {{.*}}zmhosi
// CHECK: zmhosiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x4a]
         zmhosiaa 3, 4, 5
// NOLSP: {{.*}}zmhosiaa
// CHECK: zmhosiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x4b]
         zmhosiaas 3, 4, 5
// NOLSP: {{.*}}zmhosiaas
// CHECK: zmhosian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x4c]
         zmhosian 3, 4, 5
// NOLSP: {{.*}}zmhosian
// CHECK: zmhosians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x4d]
         zmhosians 3, 4, 5
// NOLSP: {{.*}}zmhosians
// CHECK: zmhosui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x50]
         zmhosui 3, 4, 5
// NOLSP: {{.*}}zmhosui
// CHECK: zmhosuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x52]
         zmhosuiaa 3, 4, 5
// NOLSP: {{.*}}zmhosuiaa
// CHECK: zmhosuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x53]
         zmhosuiaas 3, 4, 5
// NOLSP: {{.*}}zmhosuiaas
// CHECK: zmhosuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x54]
         zmhosuian 3, 4, 5
// NOLSP: {{.*}}zmhosuian
// CHECK: zmhosuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x55]
         zmhosuians 3, 4, 5
// NOLSP: {{.*}}zmhosuians
// CHECK: zmhosf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x58]
         zmhosf 3, 4, 5
// NOLSP: {{.*}}zmhosf
// CHECK: zmhosfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x59]
         zmhosfr 3, 4, 5
// NOLSP: {{.*}}zmhosfr
// CHECK: zmhosfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x5a]
         zmhosfaas 3, 4, 5
// NOLSP: {{.*}}zmhosfaas
// CHECK: zmhosfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x5b]
         zmhosfraas 3, 4, 5
// NOLSP: {{.*}}zmhosfraas
// CHECK: zmhosfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x5c]
         zmhosfans 3, 4, 5
// NOLSP: {{.*}}zmhosfans
// CHECK: zmhosfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x5d]
         zmhosfrans 3, 4, 5
// NOLSP: {{.*}}zmhosfrans
// CHECK: zvmhuih 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x60]
         zvmhuih 3, 4, 5
// NOLSP: {{.*}}zvmhuih
// CHECK: zvmhuihs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x61]
         zvmhuihs 3, 4, 5
// NOLSP: {{.*}}zvmhuihs
// CHECK: zvmhuiaah 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x62]
         zvmhuiaah 3, 4, 5
// NOLSP: {{.*}}zvmhuiaah
// CHECK: zvmhuiaahs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x63]
         zvmhuiaahs 3, 4, 5
// NOLSP: {{.*}}zvmhuiaahs
// CHECK: zvmhuianh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x64]
         zvmhuianh 3, 4, 5
// NOLSP: {{.*}}zvmhuianh
// CHECK: zvmhuianhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x65]
         zvmhuianhs 3, 4, 5
// NOLSP: {{.*}}zvmhuianhs
// CHECK: zvmhsihs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x69]
         zvmhsihs 3, 4, 5
// NOLSP: {{.*}}zvmhsihs
// CHECK: zvmhsiaahs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x6b]
         zvmhsiaahs 3, 4, 5
// NOLSP: {{.*}}zvmhsiaahs
// CHECK: zvmhsianhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x6d]
         zvmhsianhs 3, 4, 5
// NOLSP: {{.*}}zvmhsianhs
// CHECK: zvmhsuihs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x71]
         zvmhsuihs 3, 4, 5
// NOLSP: {{.*}}zvmhsuihs
// CHECK: zvmhsuiaahs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x73]
         zvmhsuiaahs 3, 4, 5
// NOLSP: {{.*}}zvmhsuiaahs
// CHECK: zvmhsuianhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x75]
         zvmhsuianhs 3, 4, 5
// NOLSP: {{.*}}zvmhsuianhs
// CHECK: zvmhsfh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x78]
         zvmhsfh 3, 4, 5
// NOLSP: {{.*}}zvmhsfh
// CHECK: zvmhsfrh 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x79]
         zvmhsfrh 3, 4, 5
// NOLSP: {{.*}}zvmhsfrh
// CHECK: zvmhsfaahs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x7a]
         zvmhsfaahs 3, 4, 5
// NOLSP: {{.*}}zvmhsfaahs
// CHECK: zvmhsfraahs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x7b]
         zvmhsfraahs 3, 4, 5
// NOLSP: {{.*}}zvmhsfraahs
// CHECK: zvmhsfanhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x7c]
         zvmhsfanhs 3, 4, 5
// NOLSP: {{.*}}zvmhsfanhs
// CHECK: zvmhsfranhs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x7d]
         zvmhsfranhs 3, 4, 5
// NOLSP: {{.*}}zvmhsfranhs
// CHECK: zvdotphaui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x80]
         zvdotphaui 3, 4, 5
// NOLSP: {{.*}}zvdotphaui
// CHECK: zvdotphauis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x81]
         zvdotphauis 3, 4, 5
// NOLSP: {{.*}}zvdotphauis
// CHECK: zvdotphauiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x82]
         zvdotphauiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphauiaa
// CHECK: zvdotphauiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x83]
         zvdotphauiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphauiaas
// CHECK: zvdotphauian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x84]
         zvdotphauian 3, 4, 5
// NOLSP: {{.*}}zvdotphauian
// CHECK: zvdotphauians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x85]
         zvdotphauians 3, 4, 5
// NOLSP: {{.*}}zvdotphauians
// CHECK: zvdotphasi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x88]
         zvdotphasi 3, 4, 5
// NOLSP: {{.*}}zvdotphasi
// CHECK: zvdotphasis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x89]
         zvdotphasis 3, 4, 5
// NOLSP: {{.*}}zvdotphasis
// CHECK: zvdotphasiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x8a]
         zvdotphasiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphasiaa
// CHECK: zvdotphasiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x8b]
         zvdotphasiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphasiaas
// CHECK: zvdotphasian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x8c]
         zvdotphasian 3, 4, 5
// NOLSP: {{.*}}zvdotphasian
// CHECK: zvdotphasians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x8d]
         zvdotphasians 3, 4, 5
// NOLSP: {{.*}}zvdotphasians
// CHECK: zvdotphasui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x90]
         zvdotphasui 3, 4, 5
// NOLSP: {{.*}}zvdotphasui
// CHECK: zvdotphasuis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x91]
         zvdotphasuis 3, 4, 5
// NOLSP: {{.*}}zvdotphasuis
// CHECK: zvdotphasuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x92]
         zvdotphasuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphasuiaa
// CHECK: zvdotphasuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x93]
         zvdotphasuiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphasuiaas
// CHECK: zvdotphasuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x94]
         zvdotphasuian 3, 4, 5
// NOLSP: {{.*}}zvdotphasuian
// CHECK: zvdotphasuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x95]
         zvdotphasuians 3, 4, 5
// NOLSP: {{.*}}zvdotphasuians
// CHECK: zvdotphasfs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x98]
         zvdotphasfs 3, 4, 5
// NOLSP: {{.*}}zvdotphasfs
// CHECK: zvdotphasfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x99]
         zvdotphasfrs 3, 4, 5
// NOLSP: {{.*}}zvdotphasfrs
// CHECK: zvdotphasfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x9a]
         zvdotphasfaas 3, 4, 5
// NOLSP: {{.*}}zvdotphasfaas
// CHECK: zvdotphasfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x9b]
         zvdotphasfraas 3, 4, 5
// NOLSP: {{.*}}zvdotphasfraas
// CHECK: zvdotphasfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x9c]
         zvdotphasfans 3, 4, 5
// NOLSP: {{.*}}zvdotphasfans
// CHECK: zvdotphasfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0x9d]
         zvdotphasfrans 3, 4, 5
// NOLSP: {{.*}}zvdotphasfrans
// CHECK: zvdotphxaui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa0]
         zvdotphxaui 3, 4, 5
// NOLSP: {{.*}}zvdotphxaui
// CHECK: zvdotphxauis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa1]
         zvdotphxauis 3, 4, 5
// NOLSP: {{.*}}zvdotphxauis
// CHECK: zvdotphxauiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa2]
         zvdotphxauiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxauiaa
// CHECK: zvdotphxauiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa3]
         zvdotphxauiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphxauiaas
// CHECK: zvdotphxauian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa4]
         zvdotphxauian 3, 4, 5
// NOLSP: {{.*}}zvdotphxauian
// CHECK: zvdotphxauians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa5]
         zvdotphxauians 3, 4, 5
// NOLSP: {{.*}}zvdotphxauians
// CHECK: zvdotphxasi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa8]
         zvdotphxasi 3, 4, 5
// NOLSP: {{.*}}zvdotphxasi
// CHECK: zvdotphxasis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xa9]
         zvdotphxasis 3, 4, 5
// NOLSP: {{.*}}zvdotphxasis
// CHECK: zvdotphxasiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xaa]
         zvdotphxasiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxasiaa
// CHECK: zvdotphxasiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xab]
         zvdotphxasiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphxasiaas
// CHECK: zvdotphxasian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xac]
         zvdotphxasian 3, 4, 5
// NOLSP: {{.*}}zvdotphxasian
// CHECK: zvdotphxasians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xad]
         zvdotphxasians 3, 4, 5
// NOLSP: {{.*}}zvdotphxasians
// CHECK: zvdotphxasui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb0]
         zvdotphxasui 3, 4, 5
// NOLSP: {{.*}}zvdotphxasui
// CHECK: zvdotphxasuis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb1]
         zvdotphxasuis 3, 4, 5
// NOLSP: {{.*}}zvdotphxasuis
// CHECK: zvdotphxasuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb2]
         zvdotphxasuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphxasuiaa
// CHECK: zvdotphxasuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb3]
         zvdotphxasuiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphxasuiaas
// CHECK: zvdotphxasuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb4]
         zvdotphxasuian 3, 4, 5
// NOLSP: {{.*}}zvdotphxasuian
// CHECK: zvdotphxasuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb5]
         zvdotphxasuians 3, 4, 5
// NOLSP: {{.*}}zvdotphxasuians
// CHECK: zvdotphxasfs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb8]
         zvdotphxasfs 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfs
// CHECK: zvdotphxasfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xb9]
         zvdotphxasfrs 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfrs
// CHECK: zvdotphxasfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xba]
         zvdotphxasfaas 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfaas
// CHECK: zvdotphxasfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xbb]
         zvdotphxasfraas 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfraas
// CHECK: zvdotphxasfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xbc]
         zvdotphxasfans 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfans
// CHECK: zvdotphxasfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xbd]
         zvdotphxasfrans 3, 4, 5
// NOLSP: {{.*}}zvdotphxasfrans
// CHECK: zvdotphsui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc0]
         zvdotphsui 3, 4, 5
// NOLSP: {{.*}}zvdotphsui
// CHECK: zvdotphsuis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc1]
         zvdotphsuis 3, 4, 5
// NOLSP: {{.*}}zvdotphsuis
// CHECK: zvdotphsuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc2]
         zvdotphsuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphsuiaa
// CHECK: zvdotphsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc3]
         zvdotphsuiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphsuiaas
// CHECK: zvdotphsuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc4]
         zvdotphsuian 3, 4, 5
// NOLSP: {{.*}}zvdotphsuian
// CHECK: zvdotphsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc5]
         zvdotphsuians 3, 4, 5
// NOLSP: {{.*}}zvdotphsuians
// CHECK: zvdotphssi 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc8]
         zvdotphssi 3, 4, 5
// NOLSP: {{.*}}zvdotphssi
// CHECK: zvdotphssis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xc9]
         zvdotphssis 3, 4, 5
// NOLSP: {{.*}}zvdotphssis
// CHECK: zvdotphssiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xca]
         zvdotphssiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphssiaa
// CHECK: zvdotphssiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xcb]
         zvdotphssiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphssiaas
// CHECK: zvdotphssian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xcc]
         zvdotphssian 3, 4, 5
// NOLSP: {{.*}}zvdotphssian
// CHECK: zvdotphssians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xcd]
         zvdotphssians 3, 4, 5
// NOLSP: {{.*}}zvdotphssians
// CHECK: zvdotphssui 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd0]
         zvdotphssui 3, 4, 5
// NOLSP: {{.*}}zvdotphssui
// CHECK: zvdotphssuis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd1]
         zvdotphssuis 3, 4, 5
// NOLSP: {{.*}}zvdotphssuis
// CHECK: zvdotphssuiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd2]
         zvdotphssuiaa 3, 4, 5
// NOLSP: {{.*}}zvdotphssuiaa
// CHECK: zvdotphssuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd3]
         zvdotphssuiaas 3, 4, 5
// NOLSP: {{.*}}zvdotphssuiaas
// CHECK: zvdotphssuian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd4]
         zvdotphssuian 3, 4, 5
// NOLSP: {{.*}}zvdotphssuian
// CHECK: zvdotphssuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd5]
         zvdotphssuians 3, 4, 5
// NOLSP: {{.*}}zvdotphssuians
// CHECK: zvdotphssfs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd8]
         zvdotphssfs 3, 4, 5
// NOLSP: {{.*}}zvdotphssfs
// CHECK: zvdotphssfrs 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xd9]
         zvdotphssfrs 3, 4, 5
// NOLSP: {{.*}}zvdotphssfrs
// CHECK: zvdotphssfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xda]
         zvdotphssfaas 3, 4, 5
// NOLSP: {{.*}}zvdotphssfaas
// CHECK: zvdotphssfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xdb]
         zvdotphssfraas 3, 4, 5
// NOLSP: {{.*}}zvdotphssfraas
// CHECK: zvdotphssfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xdc]
         zvdotphssfans 3, 4, 5
// NOLSP: {{.*}}zvdotphssfans
// CHECK: zvdotphssfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xdd]
         zvdotphssfrans 3, 4, 5
// NOLSP: {{.*}}zvdotphssfrans
// CHECK: zmwluis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe1]
         zmwluis 3, 4, 5
// NOLSP: {{.*}}zmwluis
// CHECK: zmwluiaa 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe2]
         zmwluiaa 3, 4, 5
// NOLSP: {{.*}}zmwluiaa
// CHECK: zmwluiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe3]
         zmwluiaas 3, 4, 5
// NOLSP: {{.*}}zmwluiaas
// CHECK: zmwluian 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe4]
         zmwluian 3, 4, 5
// NOLSP: {{.*}}zmwluian
// CHECK: zmwluians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe5]
         zmwluians 3, 4, 5
// NOLSP: {{.*}}zmwluians
// CHECK: zmwlsis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xe9]
         zmwlsis 3, 4, 5
// NOLSP: {{.*}}zmwlsis
// CHECK: zmwlsiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xeb]
         zmwlsiaas 3, 4, 5
// NOLSP: {{.*}}zmwlsiaas
// CHECK: zmwlsians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xed]
         zmwlsians 3, 4, 5
// NOLSP: {{.*}}zmwlsians
// CHECK: zmwlsuis 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xf1]
         zmwlsuis 3, 4, 5
// NOLSP: {{.*}}zmwlsuis
// CHECK: zmwlsuiaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xf3]
         zmwlsuiaas 3, 4, 5
// NOLSP: {{.*}}zmwlsuiaas
// CHECK: zmwlsuians 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xf5]
         zmwlsuians 3, 4, 5
// NOLSP: {{.*}}zmwlsuians
// CHECK: zmwsf 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xf8]
         zmwsf 3, 4, 5
// NOLSP: {{.*}}zmwsf
// CHECK: zmwsfr 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xf9]
         zmwsfr 3, 4, 5
// NOLSP: {{.*}}zmwsfr
// CHECK: zmwsfaas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xfa]
         zmwsfaas 3, 4, 5
// NOLSP: {{.*}}zmwsfaas
// CHECK: zmwsfraas 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xfb]
         zmwsfraas 3, 4, 5
// NOLSP: {{.*}}zmwsfraas
// CHECK: zmwsfans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xfc]
         zmwsfans 3, 4, 5
// NOLSP: {{.*}}zmwsfans
// CHECK: zmwsfrans 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2e,0xfd]
         zmwsfrans 3, 4, 5
// NOLSP: {{.*}}zmwsfrans
// CHECK: zlddx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x00]
         zlddx 3, 4, 5
// NOLSP: {{.*}}zlddx
// CHECK: zldd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x01]
         zldd 3, 4, 1
// NOLSP: {{.*}}zldd
// CHECK: zldwx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x02]
         zldwx 3, 4, 5
// NOLSP: {{.*}}zldwx
// CHECK: zldw 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x03]
         zldw 3, 4, 1
// NOLSP: {{.*}}zldw
// CHECK: zldhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x04]
         zldhx 3, 4, 5
// NOLSP: {{.*}}zldhx
// CHECK: zldh 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x05]
         zldh 3, 4, 1
// NOLSP: {{.*}}zldh
// CHECK: zlwgsfdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x08]
         zlwgsfdx 3, 4, 5
// NOLSP: {{.*}}zlwgsfdx
// CHECK: zlwgsfd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x09]
         zlwgsfd 3, 4, 1
// NOLSP: {{.*}}zlwgsfd
// CHECK: zlwwosdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x0a]
         zlwwosdx 3, 4, 5
// NOLSP: {{.*}}zlwwosdx
// CHECK: zlwwosd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x0b]
         zlwwosd 3, 4, 1
// NOLSP: {{.*}}zlwwosd
// CHECK: zlwhsplatwdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x0c]
         zlwhsplatwdx 3, 4, 5
// NOLSP: {{.*}}zlwhsplatwdx
// CHECK: zlwhsplatwd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x0d]
         zlwhsplatwd 3, 4, 1
// NOLSP: {{.*}}zlwhsplatwd
// CHECK: zlwhsplatdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x0e]
         zlwhsplatdx 3, 4, 5
// NOLSP: {{.*}}zlwhsplatdx
// CHECK: zlwhsplatd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x0f]
         zlwhsplatd 3, 4, 1
// NOLSP: {{.*}}zlwhsplatd
// CHECK: zlwhgwsfdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x10]
         zlwhgwsfdx 3, 4, 5
// NOLSP: {{.*}}zlwhgwsfdx
// CHECK: zlwhgwsfd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x11]
         zlwhgwsfd 3, 4, 1
// NOLSP: {{.*}}zlwhgwsfd
// CHECK: zlwhedx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x12]
         zlwhedx 3, 4, 5
// NOLSP: {{.*}}zlwhedx
// CHECK: zlwhed 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x13]
         zlwhed 3, 4, 1
// NOLSP: {{.*}}zlwhed
// CHECK: zlwhosdx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x14]
         zlwhosdx 3, 4, 5
// NOLSP: {{.*}}zlwhosdx
// CHECK: zlwhosd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x15]
         zlwhosd 3, 4, 1
// NOLSP: {{.*}}zlwhosd
// CHECK: zlwhoudx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x16]
         zlwhoudx 3, 4, 5
// NOLSP: {{.*}}zlwhoudx
// CHECK: zlwhoud 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x17]
         zlwhoud 3, 4, 1
// NOLSP: {{.*}}zlwhoud
// CHECK: zlwhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x18]
         zlwhx 3, 4, 5
// NOLSP: {{.*}}zlwhx
// CHECK: zlwh 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x19]
         zlwh 3, 4, 1
// NOLSP: {{.*}}zlwh
// CHECK: zlwwx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x1a]
         zlwwx 3, 4, 5
// NOLSP: {{.*}}zlwwx
// CHECK: zlww 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x1b]
         zlww 3, 4, 1
// NOLSP: {{.*}}zlww
// CHECK: zlhgwsfx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x1c]
         zlhgwsfx 3, 4, 5
// NOLSP: {{.*}}zlhgwsfx
// CHECK: zlhgwsf 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x1d]
         zlhgwsf 3, 4, 1
// NOLSP: {{.*}}zlhgwsf
// CHECK: zlhhsplatx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x1e]
         zlhhsplatx 3, 4, 5
// NOLSP: {{.*}}zlhhsplatx
// CHECK: zlhhsplat 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x1f]
         zlhhsplat 3, 4, 1
// NOLSP: {{.*}}zlhhsplat
// CHECK: zstddx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x20]
         zstddx 3, 4, 5
// NOLSP: {{.*}}zstddx
// CHECK: zstdd 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x21]
         zstdd 3, 4, 1
// NOLSP: {{.*}}zstdd
// CHECK: zstdwx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x22]
         zstdwx 3, 4, 5
// NOLSP: {{.*}}zstdwx
// CHECK: zstdw 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x23]
         zstdw 3, 4, 1
// NOLSP: {{.*}}zstdw
// CHECK: zstdhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x24]
         zstdhx 3, 4, 5
// NOLSP: {{.*}}zstdhx
// CHECK: zstdh 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x25]
         zstdh 3, 4, 1
// NOLSP: {{.*}}zstdh
// CHECK: zstwhedx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x28]
         zstwhedx 3, 4, 5
// NOLSP: {{.*}}zstwhedx
// CHECK: zstwhed 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x29]
         zstwhed 3, 4, 1
// NOLSP: {{.*}}zstwhed
// CHECK: zstwhodx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x2a]
         zstwhodx 3, 4, 5
// NOLSP: {{.*}}zstwhodx
// CHECK: zstwhod 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x2b]
         zstwhod 3, 4, 1
// NOLSP: {{.*}}zstwhod
// CHECK: zlhhex 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x30]
         zlhhex 3, 4, 5
// NOLSP: {{.*}}zlhhex
// CHECK: zlhhe 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x31]
         zlhhe 3, 4, 1
// NOLSP: {{.*}}zlhhe
// CHECK: zlhhosx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x32]
         zlhhosx 3, 4, 5
// NOLSP: {{.*}}zlhhosx
// CHECK: zlhhos 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x33]
         zlhhos 3, 4, 1
// NOLSP: {{.*}}zlhhos
// CHECK: zlhhoux 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x34]
         zlhhoux 3, 4, 5
// NOLSP: {{.*}}zlhhoux
// CHECK: zlhhou 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x35]
         zlhhou 3, 4, 1
// NOLSP: {{.*}}zlhhou
// CHECK: zsthex 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x38]
         zsthex 3, 4, 5
// NOLSP: {{.*}}zsthex
// CHECK: zsthe 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x39]
         zsthe 3, 4, 1
// NOLSP: {{.*}}zsthe
// CHECK: zsthox 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x3a]
         zsthox 3, 4, 5
// NOLSP: {{.*}}zsthox
// CHECK: zstho 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x3b]
         zstho 3, 4, 1
// NOLSP: {{.*}}zstho
// CHECK: zstwhx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x3c]
         zstwhx 3, 4, 5
// NOLSP: {{.*}}zstwhx
// CHECK: zstwh 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x3d]
         zstwh 3, 4, 1
// NOLSP: {{.*}}zstwh
// CHECK: zstwwx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x3e]
         zstwwx 3, 4, 5
// NOLSP: {{.*}}zstwwx
// CHECK: zstww 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x3f]
         zstww 3, 4, 1
// NOLSP: {{.*}}zstww
// CHECK: zlddmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x40]
         zlddmx 3, 4, 5
// NOLSP: {{.*}}zlddmx
// CHECK: zlddu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x41]
         zlddu 3, 4, 1
// NOLSP: {{.*}}zlddu
// CHECK: zldwmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x42]
         zldwmx 3, 4, 5
// NOLSP: {{.*}}zldwmx
// CHECK: zldwu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x43]
         zldwu 3, 4, 1
// NOLSP: {{.*}}zldwu
// CHECK: zldhmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x44]
         zldhmx 3, 4, 5
// NOLSP: {{.*}}zldhmx
// CHECK: zldhu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x45]
         zldhu 3, 4, 1
// NOLSP: {{.*}}zldhu
// CHECK: zlwgsfdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x48]
         zlwgsfdmx 3, 4, 5
// NOLSP: {{.*}}zlwgsfdmx
// CHECK: zlwgsfdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x49]
         zlwgsfdu 3, 4, 1
// NOLSP: {{.*}}zlwgsfdu
// CHECK: zlwwosdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x4a]
         zlwwosdmx 3, 4, 5
// NOLSP: {{.*}}zlwwosdmx
// CHECK: zlwwosdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x4b]
         zlwwosdu 3, 4, 1
// NOLSP: {{.*}}zlwwosdu
// CHECK: zlwhsplatwdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x4c]
         zlwhsplatwdmx 3, 4, 5
// NOLSP: {{.*}}zlwhsplatwdmx
// CHECK: zlwhsplatwdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x4d]
         zlwhsplatwdu 3, 4, 1
// NOLSP: {{.*}}zlwhsplatwdu
// CHECK: zlwhsplatdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x4e]
         zlwhsplatdmx 3, 4, 5
// NOLSP: {{.*}}zlwhsplatdmx
// CHECK: zlwhsplatdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x4f]
         zlwhsplatdu 3, 4, 1
// NOLSP: {{.*}}zlwhsplatdu
// CHECK: zlwhgwsfdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x50]
         zlwhgwsfdmx 3, 4, 5
// NOLSP: {{.*}}zlwhgwsfdmx
// CHECK: zlwhgwsfdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x51]
         zlwhgwsfdu 3, 4, 1
// NOLSP: {{.*}}zlwhgwsfdu
// CHECK: zlwhedmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x52]
         zlwhedmx 3, 4, 5
// NOLSP: {{.*}}zlwhedmx
// CHECK: zlwhedu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x53]
         zlwhedu 3, 4, 1
// NOLSP: {{.*}}zlwhedu
// CHECK: zlwhosdmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x54]
         zlwhosdmx 3, 4, 5
// NOLSP: {{.*}}zlwhosdmx
// CHECK: zlwhosdu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x55]
         zlwhosdu 3, 4, 1
// NOLSP: {{.*}}zlwhosdu
// CHECK: zlwhoudmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x56]
         zlwhoudmx 3, 4, 5
// NOLSP: {{.*}}zlwhoudmx
// CHECK: zlwhoudu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x57]
         zlwhoudu 3, 4, 1
// NOLSP: {{.*}}zlwhoudu
// CHECK: zlwhmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x58]
         zlwhmx 3, 4, 5
// NOLSP: {{.*}}zlwhmx
// CHECK: zlwhu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x59]
         zlwhu 3, 4, 1
// NOLSP: {{.*}}zlwhu
// CHECK: zlwwmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x5a]
         zlwwmx 3, 4, 5
// NOLSP: {{.*}}zlwwmx
// CHECK: zlwwu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x5b]
         zlwwu 3, 4, 1
// NOLSP: {{.*}}zlwwu
// CHECK: zlhgwsfmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x5c]
         zlhgwsfmx 3, 4, 5
// NOLSP: {{.*}}zlhgwsfmx
// CHECK: zlhgwsfu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x5d]
         zlhgwsfu 3, 4, 1
// NOLSP: {{.*}}zlhgwsfu
// CHECK: zlhhsplatmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x5e]
         zlhhsplatmx 3, 4, 5
// NOLSP: {{.*}}zlhhsplatmx
// CHECK: zlhhsplatu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x5f]
         zlhhsplatu 3, 4, 1
// NOLSP: {{.*}}zlhhsplatu
// CHECK: zstddmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x60]
         zstddmx 3, 4, 5
// NOLSP: {{.*}}zstddmx
// CHECK: zstddu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x61]
         zstddu 3, 4, 1
// NOLSP: {{.*}}zstddu
// CHECK: zstdwmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x62]
         zstdwmx 3, 4, 5
// NOLSP: {{.*}}zstdwmx
// CHECK: zstdwu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x63]
         zstdwu 3, 4, 1
// NOLSP: {{.*}}zstdwu
// CHECK: zstdhmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x64]
         zstdhmx 3, 4, 5
// NOLSP: {{.*}}zstdhmx
// CHECK: zstdhu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x65]
         zstdhu 3, 4, 1
// NOLSP: {{.*}}zstdhu
// CHECK: zstwhedmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x68]
         zstwhedmx 3, 4, 5
// NOLSP: {{.*}}zstwhedmx
// CHECK: zstwhedu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x69]
         zstwhedu 3, 4, 1
// NOLSP: {{.*}}zstwhedu
// CHECK: zstwhodmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x6a]
         zstwhodmx 3, 4, 5
// NOLSP: {{.*}}zstwhodmx
// CHECK: zstwhodu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x6b]
         zstwhodu 3, 4, 1
// NOLSP: {{.*}}zstwhodu
// CHECK: zlhhemx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x70]
         zlhhemx 3, 4, 5
// NOLSP: {{.*}}zlhhemx
// CHECK: zlhheu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x71]
         zlhheu 3, 4, 1
// NOLSP: {{.*}}zlhheu
// CHECK: zlhhosmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x72]
         zlhhosmx 3, 4, 5
// NOLSP: {{.*}}zlhhosmx
// CHECK: zlhhosu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x73]
         zlhhosu 3, 4, 1
// NOLSP: {{.*}}zlhhosu
// CHECK: zlhhoumx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x74]
         zlhhoumx 3, 4, 5
// NOLSP: {{.*}}zlhhoumx
// CHECK: zlhhouu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x75]
         zlhhouu 3, 4, 1
// NOLSP: {{.*}}zlhhouu
// CHECK: zsthemx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x78]
         zsthemx 3, 4, 5
// NOLSP: {{.*}}zsthemx
// CHECK: zstheu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x79]
         zstheu 3, 4, 1
// NOLSP: {{.*}}zstheu
// CHECK: zsthomx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x7a]
         zsthomx 3, 4, 5
// NOLSP: {{.*}}zsthomx
// CHECK: zsthou 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x7b]
         zsthou 3, 4, 1
// NOLSP: {{.*}}zsthou
// CHECK: zstwhmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x7c]
         zstwhmx 3, 4, 5
// NOLSP: {{.*}}zstwhmx
// CHECK: zstwhu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x7d]
         zstwhu 3, 4, 1
// NOLSP: {{.*}}zstwhu
// CHECK: zstwwmx 3, 4, 5
// CHECK-SAME: encoding: [0x10,0x64,0x2b,0x7e]
         zstwwmx 3, 4, 5
// NOLSP: {{.*}}zstwwmx
// CHECK: zstwwu 3, 4, 1
// CHECK-SAME: encoding: [0x10,0x64,0x0b,0x7f]
         zstwwu 3, 4, 1
// NOLSP: {{.*}}zstwwu
