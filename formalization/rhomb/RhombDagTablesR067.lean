import RhombDagCoreR067
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RhombDag
open RhombCertificate RhombIntegrated

def bn0 : Tree Nat := .leaf (0)
def bn1 : Tree Nat := .leaf (42)
def bn2 : Tree Nat := .node 0 bn0 bn1
def bn3 : Tree Nat := .leaf (24)
def bn4 : Tree Nat := .node 1 bn2 bn3
def bn5 : Tree Nat := .leaf (-30)
def bn6 : Tree Nat := .node 0 bn0 bn5
def bn7 : Tree Nat := .node 1 bn3 bn6
def bn8 : Tree Nat := .node 2 bn4 bn7
def bn9 : Tree Nat := .leaf (36)
def bn10 : Tree Nat := .node 1 bn2 bn9
def bn11 : Tree Nat := .leaf (30)
def bn12 : Tree Nat := .node 0 bn11 bn0
def bn13 : Tree Nat := .node 1 bn9 bn12
def bn14 : Tree Nat := .node 2 bn10 bn13
def bn15 : Tree Nat := .node 3 bn8 bn14
def bn16 : Tree Nat := .node 4 bn0 bn15
def bn17 : Tree Nat := .node 5 bn0 bn16
def bn18 : Tree Nat := .leaf (18)
def bn19 : Tree Nat := .node 0 bn0 bn18
def bn20 : Tree Nat := .leaf (6)
def bn21 : Tree Nat := .leaf (-6)
def bn22 : Tree Nat := .node 0 bn20 bn21
def bn23 : Tree Nat := .node 1 bn19 bn22
def bn24 : Tree Nat := .leaf (-24)
def bn25 : Tree Nat := .leaf (-36)
def bn26 : Tree Nat := .node 0 bn24 bn25
def bn27 : Tree Nat := .node 1 bn22 bn26
def bn28 : Tree Nat := .node 2 bn23 bn27
def bn29 : Tree Nat := .node 0 bn0 bn3
def bn30 : Tree Nat := .node 0 bn20 bn0
def bn31 : Tree Nat := .node 1 bn29 bn30
def bn32 : Tree Nat := .node 1 bn30 bn26
def bn33 : Tree Nat := .node 2 bn31 bn32
def bn34 : Tree Nat := .node 3 bn28 bn33
def bn35 : Tree Nat := .node 4 bn0 bn34
def bn36 : Tree Nat := .node 5 bn35 bn16
def bn37 : Tree Nat := .node 6 bn17 bn36
def bn38 : Tree Nat := .node 1 bn1 bn3
def bn39 : Tree Nat := .node 2 bn38 bn7
def bn40 : Tree Nat := .node 1 bn1 bn9
def bn41 : Tree Nat := .node 2 bn40 bn13
def bn42 : Tree Nat := .node 3 bn39 bn41
def bn43 : Tree Nat := .node 4 bn34 bn42
def bn44 : Tree Nat := .node 5 bn35 bn43
def bn45 : Tree Nat := .leaf (-12)
def bn46 : Tree Nat := .node 0 bn45 bn24
def bn47 : Tree Nat := .node 1 bn0 bn46
def bn48 : Tree Nat := .leaf (-27)
def bn49 : Tree Nat := .node 0 bn45 bn48
def bn50 : Tree Nat := .leaf (-42)
def bn51 : Tree Nat := .node 1 bn49 bn50
def bn52 : Tree Nat := .node 2 bn47 bn51
def bn53 : Tree Nat := .leaf (-18)
def bn54 : Tree Nat := .node 0 bn53 bn24
def bn55 : Tree Nat := .node 1 bn0 bn54
def bn56 : Tree Nat := .node 1 bn54 bn50
def bn57 : Tree Nat := .node 2 bn55 bn56
def bn58 : Tree Nat := .node 3 bn52 bn57
def bn59 : Tree Nat := .node 0 bn3 bn18
def bn60 : Tree Nat := .node 1 bn59 bn22
def bn61 : Tree Nat := .node 2 bn60 bn27
def bn62 : Tree Nat := .node 1 bn3 bn30
def bn63 : Tree Nat := .node 2 bn62 bn32
def bn64 : Tree Nat := .node 3 bn61 bn63
def bn65 : Tree Nat := .node 4 bn58 bn64
def bn66 : Tree Nat := .node 1 bn19 bn21
def bn67 : Tree Nat := .node 1 bn21 bn26
def bn68 : Tree Nat := .node 2 bn66 bn67
def bn69 : Tree Nat := .node 3 bn68 bn33
def bn70 : Tree Nat := .leaf (33)
def bn71 : Tree Nat := .node 0 bn70 bn1
def bn72 : Tree Nat := .node 1 bn71 bn3
def bn73 : Tree Nat := .node 2 bn72 bn7
def bn74 : Tree Nat := .node 3 bn73 bn41
def bn75 : Tree Nat := .node 4 bn69 bn74
def bn76 : Tree Nat := .node 5 bn65 bn75
def bn77 : Tree Nat := .node 6 bn44 bn76
def bn78 : Tree Nat := .node 7 bn37 bn77
def bn79 : Tree Nat := .leaf (-57)
def bn80 : Tree Nat := .node 0 bn50 bn79
def bn81 : Tree Nat := .node 1 bn46 bn80
def bn82 : Tree Nat := .node 2 bn47 bn81
def bn83 : Tree Nat := .node 3 bn82 bn57
def bn84 : Tree Nat := .node 4 bn83 bn64
def bn85 : Tree Nat := .node 0 bn9 bn21
def bn86 : Tree Nat := .node 1 bn71 bn85
def bn87 : Tree Nat := .node 2 bn86 bn13
def bn88 : Tree Nat := .node 3 bn39 bn87
def bn89 : Tree Nat := .node 4 bn69 bn88
def bn90 : Tree Nat := .node 5 bn84 bn89
def bn91 : Tree Nat := .node 6 bn44 bn90
def bn92 : Tree Nat := .node 7 bn37 bn91
def bn93 : Tree Nat := .node 8 bn78 bn92
def bn94 : Tree Nat := .node 4 bn34 bn15
def bn95 : Tree Nat := .node 5 bn0 bn94
def bn96 : Tree Nat := .node 1 bn46 bn50
def bn97 : Tree Nat := .node 2 bn47 bn96
def bn98 : Tree Nat := .node 3 bn97 bn57
def bn99 : Tree Nat := .node 4 bn98 bn69
def bn100 : Tree Nat := .node 4 bn69 bn15
def bn101 : Tree Nat := .node 5 bn99 bn100
def bn102 : Tree Nat := .node 6 bn95 bn101
def bn103 : Tree Nat := .leaf (22)
def bn104 : Tree Nat := .node 0 bn103 bn18
def bn105 : Tree Nat := .node 1 bn104 bn22
def bn106 : Tree Nat := .leaf (-38)
def bn107 : Tree Nat := .node 0 bn24 bn106
def bn108 : Tree Nat := .node 1 bn22 bn107
def bn109 : Tree Nat := .node 2 bn105 bn108
def bn110 : Tree Nat := .node 3 bn109 bn63
def bn111 : Tree Nat := .node 4 bn110 bn42
def bn112 : Tree Nat := .node 5 bn99 bn111
def bn113 : Tree Nat := .node 1 bn0 bn24
def bn114 : Tree Nat := .node 1 bn24 bn50
def bn115 : Tree Nat := .node 2 bn113 bn114
def bn116 : Tree Nat := .node 3 bn115 bn57
def bn117 : Tree Nat := .leaf (12)
def bn118 : Tree Nat := .node 0 bn117 bn18
def bn119 : Tree Nat := .node 1 bn118 bn21
def bn120 : Tree Nat := .node 0 bn21 bn48
def bn121 : Tree Nat := .node 1 bn120 bn26
def bn122 : Tree Nat := .node 2 bn119 bn121
def bn123 : Tree Nat := .node 3 bn122 bn63
def bn124 : Tree Nat := .node 4 bn116 bn123
def bn125 : Tree Nat := .node 2 bn119 bn67
def bn126 : Tree Nat := .node 3 bn125 bn63
def bn127 : Tree Nat := .node 4 bn126 bn42
def bn128 : Tree Nat := .node 5 bn124 bn127
def bn129 : Tree Nat := .node 6 bn112 bn128
def bn130 : Tree Nat := .node 7 bn102 bn129
def bn131 : Tree Nat := .node 4 bn64 bn42
def bn132 : Tree Nat := .node 5 bn99 bn131
def bn133 : Tree Nat := .node 0 bn24 bn79
def bn134 : Tree Nat := .node 1 bn21 bn133
def bn135 : Tree Nat := .node 2 bn119 bn134
def bn136 : Tree Nat := .node 3 bn135 bn63
def bn137 : Tree Nat := .node 4 bn116 bn136
def bn138 : Tree Nat := .node 5 bn137 bn127
def bn139 : Tree Nat := .node 6 bn132 bn138
def bn140 : Tree Nat := .node 7 bn102 bn139
def bn141 : Tree Nat := .node 8 bn130 bn140
def bn142 : Tree Nat := .node 9 bn93 bn141
def bn143 : Tree Nat := .leaf (3)
def bn144 : Tree Nat := .node 0 bn143 bn21
def bn145 : Tree Nat := .node 1 bn144 bn26
def bn146 : Tree Nat := .node 2 bn23 bn145
def bn147 : Tree Nat := .node 3 bn146 bn33
def bn148 : Tree Nat := .node 4 bn0 bn147
def bn149 : Tree Nat := .node 5 bn148 bn43
def bn150 : Tree Nat := .node 0 bn53 bn48
def bn151 : Tree Nat := .node 1 bn150 bn50
def bn152 : Tree Nat := .node 2 bn55 bn151
def bn153 : Tree Nat := .node 3 bn97 bn152
def bn154 : Tree Nat := .node 4 bn153 bn64
def bn155 : Tree Nat := .node 0 bn143 bn3
def bn156 : Tree Nat := .node 1 bn155 bn6
def bn157 : Tree Nat := .node 2 bn38 bn156
def bn158 : Tree Nat := .node 3 bn157 bn41
def bn159 : Tree Nat := .node 4 bn69 bn158
def bn160 : Tree Nat := .node 5 bn154 bn159
def bn161 : Tree Nat := .node 6 bn149 bn160
def bn162 : Tree Nat := .node 7 bn37 bn161
def bn163 : Tree Nat := .node 0 bn143 bn0
def bn164 : Tree Nat := .node 1 bn163 bn26
def bn165 : Tree Nat := .node 2 bn31 bn164
def bn166 : Tree Nat := .node 3 bn28 bn165
def bn167 : Tree Nat := .node 4 bn0 bn166
def bn168 : Tree Nat := .node 5 bn167 bn43
def bn169 : Tree Nat := .node 1 bn54 bn80
def bn170 : Tree Nat := .node 2 bn55 bn169
def bn171 : Tree Nat := .node 3 bn97 bn170
def bn172 : Tree Nat := .node 4 bn171 bn64
def bn173 : Tree Nat := .node 0 bn143 bn9
def bn174 : Tree Nat := .node 1 bn173 bn12
def bn175 : Tree Nat := .node 2 bn40 bn174
def bn176 : Tree Nat := .node 3 bn39 bn175
def bn177 : Tree Nat := .node 4 bn69 bn176
def bn178 : Tree Nat := .node 5 bn172 bn177
def bn179 : Tree Nat := .node 6 bn168 bn178
def bn180 : Tree Nat := .node 7 bn37 bn179
def bn181 : Tree Nat := .node 8 bn162 bn180
def bn182 : Tree Nat := .node 4 bn116 bn126
def bn183 : Tree Nat := .node 5 bn182 bn127
def bn184 : Tree Nat := .node 6 bn132 bn183
def bn185 : Tree Nat := .node 7 bn102 bn184
def bn186 : Tree Nat := .node 0 bn103 bn3
def bn187 : Tree Nat := .node 1 bn186 bn30
def bn188 : Tree Nat := .node 1 bn30 bn107
def bn189 : Tree Nat := .node 2 bn187 bn188
def bn190 : Tree Nat := .node 3 bn61 bn189
def bn191 : Tree Nat := .node 4 bn190 bn42
def bn192 : Tree Nat := .node 5 bn99 bn191
def bn193 : Tree Nat := .node 1 bn30 bn133
def bn194 : Tree Nat := .node 2 bn62 bn193
def bn195 : Tree Nat := .node 3 bn125 bn194
def bn196 : Tree Nat := .node 4 bn116 bn195
def bn197 : Tree Nat := .node 5 bn196 bn127
def bn198 : Tree Nat := .node 6 bn192 bn197
def bn199 : Tree Nat := .node 7 bn102 bn198
def bn200 : Tree Nat := .node 8 bn185 bn199
def bn201 : Tree Nat := .node 9 bn181 bn200
def bn202 : Tree Nat := .node 10 bn142 bn201
def bn203 : Tree Nat := .node 4 bn98 bn110
def bn204 : Tree Nat := .node 4 bn69 bn42
def bn205 : Tree Nat := .node 5 bn203 bn204
def bn206 : Tree Nat := .node 6 bn44 bn205
def bn207 : Tree Nat := .node 4 bn98 bn64
def bn208 : Tree Nat := .node 2 bn66 bn121
def bn209 : Tree Nat := .node 3 bn208 bn33
def bn210 : Tree Nat := .node 4 bn209 bn42
def bn211 : Tree Nat := .node 5 bn207 bn210
def bn212 : Tree Nat := .node 6 bn44 bn211
def bn213 : Tree Nat := .node 7 bn206 bn212
def bn214 : Tree Nat := .node 1 bn19 bn144
def bn215 : Tree Nat := .node 2 bn214 bn27
def bn216 : Tree Nat := .node 3 bn215 bn33
def bn217 : Tree Nat := .node 4 bn216 bn42
def bn218 : Tree Nat := .node 5 bn35 bn217
def bn219 : Tree Nat := .node 5 bn207 bn204
def bn220 : Tree Nat := .node 6 bn218 bn219
def bn221 : Tree Nat := .node 2 bn66 bn134
def bn222 : Tree Nat := .node 3 bn221 bn33
def bn223 : Tree Nat := .node 4 bn222 bn42
def bn224 : Tree Nat := .node 5 bn207 bn223
def bn225 : Tree Nat := .node 6 bn44 bn224
def bn226 : Tree Nat := .node 7 bn220 bn225
def bn227 : Tree Nat := .node 8 bn213 bn226
def bn228 : Tree Nat := .node 1 bn0 bn49
def bn229 : Tree Nat := .node 2 bn228 bn96
def bn230 : Tree Nat := .node 3 bn229 bn57
def bn231 : Tree Nat := .node 4 bn230 bn69
def bn232 : Tree Nat := .node 4 bn64 bn74
def bn233 : Tree Nat := .node 5 bn231 bn232
def bn234 : Tree Nat := .node 1 bn118 bn120
def bn235 : Tree Nat := .node 2 bn234 bn67
def bn236 : Tree Nat := .node 3 bn235 bn63
def bn237 : Tree Nat := .node 4 bn236 bn42
def bn238 : Tree Nat := .node 5 bn182 bn237
def bn239 : Tree Nat := .node 6 bn233 bn238
def bn240 : Tree Nat := .node 1 bn19 bn120
def bn241 : Tree Nat := .node 2 bn240 bn67
def bn242 : Tree Nat := .node 3 bn241 bn33
def bn243 : Tree Nat := .node 4 bn98 bn242
def bn244 : Tree Nat := .node 5 bn243 bn131
def bn245 : Tree Nat := .node 0 bn103 bn1
def bn246 : Tree Nat := .node 0 bn3 bn48
def bn247 : Tree Nat := .node 1 bn245 bn246
def bn248 : Tree Nat := .node 0 bn0 bn106
def bn249 : Tree Nat := .node 1 bn246 bn248
def bn250 : Tree Nat := .node 2 bn247 bn249
def bn251 : Tree Nat := .node 3 bn250 bn41
def bn252 : Tree Nat := .node 4 bn126 bn251
def bn253 : Tree Nat := .node 5 bn182 bn252
def bn254 : Tree Nat := .node 6 bn244 bn253
def bn255 : Tree Nat := .node 7 bn239 bn254
def bn256 : Tree Nat := .node 1 bn0 bn150
def bn257 : Tree Nat := .node 2 bn256 bn56
def bn258 : Tree Nat := .node 3 bn97 bn257
def bn259 : Tree Nat := .node 4 bn258 bn69
def bn260 : Tree Nat := .node 1 bn1 bn155
def bn261 : Tree Nat := .node 2 bn260 bn7
def bn262 : Tree Nat := .node 3 bn261 bn41
def bn263 : Tree Nat := .node 4 bn64 bn262
def bn264 : Tree Nat := .node 5 bn259 bn263
def bn265 : Tree Nat := .node 6 bn264 bn183
def bn266 : Tree Nat := .node 0 bn0 bn79
def bn267 : Tree Nat := .node 1 bn3 bn266
def bn268 : Tree Nat := .node 2 bn38 bn267
def bn269 : Tree Nat := .node 0 bn9 bn48
def bn270 : Tree Nat := .node 1 bn1 bn269
def bn271 : Tree Nat := .node 2 bn270 bn13
def bn272 : Tree Nat := .node 3 bn268 bn271
def bn273 : Tree Nat := .node 4 bn126 bn272
def bn274 : Tree Nat := .node 5 bn182 bn273
def bn275 : Tree Nat := .node 6 bn132 bn274
def bn276 : Tree Nat := .node 7 bn265 bn275
def bn277 : Tree Nat := .node 8 bn255 bn276
def bn278 : Tree Nat := .node 9 bn227 bn277
def bn279 : Tree Nat := .node 6 bn44 bn219
def bn280 : Tree Nat := .node 1 bn29 bn163
def bn281 : Tree Nat := .node 2 bn280 bn32
def bn282 : Tree Nat := .node 3 bn28 bn281
def bn283 : Tree Nat := .node 4 bn282 bn42
def bn284 : Tree Nat := .node 5 bn35 bn283
def bn285 : Tree Nat := .node 4 bn98 bn190
def bn286 : Tree Nat := .node 5 bn285 bn204
def bn287 : Tree Nat := .node 6 bn284 bn286
def bn288 : Tree Nat := .node 2 bn31 bn193
def bn289 : Tree Nat := .node 3 bn68 bn288
def bn290 : Tree Nat := .node 4 bn289 bn42
def bn291 : Tree Nat := .node 5 bn207 bn290
def bn292 : Tree Nat := .node 6 bn44 bn291
def bn293 : Tree Nat := .node 7 bn287 bn292
def bn294 : Tree Nat := .node 8 bn279 bn293
def bn295 : Tree Nat := .node 4 bn83 bn69
def bn296 : Tree Nat := .node 1 bn71 bn9
def bn297 : Tree Nat := .node 1 bn85 bn12
def bn298 : Tree Nat := .node 2 bn296 bn297
def bn299 : Tree Nat := .node 3 bn39 bn298
def bn300 : Tree Nat := .node 4 bn64 bn299
def bn301 : Tree Nat := .node 5 bn295 bn300
def bn302 : Tree Nat := .node 4 bn136 bn42
def bn303 : Tree Nat := .node 5 bn182 bn302
def bn304 : Tree Nat := .node 6 bn301 bn303
def bn305 : Tree Nat := .node 4 bn98 bn222
def bn306 : Tree Nat := .node 5 bn305 bn131
def bn307 : Tree Nat := .node 1 bn269 bn12
def bn308 : Tree Nat := .node 2 bn40 bn307
def bn309 : Tree Nat := .node 3 bn268 bn308
def bn310 : Tree Nat := .node 4 bn126 bn309
def bn311 : Tree Nat := .node 5 bn182 bn310
def bn312 : Tree Nat := .node 6 bn306 bn311
def bn313 : Tree Nat := .node 7 bn304 bn312
def bn314 : Tree Nat := .node 4 bn171 bn69
def bn315 : Tree Nat := .node 1 bn1 bn173
def bn316 : Tree Nat := .node 2 bn315 bn13
def bn317 : Tree Nat := .node 3 bn39 bn316
def bn318 : Tree Nat := .node 4 bn64 bn317
def bn319 : Tree Nat := .node 5 bn314 bn318
def bn320 : Tree Nat := .node 4 bn195 bn42
def bn321 : Tree Nat := .node 5 bn182 bn320
def bn322 : Tree Nat := .node 6 bn319 bn321
def bn323 : Tree Nat := .node 4 bn98 bn289
def bn324 : Tree Nat := .node 5 bn323 bn131
def bn325 : Tree Nat := .node 1 bn245 bn9
def bn326 : Tree Nat := .node 2 bn325 bn13
def bn327 : Tree Nat := .node 3 bn39 bn326
def bn328 : Tree Nat := .node 4 bn126 bn327
def bn329 : Tree Nat := .node 5 bn182 bn328
def bn330 : Tree Nat := .node 6 bn324 bn329
def bn331 : Tree Nat := .node 7 bn322 bn330
def bn332 : Tree Nat := .node 8 bn313 bn331
def bn333 : Tree Nat := .node 9 bn294 bn332
def bn334 : Tree Nat := .node 10 bn278 bn333
def bn335 : Tree Nat := .node 11 bn202 bn334
def bn336 : Tree Nat := .node 0 bn0 bn45
def bn337 : Tree Nat := .node 0 bn0 bn24
def bn338 : Tree Nat := .node 1 bn336 bn337
def bn339 : Tree Nat := .node 0 bn45 bn50
def bn340 : Tree Nat := .node 0 bn48 bn50
def bn341 : Tree Nat := .node 1 bn339 bn340
def bn342 : Tree Nat := .node 2 bn338 bn341
def bn343 : Tree Nat := .node 1 bn339 bn133
def bn344 : Tree Nat := .node 2 bn338 bn343
def bn345 : Tree Nat := .node 3 bn342 bn344
def bn346 : Tree Nat := .node 4 bn0 bn345
def bn347 : Tree Nat := .node 5 bn0 bn346
def bn348 : Tree Nat := .node 0 bn0 bn20
def bn349 : Tree Nat := .node 0 bn18 bn21
def bn350 : Tree Nat := .node 1 bn348 bn349
def bn351 : Tree Nat := .node 0 bn20 bn24
def bn352 : Tree Nat := .node 0 bn21 bn25
def bn353 : Tree Nat := .node 1 bn351 bn352
def bn354 : Tree Nat := .node 2 bn350 bn353
def bn355 : Tree Nat := .node 4 bn0 bn354
def bn356 : Tree Nat := .node 0 bn0 bn21
def bn357 : Tree Nat := .node 1 bn356 bn349
def bn358 : Tree Nat := .node 0 bn21 bn24
def bn359 : Tree Nat := .node 1 bn358 bn352
def bn360 : Tree Nat := .node 2 bn357 bn359
def bn361 : Tree Nat := .node 4 bn0 bn360
def bn362 : Tree Nat := .node 5 bn355 bn361
def bn363 : Tree Nat := .node 6 bn347 bn362
def bn364 : Tree Nat := .node 0 bn3 bn20
def bn365 : Tree Nat := .node 1 bn364 bn349
def bn366 : Tree Nat := .node 2 bn365 bn353
def bn367 : Tree Nat := .node 4 bn354 bn366
def bn368 : Tree Nat := .node 5 bn355 bn367
def bn369 : Tree Nat := .node 0 bn1 bn3
def bn370 : Tree Nat := .node 1 bn29 bn369
def bn371 : Tree Nat := .node 0 bn3 bn0
def bn372 : Tree Nat := .node 0 bn3 bn5
def bn373 : Tree Nat := .node 1 bn371 bn372
def bn374 : Tree Nat := .node 2 bn370 bn373
def bn375 : Tree Nat := .node 2 bn369 bn373
def bn376 : Tree Nat := .node 4 bn374 bn375
def bn377 : Tree Nat := .node 0 bn70 bn3
def bn378 : Tree Nat := .node 1 bn377 bn369
def bn379 : Tree Nat := .node 2 bn378 bn373
def bn380 : Tree Nat := .node 3 bn379 bn375
def bn381 : Tree Nat := .node 4 bn374 bn380
def bn382 : Tree Nat := .node 5 bn376 bn381
def bn383 : Tree Nat := .node 6 bn368 bn382
def bn384 : Tree Nat := .node 7 bn363 bn383
def bn385 : Tree Nat := .node 0 bn0 bn53
def bn386 : Tree Nat := .node 1 bn385 bn337
def bn387 : Tree Nat := .node 0 bn53 bn50
def bn388 : Tree Nat := .node 0 bn24 bn50
def bn389 : Tree Nat := .node 1 bn387 bn388
def bn390 : Tree Nat := .node 2 bn386 bn389
def bn391 : Tree Nat := .node 4 bn0 bn390
def bn392 : Tree Nat := .node 5 bn0 bn391
def bn393 : Tree Nat := .node 1 bn348 bn371
def bn394 : Tree Nat := .node 0 bn0 bn25
def bn395 : Tree Nat := .node 1 bn351 bn394
def bn396 : Tree Nat := .node 2 bn393 bn395
def bn397 : Tree Nat := .node 4 bn0 bn396
def bn398 : Tree Nat := .node 6 bn392 bn397
def bn399 : Tree Nat := .node 1 bn364 bn371
def bn400 : Tree Nat := .node 2 bn399 bn395
def bn401 : Tree Nat := .node 4 bn396 bn400
def bn402 : Tree Nat := .node 5 bn397 bn401
def bn403 : Tree Nat := .node 0 bn0 bn9
def bn404 : Tree Nat := .node 0 bn1 bn9
def bn405 : Tree Nat := .node 1 bn403 bn404
def bn406 : Tree Nat := .node 0 bn9 bn11
def bn407 : Tree Nat := .node 0 bn9 bn0
def bn408 : Tree Nat := .node 1 bn406 bn407
def bn409 : Tree Nat := .node 2 bn405 bn408
def bn410 : Tree Nat := .node 2 bn404 bn408
def bn411 : Tree Nat := .node 4 bn409 bn410
def bn412 : Tree Nat := .node 0 bn70 bn9
def bn413 : Tree Nat := .node 0 bn1 bn21
def bn414 : Tree Nat := .node 1 bn412 bn413
def bn415 : Tree Nat := .node 2 bn414 bn408
def bn416 : Tree Nat := .node 3 bn410 bn415
def bn417 : Tree Nat := .node 4 bn409 bn416
def bn418 : Tree Nat := .node 5 bn411 bn417
def bn419 : Tree Nat := .node 6 bn402 bn418
def bn420 : Tree Nat := .node 7 bn398 bn419
def bn421 : Tree Nat := .node 8 bn384 bn420
def bn422 : Tree Nat := .node 1 bn339 bn388
def bn423 : Tree Nat := .node 2 bn338 bn422
def bn424 : Tree Nat := .node 5 bn0 bn423
def bn425 : Tree Nat := .node 0 bn0 bn143
def bn426 : Tree Nat := .node 1 bn425 bn349
def bn427 : Tree Nat := .node 2 bn426 bn353
def bn428 : Tree Nat := .node 3 bn354 bn427
def bn429 : Tree Nat := .node 4 bn428 bn354
def bn430 : Tree Nat := .node 0 bn48 bn25
def bn431 : Tree Nat := .node 1 bn358 bn430
def bn432 : Tree Nat := .node 2 bn357 bn431
def bn433 : Tree Nat := .node 0 bn21 bn79
def bn434 : Tree Nat := .node 1 bn358 bn433
def bn435 : Tree Nat := .node 2 bn357 bn434
def bn436 : Tree Nat := .node 3 bn432 bn435
def bn437 : Tree Nat := .node 4 bn360 bn436
def bn438 : Tree Nat := .node 5 bn429 bn437
def bn439 : Tree Nat := .node 6 bn424 bn438
def bn440 : Tree Nat := .node 0 bn103 bn20
def bn441 : Tree Nat := .node 1 bn440 bn349
def bn442 : Tree Nat := .node 0 bn21 bn106
def bn443 : Tree Nat := .node 1 bn351 bn442
def bn444 : Tree Nat := .node 2 bn441 bn443
def bn445 : Tree Nat := .node 3 bn444 bn366
def bn446 : Tree Nat := .node 4 bn445 bn366
def bn447 : Tree Nat := .node 5 bn354 bn446
def bn448 : Tree Nat := .node 6 bn447 bn375
def bn449 : Tree Nat := .node 7 bn439 bn448
def bn450 : Tree Nat := .node 5 bn0 bn390
def bn451 : Tree Nat := .node 6 bn450 bn396
def bn452 : Tree Nat := .node 5 bn396 bn400
def bn453 : Tree Nat := .node 6 bn452 bn410
def bn454 : Tree Nat := .node 7 bn451 bn453
def bn455 : Tree Nat := .node 8 bn449 bn454
def bn456 : Tree Nat := .node 9 bn421 bn455
def bn457 : Tree Nat := .node 4 bn0 bn423
def bn458 : Tree Nat := .node 5 bn0 bn457
def bn459 : Tree Nat := .node 6 bn458 bn362
def bn460 : Tree Nat := .node 0 bn143 bn24
def bn461 : Tree Nat := .node 1 bn460 bn352
def bn462 : Tree Nat := .node 2 bn350 bn461
def bn463 : Tree Nat := .node 3 bn462 bn354
def bn464 : Tree Nat := .node 4 bn0 bn463
def bn465 : Tree Nat := .node 5 bn464 bn367
def bn466 : Tree Nat := .node 1 bn163 bn372
def bn467 : Tree Nat := .node 2 bn369 bn466
def bn468 : Tree Nat := .node 3 bn467 bn375
def bn469 : Tree Nat := .node 4 bn374 bn468
def bn470 : Tree Nat := .node 5 bn376 bn469
def bn471 : Tree Nat := .node 6 bn465 bn470
def bn472 : Tree Nat := .node 7 bn459 bn471
def bn473 : Tree Nat := .node 1 bn387 bn340
def bn474 : Tree Nat := .node 2 bn386 bn473
def bn475 : Tree Nat := .node 1 bn387 bn133
def bn476 : Tree Nat := .node 2 bn386 bn475
def bn477 : Tree Nat := .node 3 bn474 bn476
def bn478 : Tree Nat := .node 4 bn0 bn477
def bn479 : Tree Nat := .node 5 bn0 bn478
def bn480 : Tree Nat := .node 6 bn479 bn397
def bn481 : Tree Nat := .node 1 bn460 bn394
def bn482 : Tree Nat := .node 2 bn393 bn481
def bn483 : Tree Nat := .node 3 bn396 bn482
def bn484 : Tree Nat := .node 4 bn0 bn483
def bn485 : Tree Nat := .node 5 bn484 bn401
def bn486 : Tree Nat := .node 0 bn143 bn11
def bn487 : Tree Nat := .node 1 bn486 bn407
def bn488 : Tree Nat := .node 2 bn404 bn487
def bn489 : Tree Nat := .node 3 bn410 bn488
def bn490 : Tree Nat := .node 4 bn409 bn489
def bn491 : Tree Nat := .node 5 bn411 bn490
def bn492 : Tree Nat := .node 6 bn485 bn491
def bn493 : Tree Nat := .node 7 bn480 bn492
def bn494 : Tree Nat := .node 8 bn472 bn493
def bn495 : Tree Nat := .node 5 bn354 bn360
def bn496 : Tree Nat := .node 6 bn424 bn495
def bn497 : Tree Nat := .node 5 bn354 bn366
def bn498 : Tree Nat := .node 6 bn497 bn375
def bn499 : Tree Nat := .node 7 bn496 bn498
def bn500 : Tree Nat := .node 1 bn425 bn371
def bn501 : Tree Nat := .node 2 bn500 bn395
def bn502 : Tree Nat := .node 3 bn396 bn501
def bn503 : Tree Nat := .node 4 bn502 bn396
def bn504 : Tree Nat := .node 1 bn351 bn266
def bn505 : Tree Nat := .node 2 bn393 bn504
def bn506 : Tree Nat := .node 3 bn396 bn505
def bn507 : Tree Nat := .node 4 bn396 bn506
def bn508 : Tree Nat := .node 5 bn503 bn507
def bn509 : Tree Nat := .node 6 bn450 bn508
def bn510 : Tree Nat := .node 1 bn440 bn371
def bn511 : Tree Nat := .node 1 bn351 bn248
def bn512 : Tree Nat := .node 2 bn510 bn511
def bn513 : Tree Nat := .node 3 bn400 bn512
def bn514 : Tree Nat := .node 4 bn513 bn400
def bn515 : Tree Nat := .node 5 bn396 bn514
def bn516 : Tree Nat := .node 6 bn515 bn410
def bn517 : Tree Nat := .node 7 bn509 bn516
def bn518 : Tree Nat := .node 8 bn499 bn517
def bn519 : Tree Nat := .node 9 bn494 bn518
def bn520 : Tree Nat := .node 10 bn456 bn519
def bn521 : Tree Nat := .node 2 bn337 bn388
def bn522 : Tree Nat := .node 4 bn423 bn521
def bn523 : Tree Nat := .node 5 bn457 bn522
def bn524 : Tree Nat := .node 4 bn354 bn445
def bn525 : Tree Nat := .node 0 bn117 bn21
def bn526 : Tree Nat := .node 1 bn525 bn349
def bn527 : Tree Nat := .node 2 bn526 bn359
def bn528 : Tree Nat := .node 4 bn360 bn527
def bn529 : Tree Nat := .node 5 bn524 bn528
def bn530 : Tree Nat := .node 6 bn523 bn529
def bn531 : Tree Nat := .node 2 bn526 bn431
def bn532 : Tree Nat := .node 2 bn526 bn434
def bn533 : Tree Nat := .node 3 bn531 bn532
def bn534 : Tree Nat := .node 4 bn360 bn533
def bn535 : Tree Nat := .node 5 bn361 bn534
def bn536 : Tree Nat := .node 6 bn535 bn376
def bn537 : Tree Nat := .node 7 bn530 bn536
def bn538 : Tree Nat := .node 5 bn391 bn390
def bn539 : Tree Nat := .node 6 bn538 bn401
def bn540 : Tree Nat := .node 6 bn402 bn411
def bn541 : Tree Nat := .node 7 bn539 bn540
def bn542 : Tree Nat := .node 8 bn537 bn541
def bn543 : Tree Nat := .node 0 bn0 bn48
def bn544 : Tree Nat := .node 1 bn336 bn543
def bn545 : Tree Nat := .node 2 bn544 bn422
def bn546 : Tree Nat := .node 3 bn545 bn423
def bn547 : Tree Nat := .node 4 bn546 bn423
def bn548 : Tree Nat := .node 5 bn547 bn521
def bn549 : Tree Nat := .node 0 bn18 bn48
def bn550 : Tree Nat := .node 1 bn525 bn549
def bn551 : Tree Nat := .node 2 bn550 bn359
def bn552 : Tree Nat := .node 3 bn551 bn527
def bn553 : Tree Nat := .node 4 bn552 bn527
def bn554 : Tree Nat := .node 5 bn366 bn553
def bn555 : Tree Nat := .node 6 bn548 bn554
def bn556 : Tree Nat := .node 1 bn356 bn549
def bn557 : Tree Nat := .node 2 bn556 bn359
def bn558 : Tree Nat := .node 3 bn557 bn360
def bn559 : Tree Nat := .node 4 bn360 bn558
def bn560 : Tree Nat := .node 5 bn559 bn527
def bn561 : Tree Nat := .node 0 bn1 bn143
def bn562 : Tree Nat := .node 1 bn561 bn369
def bn563 : Tree Nat := .node 2 bn562 bn373
def bn564 : Tree Nat := .node 3 bn379 bn563
def bn565 : Tree Nat := .node 4 bn564 bn375
def bn566 : Tree Nat := .node 0 bn1 bn48
def bn567 : Tree Nat := .node 1 bn186 bn566
def bn568 : Tree Nat := .node 0 bn48 bn106
def bn569 : Tree Nat := .node 1 bn371 bn568
def bn570 : Tree Nat := .node 2 bn567 bn569
def bn571 : Tree Nat := .node 0 bn3 bn79
def bn572 : Tree Nat := .node 1 bn371 bn571
def bn573 : Tree Nat := .node 2 bn369 bn572
def bn574 : Tree Nat := .node 3 bn570 bn573
def bn575 : Tree Nat := .node 4 bn375 bn574
def bn576 : Tree Nat := .node 5 bn565 bn575
def bn577 : Tree Nat := .node 6 bn560 bn576
def bn578 : Tree Nat := .node 7 bn555 bn577
def bn579 : Tree Nat := .node 1 bn385 bn543
def bn580 : Tree Nat := .node 2 bn579 bn389
def bn581 : Tree Nat := .node 3 bn390 bn580
def bn582 : Tree Nat := .node 4 bn581 bn390
def bn583 : Tree Nat := .node 5 bn582 bn390
def bn584 : Tree Nat := .node 6 bn583 bn400
def bn585 : Tree Nat := .node 1 bn404 bn566
def bn586 : Tree Nat := .node 2 bn585 bn408
def bn587 : Tree Nat := .node 3 bn410 bn586
def bn588 : Tree Nat := .node 4 bn410 bn587
def bn589 : Tree Nat := .node 5 bn410 bn588
def bn590 : Tree Nat := .node 6 bn452 bn589
def bn591 : Tree Nat := .node 7 bn584 bn590
def bn592 : Tree Nat := .node 8 bn578 bn591
def bn593 : Tree Nat := .node 9 bn542 bn592
def bn594 : Tree Nat := .node 5 bn367 bn528
def bn595 : Tree Nat := .node 6 bn523 bn594
def bn596 : Tree Nat := .node 5 bn361 bn528
def bn597 : Tree Nat := .node 6 bn596 bn376
def bn598 : Tree Nat := .node 7 bn595 bn597
def bn599 : Tree Nat := .node 4 bn396 bn513
def bn600 : Tree Nat := .node 5 bn599 bn401
def bn601 : Tree Nat := .node 6 bn538 bn600
def bn602 : Tree Nat := .node 2 bn399 bn504
def bn603 : Tree Nat := .node 3 bn400 bn602
def bn604 : Tree Nat := .node 4 bn396 bn603
def bn605 : Tree Nat := .node 5 bn397 bn604
def bn606 : Tree Nat := .node 6 bn605 bn411
def bn607 : Tree Nat := .node 7 bn601 bn606
def bn608 : Tree Nat := .node 8 bn598 bn607
def bn609 : Tree Nat := .node 3 bn344 bn423
def bn610 : Tree Nat := .node 4 bn609 bn423
def bn611 : Tree Nat := .node 5 bn610 bn521
def bn612 : Tree Nat := .node 3 bn532 bn527
def bn613 : Tree Nat := .node 4 bn612 bn527
def bn614 : Tree Nat := .node 5 bn366 bn613
def bn615 : Tree Nat := .node 6 bn611 bn614
def bn616 : Tree Nat := .node 3 bn435 bn360
def bn617 : Tree Nat := .node 4 bn360 bn616
def bn618 : Tree Nat := .node 5 bn617 bn527
def bn619 : Tree Nat := .node 3 bn573 bn375
def bn620 : Tree Nat := .node 4 bn375 bn619
def bn621 : Tree Nat := .node 5 bn375 bn620
def bn622 : Tree Nat := .node 6 bn618 bn621
def bn623 : Tree Nat := .node 7 bn615 bn622
def bn624 : Tree Nat := .node 3 bn390 bn476
def bn625 : Tree Nat := .node 4 bn624 bn390
def bn626 : Tree Nat := .node 5 bn625 bn390
def bn627 : Tree Nat := .node 4 bn603 bn400
def bn628 : Tree Nat := .node 5 bn400 bn627
def bn629 : Tree Nat := .node 6 bn626 bn628
def bn630 : Tree Nat := .node 5 bn507 bn400
def bn631 : Tree Nat := .node 1 bn412 bn404
def bn632 : Tree Nat := .node 0 bn21 bn0
def bn633 : Tree Nat := .node 1 bn406 bn632
def bn634 : Tree Nat := .node 2 bn631 bn633
def bn635 : Tree Nat := .node 1 bn561 bn404
def bn636 : Tree Nat := .node 2 bn635 bn408
def bn637 : Tree Nat := .node 3 bn634 bn636
def bn638 : Tree Nat := .node 4 bn637 bn410
def bn639 : Tree Nat := .node 0 bn48 bn0
def bn640 : Tree Nat := .node 1 bn406 bn639
def bn641 : Tree Nat := .node 2 bn404 bn640
def bn642 : Tree Nat := .node 0 bn103 bn9
def bn643 : Tree Nat := .node 1 bn642 bn404
def bn644 : Tree Nat := .node 2 bn643 bn408
def bn645 : Tree Nat := .node 3 bn641 bn644
def bn646 : Tree Nat := .node 4 bn410 bn645
def bn647 : Tree Nat := .node 5 bn638 bn646
def bn648 : Tree Nat := .node 6 bn630 bn647
def bn649 : Tree Nat := .node 7 bn629 bn648
def bn650 : Tree Nat := .node 8 bn623 bn649
def bn651 : Tree Nat := .node 9 bn608 bn650
def bn652 : Tree Nat := .node 10 bn593 bn651
def bn653 : Tree Nat := .node 11 bn520 bn652
def bn654 : Tree Nat := .node 1 bn336 bn339
def bn655 : Tree Nat := .node 1 bn337 bn340
def bn656 : Tree Nat := .node 2 bn654 bn655
def bn657 : Tree Nat := .node 1 bn337 bn133
def bn658 : Tree Nat := .node 2 bn654 bn657
def bn659 : Tree Nat := .node 3 bn656 bn658
def bn660 : Tree Nat := .node 4 bn0 bn659
def bn661 : Tree Nat := .node 5 bn0 bn660
def bn662 : Tree Nat := .node 1 bn337 bn388
def bn663 : Tree Nat := .node 2 bn654 bn662
def bn664 : Tree Nat := .node 4 bn0 bn663
def bn665 : Tree Nat := .node 6 bn661 bn664
def bn666 : Tree Nat := .node 4 bn663 bn662
def bn667 : Tree Nat := .node 5 bn664 bn666
def bn668 : Tree Nat := .node 1 bn543 bn388
def bn669 : Tree Nat := .node 2 bn654 bn668
def bn670 : Tree Nat := .node 3 bn669 bn663
def bn671 : Tree Nat := .node 4 bn670 bn662
def bn672 : Tree Nat := .node 5 bn671 bn666
def bn673 : Tree Nat := .node 6 bn667 bn672
def bn674 : Tree Nat := .node 7 bn665 bn673
def bn675 : Tree Nat := .node 5 bn0 bn664
def bn676 : Tree Nat := .node 6 bn675 bn664
def bn677 : Tree Nat := .node 3 bn658 bn663
def bn678 : Tree Nat := .node 4 bn677 bn662
def bn679 : Tree Nat := .node 5 bn678 bn666
def bn680 : Tree Nat := .node 6 bn667 bn679
def bn681 : Tree Nat := .node 7 bn676 bn680
def bn682 : Tree Nat := .node 8 bn674 bn681
def bn683 : Tree Nat := .node 1 bn348 bn351
def bn684 : Tree Nat := .node 1 bn349 bn352
def bn685 : Tree Nat := .node 2 bn683 bn684
def bn686 : Tree Nat := .node 1 bn356 bn358
def bn687 : Tree Nat := .node 2 bn686 bn684
def bn688 : Tree Nat := .node 4 bn685 bn687
def bn689 : Tree Nat := .node 5 bn0 bn688
def bn690 : Tree Nat := .node 1 bn425 bn351
def bn691 : Tree Nat := .node 2 bn690 bn684
def bn692 : Tree Nat := .node 3 bn685 bn691
def bn693 : Tree Nat := .node 4 bn692 bn687
def bn694 : Tree Nat := .node 1 bn349 bn430
def bn695 : Tree Nat := .node 2 bn686 bn694
def bn696 : Tree Nat := .node 1 bn349 bn433
def bn697 : Tree Nat := .node 2 bn686 bn696
def bn698 : Tree Nat := .node 3 bn695 bn697
def bn699 : Tree Nat := .node 4 bn685 bn698
def bn700 : Tree Nat := .node 5 bn693 bn699
def bn701 : Tree Nat := .node 6 bn689 bn700
def bn702 : Tree Nat := .node 1 bn440 bn351
def bn703 : Tree Nat := .node 1 bn349 bn442
def bn704 : Tree Nat := .node 2 bn702 bn703
def bn705 : Tree Nat := .node 1 bn364 bn351
def bn706 : Tree Nat := .node 2 bn705 bn684
def bn707 : Tree Nat := .node 3 bn704 bn706
def bn708 : Tree Nat := .node 1 bn525 bn358
def bn709 : Tree Nat := .node 2 bn708 bn684
def bn710 : Tree Nat := .node 4 bn707 bn709
def bn711 : Tree Nat := .node 5 bn688 bn710
def bn712 : Tree Nat := .node 1 bn549 bn352
def bn713 : Tree Nat := .node 2 bn708 bn712
def bn714 : Tree Nat := .node 3 bn713 bn709
def bn715 : Tree Nat := .node 4 bn706 bn714
def bn716 : Tree Nat := .node 4 bn706 bn709
def bn717 : Tree Nat := .node 5 bn715 bn716
def bn718 : Tree Nat := .node 6 bn711 bn717
def bn719 : Tree Nat := .node 7 bn701 bn718
def bn720 : Tree Nat := .node 6 bn689 bn688
def bn721 : Tree Nat := .node 5 bn688 bn716
def bn722 : Tree Nat := .node 2 bn708 bn696
def bn723 : Tree Nat := .node 3 bn722 bn709
def bn724 : Tree Nat := .node 4 bn706 bn723
def bn725 : Tree Nat := .node 5 bn724 bn716
def bn726 : Tree Nat := .node 6 bn721 bn725
def bn727 : Tree Nat := .node 7 bn720 bn726
def bn728 : Tree Nat := .node 8 bn719 bn727
def bn729 : Tree Nat := .node 9 bn682 bn728
def bn730 : Tree Nat := .node 1 bn385 bn387
def bn731 : Tree Nat := .node 2 bn730 bn662
def bn732 : Tree Nat := .node 4 bn0 bn731
def bn733 : Tree Nat := .node 5 bn0 bn732
def bn734 : Tree Nat := .node 6 bn733 bn732
def bn735 : Tree Nat := .node 5 bn732 bn731
def bn736 : Tree Nat := .node 2 bn730 bn668
def bn737 : Tree Nat := .node 3 bn731 bn736
def bn738 : Tree Nat := .node 4 bn737 bn731
def bn739 : Tree Nat := .node 5 bn738 bn731
def bn740 : Tree Nat := .node 6 bn735 bn739
def bn741 : Tree Nat := .node 7 bn734 bn740
def bn742 : Tree Nat := .node 2 bn730 bn655
def bn743 : Tree Nat := .node 2 bn730 bn657
def bn744 : Tree Nat := .node 3 bn742 bn743
def bn745 : Tree Nat := .node 4 bn0 bn744
def bn746 : Tree Nat := .node 5 bn0 bn745
def bn747 : Tree Nat := .node 6 bn746 bn732
def bn748 : Tree Nat := .node 3 bn731 bn743
def bn749 : Tree Nat := .node 4 bn748 bn731
def bn750 : Tree Nat := .node 5 bn749 bn731
def bn751 : Tree Nat := .node 6 bn735 bn750
def bn752 : Tree Nat := .node 7 bn747 bn751
def bn753 : Tree Nat := .node 8 bn741 bn752
def bn754 : Tree Nat := .node 1 bn371 bn394
def bn755 : Tree Nat := .node 2 bn683 bn754
def bn756 : Tree Nat := .node 5 bn0 bn755
def bn757 : Tree Nat := .node 6 bn756 bn755
def bn758 : Tree Nat := .node 2 bn705 bn754
def bn759 : Tree Nat := .node 5 bn755 bn758
def bn760 : Tree Nat := .node 6 bn759 bn758
def bn761 : Tree Nat := .node 7 bn757 bn760
def bn762 : Tree Nat := .node 2 bn690 bn754
def bn763 : Tree Nat := .node 3 bn755 bn762
def bn764 : Tree Nat := .node 4 bn763 bn755
def bn765 : Tree Nat := .node 1 bn371 bn266
def bn766 : Tree Nat := .node 2 bn683 bn765
def bn767 : Tree Nat := .node 3 bn755 bn766
def bn768 : Tree Nat := .node 4 bn755 bn767
def bn769 : Tree Nat := .node 5 bn764 bn768
def bn770 : Tree Nat := .node 6 bn756 bn769
def bn771 : Tree Nat := .node 1 bn371 bn248
def bn772 : Tree Nat := .node 2 bn702 bn771
def bn773 : Tree Nat := .node 3 bn758 bn772
def bn774 : Tree Nat := .node 4 bn773 bn758
def bn775 : Tree Nat := .node 5 bn755 bn774
def bn776 : Tree Nat := .node 2 bn705 bn765
def bn777 : Tree Nat := .node 3 bn758 bn776
def bn778 : Tree Nat := .node 4 bn758 bn777
def bn779 : Tree Nat := .node 5 bn778 bn758
def bn780 : Tree Nat := .node 6 bn775 bn779
def bn781 : Tree Nat := .node 7 bn770 bn780
def bn782 : Tree Nat := .node 8 bn761 bn781
def bn783 : Tree Nat := .node 9 bn753 bn782
def bn784 : Tree Nat := .node 10 bn729 bn783
def bn785 : Tree Nat := .node 4 bn0 bn685
def bn786 : Tree Nat := .node 4 bn685 bn706
def bn787 : Tree Nat := .node 5 bn785 bn786
def bn788 : Tree Nat := .node 4 bn685 bn707
def bn789 : Tree Nat := .node 5 bn788 bn786
def bn790 : Tree Nat := .node 6 bn787 bn789
def bn791 : Tree Nat := .node 4 bn0 bn687
def bn792 : Tree Nat := .node 2 bn708 bn694
def bn793 : Tree Nat := .node 3 bn792 bn722
def bn794 : Tree Nat := .node 4 bn687 bn793
def bn795 : Tree Nat := .node 5 bn791 bn794
def bn796 : Tree Nat := .node 4 bn687 bn709
def bn797 : Tree Nat := .node 2 bn686 bn712
def bn798 : Tree Nat := .node 3 bn797 bn687
def bn799 : Tree Nat := .node 4 bn798 bn709
def bn800 : Tree Nat := .node 5 bn796 bn799
def bn801 : Tree Nat := .node 6 bn795 bn800
def bn802 : Tree Nat := .node 7 bn790 bn801
def bn803 : Tree Nat := .node 1 bn348 bn460
def bn804 : Tree Nat := .node 2 bn803 bn684
def bn805 : Tree Nat := .node 3 bn804 bn685
def bn806 : Tree Nat := .node 4 bn805 bn706
def bn807 : Tree Nat := .node 5 bn785 bn806
def bn808 : Tree Nat := .node 6 bn807 bn786
def bn809 : Tree Nat := .node 5 bn791 bn796
def bn810 : Tree Nat := .node 3 bn697 bn687
def bn811 : Tree Nat := .node 4 bn810 bn709
def bn812 : Tree Nat := .node 5 bn796 bn811
def bn813 : Tree Nat := .node 6 bn809 bn812
def bn814 : Tree Nat := .node 7 bn808 bn813
def bn815 : Tree Nat := .node 8 bn802 bn814
def bn816 : Tree Nat := .node 1 bn29 bn371
def bn817 : Tree Nat := .node 1 bn369 bn372
def bn818 : Tree Nat := .node 2 bn816 bn817
def bn819 : Tree Nat := .node 1 bn369 bn371
def bn820 : Tree Nat := .node 2 bn819 bn817
def bn821 : Tree Nat := .node 1 bn377 bn371
def bn822 : Tree Nat := .node 2 bn821 bn817
def bn823 : Tree Nat := .node 3 bn822 bn820
def bn824 : Tree Nat := .node 4 bn820 bn823
def bn825 : Tree Nat := .node 5 bn818 bn824
def bn826 : Tree Nat := .node 6 bn825 bn820
def bn827 : Tree Nat := .node 5 bn818 bn820
def bn828 : Tree Nat := .node 1 bn561 bn371
def bn829 : Tree Nat := .node 2 bn828 bn817
def bn830 : Tree Nat := .node 3 bn822 bn829
def bn831 : Tree Nat := .node 4 bn830 bn820
def bn832 : Tree Nat := .node 1 bn186 bn371
def bn833 : Tree Nat := .node 1 bn566 bn568
def bn834 : Tree Nat := .node 2 bn832 bn833
def bn835 : Tree Nat := .node 1 bn369 bn571
def bn836 : Tree Nat := .node 2 bn819 bn835
def bn837 : Tree Nat := .node 3 bn834 bn836
def bn838 : Tree Nat := .node 4 bn820 bn837
def bn839 : Tree Nat := .node 5 bn831 bn838
def bn840 : Tree Nat := .node 6 bn827 bn839
def bn841 : Tree Nat := .node 7 bn826 bn840
def bn842 : Tree Nat := .node 1 bn369 bn163
def bn843 : Tree Nat := .node 2 bn842 bn817
def bn844 : Tree Nat := .node 3 bn843 bn820
def bn845 : Tree Nat := .node 4 bn820 bn844
def bn846 : Tree Nat := .node 5 bn818 bn845
def bn847 : Tree Nat := .node 6 bn846 bn820
def bn848 : Tree Nat := .node 3 bn836 bn820
def bn849 : Tree Nat := .node 4 bn820 bn848
def bn850 : Tree Nat := .node 5 bn820 bn849
def bn851 : Tree Nat := .node 6 bn827 bn850
def bn852 : Tree Nat := .node 7 bn847 bn851
def bn853 : Tree Nat := .node 8 bn841 bn852
def bn854 : Tree Nat := .node 9 bn815 bn853
def bn855 : Tree Nat := .node 4 bn0 bn755
def bn856 : Tree Nat := .node 4 bn755 bn758
def bn857 : Tree Nat := .node 5 bn855 bn856
def bn858 : Tree Nat := .node 6 bn857 bn856
def bn859 : Tree Nat := .node 2 bn803 bn754
def bn860 : Tree Nat := .node 3 bn755 bn859
def bn861 : Tree Nat := .node 4 bn860 bn758
def bn862 : Tree Nat := .node 5 bn855 bn861
def bn863 : Tree Nat := .node 4 bn755 bn773
def bn864 : Tree Nat := .node 5 bn863 bn856
def bn865 : Tree Nat := .node 6 bn862 bn864
def bn866 : Tree Nat := .node 4 bn755 bn777
def bn867 : Tree Nat := .node 5 bn855 bn866
def bn868 : Tree Nat := .node 4 bn767 bn758
def bn869 : Tree Nat := .node 5 bn856 bn868
def bn870 : Tree Nat := .node 6 bn867 bn869
def bn871 : Tree Nat := .node 7 bn865 bn870
def bn872 : Tree Nat := .node 8 bn858 bn871
def bn873 : Tree Nat := .node 1 bn403 bn406
def bn874 : Tree Nat := .node 1 bn404 bn407
def bn875 : Tree Nat := .node 2 bn873 bn874
def bn876 : Tree Nat := .node 1 bn404 bn406
def bn877 : Tree Nat := .node 2 bn876 bn874
def bn878 : Tree Nat := .node 1 bn412 bn406
def bn879 : Tree Nat := .node 1 bn413 bn407
def bn880 : Tree Nat := .node 2 bn878 bn879
def bn881 : Tree Nat := .node 3 bn877 bn880
def bn882 : Tree Nat := .node 4 bn877 bn881
def bn883 : Tree Nat := .node 5 bn875 bn882
def bn884 : Tree Nat := .node 6 bn883 bn877
def bn885 : Tree Nat := .node 5 bn875 bn877
def bn886 : Tree Nat := .node 1 bn566 bn407
def bn887 : Tree Nat := .node 2 bn876 bn886
def bn888 : Tree Nat := .node 3 bn877 bn887
def bn889 : Tree Nat := .node 4 bn877 bn888
def bn890 : Tree Nat := .node 5 bn877 bn889
def bn891 : Tree Nat := .node 6 bn885 bn890
def bn892 : Tree Nat := .node 7 bn884 bn891
def bn893 : Tree Nat := .node 1 bn404 bn486
def bn894 : Tree Nat := .node 2 bn893 bn874
def bn895 : Tree Nat := .node 3 bn877 bn894
def bn896 : Tree Nat := .node 4 bn877 bn895
def bn897 : Tree Nat := .node 5 bn875 bn896
def bn898 : Tree Nat := .node 6 bn897 bn877
def bn899 : Tree Nat := .node 1 bn404 bn632
def bn900 : Tree Nat := .node 2 bn878 bn899
def bn901 : Tree Nat := .node 1 bn561 bn406
def bn902 : Tree Nat := .node 2 bn901 bn874
def bn903 : Tree Nat := .node 3 bn900 bn902
def bn904 : Tree Nat := .node 4 bn903 bn877
def bn905 : Tree Nat := .node 1 bn404 bn639
def bn906 : Tree Nat := .node 2 bn876 bn905
def bn907 : Tree Nat := .node 1 bn642 bn406
def bn908 : Tree Nat := .node 2 bn907 bn874
def bn909 : Tree Nat := .node 3 bn906 bn908
def bn910 : Tree Nat := .node 4 bn877 bn909
def bn911 : Tree Nat := .node 5 bn904 bn910
def bn912 : Tree Nat := .node 6 bn885 bn911
def bn913 : Tree Nat := .node 7 bn898 bn912
def bn914 : Tree Nat := .node 8 bn892 bn913
def bn915 : Tree Nat := .node 9 bn872 bn914
def bn916 : Tree Nat := .node 10 bn854 bn915
def bn917 : Tree Nat := .node 11 bn784 bn916
def bn918 : Tree Nat := .node 6 bn17 bn95
def bn919 : Tree Nat := .node 6 bn44 bn233
def bn920 : Tree Nat := .node 6 bn44 bn301
def bn921 : Tree Nat := .node 7 bn919 bn920
def bn922 : Tree Nat := .node 8 bn918 bn921
def bn923 : Tree Nat := .node 6 bn36 bn101
def bn924 : Tree Nat := .node 6 bn205 bn238
def bn925 : Tree Nat := .node 6 bn219 bn303
def bn926 : Tree Nat := .node 7 bn924 bn925
def bn927 : Tree Nat := .node 8 bn923 bn926
def bn928 : Tree Nat := .node 9 bn922 bn927
def bn929 : Tree Nat := .node 6 bn44 bn112
def bn930 : Tree Nat := .node 6 bn149 bn132
def bn931 : Tree Nat := .node 7 bn929 bn930
def bn932 : Tree Nat := .node 6 bn44 bn244
def bn933 : Tree Nat := .node 6 bn44 bn306
def bn934 : Tree Nat := .node 7 bn932 bn933
def bn935 : Tree Nat := .node 8 bn931 bn934
def bn936 : Tree Nat := .node 6 bn76 bn128
def bn937 : Tree Nat := .node 6 bn160 bn183
def bn938 : Tree Nat := .node 7 bn936 bn937
def bn939 : Tree Nat := .node 6 bn211 bn253
def bn940 : Tree Nat := .node 6 bn219 bn311
def bn941 : Tree Nat := .node 7 bn939 bn940
def bn942 : Tree Nat := .node 8 bn938 bn941
def bn943 : Tree Nat := .node 9 bn935 bn942
def bn944 : Tree Nat := .node 10 bn928 bn943
def bn945 : Tree Nat := .node 6 bn218 bn264
def bn946 : Tree Nat := .node 6 bn284 bn319
def bn947 : Tree Nat := .node 7 bn945 bn946
def bn948 : Tree Nat := .node 8 bn918 bn947
def bn949 : Tree Nat := .node 6 bn219 bn183
def bn950 : Tree Nat := .node 6 bn286 bn321
def bn951 : Tree Nat := .node 7 bn949 bn950
def bn952 : Tree Nat := .node 8 bn923 bn951
def bn953 : Tree Nat := .node 9 bn948 bn952
def bn954 : Tree Nat := .node 6 bn44 bn132
def bn955 : Tree Nat := .node 6 bn168 bn192
def bn956 : Tree Nat := .node 7 bn954 bn955
def bn957 : Tree Nat := .node 6 bn44 bn324
def bn958 : Tree Nat := .node 7 bn954 bn957
def bn959 : Tree Nat := .node 8 bn956 bn958
def bn960 : Tree Nat := .node 6 bn90 bn138
def bn961 : Tree Nat := .node 6 bn178 bn197
def bn962 : Tree Nat := .node 7 bn960 bn961
def bn963 : Tree Nat := .node 6 bn224 bn274
def bn964 : Tree Nat := .node 6 bn291 bn329
def bn965 : Tree Nat := .node 7 bn963 bn964
def bn966 : Tree Nat := .node 8 bn962 bn965
def bn967 : Tree Nat := .node 9 bn959 bn966
def bn968 : Tree Nat := .node 10 bn953 bn967
def bn969 : Tree Nat := .node 11 bn944 bn968
def bn970 : Tree Nat := .node 6 bn661 bn689
def bn971 : Tree Nat := .node 6 bn733 bn756
def bn972 : Tree Nat := .node 7 bn970 bn971
def bn973 : Tree Nat := .node 6 bn787 bn825
def bn974 : Tree Nat := .node 6 bn857 bn883
def bn975 : Tree Nat := .node 7 bn973 bn974
def bn976 : Tree Nat := .node 8 bn972 bn975
def bn977 : Tree Nat := .node 6 bn664 bn700
def bn978 : Tree Nat := .node 6 bn732 bn755
def bn979 : Tree Nat := .node 7 bn977 bn978
def bn980 : Tree Nat := .node 6 bn789 bn820
def bn981 : Tree Nat := .node 6 bn856 bn877
def bn982 : Tree Nat := .node 7 bn980 bn981
def bn983 : Tree Nat := .node 8 bn979 bn982
def bn984 : Tree Nat := .node 9 bn976 bn983
def bn985 : Tree Nat := .node 6 bn667 bn711
def bn986 : Tree Nat := .node 6 bn735 bn759
def bn987 : Tree Nat := .node 7 bn985 bn986
def bn988 : Tree Nat := .node 6 bn795 bn827
def bn989 : Tree Nat := .node 6 bn857 bn885
def bn990 : Tree Nat := .node 7 bn988 bn989
def bn991 : Tree Nat := .node 8 bn987 bn990
def bn992 : Tree Nat := .node 6 bn672 bn717
def bn993 : Tree Nat := .node 6 bn739 bn758
def bn994 : Tree Nat := .node 7 bn992 bn993
def bn995 : Tree Nat := .node 6 bn800 bn839
def bn996 : Tree Nat := .node 6 bn856 bn890
def bn997 : Tree Nat := .node 7 bn995 bn996
def bn998 : Tree Nat := .node 8 bn994 bn997
def bn999 : Tree Nat := .node 9 bn991 bn998
def bn1000 : Tree Nat := .node 10 bn984 bn999
def bn1001 : Tree Nat := .node 6 bn675 bn689
def bn1002 : Tree Nat := .node 6 bn746 bn756
def bn1003 : Tree Nat := .node 7 bn1001 bn1002
def bn1004 : Tree Nat := .node 6 bn807 bn846
def bn1005 : Tree Nat := .node 6 bn862 bn897
def bn1006 : Tree Nat := .node 7 bn1004 bn1005
def bn1007 : Tree Nat := .node 8 bn1003 bn1006
def bn1008 : Tree Nat := .node 6 bn664 bn688
def bn1009 : Tree Nat := .node 6 bn732 bn769
def bn1010 : Tree Nat := .node 7 bn1008 bn1009
def bn1011 : Tree Nat := .node 6 bn786 bn820
def bn1012 : Tree Nat := .node 6 bn864 bn877
def bn1013 : Tree Nat := .node 7 bn1011 bn1012
def bn1014 : Tree Nat := .node 8 bn1010 bn1013
def bn1015 : Tree Nat := .node 9 bn1007 bn1014
def bn1016 : Tree Nat := .node 6 bn667 bn721
def bn1017 : Tree Nat := .node 6 bn735 bn775
def bn1018 : Tree Nat := .node 7 bn1016 bn1017
def bn1019 : Tree Nat := .node 6 bn809 bn827
def bn1020 : Tree Nat := .node 6 bn867 bn885
def bn1021 : Tree Nat := .node 7 bn1019 bn1020
def bn1022 : Tree Nat := .node 8 bn1018 bn1021
def bn1023 : Tree Nat := .node 6 bn679 bn725
def bn1024 : Tree Nat := .node 6 bn750 bn779
def bn1025 : Tree Nat := .node 7 bn1023 bn1024
def bn1026 : Tree Nat := .node 6 bn812 bn850
def bn1027 : Tree Nat := .node 6 bn869 bn911
def bn1028 : Tree Nat := .node 7 bn1026 bn1027
def bn1029 : Tree Nat := .node 8 bn1025 bn1028
def bn1030 : Tree Nat := .node 9 bn1022 bn1029
def bn1031 : Tree Nat := .node 10 bn1015 bn1030
def bn1032 : Tree Nat := .node 11 bn1000 bn1031
def bn1033 : Tree Nat := .node 6 bn347 bn424
def bn1034 : Tree Nat := .node 6 bn458 bn424
def bn1035 : Tree Nat := .node 7 bn1033 bn1034
def bn1036 : Tree Nat := .node 6 bn523 bn548
def bn1037 : Tree Nat := .node 6 bn523 bn611
def bn1038 : Tree Nat := .node 7 bn1036 bn1037
def bn1039 : Tree Nat := .node 8 bn1035 bn1038
def bn1040 : Tree Nat := .node 6 bn362 bn438
def bn1041 : Tree Nat := .node 6 bn362 bn495
def bn1042 : Tree Nat := .node 7 bn1040 bn1041
def bn1043 : Tree Nat := .node 6 bn529 bn554
def bn1044 : Tree Nat := .node 6 bn594 bn614
def bn1045 : Tree Nat := .node 7 bn1043 bn1044
def bn1046 : Tree Nat := .node 8 bn1042 bn1045
def bn1047 : Tree Nat := .node 9 bn1039 bn1046
def bn1048 : Tree Nat := .node 6 bn368 bn447
def bn1049 : Tree Nat := .node 6 bn465 bn497
def bn1050 : Tree Nat := .node 7 bn1048 bn1049
def bn1051 : Tree Nat := .node 6 bn535 bn560
def bn1052 : Tree Nat := .node 6 bn596 bn618
def bn1053 : Tree Nat := .node 7 bn1051 bn1052
def bn1054 : Tree Nat := .node 8 bn1050 bn1053
def bn1055 : Tree Nat := .node 6 bn382 bn375
def bn1056 : Tree Nat := .node 6 bn470 bn375
def bn1057 : Tree Nat := .node 7 bn1055 bn1056
def bn1058 : Tree Nat := .node 6 bn376 bn576
def bn1059 : Tree Nat := .node 6 bn376 bn621
def bn1060 : Tree Nat := .node 7 bn1058 bn1059
def bn1061 : Tree Nat := .node 8 bn1057 bn1060
def bn1062 : Tree Nat := .node 9 bn1054 bn1061
def bn1063 : Tree Nat := .node 10 bn1047 bn1062
def bn1064 : Tree Nat := .node 6 bn392 bn450
def bn1065 : Tree Nat := .node 6 bn479 bn450
def bn1066 : Tree Nat := .node 7 bn1064 bn1065
def bn1067 : Tree Nat := .node 6 bn538 bn583
def bn1068 : Tree Nat := .node 6 bn538 bn626
def bn1069 : Tree Nat := .node 7 bn1067 bn1068
def bn1070 : Tree Nat := .node 8 bn1066 bn1069
def bn1071 : Tree Nat := .node 6 bn397 bn396
def bn1072 : Tree Nat := .node 6 bn397 bn508
def bn1073 : Tree Nat := .node 7 bn1071 bn1072
def bn1074 : Tree Nat := .node 6 bn401 bn400
def bn1075 : Tree Nat := .node 6 bn600 bn628
def bn1076 : Tree Nat := .node 7 bn1074 bn1075
def bn1077 : Tree Nat := .node 8 bn1073 bn1076
def bn1078 : Tree Nat := .node 9 bn1070 bn1077
def bn1079 : Tree Nat := .node 6 bn402 bn452
def bn1080 : Tree Nat := .node 6 bn485 bn515
def bn1081 : Tree Nat := .node 7 bn1079 bn1080
def bn1082 : Tree Nat := .node 6 bn605 bn630
def bn1083 : Tree Nat := .node 7 bn1079 bn1082
def bn1084 : Tree Nat := .node 8 bn1081 bn1083
def bn1085 : Tree Nat := .node 6 bn418 bn410
def bn1086 : Tree Nat := .node 6 bn491 bn410
def bn1087 : Tree Nat := .node 7 bn1085 bn1086
def bn1088 : Tree Nat := .node 6 bn411 bn589
def bn1089 : Tree Nat := .node 6 bn411 bn647
def bn1090 : Tree Nat := .node 7 bn1088 bn1089
def bn1091 : Tree Nat := .node 8 bn1087 bn1090
def bn1092 : Tree Nat := .node 9 bn1084 bn1091
def bn1093 : Tree Nat := .node 10 bn1078 bn1092
def bn1094 : Tree Nat := .node 11 bn1063 bn1093
def dagTable (d : Nat) : Tree Nat :=
  match d with
  | 0 => bn335
  | 1 => bn653
  | 2 => bn917
  | 3 => bn969
  | 4 => bn1032
  | 5 => bn1094
  | _ => .leaf 0

def dagCoeff (d z : Nat) : Int := (dagTable d).eval z.testBit
theorem bn0_le (x : Nat → Bool) : (bn0.eval x) ≤ 66 := by change (0) ≤ (66 : Int); decide
theorem bn1_le (x : Nat → Bool) : (bn1.eval x) ≤ 66 := by change (42) ≤ (66 : Int); decide
theorem bn2_le (x : Nat → Bool) : (bn2.eval x) ≤ 66 := by
  change (if x 0 then (bn1.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn1_le x
theorem bn3_le (x : Nat → Bool) : (bn3.eval x) ≤ 66 := by change (24) ≤ (66 : Int); decide
theorem bn4_le (x : Nat → Bool) : (bn4.eval x) ≤ 66 := by
  change (if x 1 then (bn3.eval x) else (bn2.eval x)) ≤ 66
  cases x 1 <;> first | exact bn2_le x | exact bn3_le x
theorem bn5_le (x : Nat → Bool) : (bn5.eval x) ≤ 66 := by change (-30) ≤ (66 : Int); decide
theorem bn6_le (x : Nat → Bool) : (bn6.eval x) ≤ 66 := by
  change (if x 0 then (bn5.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn5_le x
theorem bn7_le (x : Nat → Bool) : (bn7.eval x) ≤ 66 := by
  change (if x 1 then (bn6.eval x) else (bn3.eval x)) ≤ 66
  cases x 1 <;> first | exact bn3_le x | exact bn6_le x
theorem bn8_le (x : Nat → Bool) : (bn8.eval x) ≤ 66 := by
  change (if x 2 then (bn7.eval x) else (bn4.eval x)) ≤ 66
  cases x 2 <;> first | exact bn4_le x | exact bn7_le x
theorem bn9_le (x : Nat → Bool) : (bn9.eval x) ≤ 66 := by change (36) ≤ (66 : Int); decide
theorem bn10_le (x : Nat → Bool) : (bn10.eval x) ≤ 66 := by
  change (if x 1 then (bn9.eval x) else (bn2.eval x)) ≤ 66
  cases x 1 <;> first | exact bn2_le x | exact bn9_le x
theorem bn11_le (x : Nat → Bool) : (bn11.eval x) ≤ 66 := by change (30) ≤ (66 : Int); decide
theorem bn12_le (x : Nat → Bool) : (bn12.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn11.eval x)) ≤ 66
  cases x 0 <;> first | exact bn11_le x | exact bn0_le x
theorem bn13_le (x : Nat → Bool) : (bn13.eval x) ≤ 66 := by
  change (if x 1 then (bn12.eval x) else (bn9.eval x)) ≤ 66
  cases x 1 <;> first | exact bn9_le x | exact bn12_le x
theorem bn14_le (x : Nat → Bool) : (bn14.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn10.eval x)) ≤ 66
  cases x 2 <;> first | exact bn10_le x | exact bn13_le x
theorem bn15_le (x : Nat → Bool) : (bn15.eval x) ≤ 66 := by
  change (if x 3 then (bn14.eval x) else (bn8.eval x)) ≤ 66
  cases x 3 <;> first | exact bn8_le x | exact bn14_le x
theorem bn16_le (x : Nat → Bool) : (bn16.eval x) ≤ 66 := by
  change (if x 4 then (bn15.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn15_le x
theorem bn17_le (x : Nat → Bool) : (bn17.eval x) ≤ 66 := by
  change (if x 5 then (bn16.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn16_le x
theorem bn18_le (x : Nat → Bool) : (bn18.eval x) ≤ 66 := by change (18) ≤ (66 : Int); decide
theorem bn19_le (x : Nat → Bool) : (bn19.eval x) ≤ 66 := by
  change (if x 0 then (bn18.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn18_le x
theorem bn20_le (x : Nat → Bool) : (bn20.eval x) ≤ 66 := by change (6) ≤ (66 : Int); decide
theorem bn21_le (x : Nat → Bool) : (bn21.eval x) ≤ 66 := by change (-6) ≤ (66 : Int); decide
theorem bn22_le (x : Nat → Bool) : (bn22.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn20.eval x)) ≤ 66
  cases x 0 <;> first | exact bn20_le x | exact bn21_le x
theorem bn23_le (x : Nat → Bool) : (bn23.eval x) ≤ 66 := by
  change (if x 1 then (bn22.eval x) else (bn19.eval x)) ≤ 66
  cases x 1 <;> first | exact bn19_le x | exact bn22_le x
theorem bn24_le (x : Nat → Bool) : (bn24.eval x) ≤ 66 := by change (-24) ≤ (66 : Int); decide
theorem bn25_le (x : Nat → Bool) : (bn25.eval x) ≤ 66 := by change (-36) ≤ (66 : Int); decide
theorem bn26_le (x : Nat → Bool) : (bn26.eval x) ≤ 66 := by
  change (if x 0 then (bn25.eval x) else (bn24.eval x)) ≤ 66
  cases x 0 <;> first | exact bn24_le x | exact bn25_le x
theorem bn27_le (x : Nat → Bool) : (bn27.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn22.eval x)) ≤ 66
  cases x 1 <;> first | exact bn22_le x | exact bn26_le x
theorem bn28_le (x : Nat → Bool) : (bn28.eval x) ≤ 66 := by
  change (if x 2 then (bn27.eval x) else (bn23.eval x)) ≤ 66
  cases x 2 <;> first | exact bn23_le x | exact bn27_le x
theorem bn29_le (x : Nat → Bool) : (bn29.eval x) ≤ 66 := by
  change (if x 0 then (bn3.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn3_le x
theorem bn30_le (x : Nat → Bool) : (bn30.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn20.eval x)) ≤ 66
  cases x 0 <;> first | exact bn20_le x | exact bn0_le x
theorem bn31_le (x : Nat → Bool) : (bn31.eval x) ≤ 66 := by
  change (if x 1 then (bn30.eval x) else (bn29.eval x)) ≤ 66
  cases x 1 <;> first | exact bn29_le x | exact bn30_le x
theorem bn32_le (x : Nat → Bool) : (bn32.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn30.eval x)) ≤ 66
  cases x 1 <;> first | exact bn30_le x | exact bn26_le x
theorem bn33_le (x : Nat → Bool) : (bn33.eval x) ≤ 66 := by
  change (if x 2 then (bn32.eval x) else (bn31.eval x)) ≤ 66
  cases x 2 <;> first | exact bn31_le x | exact bn32_le x
theorem bn34_le (x : Nat → Bool) : (bn34.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn28.eval x)) ≤ 66
  cases x 3 <;> first | exact bn28_le x | exact bn33_le x
theorem bn35_le (x : Nat → Bool) : (bn35.eval x) ≤ 66 := by
  change (if x 4 then (bn34.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn34_le x
theorem bn36_le (x : Nat → Bool) : (bn36.eval x) ≤ 66 := by
  change (if x 5 then (bn16.eval x) else (bn35.eval x)) ≤ 66
  cases x 5 <;> first | exact bn35_le x | exact bn16_le x
theorem bn37_le (x : Nat → Bool) : (bn37.eval x) ≤ 66 := by
  change (if x 6 then (bn36.eval x) else (bn17.eval x)) ≤ 66
  cases x 6 <;> first | exact bn17_le x | exact bn36_le x
theorem bn38_le (x : Nat → Bool) : (bn38.eval x) ≤ 66 := by
  change (if x 1 then (bn3.eval x) else (bn1.eval x)) ≤ 66
  cases x 1 <;> first | exact bn1_le x | exact bn3_le x
theorem bn39_le (x : Nat → Bool) : (bn39.eval x) ≤ 66 := by
  change (if x 2 then (bn7.eval x) else (bn38.eval x)) ≤ 66
  cases x 2 <;> first | exact bn38_le x | exact bn7_le x
theorem bn40_le (x : Nat → Bool) : (bn40.eval x) ≤ 66 := by
  change (if x 1 then (bn9.eval x) else (bn1.eval x)) ≤ 66
  cases x 1 <;> first | exact bn1_le x | exact bn9_le x
theorem bn41_le (x : Nat → Bool) : (bn41.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn40.eval x)) ≤ 66
  cases x 2 <;> first | exact bn40_le x | exact bn13_le x
theorem bn42_le (x : Nat → Bool) : (bn42.eval x) ≤ 66 := by
  change (if x 3 then (bn41.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn41_le x
theorem bn43_le (x : Nat → Bool) : (bn43.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn34.eval x)) ≤ 66
  cases x 4 <;> first | exact bn34_le x | exact bn42_le x
theorem bn44_le (x : Nat → Bool) : (bn44.eval x) ≤ 66 := by
  change (if x 5 then (bn43.eval x) else (bn35.eval x)) ≤ 66
  cases x 5 <;> first | exact bn35_le x | exact bn43_le x
theorem bn45_le (x : Nat → Bool) : (bn45.eval x) ≤ 66 := by change (-12) ≤ (66 : Int); decide
theorem bn46_le (x : Nat → Bool) : (bn46.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn45.eval x)) ≤ 66
  cases x 0 <;> first | exact bn45_le x | exact bn24_le x
theorem bn47_le (x : Nat → Bool) : (bn47.eval x) ≤ 66 := by
  change (if x 1 then (bn46.eval x) else (bn0.eval x)) ≤ 66
  cases x 1 <;> first | exact bn0_le x | exact bn46_le x
theorem bn48_le (x : Nat → Bool) : (bn48.eval x) ≤ 66 := by change (-27) ≤ (66 : Int); decide
theorem bn49_le (x : Nat → Bool) : (bn49.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn45.eval x)) ≤ 66
  cases x 0 <;> first | exact bn45_le x | exact bn48_le x
theorem bn50_le (x : Nat → Bool) : (bn50.eval x) ≤ 66 := by change (-42) ≤ (66 : Int); decide
theorem bn51_le (x : Nat → Bool) : (bn51.eval x) ≤ 66 := by
  change (if x 1 then (bn50.eval x) else (bn49.eval x)) ≤ 66
  cases x 1 <;> first | exact bn49_le x | exact bn50_le x
theorem bn52_le (x : Nat → Bool) : (bn52.eval x) ≤ 66 := by
  change (if x 2 then (bn51.eval x) else (bn47.eval x)) ≤ 66
  cases x 2 <;> first | exact bn47_le x | exact bn51_le x
theorem bn53_le (x : Nat → Bool) : (bn53.eval x) ≤ 66 := by change (-18) ≤ (66 : Int); decide
theorem bn54_le (x : Nat → Bool) : (bn54.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn53.eval x)) ≤ 66
  cases x 0 <;> first | exact bn53_le x | exact bn24_le x
theorem bn55_le (x : Nat → Bool) : (bn55.eval x) ≤ 66 := by
  change (if x 1 then (bn54.eval x) else (bn0.eval x)) ≤ 66
  cases x 1 <;> first | exact bn0_le x | exact bn54_le x
theorem bn56_le (x : Nat → Bool) : (bn56.eval x) ≤ 66 := by
  change (if x 1 then (bn50.eval x) else (bn54.eval x)) ≤ 66
  cases x 1 <;> first | exact bn54_le x | exact bn50_le x
theorem bn57_le (x : Nat → Bool) : (bn57.eval x) ≤ 66 := by
  change (if x 2 then (bn56.eval x) else (bn55.eval x)) ≤ 66
  cases x 2 <;> first | exact bn55_le x | exact bn56_le x
theorem bn58_le (x : Nat → Bool) : (bn58.eval x) ≤ 66 := by
  change (if x 3 then (bn57.eval x) else (bn52.eval x)) ≤ 66
  cases x 3 <;> first | exact bn52_le x | exact bn57_le x
theorem bn59_le (x : Nat → Bool) : (bn59.eval x) ≤ 66 := by
  change (if x 0 then (bn18.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn18_le x
theorem bn60_le (x : Nat → Bool) : (bn60.eval x) ≤ 66 := by
  change (if x 1 then (bn22.eval x) else (bn59.eval x)) ≤ 66
  cases x 1 <;> first | exact bn59_le x | exact bn22_le x
theorem bn61_le (x : Nat → Bool) : (bn61.eval x) ≤ 66 := by
  change (if x 2 then (bn27.eval x) else (bn60.eval x)) ≤ 66
  cases x 2 <;> first | exact bn60_le x | exact bn27_le x
theorem bn62_le (x : Nat → Bool) : (bn62.eval x) ≤ 66 := by
  change (if x 1 then (bn30.eval x) else (bn3.eval x)) ≤ 66
  cases x 1 <;> first | exact bn3_le x | exact bn30_le x
theorem bn63_le (x : Nat → Bool) : (bn63.eval x) ≤ 66 := by
  change (if x 2 then (bn32.eval x) else (bn62.eval x)) ≤ 66
  cases x 2 <;> first | exact bn62_le x | exact bn32_le x
theorem bn64_le (x : Nat → Bool) : (bn64.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn61.eval x)) ≤ 66
  cases x 3 <;> first | exact bn61_le x | exact bn63_le x
theorem bn65_le (x : Nat → Bool) : (bn65.eval x) ≤ 66 := by
  change (if x 4 then (bn64.eval x) else (bn58.eval x)) ≤ 66
  cases x 4 <;> first | exact bn58_le x | exact bn64_le x
theorem bn66_le (x : Nat → Bool) : (bn66.eval x) ≤ 66 := by
  change (if x 1 then (bn21.eval x) else (bn19.eval x)) ≤ 66
  cases x 1 <;> first | exact bn19_le x | exact bn21_le x
theorem bn67_le (x : Nat → Bool) : (bn67.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn21.eval x)) ≤ 66
  cases x 1 <;> first | exact bn21_le x | exact bn26_le x
theorem bn68_le (x : Nat → Bool) : (bn68.eval x) ≤ 66 := by
  change (if x 2 then (bn67.eval x) else (bn66.eval x)) ≤ 66
  cases x 2 <;> first | exact bn66_le x | exact bn67_le x
theorem bn69_le (x : Nat → Bool) : (bn69.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn68.eval x)) ≤ 66
  cases x 3 <;> first | exact bn68_le x | exact bn33_le x
theorem bn70_le (x : Nat → Bool) : (bn70.eval x) ≤ 66 := by change (33) ≤ (66 : Int); decide
theorem bn71_le (x : Nat → Bool) : (bn71.eval x) ≤ 66 := by
  change (if x 0 then (bn1.eval x) else (bn70.eval x)) ≤ 66
  cases x 0 <;> first | exact bn70_le x | exact bn1_le x
theorem bn72_le (x : Nat → Bool) : (bn72.eval x) ≤ 66 := by
  change (if x 1 then (bn3.eval x) else (bn71.eval x)) ≤ 66
  cases x 1 <;> first | exact bn71_le x | exact bn3_le x
theorem bn73_le (x : Nat → Bool) : (bn73.eval x) ≤ 66 := by
  change (if x 2 then (bn7.eval x) else (bn72.eval x)) ≤ 66
  cases x 2 <;> first | exact bn72_le x | exact bn7_le x
theorem bn74_le (x : Nat → Bool) : (bn74.eval x) ≤ 66 := by
  change (if x 3 then (bn41.eval x) else (bn73.eval x)) ≤ 66
  cases x 3 <;> first | exact bn73_le x | exact bn41_le x
theorem bn75_le (x : Nat → Bool) : (bn75.eval x) ≤ 66 := by
  change (if x 4 then (bn74.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn74_le x
theorem bn76_le (x : Nat → Bool) : (bn76.eval x) ≤ 66 := by
  change (if x 5 then (bn75.eval x) else (bn65.eval x)) ≤ 66
  cases x 5 <;> first | exact bn65_le x | exact bn75_le x
theorem bn77_le (x : Nat → Bool) : (bn77.eval x) ≤ 66 := by
  change (if x 6 then (bn76.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn76_le x
theorem bn78_le (x : Nat → Bool) : (bn78.eval x) ≤ 66 := by
  change (if x 7 then (bn77.eval x) else (bn37.eval x)) ≤ 66
  cases x 7 <;> first | exact bn37_le x | exact bn77_le x
theorem bn79_le (x : Nat → Bool) : (bn79.eval x) ≤ 66 := by change (-57) ≤ (66 : Int); decide
theorem bn80_le (x : Nat → Bool) : (bn80.eval x) ≤ 66 := by
  change (if x 0 then (bn79.eval x) else (bn50.eval x)) ≤ 66
  cases x 0 <;> first | exact bn50_le x | exact bn79_le x
theorem bn81_le (x : Nat → Bool) : (bn81.eval x) ≤ 66 := by
  change (if x 1 then (bn80.eval x) else (bn46.eval x)) ≤ 66
  cases x 1 <;> first | exact bn46_le x | exact bn80_le x
theorem bn82_le (x : Nat → Bool) : (bn82.eval x) ≤ 66 := by
  change (if x 2 then (bn81.eval x) else (bn47.eval x)) ≤ 66
  cases x 2 <;> first | exact bn47_le x | exact bn81_le x
theorem bn83_le (x : Nat → Bool) : (bn83.eval x) ≤ 66 := by
  change (if x 3 then (bn57.eval x) else (bn82.eval x)) ≤ 66
  cases x 3 <;> first | exact bn82_le x | exact bn57_le x
theorem bn84_le (x : Nat → Bool) : (bn84.eval x) ≤ 66 := by
  change (if x 4 then (bn64.eval x) else (bn83.eval x)) ≤ 66
  cases x 4 <;> first | exact bn83_le x | exact bn64_le x
theorem bn85_le (x : Nat → Bool) : (bn85.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn9.eval x)) ≤ 66
  cases x 0 <;> first | exact bn9_le x | exact bn21_le x
theorem bn86_le (x : Nat → Bool) : (bn86.eval x) ≤ 66 := by
  change (if x 1 then (bn85.eval x) else (bn71.eval x)) ≤ 66
  cases x 1 <;> first | exact bn71_le x | exact bn85_le x
theorem bn87_le (x : Nat → Bool) : (bn87.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn86.eval x)) ≤ 66
  cases x 2 <;> first | exact bn86_le x | exact bn13_le x
theorem bn88_le (x : Nat → Bool) : (bn88.eval x) ≤ 66 := by
  change (if x 3 then (bn87.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn87_le x
theorem bn89_le (x : Nat → Bool) : (bn89.eval x) ≤ 66 := by
  change (if x 4 then (bn88.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn88_le x
theorem bn90_le (x : Nat → Bool) : (bn90.eval x) ≤ 66 := by
  change (if x 5 then (bn89.eval x) else (bn84.eval x)) ≤ 66
  cases x 5 <;> first | exact bn84_le x | exact bn89_le x
theorem bn91_le (x : Nat → Bool) : (bn91.eval x) ≤ 66 := by
  change (if x 6 then (bn90.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn90_le x
theorem bn92_le (x : Nat → Bool) : (bn92.eval x) ≤ 66 := by
  change (if x 7 then (bn91.eval x) else (bn37.eval x)) ≤ 66
  cases x 7 <;> first | exact bn37_le x | exact bn91_le x
theorem bn93_le (x : Nat → Bool) : (bn93.eval x) ≤ 66 := by
  change (if x 8 then (bn92.eval x) else (bn78.eval x)) ≤ 66
  cases x 8 <;> first | exact bn78_le x | exact bn92_le x
theorem bn94_le (x : Nat → Bool) : (bn94.eval x) ≤ 66 := by
  change (if x 4 then (bn15.eval x) else (bn34.eval x)) ≤ 66
  cases x 4 <;> first | exact bn34_le x | exact bn15_le x
theorem bn95_le (x : Nat → Bool) : (bn95.eval x) ≤ 66 := by
  change (if x 5 then (bn94.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn94_le x
theorem bn96_le (x : Nat → Bool) : (bn96.eval x) ≤ 66 := by
  change (if x 1 then (bn50.eval x) else (bn46.eval x)) ≤ 66
  cases x 1 <;> first | exact bn46_le x | exact bn50_le x
theorem bn97_le (x : Nat → Bool) : (bn97.eval x) ≤ 66 := by
  change (if x 2 then (bn96.eval x) else (bn47.eval x)) ≤ 66
  cases x 2 <;> first | exact bn47_le x | exact bn96_le x
theorem bn98_le (x : Nat → Bool) : (bn98.eval x) ≤ 66 := by
  change (if x 3 then (bn57.eval x) else (bn97.eval x)) ≤ 66
  cases x 3 <;> first | exact bn97_le x | exact bn57_le x
theorem bn99_le (x : Nat → Bool) : (bn99.eval x) ≤ 66 := by
  change (if x 4 then (bn69.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn69_le x
theorem bn100_le (x : Nat → Bool) : (bn100.eval x) ≤ 66 := by
  change (if x 4 then (bn15.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn15_le x
theorem bn101_le (x : Nat → Bool) : (bn101.eval x) ≤ 66 := by
  change (if x 5 then (bn100.eval x) else (bn99.eval x)) ≤ 66
  cases x 5 <;> first | exact bn99_le x | exact bn100_le x
theorem bn102_le (x : Nat → Bool) : (bn102.eval x) ≤ 66 := by
  change (if x 6 then (bn101.eval x) else (bn95.eval x)) ≤ 66
  cases x 6 <;> first | exact bn95_le x | exact bn101_le x
theorem bn103_le (x : Nat → Bool) : (bn103.eval x) ≤ 66 := by change (22) ≤ (66 : Int); decide
theorem bn104_le (x : Nat → Bool) : (bn104.eval x) ≤ 66 := by
  change (if x 0 then (bn18.eval x) else (bn103.eval x)) ≤ 66
  cases x 0 <;> first | exact bn103_le x | exact bn18_le x
theorem bn105_le (x : Nat → Bool) : (bn105.eval x) ≤ 66 := by
  change (if x 1 then (bn22.eval x) else (bn104.eval x)) ≤ 66
  cases x 1 <;> first | exact bn104_le x | exact bn22_le x
theorem bn106_le (x : Nat → Bool) : (bn106.eval x) ≤ 66 := by change (-38) ≤ (66 : Int); decide
theorem bn107_le (x : Nat → Bool) : (bn107.eval x) ≤ 66 := by
  change (if x 0 then (bn106.eval x) else (bn24.eval x)) ≤ 66
  cases x 0 <;> first | exact bn24_le x | exact bn106_le x
theorem bn108_le (x : Nat → Bool) : (bn108.eval x) ≤ 66 := by
  change (if x 1 then (bn107.eval x) else (bn22.eval x)) ≤ 66
  cases x 1 <;> first | exact bn22_le x | exact bn107_le x
theorem bn109_le (x : Nat → Bool) : (bn109.eval x) ≤ 66 := by
  change (if x 2 then (bn108.eval x) else (bn105.eval x)) ≤ 66
  cases x 2 <;> first | exact bn105_le x | exact bn108_le x
theorem bn110_le (x : Nat → Bool) : (bn110.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn109.eval x)) ≤ 66
  cases x 3 <;> first | exact bn109_le x | exact bn63_le x
theorem bn111_le (x : Nat → Bool) : (bn111.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn110.eval x)) ≤ 66
  cases x 4 <;> first | exact bn110_le x | exact bn42_le x
theorem bn112_le (x : Nat → Bool) : (bn112.eval x) ≤ 66 := by
  change (if x 5 then (bn111.eval x) else (bn99.eval x)) ≤ 66
  cases x 5 <;> first | exact bn99_le x | exact bn111_le x
theorem bn113_le (x : Nat → Bool) : (bn113.eval x) ≤ 66 := by
  change (if x 1 then (bn24.eval x) else (bn0.eval x)) ≤ 66
  cases x 1 <;> first | exact bn0_le x | exact bn24_le x
theorem bn114_le (x : Nat → Bool) : (bn114.eval x) ≤ 66 := by
  change (if x 1 then (bn50.eval x) else (bn24.eval x)) ≤ 66
  cases x 1 <;> first | exact bn24_le x | exact bn50_le x
theorem bn115_le (x : Nat → Bool) : (bn115.eval x) ≤ 66 := by
  change (if x 2 then (bn114.eval x) else (bn113.eval x)) ≤ 66
  cases x 2 <;> first | exact bn113_le x | exact bn114_le x
theorem bn116_le (x : Nat → Bool) : (bn116.eval x) ≤ 66 := by
  change (if x 3 then (bn57.eval x) else (bn115.eval x)) ≤ 66
  cases x 3 <;> first | exact bn115_le x | exact bn57_le x
theorem bn117_le (x : Nat → Bool) : (bn117.eval x) ≤ 66 := by change (12) ≤ (66 : Int); decide
theorem bn118_le (x : Nat → Bool) : (bn118.eval x) ≤ 66 := by
  change (if x 0 then (bn18.eval x) else (bn117.eval x)) ≤ 66
  cases x 0 <;> first | exact bn117_le x | exact bn18_le x
theorem bn119_le (x : Nat → Bool) : (bn119.eval x) ≤ 66 := by
  change (if x 1 then (bn21.eval x) else (bn118.eval x)) ≤ 66
  cases x 1 <;> first | exact bn118_le x | exact bn21_le x
theorem bn120_le (x : Nat → Bool) : (bn120.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn48_le x
theorem bn121_le (x : Nat → Bool) : (bn121.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn120.eval x)) ≤ 66
  cases x 1 <;> first | exact bn120_le x | exact bn26_le x
theorem bn122_le (x : Nat → Bool) : (bn122.eval x) ≤ 66 := by
  change (if x 2 then (bn121.eval x) else (bn119.eval x)) ≤ 66
  cases x 2 <;> first | exact bn119_le x | exact bn121_le x
theorem bn123_le (x : Nat → Bool) : (bn123.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn122.eval x)) ≤ 66
  cases x 3 <;> first | exact bn122_le x | exact bn63_le x
theorem bn124_le (x : Nat → Bool) : (bn124.eval x) ≤ 66 := by
  change (if x 4 then (bn123.eval x) else (bn116.eval x)) ≤ 66
  cases x 4 <;> first | exact bn116_le x | exact bn123_le x
theorem bn125_le (x : Nat → Bool) : (bn125.eval x) ≤ 66 := by
  change (if x 2 then (bn67.eval x) else (bn119.eval x)) ≤ 66
  cases x 2 <;> first | exact bn119_le x | exact bn67_le x
theorem bn126_le (x : Nat → Bool) : (bn126.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn125.eval x)) ≤ 66
  cases x 3 <;> first | exact bn125_le x | exact bn63_le x
theorem bn127_le (x : Nat → Bool) : (bn127.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn126.eval x)) ≤ 66
  cases x 4 <;> first | exact bn126_le x | exact bn42_le x
theorem bn128_le (x : Nat → Bool) : (bn128.eval x) ≤ 66 := by
  change (if x 5 then (bn127.eval x) else (bn124.eval x)) ≤ 66
  cases x 5 <;> first | exact bn124_le x | exact bn127_le x
theorem bn129_le (x : Nat → Bool) : (bn129.eval x) ≤ 66 := by
  change (if x 6 then (bn128.eval x) else (bn112.eval x)) ≤ 66
  cases x 6 <;> first | exact bn112_le x | exact bn128_le x
theorem bn130_le (x : Nat → Bool) : (bn130.eval x) ≤ 66 := by
  change (if x 7 then (bn129.eval x) else (bn102.eval x)) ≤ 66
  cases x 7 <;> first | exact bn102_le x | exact bn129_le x
theorem bn131_le (x : Nat → Bool) : (bn131.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn64.eval x)) ≤ 66
  cases x 4 <;> first | exact bn64_le x | exact bn42_le x
theorem bn132_le (x : Nat → Bool) : (bn132.eval x) ≤ 66 := by
  change (if x 5 then (bn131.eval x) else (bn99.eval x)) ≤ 66
  cases x 5 <;> first | exact bn99_le x | exact bn131_le x
theorem bn133_le (x : Nat → Bool) : (bn133.eval x) ≤ 66 := by
  change (if x 0 then (bn79.eval x) else (bn24.eval x)) ≤ 66
  cases x 0 <;> first | exact bn24_le x | exact bn79_le x
theorem bn134_le (x : Nat → Bool) : (bn134.eval x) ≤ 66 := by
  change (if x 1 then (bn133.eval x) else (bn21.eval x)) ≤ 66
  cases x 1 <;> first | exact bn21_le x | exact bn133_le x
theorem bn135_le (x : Nat → Bool) : (bn135.eval x) ≤ 66 := by
  change (if x 2 then (bn134.eval x) else (bn119.eval x)) ≤ 66
  cases x 2 <;> first | exact bn119_le x | exact bn134_le x
theorem bn136_le (x : Nat → Bool) : (bn136.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn135.eval x)) ≤ 66
  cases x 3 <;> first | exact bn135_le x | exact bn63_le x
theorem bn137_le (x : Nat → Bool) : (bn137.eval x) ≤ 66 := by
  change (if x 4 then (bn136.eval x) else (bn116.eval x)) ≤ 66
  cases x 4 <;> first | exact bn116_le x | exact bn136_le x
theorem bn138_le (x : Nat → Bool) : (bn138.eval x) ≤ 66 := by
  change (if x 5 then (bn127.eval x) else (bn137.eval x)) ≤ 66
  cases x 5 <;> first | exact bn137_le x | exact bn127_le x
theorem bn139_le (x : Nat → Bool) : (bn139.eval x) ≤ 66 := by
  change (if x 6 then (bn138.eval x) else (bn132.eval x)) ≤ 66
  cases x 6 <;> first | exact bn132_le x | exact bn138_le x
theorem bn140_le (x : Nat → Bool) : (bn140.eval x) ≤ 66 := by
  change (if x 7 then (bn139.eval x) else (bn102.eval x)) ≤ 66
  cases x 7 <;> first | exact bn102_le x | exact bn139_le x
theorem bn141_le (x : Nat → Bool) : (bn141.eval x) ≤ 66 := by
  change (if x 8 then (bn140.eval x) else (bn130.eval x)) ≤ 66
  cases x 8 <;> first | exact bn130_le x | exact bn140_le x
theorem bn142_le (x : Nat → Bool) : (bn142.eval x) ≤ 66 := by
  change (if x 9 then (bn141.eval x) else (bn93.eval x)) ≤ 66
  cases x 9 <;> first | exact bn93_le x | exact bn141_le x
theorem bn143_le (x : Nat → Bool) : (bn143.eval x) ≤ 66 := by change (3) ≤ (66 : Int); decide
theorem bn144_le (x : Nat → Bool) : (bn144.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn21_le x
theorem bn145_le (x : Nat → Bool) : (bn145.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn144.eval x)) ≤ 66
  cases x 1 <;> first | exact bn144_le x | exact bn26_le x
theorem bn146_le (x : Nat → Bool) : (bn146.eval x) ≤ 66 := by
  change (if x 2 then (bn145.eval x) else (bn23.eval x)) ≤ 66
  cases x 2 <;> first | exact bn23_le x | exact bn145_le x
theorem bn147_le (x : Nat → Bool) : (bn147.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn146.eval x)) ≤ 66
  cases x 3 <;> first | exact bn146_le x | exact bn33_le x
theorem bn148_le (x : Nat → Bool) : (bn148.eval x) ≤ 66 := by
  change (if x 4 then (bn147.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn147_le x
theorem bn149_le (x : Nat → Bool) : (bn149.eval x) ≤ 66 := by
  change (if x 5 then (bn43.eval x) else (bn148.eval x)) ≤ 66
  cases x 5 <;> first | exact bn148_le x | exact bn43_le x
theorem bn150_le (x : Nat → Bool) : (bn150.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn53.eval x)) ≤ 66
  cases x 0 <;> first | exact bn53_le x | exact bn48_le x
theorem bn151_le (x : Nat → Bool) : (bn151.eval x) ≤ 66 := by
  change (if x 1 then (bn50.eval x) else (bn150.eval x)) ≤ 66
  cases x 1 <;> first | exact bn150_le x | exact bn50_le x
theorem bn152_le (x : Nat → Bool) : (bn152.eval x) ≤ 66 := by
  change (if x 2 then (bn151.eval x) else (bn55.eval x)) ≤ 66
  cases x 2 <;> first | exact bn55_le x | exact bn151_le x
theorem bn153_le (x : Nat → Bool) : (bn153.eval x) ≤ 66 := by
  change (if x 3 then (bn152.eval x) else (bn97.eval x)) ≤ 66
  cases x 3 <;> first | exact bn97_le x | exact bn152_le x
theorem bn154_le (x : Nat → Bool) : (bn154.eval x) ≤ 66 := by
  change (if x 4 then (bn64.eval x) else (bn153.eval x)) ≤ 66
  cases x 4 <;> first | exact bn153_le x | exact bn64_le x
theorem bn155_le (x : Nat → Bool) : (bn155.eval x) ≤ 66 := by
  change (if x 0 then (bn3.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn3_le x
theorem bn156_le (x : Nat → Bool) : (bn156.eval x) ≤ 66 := by
  change (if x 1 then (bn6.eval x) else (bn155.eval x)) ≤ 66
  cases x 1 <;> first | exact bn155_le x | exact bn6_le x
theorem bn157_le (x : Nat → Bool) : (bn157.eval x) ≤ 66 := by
  change (if x 2 then (bn156.eval x) else (bn38.eval x)) ≤ 66
  cases x 2 <;> first | exact bn38_le x | exact bn156_le x
theorem bn158_le (x : Nat → Bool) : (bn158.eval x) ≤ 66 := by
  change (if x 3 then (bn41.eval x) else (bn157.eval x)) ≤ 66
  cases x 3 <;> first | exact bn157_le x | exact bn41_le x
theorem bn159_le (x : Nat → Bool) : (bn159.eval x) ≤ 66 := by
  change (if x 4 then (bn158.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn158_le x
theorem bn160_le (x : Nat → Bool) : (bn160.eval x) ≤ 66 := by
  change (if x 5 then (bn159.eval x) else (bn154.eval x)) ≤ 66
  cases x 5 <;> first | exact bn154_le x | exact bn159_le x
theorem bn161_le (x : Nat → Bool) : (bn161.eval x) ≤ 66 := by
  change (if x 6 then (bn160.eval x) else (bn149.eval x)) ≤ 66
  cases x 6 <;> first | exact bn149_le x | exact bn160_le x
theorem bn162_le (x : Nat → Bool) : (bn162.eval x) ≤ 66 := by
  change (if x 7 then (bn161.eval x) else (bn37.eval x)) ≤ 66
  cases x 7 <;> first | exact bn37_le x | exact bn161_le x
theorem bn163_le (x : Nat → Bool) : (bn163.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn0_le x
theorem bn164_le (x : Nat → Bool) : (bn164.eval x) ≤ 66 := by
  change (if x 1 then (bn26.eval x) else (bn163.eval x)) ≤ 66
  cases x 1 <;> first | exact bn163_le x | exact bn26_le x
theorem bn165_le (x : Nat → Bool) : (bn165.eval x) ≤ 66 := by
  change (if x 2 then (bn164.eval x) else (bn31.eval x)) ≤ 66
  cases x 2 <;> first | exact bn31_le x | exact bn164_le x
theorem bn166_le (x : Nat → Bool) : (bn166.eval x) ≤ 66 := by
  change (if x 3 then (bn165.eval x) else (bn28.eval x)) ≤ 66
  cases x 3 <;> first | exact bn28_le x | exact bn165_le x
theorem bn167_le (x : Nat → Bool) : (bn167.eval x) ≤ 66 := by
  change (if x 4 then (bn166.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn166_le x
theorem bn168_le (x : Nat → Bool) : (bn168.eval x) ≤ 66 := by
  change (if x 5 then (bn43.eval x) else (bn167.eval x)) ≤ 66
  cases x 5 <;> first | exact bn167_le x | exact bn43_le x
theorem bn169_le (x : Nat → Bool) : (bn169.eval x) ≤ 66 := by
  change (if x 1 then (bn80.eval x) else (bn54.eval x)) ≤ 66
  cases x 1 <;> first | exact bn54_le x | exact bn80_le x
theorem bn170_le (x : Nat → Bool) : (bn170.eval x) ≤ 66 := by
  change (if x 2 then (bn169.eval x) else (bn55.eval x)) ≤ 66
  cases x 2 <;> first | exact bn55_le x | exact bn169_le x
theorem bn171_le (x : Nat → Bool) : (bn171.eval x) ≤ 66 := by
  change (if x 3 then (bn170.eval x) else (bn97.eval x)) ≤ 66
  cases x 3 <;> first | exact bn97_le x | exact bn170_le x
theorem bn172_le (x : Nat → Bool) : (bn172.eval x) ≤ 66 := by
  change (if x 4 then (bn64.eval x) else (bn171.eval x)) ≤ 66
  cases x 4 <;> first | exact bn171_le x | exact bn64_le x
theorem bn173_le (x : Nat → Bool) : (bn173.eval x) ≤ 66 := by
  change (if x 0 then (bn9.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn9_le x
theorem bn174_le (x : Nat → Bool) : (bn174.eval x) ≤ 66 := by
  change (if x 1 then (bn12.eval x) else (bn173.eval x)) ≤ 66
  cases x 1 <;> first | exact bn173_le x | exact bn12_le x
theorem bn175_le (x : Nat → Bool) : (bn175.eval x) ≤ 66 := by
  change (if x 2 then (bn174.eval x) else (bn40.eval x)) ≤ 66
  cases x 2 <;> first | exact bn40_le x | exact bn174_le x
theorem bn176_le (x : Nat → Bool) : (bn176.eval x) ≤ 66 := by
  change (if x 3 then (bn175.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn175_le x
theorem bn177_le (x : Nat → Bool) : (bn177.eval x) ≤ 66 := by
  change (if x 4 then (bn176.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn176_le x
theorem bn178_le (x : Nat → Bool) : (bn178.eval x) ≤ 66 := by
  change (if x 5 then (bn177.eval x) else (bn172.eval x)) ≤ 66
  cases x 5 <;> first | exact bn172_le x | exact bn177_le x
theorem bn179_le (x : Nat → Bool) : (bn179.eval x) ≤ 66 := by
  change (if x 6 then (bn178.eval x) else (bn168.eval x)) ≤ 66
  cases x 6 <;> first | exact bn168_le x | exact bn178_le x
theorem bn180_le (x : Nat → Bool) : (bn180.eval x) ≤ 66 := by
  change (if x 7 then (bn179.eval x) else (bn37.eval x)) ≤ 66
  cases x 7 <;> first | exact bn37_le x | exact bn179_le x
theorem bn181_le (x : Nat → Bool) : (bn181.eval x) ≤ 66 := by
  change (if x 8 then (bn180.eval x) else (bn162.eval x)) ≤ 66
  cases x 8 <;> first | exact bn162_le x | exact bn180_le x
theorem bn182_le (x : Nat → Bool) : (bn182.eval x) ≤ 66 := by
  change (if x 4 then (bn126.eval x) else (bn116.eval x)) ≤ 66
  cases x 4 <;> first | exact bn116_le x | exact bn126_le x
theorem bn183_le (x : Nat → Bool) : (bn183.eval x) ≤ 66 := by
  change (if x 5 then (bn127.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn127_le x
theorem bn184_le (x : Nat → Bool) : (bn184.eval x) ≤ 66 := by
  change (if x 6 then (bn183.eval x) else (bn132.eval x)) ≤ 66
  cases x 6 <;> first | exact bn132_le x | exact bn183_le x
theorem bn185_le (x : Nat → Bool) : (bn185.eval x) ≤ 66 := by
  change (if x 7 then (bn184.eval x) else (bn102.eval x)) ≤ 66
  cases x 7 <;> first | exact bn102_le x | exact bn184_le x
theorem bn186_le (x : Nat → Bool) : (bn186.eval x) ≤ 66 := by
  change (if x 0 then (bn3.eval x) else (bn103.eval x)) ≤ 66
  cases x 0 <;> first | exact bn103_le x | exact bn3_le x
theorem bn187_le (x : Nat → Bool) : (bn187.eval x) ≤ 66 := by
  change (if x 1 then (bn30.eval x) else (bn186.eval x)) ≤ 66
  cases x 1 <;> first | exact bn186_le x | exact bn30_le x
theorem bn188_le (x : Nat → Bool) : (bn188.eval x) ≤ 66 := by
  change (if x 1 then (bn107.eval x) else (bn30.eval x)) ≤ 66
  cases x 1 <;> first | exact bn30_le x | exact bn107_le x
theorem bn189_le (x : Nat → Bool) : (bn189.eval x) ≤ 66 := by
  change (if x 2 then (bn188.eval x) else (bn187.eval x)) ≤ 66
  cases x 2 <;> first | exact bn187_le x | exact bn188_le x
theorem bn190_le (x : Nat → Bool) : (bn190.eval x) ≤ 66 := by
  change (if x 3 then (bn189.eval x) else (bn61.eval x)) ≤ 66
  cases x 3 <;> first | exact bn61_le x | exact bn189_le x
theorem bn191_le (x : Nat → Bool) : (bn191.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn190.eval x)) ≤ 66
  cases x 4 <;> first | exact bn190_le x | exact bn42_le x
theorem bn192_le (x : Nat → Bool) : (bn192.eval x) ≤ 66 := by
  change (if x 5 then (bn191.eval x) else (bn99.eval x)) ≤ 66
  cases x 5 <;> first | exact bn99_le x | exact bn191_le x
theorem bn193_le (x : Nat → Bool) : (bn193.eval x) ≤ 66 := by
  change (if x 1 then (bn133.eval x) else (bn30.eval x)) ≤ 66
  cases x 1 <;> first | exact bn30_le x | exact bn133_le x
theorem bn194_le (x : Nat → Bool) : (bn194.eval x) ≤ 66 := by
  change (if x 2 then (bn193.eval x) else (bn62.eval x)) ≤ 66
  cases x 2 <;> first | exact bn62_le x | exact bn193_le x
theorem bn195_le (x : Nat → Bool) : (bn195.eval x) ≤ 66 := by
  change (if x 3 then (bn194.eval x) else (bn125.eval x)) ≤ 66
  cases x 3 <;> first | exact bn125_le x | exact bn194_le x
theorem bn196_le (x : Nat → Bool) : (bn196.eval x) ≤ 66 := by
  change (if x 4 then (bn195.eval x) else (bn116.eval x)) ≤ 66
  cases x 4 <;> first | exact bn116_le x | exact bn195_le x
theorem bn197_le (x : Nat → Bool) : (bn197.eval x) ≤ 66 := by
  change (if x 5 then (bn127.eval x) else (bn196.eval x)) ≤ 66
  cases x 5 <;> first | exact bn196_le x | exact bn127_le x
theorem bn198_le (x : Nat → Bool) : (bn198.eval x) ≤ 66 := by
  change (if x 6 then (bn197.eval x) else (bn192.eval x)) ≤ 66
  cases x 6 <;> first | exact bn192_le x | exact bn197_le x
theorem bn199_le (x : Nat → Bool) : (bn199.eval x) ≤ 66 := by
  change (if x 7 then (bn198.eval x) else (bn102.eval x)) ≤ 66
  cases x 7 <;> first | exact bn102_le x | exact bn198_le x
theorem bn200_le (x : Nat → Bool) : (bn200.eval x) ≤ 66 := by
  change (if x 8 then (bn199.eval x) else (bn185.eval x)) ≤ 66
  cases x 8 <;> first | exact bn185_le x | exact bn199_le x
theorem bn201_le (x : Nat → Bool) : (bn201.eval x) ≤ 66 := by
  change (if x 9 then (bn200.eval x) else (bn181.eval x)) ≤ 66
  cases x 9 <;> first | exact bn181_le x | exact bn200_le x
theorem bn202_le (x : Nat → Bool) : (bn202.eval x) ≤ 66 := by
  change (if x 10 then (bn201.eval x) else (bn142.eval x)) ≤ 66
  cases x 10 <;> first | exact bn142_le x | exact bn201_le x
theorem bn203_le (x : Nat → Bool) : (bn203.eval x) ≤ 66 := by
  change (if x 4 then (bn110.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn110_le x
theorem bn204_le (x : Nat → Bool) : (bn204.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn69.eval x)) ≤ 66
  cases x 4 <;> first | exact bn69_le x | exact bn42_le x
theorem bn205_le (x : Nat → Bool) : (bn205.eval x) ≤ 66 := by
  change (if x 5 then (bn204.eval x) else (bn203.eval x)) ≤ 66
  cases x 5 <;> first | exact bn203_le x | exact bn204_le x
theorem bn206_le (x : Nat → Bool) : (bn206.eval x) ≤ 66 := by
  change (if x 6 then (bn205.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn205_le x
theorem bn207_le (x : Nat → Bool) : (bn207.eval x) ≤ 66 := by
  change (if x 4 then (bn64.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn64_le x
theorem bn208_le (x : Nat → Bool) : (bn208.eval x) ≤ 66 := by
  change (if x 2 then (bn121.eval x) else (bn66.eval x)) ≤ 66
  cases x 2 <;> first | exact bn66_le x | exact bn121_le x
theorem bn209_le (x : Nat → Bool) : (bn209.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn208.eval x)) ≤ 66
  cases x 3 <;> first | exact bn208_le x | exact bn33_le x
theorem bn210_le (x : Nat → Bool) : (bn210.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn209.eval x)) ≤ 66
  cases x 4 <;> first | exact bn209_le x | exact bn42_le x
theorem bn211_le (x : Nat → Bool) : (bn211.eval x) ≤ 66 := by
  change (if x 5 then (bn210.eval x) else (bn207.eval x)) ≤ 66
  cases x 5 <;> first | exact bn207_le x | exact bn210_le x
theorem bn212_le (x : Nat → Bool) : (bn212.eval x) ≤ 66 := by
  change (if x 6 then (bn211.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn211_le x
theorem bn213_le (x : Nat → Bool) : (bn213.eval x) ≤ 66 := by
  change (if x 7 then (bn212.eval x) else (bn206.eval x)) ≤ 66
  cases x 7 <;> first | exact bn206_le x | exact bn212_le x
theorem bn214_le (x : Nat → Bool) : (bn214.eval x) ≤ 66 := by
  change (if x 1 then (bn144.eval x) else (bn19.eval x)) ≤ 66
  cases x 1 <;> first | exact bn19_le x | exact bn144_le x
theorem bn215_le (x : Nat → Bool) : (bn215.eval x) ≤ 66 := by
  change (if x 2 then (bn27.eval x) else (bn214.eval x)) ≤ 66
  cases x 2 <;> first | exact bn214_le x | exact bn27_le x
theorem bn216_le (x : Nat → Bool) : (bn216.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn215.eval x)) ≤ 66
  cases x 3 <;> first | exact bn215_le x | exact bn33_le x
theorem bn217_le (x : Nat → Bool) : (bn217.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn216.eval x)) ≤ 66
  cases x 4 <;> first | exact bn216_le x | exact bn42_le x
theorem bn218_le (x : Nat → Bool) : (bn218.eval x) ≤ 66 := by
  change (if x 5 then (bn217.eval x) else (bn35.eval x)) ≤ 66
  cases x 5 <;> first | exact bn35_le x | exact bn217_le x
theorem bn219_le (x : Nat → Bool) : (bn219.eval x) ≤ 66 := by
  change (if x 5 then (bn204.eval x) else (bn207.eval x)) ≤ 66
  cases x 5 <;> first | exact bn207_le x | exact bn204_le x
theorem bn220_le (x : Nat → Bool) : (bn220.eval x) ≤ 66 := by
  change (if x 6 then (bn219.eval x) else (bn218.eval x)) ≤ 66
  cases x 6 <;> first | exact bn218_le x | exact bn219_le x
theorem bn221_le (x : Nat → Bool) : (bn221.eval x) ≤ 66 := by
  change (if x 2 then (bn134.eval x) else (bn66.eval x)) ≤ 66
  cases x 2 <;> first | exact bn66_le x | exact bn134_le x
theorem bn222_le (x : Nat → Bool) : (bn222.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn221.eval x)) ≤ 66
  cases x 3 <;> first | exact bn221_le x | exact bn33_le x
theorem bn223_le (x : Nat → Bool) : (bn223.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn222.eval x)) ≤ 66
  cases x 4 <;> first | exact bn222_le x | exact bn42_le x
theorem bn224_le (x : Nat → Bool) : (bn224.eval x) ≤ 66 := by
  change (if x 5 then (bn223.eval x) else (bn207.eval x)) ≤ 66
  cases x 5 <;> first | exact bn207_le x | exact bn223_le x
theorem bn225_le (x : Nat → Bool) : (bn225.eval x) ≤ 66 := by
  change (if x 6 then (bn224.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn224_le x
theorem bn226_le (x : Nat → Bool) : (bn226.eval x) ≤ 66 := by
  change (if x 7 then (bn225.eval x) else (bn220.eval x)) ≤ 66
  cases x 7 <;> first | exact bn220_le x | exact bn225_le x
theorem bn227_le (x : Nat → Bool) : (bn227.eval x) ≤ 66 := by
  change (if x 8 then (bn226.eval x) else (bn213.eval x)) ≤ 66
  cases x 8 <;> first | exact bn213_le x | exact bn226_le x
theorem bn228_le (x : Nat → Bool) : (bn228.eval x) ≤ 66 := by
  change (if x 1 then (bn49.eval x) else (bn0.eval x)) ≤ 66
  cases x 1 <;> first | exact bn0_le x | exact bn49_le x
theorem bn229_le (x : Nat → Bool) : (bn229.eval x) ≤ 66 := by
  change (if x 2 then (bn96.eval x) else (bn228.eval x)) ≤ 66
  cases x 2 <;> first | exact bn228_le x | exact bn96_le x
theorem bn230_le (x : Nat → Bool) : (bn230.eval x) ≤ 66 := by
  change (if x 3 then (bn57.eval x) else (bn229.eval x)) ≤ 66
  cases x 3 <;> first | exact bn229_le x | exact bn57_le x
theorem bn231_le (x : Nat → Bool) : (bn231.eval x) ≤ 66 := by
  change (if x 4 then (bn69.eval x) else (bn230.eval x)) ≤ 66
  cases x 4 <;> first | exact bn230_le x | exact bn69_le x
theorem bn232_le (x : Nat → Bool) : (bn232.eval x) ≤ 66 := by
  change (if x 4 then (bn74.eval x) else (bn64.eval x)) ≤ 66
  cases x 4 <;> first | exact bn64_le x | exact bn74_le x
theorem bn233_le (x : Nat → Bool) : (bn233.eval x) ≤ 66 := by
  change (if x 5 then (bn232.eval x) else (bn231.eval x)) ≤ 66
  cases x 5 <;> first | exact bn231_le x | exact bn232_le x
theorem bn234_le (x : Nat → Bool) : (bn234.eval x) ≤ 66 := by
  change (if x 1 then (bn120.eval x) else (bn118.eval x)) ≤ 66
  cases x 1 <;> first | exact bn118_le x | exact bn120_le x
theorem bn235_le (x : Nat → Bool) : (bn235.eval x) ≤ 66 := by
  change (if x 2 then (bn67.eval x) else (bn234.eval x)) ≤ 66
  cases x 2 <;> first | exact bn234_le x | exact bn67_le x
theorem bn236_le (x : Nat → Bool) : (bn236.eval x) ≤ 66 := by
  change (if x 3 then (bn63.eval x) else (bn235.eval x)) ≤ 66
  cases x 3 <;> first | exact bn235_le x | exact bn63_le x
theorem bn237_le (x : Nat → Bool) : (bn237.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn236.eval x)) ≤ 66
  cases x 4 <;> first | exact bn236_le x | exact bn42_le x
theorem bn238_le (x : Nat → Bool) : (bn238.eval x) ≤ 66 := by
  change (if x 5 then (bn237.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn237_le x
theorem bn239_le (x : Nat → Bool) : (bn239.eval x) ≤ 66 := by
  change (if x 6 then (bn238.eval x) else (bn233.eval x)) ≤ 66
  cases x 6 <;> first | exact bn233_le x | exact bn238_le x
theorem bn240_le (x : Nat → Bool) : (bn240.eval x) ≤ 66 := by
  change (if x 1 then (bn120.eval x) else (bn19.eval x)) ≤ 66
  cases x 1 <;> first | exact bn19_le x | exact bn120_le x
theorem bn241_le (x : Nat → Bool) : (bn241.eval x) ≤ 66 := by
  change (if x 2 then (bn67.eval x) else (bn240.eval x)) ≤ 66
  cases x 2 <;> first | exact bn240_le x | exact bn67_le x
theorem bn242_le (x : Nat → Bool) : (bn242.eval x) ≤ 66 := by
  change (if x 3 then (bn33.eval x) else (bn241.eval x)) ≤ 66
  cases x 3 <;> first | exact bn241_le x | exact bn33_le x
theorem bn243_le (x : Nat → Bool) : (bn243.eval x) ≤ 66 := by
  change (if x 4 then (bn242.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn242_le x
theorem bn244_le (x : Nat → Bool) : (bn244.eval x) ≤ 66 := by
  change (if x 5 then (bn131.eval x) else (bn243.eval x)) ≤ 66
  cases x 5 <;> first | exact bn243_le x | exact bn131_le x
theorem bn245_le (x : Nat → Bool) : (bn245.eval x) ≤ 66 := by
  change (if x 0 then (bn1.eval x) else (bn103.eval x)) ≤ 66
  cases x 0 <;> first | exact bn103_le x | exact bn1_le x
theorem bn246_le (x : Nat → Bool) : (bn246.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn48_le x
theorem bn247_le (x : Nat → Bool) : (bn247.eval x) ≤ 66 := by
  change (if x 1 then (bn246.eval x) else (bn245.eval x)) ≤ 66
  cases x 1 <;> first | exact bn245_le x | exact bn246_le x
theorem bn248_le (x : Nat → Bool) : (bn248.eval x) ≤ 66 := by
  change (if x 0 then (bn106.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn106_le x
theorem bn249_le (x : Nat → Bool) : (bn249.eval x) ≤ 66 := by
  change (if x 1 then (bn248.eval x) else (bn246.eval x)) ≤ 66
  cases x 1 <;> first | exact bn246_le x | exact bn248_le x
theorem bn250_le (x : Nat → Bool) : (bn250.eval x) ≤ 66 := by
  change (if x 2 then (bn249.eval x) else (bn247.eval x)) ≤ 66
  cases x 2 <;> first | exact bn247_le x | exact bn249_le x
theorem bn251_le (x : Nat → Bool) : (bn251.eval x) ≤ 66 := by
  change (if x 3 then (bn41.eval x) else (bn250.eval x)) ≤ 66
  cases x 3 <;> first | exact bn250_le x | exact bn41_le x
theorem bn252_le (x : Nat → Bool) : (bn252.eval x) ≤ 66 := by
  change (if x 4 then (bn251.eval x) else (bn126.eval x)) ≤ 66
  cases x 4 <;> first | exact bn126_le x | exact bn251_le x
theorem bn253_le (x : Nat → Bool) : (bn253.eval x) ≤ 66 := by
  change (if x 5 then (bn252.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn252_le x
theorem bn254_le (x : Nat → Bool) : (bn254.eval x) ≤ 66 := by
  change (if x 6 then (bn253.eval x) else (bn244.eval x)) ≤ 66
  cases x 6 <;> first | exact bn244_le x | exact bn253_le x
theorem bn255_le (x : Nat → Bool) : (bn255.eval x) ≤ 66 := by
  change (if x 7 then (bn254.eval x) else (bn239.eval x)) ≤ 66
  cases x 7 <;> first | exact bn239_le x | exact bn254_le x
theorem bn256_le (x : Nat → Bool) : (bn256.eval x) ≤ 66 := by
  change (if x 1 then (bn150.eval x) else (bn0.eval x)) ≤ 66
  cases x 1 <;> first | exact bn0_le x | exact bn150_le x
theorem bn257_le (x : Nat → Bool) : (bn257.eval x) ≤ 66 := by
  change (if x 2 then (bn56.eval x) else (bn256.eval x)) ≤ 66
  cases x 2 <;> first | exact bn256_le x | exact bn56_le x
theorem bn258_le (x : Nat → Bool) : (bn258.eval x) ≤ 66 := by
  change (if x 3 then (bn257.eval x) else (bn97.eval x)) ≤ 66
  cases x 3 <;> first | exact bn97_le x | exact bn257_le x
theorem bn259_le (x : Nat → Bool) : (bn259.eval x) ≤ 66 := by
  change (if x 4 then (bn69.eval x) else (bn258.eval x)) ≤ 66
  cases x 4 <;> first | exact bn258_le x | exact bn69_le x
theorem bn260_le (x : Nat → Bool) : (bn260.eval x) ≤ 66 := by
  change (if x 1 then (bn155.eval x) else (bn1.eval x)) ≤ 66
  cases x 1 <;> first | exact bn1_le x | exact bn155_le x
theorem bn261_le (x : Nat → Bool) : (bn261.eval x) ≤ 66 := by
  change (if x 2 then (bn7.eval x) else (bn260.eval x)) ≤ 66
  cases x 2 <;> first | exact bn260_le x | exact bn7_le x
theorem bn262_le (x : Nat → Bool) : (bn262.eval x) ≤ 66 := by
  change (if x 3 then (bn41.eval x) else (bn261.eval x)) ≤ 66
  cases x 3 <;> first | exact bn261_le x | exact bn41_le x
theorem bn263_le (x : Nat → Bool) : (bn263.eval x) ≤ 66 := by
  change (if x 4 then (bn262.eval x) else (bn64.eval x)) ≤ 66
  cases x 4 <;> first | exact bn64_le x | exact bn262_le x
theorem bn264_le (x : Nat → Bool) : (bn264.eval x) ≤ 66 := by
  change (if x 5 then (bn263.eval x) else (bn259.eval x)) ≤ 66
  cases x 5 <;> first | exact bn259_le x | exact bn263_le x
theorem bn265_le (x : Nat → Bool) : (bn265.eval x) ≤ 66 := by
  change (if x 6 then (bn183.eval x) else (bn264.eval x)) ≤ 66
  cases x 6 <;> first | exact bn264_le x | exact bn183_le x
theorem bn266_le (x : Nat → Bool) : (bn266.eval x) ≤ 66 := by
  change (if x 0 then (bn79.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn79_le x
theorem bn267_le (x : Nat → Bool) : (bn267.eval x) ≤ 66 := by
  change (if x 1 then (bn266.eval x) else (bn3.eval x)) ≤ 66
  cases x 1 <;> first | exact bn3_le x | exact bn266_le x
theorem bn268_le (x : Nat → Bool) : (bn268.eval x) ≤ 66 := by
  change (if x 2 then (bn267.eval x) else (bn38.eval x)) ≤ 66
  cases x 2 <;> first | exact bn38_le x | exact bn267_le x
theorem bn269_le (x : Nat → Bool) : (bn269.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn9.eval x)) ≤ 66
  cases x 0 <;> first | exact bn9_le x | exact bn48_le x
theorem bn270_le (x : Nat → Bool) : (bn270.eval x) ≤ 66 := by
  change (if x 1 then (bn269.eval x) else (bn1.eval x)) ≤ 66
  cases x 1 <;> first | exact bn1_le x | exact bn269_le x
theorem bn271_le (x : Nat → Bool) : (bn271.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn270.eval x)) ≤ 66
  cases x 2 <;> first | exact bn270_le x | exact bn13_le x
theorem bn272_le (x : Nat → Bool) : (bn272.eval x) ≤ 66 := by
  change (if x 3 then (bn271.eval x) else (bn268.eval x)) ≤ 66
  cases x 3 <;> first | exact bn268_le x | exact bn271_le x
theorem bn273_le (x : Nat → Bool) : (bn273.eval x) ≤ 66 := by
  change (if x 4 then (bn272.eval x) else (bn126.eval x)) ≤ 66
  cases x 4 <;> first | exact bn126_le x | exact bn272_le x
theorem bn274_le (x : Nat → Bool) : (bn274.eval x) ≤ 66 := by
  change (if x 5 then (bn273.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn273_le x
theorem bn275_le (x : Nat → Bool) : (bn275.eval x) ≤ 66 := by
  change (if x 6 then (bn274.eval x) else (bn132.eval x)) ≤ 66
  cases x 6 <;> first | exact bn132_le x | exact bn274_le x
theorem bn276_le (x : Nat → Bool) : (bn276.eval x) ≤ 66 := by
  change (if x 7 then (bn275.eval x) else (bn265.eval x)) ≤ 66
  cases x 7 <;> first | exact bn265_le x | exact bn275_le x
theorem bn277_le (x : Nat → Bool) : (bn277.eval x) ≤ 66 := by
  change (if x 8 then (bn276.eval x) else (bn255.eval x)) ≤ 66
  cases x 8 <;> first | exact bn255_le x | exact bn276_le x
theorem bn278_le (x : Nat → Bool) : (bn278.eval x) ≤ 66 := by
  change (if x 9 then (bn277.eval x) else (bn227.eval x)) ≤ 66
  cases x 9 <;> first | exact bn227_le x | exact bn277_le x
theorem bn279_le (x : Nat → Bool) : (bn279.eval x) ≤ 66 := by
  change (if x 6 then (bn219.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn219_le x
theorem bn280_le (x : Nat → Bool) : (bn280.eval x) ≤ 66 := by
  change (if x 1 then (bn163.eval x) else (bn29.eval x)) ≤ 66
  cases x 1 <;> first | exact bn29_le x | exact bn163_le x
theorem bn281_le (x : Nat → Bool) : (bn281.eval x) ≤ 66 := by
  change (if x 2 then (bn32.eval x) else (bn280.eval x)) ≤ 66
  cases x 2 <;> first | exact bn280_le x | exact bn32_le x
theorem bn282_le (x : Nat → Bool) : (bn282.eval x) ≤ 66 := by
  change (if x 3 then (bn281.eval x) else (bn28.eval x)) ≤ 66
  cases x 3 <;> first | exact bn28_le x | exact bn281_le x
theorem bn283_le (x : Nat → Bool) : (bn283.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn282.eval x)) ≤ 66
  cases x 4 <;> first | exact bn282_le x | exact bn42_le x
theorem bn284_le (x : Nat → Bool) : (bn284.eval x) ≤ 66 := by
  change (if x 5 then (bn283.eval x) else (bn35.eval x)) ≤ 66
  cases x 5 <;> first | exact bn35_le x | exact bn283_le x
theorem bn285_le (x : Nat → Bool) : (bn285.eval x) ≤ 66 := by
  change (if x 4 then (bn190.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn190_le x
theorem bn286_le (x : Nat → Bool) : (bn286.eval x) ≤ 66 := by
  change (if x 5 then (bn204.eval x) else (bn285.eval x)) ≤ 66
  cases x 5 <;> first | exact bn285_le x | exact bn204_le x
theorem bn287_le (x : Nat → Bool) : (bn287.eval x) ≤ 66 := by
  change (if x 6 then (bn286.eval x) else (bn284.eval x)) ≤ 66
  cases x 6 <;> first | exact bn284_le x | exact bn286_le x
theorem bn288_le (x : Nat → Bool) : (bn288.eval x) ≤ 66 := by
  change (if x 2 then (bn193.eval x) else (bn31.eval x)) ≤ 66
  cases x 2 <;> first | exact bn31_le x | exact bn193_le x
theorem bn289_le (x : Nat → Bool) : (bn289.eval x) ≤ 66 := by
  change (if x 3 then (bn288.eval x) else (bn68.eval x)) ≤ 66
  cases x 3 <;> first | exact bn68_le x | exact bn288_le x
theorem bn290_le (x : Nat → Bool) : (bn290.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn289.eval x)) ≤ 66
  cases x 4 <;> first | exact bn289_le x | exact bn42_le x
theorem bn291_le (x : Nat → Bool) : (bn291.eval x) ≤ 66 := by
  change (if x 5 then (bn290.eval x) else (bn207.eval x)) ≤ 66
  cases x 5 <;> first | exact bn207_le x | exact bn290_le x
theorem bn292_le (x : Nat → Bool) : (bn292.eval x) ≤ 66 := by
  change (if x 6 then (bn291.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn291_le x
theorem bn293_le (x : Nat → Bool) : (bn293.eval x) ≤ 66 := by
  change (if x 7 then (bn292.eval x) else (bn287.eval x)) ≤ 66
  cases x 7 <;> first | exact bn287_le x | exact bn292_le x
theorem bn294_le (x : Nat → Bool) : (bn294.eval x) ≤ 66 := by
  change (if x 8 then (bn293.eval x) else (bn279.eval x)) ≤ 66
  cases x 8 <;> first | exact bn279_le x | exact bn293_le x
theorem bn295_le (x : Nat → Bool) : (bn295.eval x) ≤ 66 := by
  change (if x 4 then (bn69.eval x) else (bn83.eval x)) ≤ 66
  cases x 4 <;> first | exact bn83_le x | exact bn69_le x
theorem bn296_le (x : Nat → Bool) : (bn296.eval x) ≤ 66 := by
  change (if x 1 then (bn9.eval x) else (bn71.eval x)) ≤ 66
  cases x 1 <;> first | exact bn71_le x | exact bn9_le x
theorem bn297_le (x : Nat → Bool) : (bn297.eval x) ≤ 66 := by
  change (if x 1 then (bn12.eval x) else (bn85.eval x)) ≤ 66
  cases x 1 <;> first | exact bn85_le x | exact bn12_le x
theorem bn298_le (x : Nat → Bool) : (bn298.eval x) ≤ 66 := by
  change (if x 2 then (bn297.eval x) else (bn296.eval x)) ≤ 66
  cases x 2 <;> first | exact bn296_le x | exact bn297_le x
theorem bn299_le (x : Nat → Bool) : (bn299.eval x) ≤ 66 := by
  change (if x 3 then (bn298.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn298_le x
theorem bn300_le (x : Nat → Bool) : (bn300.eval x) ≤ 66 := by
  change (if x 4 then (bn299.eval x) else (bn64.eval x)) ≤ 66
  cases x 4 <;> first | exact bn64_le x | exact bn299_le x
theorem bn301_le (x : Nat → Bool) : (bn301.eval x) ≤ 66 := by
  change (if x 5 then (bn300.eval x) else (bn295.eval x)) ≤ 66
  cases x 5 <;> first | exact bn295_le x | exact bn300_le x
theorem bn302_le (x : Nat → Bool) : (bn302.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn136.eval x)) ≤ 66
  cases x 4 <;> first | exact bn136_le x | exact bn42_le x
theorem bn303_le (x : Nat → Bool) : (bn303.eval x) ≤ 66 := by
  change (if x 5 then (bn302.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn302_le x
theorem bn304_le (x : Nat → Bool) : (bn304.eval x) ≤ 66 := by
  change (if x 6 then (bn303.eval x) else (bn301.eval x)) ≤ 66
  cases x 6 <;> first | exact bn301_le x | exact bn303_le x
theorem bn305_le (x : Nat → Bool) : (bn305.eval x) ≤ 66 := by
  change (if x 4 then (bn222.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn222_le x
theorem bn306_le (x : Nat → Bool) : (bn306.eval x) ≤ 66 := by
  change (if x 5 then (bn131.eval x) else (bn305.eval x)) ≤ 66
  cases x 5 <;> first | exact bn305_le x | exact bn131_le x
theorem bn307_le (x : Nat → Bool) : (bn307.eval x) ≤ 66 := by
  change (if x 1 then (bn12.eval x) else (bn269.eval x)) ≤ 66
  cases x 1 <;> first | exact bn269_le x | exact bn12_le x
theorem bn308_le (x : Nat → Bool) : (bn308.eval x) ≤ 66 := by
  change (if x 2 then (bn307.eval x) else (bn40.eval x)) ≤ 66
  cases x 2 <;> first | exact bn40_le x | exact bn307_le x
theorem bn309_le (x : Nat → Bool) : (bn309.eval x) ≤ 66 := by
  change (if x 3 then (bn308.eval x) else (bn268.eval x)) ≤ 66
  cases x 3 <;> first | exact bn268_le x | exact bn308_le x
theorem bn310_le (x : Nat → Bool) : (bn310.eval x) ≤ 66 := by
  change (if x 4 then (bn309.eval x) else (bn126.eval x)) ≤ 66
  cases x 4 <;> first | exact bn126_le x | exact bn309_le x
theorem bn311_le (x : Nat → Bool) : (bn311.eval x) ≤ 66 := by
  change (if x 5 then (bn310.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn310_le x
theorem bn312_le (x : Nat → Bool) : (bn312.eval x) ≤ 66 := by
  change (if x 6 then (bn311.eval x) else (bn306.eval x)) ≤ 66
  cases x 6 <;> first | exact bn306_le x | exact bn311_le x
theorem bn313_le (x : Nat → Bool) : (bn313.eval x) ≤ 66 := by
  change (if x 7 then (bn312.eval x) else (bn304.eval x)) ≤ 66
  cases x 7 <;> first | exact bn304_le x | exact bn312_le x
theorem bn314_le (x : Nat → Bool) : (bn314.eval x) ≤ 66 := by
  change (if x 4 then (bn69.eval x) else (bn171.eval x)) ≤ 66
  cases x 4 <;> first | exact bn171_le x | exact bn69_le x
theorem bn315_le (x : Nat → Bool) : (bn315.eval x) ≤ 66 := by
  change (if x 1 then (bn173.eval x) else (bn1.eval x)) ≤ 66
  cases x 1 <;> first | exact bn1_le x | exact bn173_le x
theorem bn316_le (x : Nat → Bool) : (bn316.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn315.eval x)) ≤ 66
  cases x 2 <;> first | exact bn315_le x | exact bn13_le x
theorem bn317_le (x : Nat → Bool) : (bn317.eval x) ≤ 66 := by
  change (if x 3 then (bn316.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn316_le x
theorem bn318_le (x : Nat → Bool) : (bn318.eval x) ≤ 66 := by
  change (if x 4 then (bn317.eval x) else (bn64.eval x)) ≤ 66
  cases x 4 <;> first | exact bn64_le x | exact bn317_le x
theorem bn319_le (x : Nat → Bool) : (bn319.eval x) ≤ 66 := by
  change (if x 5 then (bn318.eval x) else (bn314.eval x)) ≤ 66
  cases x 5 <;> first | exact bn314_le x | exact bn318_le x
theorem bn320_le (x : Nat → Bool) : (bn320.eval x) ≤ 66 := by
  change (if x 4 then (bn42.eval x) else (bn195.eval x)) ≤ 66
  cases x 4 <;> first | exact bn195_le x | exact bn42_le x
theorem bn321_le (x : Nat → Bool) : (bn321.eval x) ≤ 66 := by
  change (if x 5 then (bn320.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn320_le x
theorem bn322_le (x : Nat → Bool) : (bn322.eval x) ≤ 66 := by
  change (if x 6 then (bn321.eval x) else (bn319.eval x)) ≤ 66
  cases x 6 <;> first | exact bn319_le x | exact bn321_le x
theorem bn323_le (x : Nat → Bool) : (bn323.eval x) ≤ 66 := by
  change (if x 4 then (bn289.eval x) else (bn98.eval x)) ≤ 66
  cases x 4 <;> first | exact bn98_le x | exact bn289_le x
theorem bn324_le (x : Nat → Bool) : (bn324.eval x) ≤ 66 := by
  change (if x 5 then (bn131.eval x) else (bn323.eval x)) ≤ 66
  cases x 5 <;> first | exact bn323_le x | exact bn131_le x
theorem bn325_le (x : Nat → Bool) : (bn325.eval x) ≤ 66 := by
  change (if x 1 then (bn9.eval x) else (bn245.eval x)) ≤ 66
  cases x 1 <;> first | exact bn245_le x | exact bn9_le x
theorem bn326_le (x : Nat → Bool) : (bn326.eval x) ≤ 66 := by
  change (if x 2 then (bn13.eval x) else (bn325.eval x)) ≤ 66
  cases x 2 <;> first | exact bn325_le x | exact bn13_le x
theorem bn327_le (x : Nat → Bool) : (bn327.eval x) ≤ 66 := by
  change (if x 3 then (bn326.eval x) else (bn39.eval x)) ≤ 66
  cases x 3 <;> first | exact bn39_le x | exact bn326_le x
theorem bn328_le (x : Nat → Bool) : (bn328.eval x) ≤ 66 := by
  change (if x 4 then (bn327.eval x) else (bn126.eval x)) ≤ 66
  cases x 4 <;> first | exact bn126_le x | exact bn327_le x
theorem bn329_le (x : Nat → Bool) : (bn329.eval x) ≤ 66 := by
  change (if x 5 then (bn328.eval x) else (bn182.eval x)) ≤ 66
  cases x 5 <;> first | exact bn182_le x | exact bn328_le x
theorem bn330_le (x : Nat → Bool) : (bn330.eval x) ≤ 66 := by
  change (if x 6 then (bn329.eval x) else (bn324.eval x)) ≤ 66
  cases x 6 <;> first | exact bn324_le x | exact bn329_le x
theorem bn331_le (x : Nat → Bool) : (bn331.eval x) ≤ 66 := by
  change (if x 7 then (bn330.eval x) else (bn322.eval x)) ≤ 66
  cases x 7 <;> first | exact bn322_le x | exact bn330_le x
theorem bn332_le (x : Nat → Bool) : (bn332.eval x) ≤ 66 := by
  change (if x 8 then (bn331.eval x) else (bn313.eval x)) ≤ 66
  cases x 8 <;> first | exact bn313_le x | exact bn331_le x
theorem bn333_le (x : Nat → Bool) : (bn333.eval x) ≤ 66 := by
  change (if x 9 then (bn332.eval x) else (bn294.eval x)) ≤ 66
  cases x 9 <;> first | exact bn294_le x | exact bn332_le x
theorem bn334_le (x : Nat → Bool) : (bn334.eval x) ≤ 66 := by
  change (if x 10 then (bn333.eval x) else (bn278.eval x)) ≤ 66
  cases x 10 <;> first | exact bn278_le x | exact bn333_le x
theorem bn335_le (x : Nat → Bool) : (bn335.eval x) ≤ 66 := by
  change (if x 11 then (bn334.eval x) else (bn202.eval x)) ≤ 66
  cases x 11 <;> first | exact bn202_le x | exact bn334_le x
theorem bn336_le (x : Nat → Bool) : (bn336.eval x) ≤ 66 := by
  change (if x 0 then (bn45.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn45_le x
theorem bn337_le (x : Nat → Bool) : (bn337.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn24_le x
theorem bn338_le (x : Nat → Bool) : (bn338.eval x) ≤ 66 := by
  change (if x 1 then (bn337.eval x) else (bn336.eval x)) ≤ 66
  cases x 1 <;> first | exact bn336_le x | exact bn337_le x
theorem bn339_le (x : Nat → Bool) : (bn339.eval x) ≤ 66 := by
  change (if x 0 then (bn50.eval x) else (bn45.eval x)) ≤ 66
  cases x 0 <;> first | exact bn45_le x | exact bn50_le x
theorem bn340_le (x : Nat → Bool) : (bn340.eval x) ≤ 66 := by
  change (if x 0 then (bn50.eval x) else (bn48.eval x)) ≤ 66
  cases x 0 <;> first | exact bn48_le x | exact bn50_le x
theorem bn341_le (x : Nat → Bool) : (bn341.eval x) ≤ 66 := by
  change (if x 1 then (bn340.eval x) else (bn339.eval x)) ≤ 66
  cases x 1 <;> first | exact bn339_le x | exact bn340_le x
theorem bn342_le (x : Nat → Bool) : (bn342.eval x) ≤ 66 := by
  change (if x 2 then (bn341.eval x) else (bn338.eval x)) ≤ 66
  cases x 2 <;> first | exact bn338_le x | exact bn341_le x
theorem bn343_le (x : Nat → Bool) : (bn343.eval x) ≤ 66 := by
  change (if x 1 then (bn133.eval x) else (bn339.eval x)) ≤ 66
  cases x 1 <;> first | exact bn339_le x | exact bn133_le x
theorem bn344_le (x : Nat → Bool) : (bn344.eval x) ≤ 66 := by
  change (if x 2 then (bn343.eval x) else (bn338.eval x)) ≤ 66
  cases x 2 <;> first | exact bn338_le x | exact bn343_le x
theorem bn345_le (x : Nat → Bool) : (bn345.eval x) ≤ 66 := by
  change (if x 3 then (bn344.eval x) else (bn342.eval x)) ≤ 66
  cases x 3 <;> first | exact bn342_le x | exact bn344_le x
theorem bn346_le (x : Nat → Bool) : (bn346.eval x) ≤ 66 := by
  change (if x 4 then (bn345.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn345_le x
theorem bn347_le (x : Nat → Bool) : (bn347.eval x) ≤ 66 := by
  change (if x 5 then (bn346.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn346_le x
theorem bn348_le (x : Nat → Bool) : (bn348.eval x) ≤ 66 := by
  change (if x 0 then (bn20.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn20_le x
theorem bn349_le (x : Nat → Bool) : (bn349.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn18.eval x)) ≤ 66
  cases x 0 <;> first | exact bn18_le x | exact bn21_le x
theorem bn350_le (x : Nat → Bool) : (bn350.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn348.eval x)) ≤ 66
  cases x 1 <;> first | exact bn348_le x | exact bn349_le x
theorem bn351_le (x : Nat → Bool) : (bn351.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn20.eval x)) ≤ 66
  cases x 0 <;> first | exact bn20_le x | exact bn24_le x
theorem bn352_le (x : Nat → Bool) : (bn352.eval x) ≤ 66 := by
  change (if x 0 then (bn25.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn25_le x
theorem bn353_le (x : Nat → Bool) : (bn353.eval x) ≤ 66 := by
  change (if x 1 then (bn352.eval x) else (bn351.eval x)) ≤ 66
  cases x 1 <;> first | exact bn351_le x | exact bn352_le x
theorem bn354_le (x : Nat → Bool) : (bn354.eval x) ≤ 66 := by
  change (if x 2 then (bn353.eval x) else (bn350.eval x)) ≤ 66
  cases x 2 <;> first | exact bn350_le x | exact bn353_le x
theorem bn355_le (x : Nat → Bool) : (bn355.eval x) ≤ 66 := by
  change (if x 4 then (bn354.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn354_le x
theorem bn356_le (x : Nat → Bool) : (bn356.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn21_le x
theorem bn357_le (x : Nat → Bool) : (bn357.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn356.eval x)) ≤ 66
  cases x 1 <;> first | exact bn356_le x | exact bn349_le x
theorem bn358_le (x : Nat → Bool) : (bn358.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn24_le x
theorem bn359_le (x : Nat → Bool) : (bn359.eval x) ≤ 66 := by
  change (if x 1 then (bn352.eval x) else (bn358.eval x)) ≤ 66
  cases x 1 <;> first | exact bn358_le x | exact bn352_le x
theorem bn360_le (x : Nat → Bool) : (bn360.eval x) ≤ 66 := by
  change (if x 2 then (bn359.eval x) else (bn357.eval x)) ≤ 66
  cases x 2 <;> first | exact bn357_le x | exact bn359_le x
theorem bn361_le (x : Nat → Bool) : (bn361.eval x) ≤ 66 := by
  change (if x 4 then (bn360.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn360_le x
theorem bn362_le (x : Nat → Bool) : (bn362.eval x) ≤ 66 := by
  change (if x 5 then (bn361.eval x) else (bn355.eval x)) ≤ 66
  cases x 5 <;> first | exact bn355_le x | exact bn361_le x
theorem bn363_le (x : Nat → Bool) : (bn363.eval x) ≤ 66 := by
  change (if x 6 then (bn362.eval x) else (bn347.eval x)) ≤ 66
  cases x 6 <;> first | exact bn347_le x | exact bn362_le x
theorem bn364_le (x : Nat → Bool) : (bn364.eval x) ≤ 66 := by
  change (if x 0 then (bn20.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn20_le x
theorem bn365_le (x : Nat → Bool) : (bn365.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn364.eval x)) ≤ 66
  cases x 1 <;> first | exact bn364_le x | exact bn349_le x
theorem bn366_le (x : Nat → Bool) : (bn366.eval x) ≤ 66 := by
  change (if x 2 then (bn353.eval x) else (bn365.eval x)) ≤ 66
  cases x 2 <;> first | exact bn365_le x | exact bn353_le x
theorem bn367_le (x : Nat → Bool) : (bn367.eval x) ≤ 66 := by
  change (if x 4 then (bn366.eval x) else (bn354.eval x)) ≤ 66
  cases x 4 <;> first | exact bn354_le x | exact bn366_le x
theorem bn368_le (x : Nat → Bool) : (bn368.eval x) ≤ 66 := by
  change (if x 5 then (bn367.eval x) else (bn355.eval x)) ≤ 66
  cases x 5 <;> first | exact bn355_le x | exact bn367_le x
theorem bn369_le (x : Nat → Bool) : (bn369.eval x) ≤ 66 := by
  change (if x 0 then (bn3.eval x) else (bn1.eval x)) ≤ 66
  cases x 0 <;> first | exact bn1_le x | exact bn3_le x
theorem bn370_le (x : Nat → Bool) : (bn370.eval x) ≤ 66 := by
  change (if x 1 then (bn369.eval x) else (bn29.eval x)) ≤ 66
  cases x 1 <;> first | exact bn29_le x | exact bn369_le x
theorem bn371_le (x : Nat → Bool) : (bn371.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn0_le x
theorem bn372_le (x : Nat → Bool) : (bn372.eval x) ≤ 66 := by
  change (if x 0 then (bn5.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn5_le x
theorem bn373_le (x : Nat → Bool) : (bn373.eval x) ≤ 66 := by
  change (if x 1 then (bn372.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn372_le x
theorem bn374_le (x : Nat → Bool) : (bn374.eval x) ≤ 66 := by
  change (if x 2 then (bn373.eval x) else (bn370.eval x)) ≤ 66
  cases x 2 <;> first | exact bn370_le x | exact bn373_le x
theorem bn375_le (x : Nat → Bool) : (bn375.eval x) ≤ 66 := by
  change (if x 2 then (bn373.eval x) else (bn369.eval x)) ≤ 66
  cases x 2 <;> first | exact bn369_le x | exact bn373_le x
theorem bn376_le (x : Nat → Bool) : (bn376.eval x) ≤ 66 := by
  change (if x 4 then (bn375.eval x) else (bn374.eval x)) ≤ 66
  cases x 4 <;> first | exact bn374_le x | exact bn375_le x
theorem bn377_le (x : Nat → Bool) : (bn377.eval x) ≤ 66 := by
  change (if x 0 then (bn3.eval x) else (bn70.eval x)) ≤ 66
  cases x 0 <;> first | exact bn70_le x | exact bn3_le x
theorem bn378_le (x : Nat → Bool) : (bn378.eval x) ≤ 66 := by
  change (if x 1 then (bn369.eval x) else (bn377.eval x)) ≤ 66
  cases x 1 <;> first | exact bn377_le x | exact bn369_le x
theorem bn379_le (x : Nat → Bool) : (bn379.eval x) ≤ 66 := by
  change (if x 2 then (bn373.eval x) else (bn378.eval x)) ≤ 66
  cases x 2 <;> first | exact bn378_le x | exact bn373_le x
theorem bn380_le (x : Nat → Bool) : (bn380.eval x) ≤ 66 := by
  change (if x 3 then (bn375.eval x) else (bn379.eval x)) ≤ 66
  cases x 3 <;> first | exact bn379_le x | exact bn375_le x
theorem bn381_le (x : Nat → Bool) : (bn381.eval x) ≤ 66 := by
  change (if x 4 then (bn380.eval x) else (bn374.eval x)) ≤ 66
  cases x 4 <;> first | exact bn374_le x | exact bn380_le x
theorem bn382_le (x : Nat → Bool) : (bn382.eval x) ≤ 66 := by
  change (if x 5 then (bn381.eval x) else (bn376.eval x)) ≤ 66
  cases x 5 <;> first | exact bn376_le x | exact bn381_le x
theorem bn383_le (x : Nat → Bool) : (bn383.eval x) ≤ 66 := by
  change (if x 6 then (bn382.eval x) else (bn368.eval x)) ≤ 66
  cases x 6 <;> first | exact bn368_le x | exact bn382_le x
theorem bn384_le (x : Nat → Bool) : (bn384.eval x) ≤ 66 := by
  change (if x 7 then (bn383.eval x) else (bn363.eval x)) ≤ 66
  cases x 7 <;> first | exact bn363_le x | exact bn383_le x
theorem bn385_le (x : Nat → Bool) : (bn385.eval x) ≤ 66 := by
  change (if x 0 then (bn53.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn53_le x
theorem bn386_le (x : Nat → Bool) : (bn386.eval x) ≤ 66 := by
  change (if x 1 then (bn337.eval x) else (bn385.eval x)) ≤ 66
  cases x 1 <;> first | exact bn385_le x | exact bn337_le x
theorem bn387_le (x : Nat → Bool) : (bn387.eval x) ≤ 66 := by
  change (if x 0 then (bn50.eval x) else (bn53.eval x)) ≤ 66
  cases x 0 <;> first | exact bn53_le x | exact bn50_le x
theorem bn388_le (x : Nat → Bool) : (bn388.eval x) ≤ 66 := by
  change (if x 0 then (bn50.eval x) else (bn24.eval x)) ≤ 66
  cases x 0 <;> first | exact bn24_le x | exact bn50_le x
theorem bn389_le (x : Nat → Bool) : (bn389.eval x) ≤ 66 := by
  change (if x 1 then (bn388.eval x) else (bn387.eval x)) ≤ 66
  cases x 1 <;> first | exact bn387_le x | exact bn388_le x
theorem bn390_le (x : Nat → Bool) : (bn390.eval x) ≤ 66 := by
  change (if x 2 then (bn389.eval x) else (bn386.eval x)) ≤ 66
  cases x 2 <;> first | exact bn386_le x | exact bn389_le x
theorem bn391_le (x : Nat → Bool) : (bn391.eval x) ≤ 66 := by
  change (if x 4 then (bn390.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn390_le x
theorem bn392_le (x : Nat → Bool) : (bn392.eval x) ≤ 66 := by
  change (if x 5 then (bn391.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn391_le x
theorem bn393_le (x : Nat → Bool) : (bn393.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn348.eval x)) ≤ 66
  cases x 1 <;> first | exact bn348_le x | exact bn371_le x
theorem bn394_le (x : Nat → Bool) : (bn394.eval x) ≤ 66 := by
  change (if x 0 then (bn25.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn25_le x
theorem bn395_le (x : Nat → Bool) : (bn395.eval x) ≤ 66 := by
  change (if x 1 then (bn394.eval x) else (bn351.eval x)) ≤ 66
  cases x 1 <;> first | exact bn351_le x | exact bn394_le x
theorem bn396_le (x : Nat → Bool) : (bn396.eval x) ≤ 66 := by
  change (if x 2 then (bn395.eval x) else (bn393.eval x)) ≤ 66
  cases x 2 <;> first | exact bn393_le x | exact bn395_le x
theorem bn397_le (x : Nat → Bool) : (bn397.eval x) ≤ 66 := by
  change (if x 4 then (bn396.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn396_le x
theorem bn398_le (x : Nat → Bool) : (bn398.eval x) ≤ 66 := by
  change (if x 6 then (bn397.eval x) else (bn392.eval x)) ≤ 66
  cases x 6 <;> first | exact bn392_le x | exact bn397_le x
theorem bn399_le (x : Nat → Bool) : (bn399.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn364.eval x)) ≤ 66
  cases x 1 <;> first | exact bn364_le x | exact bn371_le x
theorem bn400_le (x : Nat → Bool) : (bn400.eval x) ≤ 66 := by
  change (if x 2 then (bn395.eval x) else (bn399.eval x)) ≤ 66
  cases x 2 <;> first | exact bn399_le x | exact bn395_le x
theorem bn401_le (x : Nat → Bool) : (bn401.eval x) ≤ 66 := by
  change (if x 4 then (bn400.eval x) else (bn396.eval x)) ≤ 66
  cases x 4 <;> first | exact bn396_le x | exact bn400_le x
theorem bn402_le (x : Nat → Bool) : (bn402.eval x) ≤ 66 := by
  change (if x 5 then (bn401.eval x) else (bn397.eval x)) ≤ 66
  cases x 5 <;> first | exact bn397_le x | exact bn401_le x
theorem bn403_le (x : Nat → Bool) : (bn403.eval x) ≤ 66 := by
  change (if x 0 then (bn9.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn9_le x
theorem bn404_le (x : Nat → Bool) : (bn404.eval x) ≤ 66 := by
  change (if x 0 then (bn9.eval x) else (bn1.eval x)) ≤ 66
  cases x 0 <;> first | exact bn1_le x | exact bn9_le x
theorem bn405_le (x : Nat → Bool) : (bn405.eval x) ≤ 66 := by
  change (if x 1 then (bn404.eval x) else (bn403.eval x)) ≤ 66
  cases x 1 <;> first | exact bn403_le x | exact bn404_le x
theorem bn406_le (x : Nat → Bool) : (bn406.eval x) ≤ 66 := by
  change (if x 0 then (bn11.eval x) else (bn9.eval x)) ≤ 66
  cases x 0 <;> first | exact bn9_le x | exact bn11_le x
theorem bn407_le (x : Nat → Bool) : (bn407.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn9.eval x)) ≤ 66
  cases x 0 <;> first | exact bn9_le x | exact bn0_le x
theorem bn408_le (x : Nat → Bool) : (bn408.eval x) ≤ 66 := by
  change (if x 1 then (bn407.eval x) else (bn406.eval x)) ≤ 66
  cases x 1 <;> first | exact bn406_le x | exact bn407_le x
theorem bn409_le (x : Nat → Bool) : (bn409.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn405.eval x)) ≤ 66
  cases x 2 <;> first | exact bn405_le x | exact bn408_le x
theorem bn410_le (x : Nat → Bool) : (bn410.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn404.eval x)) ≤ 66
  cases x 2 <;> first | exact bn404_le x | exact bn408_le x
theorem bn411_le (x : Nat → Bool) : (bn411.eval x) ≤ 66 := by
  change (if x 4 then (bn410.eval x) else (bn409.eval x)) ≤ 66
  cases x 4 <;> first | exact bn409_le x | exact bn410_le x
theorem bn412_le (x : Nat → Bool) : (bn412.eval x) ≤ 66 := by
  change (if x 0 then (bn9.eval x) else (bn70.eval x)) ≤ 66
  cases x 0 <;> first | exact bn70_le x | exact bn9_le x
theorem bn413_le (x : Nat → Bool) : (bn413.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn1.eval x)) ≤ 66
  cases x 0 <;> first | exact bn1_le x | exact bn21_le x
theorem bn414_le (x : Nat → Bool) : (bn414.eval x) ≤ 66 := by
  change (if x 1 then (bn413.eval x) else (bn412.eval x)) ≤ 66
  cases x 1 <;> first | exact bn412_le x | exact bn413_le x
theorem bn415_le (x : Nat → Bool) : (bn415.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn414.eval x)) ≤ 66
  cases x 2 <;> first | exact bn414_le x | exact bn408_le x
theorem bn416_le (x : Nat → Bool) : (bn416.eval x) ≤ 66 := by
  change (if x 3 then (bn415.eval x) else (bn410.eval x)) ≤ 66
  cases x 3 <;> first | exact bn410_le x | exact bn415_le x
theorem bn417_le (x : Nat → Bool) : (bn417.eval x) ≤ 66 := by
  change (if x 4 then (bn416.eval x) else (bn409.eval x)) ≤ 66
  cases x 4 <;> first | exact bn409_le x | exact bn416_le x
theorem bn418_le (x : Nat → Bool) : (bn418.eval x) ≤ 66 := by
  change (if x 5 then (bn417.eval x) else (bn411.eval x)) ≤ 66
  cases x 5 <;> first | exact bn411_le x | exact bn417_le x
theorem bn419_le (x : Nat → Bool) : (bn419.eval x) ≤ 66 := by
  change (if x 6 then (bn418.eval x) else (bn402.eval x)) ≤ 66
  cases x 6 <;> first | exact bn402_le x | exact bn418_le x
theorem bn420_le (x : Nat → Bool) : (bn420.eval x) ≤ 66 := by
  change (if x 7 then (bn419.eval x) else (bn398.eval x)) ≤ 66
  cases x 7 <;> first | exact bn398_le x | exact bn419_le x
theorem bn421_le (x : Nat → Bool) : (bn421.eval x) ≤ 66 := by
  change (if x 8 then (bn420.eval x) else (bn384.eval x)) ≤ 66
  cases x 8 <;> first | exact bn384_le x | exact bn420_le x
theorem bn422_le (x : Nat → Bool) : (bn422.eval x) ≤ 66 := by
  change (if x 1 then (bn388.eval x) else (bn339.eval x)) ≤ 66
  cases x 1 <;> first | exact bn339_le x | exact bn388_le x
theorem bn423_le (x : Nat → Bool) : (bn423.eval x) ≤ 66 := by
  change (if x 2 then (bn422.eval x) else (bn338.eval x)) ≤ 66
  cases x 2 <;> first | exact bn338_le x | exact bn422_le x
theorem bn424_le (x : Nat → Bool) : (bn424.eval x) ≤ 66 := by
  change (if x 5 then (bn423.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn423_le x
theorem bn425_le (x : Nat → Bool) : (bn425.eval x) ≤ 66 := by
  change (if x 0 then (bn143.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn143_le x
theorem bn426_le (x : Nat → Bool) : (bn426.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn425.eval x)) ≤ 66
  cases x 1 <;> first | exact bn425_le x | exact bn349_le x
theorem bn427_le (x : Nat → Bool) : (bn427.eval x) ≤ 66 := by
  change (if x 2 then (bn353.eval x) else (bn426.eval x)) ≤ 66
  cases x 2 <;> first | exact bn426_le x | exact bn353_le x
theorem bn428_le (x : Nat → Bool) : (bn428.eval x) ≤ 66 := by
  change (if x 3 then (bn427.eval x) else (bn354.eval x)) ≤ 66
  cases x 3 <;> first | exact bn354_le x | exact bn427_le x
theorem bn429_le (x : Nat → Bool) : (bn429.eval x) ≤ 66 := by
  change (if x 4 then (bn354.eval x) else (bn428.eval x)) ≤ 66
  cases x 4 <;> first | exact bn428_le x | exact bn354_le x
theorem bn430_le (x : Nat → Bool) : (bn430.eval x) ≤ 66 := by
  change (if x 0 then (bn25.eval x) else (bn48.eval x)) ≤ 66
  cases x 0 <;> first | exact bn48_le x | exact bn25_le x
theorem bn431_le (x : Nat → Bool) : (bn431.eval x) ≤ 66 := by
  change (if x 1 then (bn430.eval x) else (bn358.eval x)) ≤ 66
  cases x 1 <;> first | exact bn358_le x | exact bn430_le x
theorem bn432_le (x : Nat → Bool) : (bn432.eval x) ≤ 66 := by
  change (if x 2 then (bn431.eval x) else (bn357.eval x)) ≤ 66
  cases x 2 <;> first | exact bn357_le x | exact bn431_le x
theorem bn433_le (x : Nat → Bool) : (bn433.eval x) ≤ 66 := by
  change (if x 0 then (bn79.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn79_le x
theorem bn434_le (x : Nat → Bool) : (bn434.eval x) ≤ 66 := by
  change (if x 1 then (bn433.eval x) else (bn358.eval x)) ≤ 66
  cases x 1 <;> first | exact bn358_le x | exact bn433_le x
theorem bn435_le (x : Nat → Bool) : (bn435.eval x) ≤ 66 := by
  change (if x 2 then (bn434.eval x) else (bn357.eval x)) ≤ 66
  cases x 2 <;> first | exact bn357_le x | exact bn434_le x
theorem bn436_le (x : Nat → Bool) : (bn436.eval x) ≤ 66 := by
  change (if x 3 then (bn435.eval x) else (bn432.eval x)) ≤ 66
  cases x 3 <;> first | exact bn432_le x | exact bn435_le x
theorem bn437_le (x : Nat → Bool) : (bn437.eval x) ≤ 66 := by
  change (if x 4 then (bn436.eval x) else (bn360.eval x)) ≤ 66
  cases x 4 <;> first | exact bn360_le x | exact bn436_le x
theorem bn438_le (x : Nat → Bool) : (bn438.eval x) ≤ 66 := by
  change (if x 5 then (bn437.eval x) else (bn429.eval x)) ≤ 66
  cases x 5 <;> first | exact bn429_le x | exact bn437_le x
theorem bn439_le (x : Nat → Bool) : (bn439.eval x) ≤ 66 := by
  change (if x 6 then (bn438.eval x) else (bn424.eval x)) ≤ 66
  cases x 6 <;> first | exact bn424_le x | exact bn438_le x
theorem bn440_le (x : Nat → Bool) : (bn440.eval x) ≤ 66 := by
  change (if x 0 then (bn20.eval x) else (bn103.eval x)) ≤ 66
  cases x 0 <;> first | exact bn103_le x | exact bn20_le x
theorem bn441_le (x : Nat → Bool) : (bn441.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn440.eval x)) ≤ 66
  cases x 1 <;> first | exact bn440_le x | exact bn349_le x
theorem bn442_le (x : Nat → Bool) : (bn442.eval x) ≤ 66 := by
  change (if x 0 then (bn106.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn106_le x
theorem bn443_le (x : Nat → Bool) : (bn443.eval x) ≤ 66 := by
  change (if x 1 then (bn442.eval x) else (bn351.eval x)) ≤ 66
  cases x 1 <;> first | exact bn351_le x | exact bn442_le x
theorem bn444_le (x : Nat → Bool) : (bn444.eval x) ≤ 66 := by
  change (if x 2 then (bn443.eval x) else (bn441.eval x)) ≤ 66
  cases x 2 <;> first | exact bn441_le x | exact bn443_le x
theorem bn445_le (x : Nat → Bool) : (bn445.eval x) ≤ 66 := by
  change (if x 3 then (bn366.eval x) else (bn444.eval x)) ≤ 66
  cases x 3 <;> first | exact bn444_le x | exact bn366_le x
theorem bn446_le (x : Nat → Bool) : (bn446.eval x) ≤ 66 := by
  change (if x 4 then (bn366.eval x) else (bn445.eval x)) ≤ 66
  cases x 4 <;> first | exact bn445_le x | exact bn366_le x
theorem bn447_le (x : Nat → Bool) : (bn447.eval x) ≤ 66 := by
  change (if x 5 then (bn446.eval x) else (bn354.eval x)) ≤ 66
  cases x 5 <;> first | exact bn354_le x | exact bn446_le x
theorem bn448_le (x : Nat → Bool) : (bn448.eval x) ≤ 66 := by
  change (if x 6 then (bn375.eval x) else (bn447.eval x)) ≤ 66
  cases x 6 <;> first | exact bn447_le x | exact bn375_le x
theorem bn449_le (x : Nat → Bool) : (bn449.eval x) ≤ 66 := by
  change (if x 7 then (bn448.eval x) else (bn439.eval x)) ≤ 66
  cases x 7 <;> first | exact bn439_le x | exact bn448_le x
theorem bn450_le (x : Nat → Bool) : (bn450.eval x) ≤ 66 := by
  change (if x 5 then (bn390.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn390_le x
theorem bn451_le (x : Nat → Bool) : (bn451.eval x) ≤ 66 := by
  change (if x 6 then (bn396.eval x) else (bn450.eval x)) ≤ 66
  cases x 6 <;> first | exact bn450_le x | exact bn396_le x
theorem bn452_le (x : Nat → Bool) : (bn452.eval x) ≤ 66 := by
  change (if x 5 then (bn400.eval x) else (bn396.eval x)) ≤ 66
  cases x 5 <;> first | exact bn396_le x | exact bn400_le x
theorem bn453_le (x : Nat → Bool) : (bn453.eval x) ≤ 66 := by
  change (if x 6 then (bn410.eval x) else (bn452.eval x)) ≤ 66
  cases x 6 <;> first | exact bn452_le x | exact bn410_le x
theorem bn454_le (x : Nat → Bool) : (bn454.eval x) ≤ 66 := by
  change (if x 7 then (bn453.eval x) else (bn451.eval x)) ≤ 66
  cases x 7 <;> first | exact bn451_le x | exact bn453_le x
theorem bn455_le (x : Nat → Bool) : (bn455.eval x) ≤ 66 := by
  change (if x 8 then (bn454.eval x) else (bn449.eval x)) ≤ 66
  cases x 8 <;> first | exact bn449_le x | exact bn454_le x
theorem bn456_le (x : Nat → Bool) : (bn456.eval x) ≤ 66 := by
  change (if x 9 then (bn455.eval x) else (bn421.eval x)) ≤ 66
  cases x 9 <;> first | exact bn421_le x | exact bn455_le x
theorem bn457_le (x : Nat → Bool) : (bn457.eval x) ≤ 66 := by
  change (if x 4 then (bn423.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn423_le x
theorem bn458_le (x : Nat → Bool) : (bn458.eval x) ≤ 66 := by
  change (if x 5 then (bn457.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn457_le x
theorem bn459_le (x : Nat → Bool) : (bn459.eval x) ≤ 66 := by
  change (if x 6 then (bn362.eval x) else (bn458.eval x)) ≤ 66
  cases x 6 <;> first | exact bn458_le x | exact bn362_le x
theorem bn460_le (x : Nat → Bool) : (bn460.eval x) ≤ 66 := by
  change (if x 0 then (bn24.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn24_le x
theorem bn461_le (x : Nat → Bool) : (bn461.eval x) ≤ 66 := by
  change (if x 1 then (bn352.eval x) else (bn460.eval x)) ≤ 66
  cases x 1 <;> first | exact bn460_le x | exact bn352_le x
theorem bn462_le (x : Nat → Bool) : (bn462.eval x) ≤ 66 := by
  change (if x 2 then (bn461.eval x) else (bn350.eval x)) ≤ 66
  cases x 2 <;> first | exact bn350_le x | exact bn461_le x
theorem bn463_le (x : Nat → Bool) : (bn463.eval x) ≤ 66 := by
  change (if x 3 then (bn354.eval x) else (bn462.eval x)) ≤ 66
  cases x 3 <;> first | exact bn462_le x | exact bn354_le x
theorem bn464_le (x : Nat → Bool) : (bn464.eval x) ≤ 66 := by
  change (if x 4 then (bn463.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn463_le x
theorem bn465_le (x : Nat → Bool) : (bn465.eval x) ≤ 66 := by
  change (if x 5 then (bn367.eval x) else (bn464.eval x)) ≤ 66
  cases x 5 <;> first | exact bn464_le x | exact bn367_le x
theorem bn466_le (x : Nat → Bool) : (bn466.eval x) ≤ 66 := by
  change (if x 1 then (bn372.eval x) else (bn163.eval x)) ≤ 66
  cases x 1 <;> first | exact bn163_le x | exact bn372_le x
theorem bn467_le (x : Nat → Bool) : (bn467.eval x) ≤ 66 := by
  change (if x 2 then (bn466.eval x) else (bn369.eval x)) ≤ 66
  cases x 2 <;> first | exact bn369_le x | exact bn466_le x
theorem bn468_le (x : Nat → Bool) : (bn468.eval x) ≤ 66 := by
  change (if x 3 then (bn375.eval x) else (bn467.eval x)) ≤ 66
  cases x 3 <;> first | exact bn467_le x | exact bn375_le x
theorem bn469_le (x : Nat → Bool) : (bn469.eval x) ≤ 66 := by
  change (if x 4 then (bn468.eval x) else (bn374.eval x)) ≤ 66
  cases x 4 <;> first | exact bn374_le x | exact bn468_le x
theorem bn470_le (x : Nat → Bool) : (bn470.eval x) ≤ 66 := by
  change (if x 5 then (bn469.eval x) else (bn376.eval x)) ≤ 66
  cases x 5 <;> first | exact bn376_le x | exact bn469_le x
theorem bn471_le (x : Nat → Bool) : (bn471.eval x) ≤ 66 := by
  change (if x 6 then (bn470.eval x) else (bn465.eval x)) ≤ 66
  cases x 6 <;> first | exact bn465_le x | exact bn470_le x
theorem bn472_le (x : Nat → Bool) : (bn472.eval x) ≤ 66 := by
  change (if x 7 then (bn471.eval x) else (bn459.eval x)) ≤ 66
  cases x 7 <;> first | exact bn459_le x | exact bn471_le x
theorem bn473_le (x : Nat → Bool) : (bn473.eval x) ≤ 66 := by
  change (if x 1 then (bn340.eval x) else (bn387.eval x)) ≤ 66
  cases x 1 <;> first | exact bn387_le x | exact bn340_le x
theorem bn474_le (x : Nat → Bool) : (bn474.eval x) ≤ 66 := by
  change (if x 2 then (bn473.eval x) else (bn386.eval x)) ≤ 66
  cases x 2 <;> first | exact bn386_le x | exact bn473_le x
theorem bn475_le (x : Nat → Bool) : (bn475.eval x) ≤ 66 := by
  change (if x 1 then (bn133.eval x) else (bn387.eval x)) ≤ 66
  cases x 1 <;> first | exact bn387_le x | exact bn133_le x
theorem bn476_le (x : Nat → Bool) : (bn476.eval x) ≤ 66 := by
  change (if x 2 then (bn475.eval x) else (bn386.eval x)) ≤ 66
  cases x 2 <;> first | exact bn386_le x | exact bn475_le x
theorem bn477_le (x : Nat → Bool) : (bn477.eval x) ≤ 66 := by
  change (if x 3 then (bn476.eval x) else (bn474.eval x)) ≤ 66
  cases x 3 <;> first | exact bn474_le x | exact bn476_le x
theorem bn478_le (x : Nat → Bool) : (bn478.eval x) ≤ 66 := by
  change (if x 4 then (bn477.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn477_le x
theorem bn479_le (x : Nat → Bool) : (bn479.eval x) ≤ 66 := by
  change (if x 5 then (bn478.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn478_le x
theorem bn480_le (x : Nat → Bool) : (bn480.eval x) ≤ 66 := by
  change (if x 6 then (bn397.eval x) else (bn479.eval x)) ≤ 66
  cases x 6 <;> first | exact bn479_le x | exact bn397_le x
theorem bn481_le (x : Nat → Bool) : (bn481.eval x) ≤ 66 := by
  change (if x 1 then (bn394.eval x) else (bn460.eval x)) ≤ 66
  cases x 1 <;> first | exact bn460_le x | exact bn394_le x
theorem bn482_le (x : Nat → Bool) : (bn482.eval x) ≤ 66 := by
  change (if x 2 then (bn481.eval x) else (bn393.eval x)) ≤ 66
  cases x 2 <;> first | exact bn393_le x | exact bn481_le x
theorem bn483_le (x : Nat → Bool) : (bn483.eval x) ≤ 66 := by
  change (if x 3 then (bn482.eval x) else (bn396.eval x)) ≤ 66
  cases x 3 <;> first | exact bn396_le x | exact bn482_le x
theorem bn484_le (x : Nat → Bool) : (bn484.eval x) ≤ 66 := by
  change (if x 4 then (bn483.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn483_le x
theorem bn485_le (x : Nat → Bool) : (bn485.eval x) ≤ 66 := by
  change (if x 5 then (bn401.eval x) else (bn484.eval x)) ≤ 66
  cases x 5 <;> first | exact bn484_le x | exact bn401_le x
theorem bn486_le (x : Nat → Bool) : (bn486.eval x) ≤ 66 := by
  change (if x 0 then (bn11.eval x) else (bn143.eval x)) ≤ 66
  cases x 0 <;> first | exact bn143_le x | exact bn11_le x
theorem bn487_le (x : Nat → Bool) : (bn487.eval x) ≤ 66 := by
  change (if x 1 then (bn407.eval x) else (bn486.eval x)) ≤ 66
  cases x 1 <;> first | exact bn486_le x | exact bn407_le x
theorem bn488_le (x : Nat → Bool) : (bn488.eval x) ≤ 66 := by
  change (if x 2 then (bn487.eval x) else (bn404.eval x)) ≤ 66
  cases x 2 <;> first | exact bn404_le x | exact bn487_le x
theorem bn489_le (x : Nat → Bool) : (bn489.eval x) ≤ 66 := by
  change (if x 3 then (bn488.eval x) else (bn410.eval x)) ≤ 66
  cases x 3 <;> first | exact bn410_le x | exact bn488_le x
theorem bn490_le (x : Nat → Bool) : (bn490.eval x) ≤ 66 := by
  change (if x 4 then (bn489.eval x) else (bn409.eval x)) ≤ 66
  cases x 4 <;> first | exact bn409_le x | exact bn489_le x
theorem bn491_le (x : Nat → Bool) : (bn491.eval x) ≤ 66 := by
  change (if x 5 then (bn490.eval x) else (bn411.eval x)) ≤ 66
  cases x 5 <;> first | exact bn411_le x | exact bn490_le x
theorem bn492_le (x : Nat → Bool) : (bn492.eval x) ≤ 66 := by
  change (if x 6 then (bn491.eval x) else (bn485.eval x)) ≤ 66
  cases x 6 <;> first | exact bn485_le x | exact bn491_le x
theorem bn493_le (x : Nat → Bool) : (bn493.eval x) ≤ 66 := by
  change (if x 7 then (bn492.eval x) else (bn480.eval x)) ≤ 66
  cases x 7 <;> first | exact bn480_le x | exact bn492_le x
theorem bn494_le (x : Nat → Bool) : (bn494.eval x) ≤ 66 := by
  change (if x 8 then (bn493.eval x) else (bn472.eval x)) ≤ 66
  cases x 8 <;> first | exact bn472_le x | exact bn493_le x
theorem bn495_le (x : Nat → Bool) : (bn495.eval x) ≤ 66 := by
  change (if x 5 then (bn360.eval x) else (bn354.eval x)) ≤ 66
  cases x 5 <;> first | exact bn354_le x | exact bn360_le x
theorem bn496_le (x : Nat → Bool) : (bn496.eval x) ≤ 66 := by
  change (if x 6 then (bn495.eval x) else (bn424.eval x)) ≤ 66
  cases x 6 <;> first | exact bn424_le x | exact bn495_le x
theorem bn497_le (x : Nat → Bool) : (bn497.eval x) ≤ 66 := by
  change (if x 5 then (bn366.eval x) else (bn354.eval x)) ≤ 66
  cases x 5 <;> first | exact bn354_le x | exact bn366_le x
theorem bn498_le (x : Nat → Bool) : (bn498.eval x) ≤ 66 := by
  change (if x 6 then (bn375.eval x) else (bn497.eval x)) ≤ 66
  cases x 6 <;> first | exact bn497_le x | exact bn375_le x
theorem bn499_le (x : Nat → Bool) : (bn499.eval x) ≤ 66 := by
  change (if x 7 then (bn498.eval x) else (bn496.eval x)) ≤ 66
  cases x 7 <;> first | exact bn496_le x | exact bn498_le x
theorem bn500_le (x : Nat → Bool) : (bn500.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn425.eval x)) ≤ 66
  cases x 1 <;> first | exact bn425_le x | exact bn371_le x
theorem bn501_le (x : Nat → Bool) : (bn501.eval x) ≤ 66 := by
  change (if x 2 then (bn395.eval x) else (bn500.eval x)) ≤ 66
  cases x 2 <;> first | exact bn500_le x | exact bn395_le x
theorem bn502_le (x : Nat → Bool) : (bn502.eval x) ≤ 66 := by
  change (if x 3 then (bn501.eval x) else (bn396.eval x)) ≤ 66
  cases x 3 <;> first | exact bn396_le x | exact bn501_le x
theorem bn503_le (x : Nat → Bool) : (bn503.eval x) ≤ 66 := by
  change (if x 4 then (bn396.eval x) else (bn502.eval x)) ≤ 66
  cases x 4 <;> first | exact bn502_le x | exact bn396_le x
theorem bn504_le (x : Nat → Bool) : (bn504.eval x) ≤ 66 := by
  change (if x 1 then (bn266.eval x) else (bn351.eval x)) ≤ 66
  cases x 1 <;> first | exact bn351_le x | exact bn266_le x
theorem bn505_le (x : Nat → Bool) : (bn505.eval x) ≤ 66 := by
  change (if x 2 then (bn504.eval x) else (bn393.eval x)) ≤ 66
  cases x 2 <;> first | exact bn393_le x | exact bn504_le x
theorem bn506_le (x : Nat → Bool) : (bn506.eval x) ≤ 66 := by
  change (if x 3 then (bn505.eval x) else (bn396.eval x)) ≤ 66
  cases x 3 <;> first | exact bn396_le x | exact bn505_le x
theorem bn507_le (x : Nat → Bool) : (bn507.eval x) ≤ 66 := by
  change (if x 4 then (bn506.eval x) else (bn396.eval x)) ≤ 66
  cases x 4 <;> first | exact bn396_le x | exact bn506_le x
theorem bn508_le (x : Nat → Bool) : (bn508.eval x) ≤ 66 := by
  change (if x 5 then (bn507.eval x) else (bn503.eval x)) ≤ 66
  cases x 5 <;> first | exact bn503_le x | exact bn507_le x
theorem bn509_le (x : Nat → Bool) : (bn509.eval x) ≤ 66 := by
  change (if x 6 then (bn508.eval x) else (bn450.eval x)) ≤ 66
  cases x 6 <;> first | exact bn450_le x | exact bn508_le x
theorem bn510_le (x : Nat → Bool) : (bn510.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn440.eval x)) ≤ 66
  cases x 1 <;> first | exact bn440_le x | exact bn371_le x
theorem bn511_le (x : Nat → Bool) : (bn511.eval x) ≤ 66 := by
  change (if x 1 then (bn248.eval x) else (bn351.eval x)) ≤ 66
  cases x 1 <;> first | exact bn351_le x | exact bn248_le x
theorem bn512_le (x : Nat → Bool) : (bn512.eval x) ≤ 66 := by
  change (if x 2 then (bn511.eval x) else (bn510.eval x)) ≤ 66
  cases x 2 <;> first | exact bn510_le x | exact bn511_le x
theorem bn513_le (x : Nat → Bool) : (bn513.eval x) ≤ 66 := by
  change (if x 3 then (bn512.eval x) else (bn400.eval x)) ≤ 66
  cases x 3 <;> first | exact bn400_le x | exact bn512_le x
theorem bn514_le (x : Nat → Bool) : (bn514.eval x) ≤ 66 := by
  change (if x 4 then (bn400.eval x) else (bn513.eval x)) ≤ 66
  cases x 4 <;> first | exact bn513_le x | exact bn400_le x
theorem bn515_le (x : Nat → Bool) : (bn515.eval x) ≤ 66 := by
  change (if x 5 then (bn514.eval x) else (bn396.eval x)) ≤ 66
  cases x 5 <;> first | exact bn396_le x | exact bn514_le x
theorem bn516_le (x : Nat → Bool) : (bn516.eval x) ≤ 66 := by
  change (if x 6 then (bn410.eval x) else (bn515.eval x)) ≤ 66
  cases x 6 <;> first | exact bn515_le x | exact bn410_le x
theorem bn517_le (x : Nat → Bool) : (bn517.eval x) ≤ 66 := by
  change (if x 7 then (bn516.eval x) else (bn509.eval x)) ≤ 66
  cases x 7 <;> first | exact bn509_le x | exact bn516_le x
theorem bn518_le (x : Nat → Bool) : (bn518.eval x) ≤ 66 := by
  change (if x 8 then (bn517.eval x) else (bn499.eval x)) ≤ 66
  cases x 8 <;> first | exact bn499_le x | exact bn517_le x
theorem bn519_le (x : Nat → Bool) : (bn519.eval x) ≤ 66 := by
  change (if x 9 then (bn518.eval x) else (bn494.eval x)) ≤ 66
  cases x 9 <;> first | exact bn494_le x | exact bn518_le x
theorem bn520_le (x : Nat → Bool) : (bn520.eval x) ≤ 66 := by
  change (if x 10 then (bn519.eval x) else (bn456.eval x)) ≤ 66
  cases x 10 <;> first | exact bn456_le x | exact bn519_le x
theorem bn521_le (x : Nat → Bool) : (bn521.eval x) ≤ 66 := by
  change (if x 2 then (bn388.eval x) else (bn337.eval x)) ≤ 66
  cases x 2 <;> first | exact bn337_le x | exact bn388_le x
theorem bn522_le (x : Nat → Bool) : (bn522.eval x) ≤ 66 := by
  change (if x 4 then (bn521.eval x) else (bn423.eval x)) ≤ 66
  cases x 4 <;> first | exact bn423_le x | exact bn521_le x
theorem bn523_le (x : Nat → Bool) : (bn523.eval x) ≤ 66 := by
  change (if x 5 then (bn522.eval x) else (bn457.eval x)) ≤ 66
  cases x 5 <;> first | exact bn457_le x | exact bn522_le x
theorem bn524_le (x : Nat → Bool) : (bn524.eval x) ≤ 66 := by
  change (if x 4 then (bn445.eval x) else (bn354.eval x)) ≤ 66
  cases x 4 <;> first | exact bn354_le x | exact bn445_le x
theorem bn525_le (x : Nat → Bool) : (bn525.eval x) ≤ 66 := by
  change (if x 0 then (bn21.eval x) else (bn117.eval x)) ≤ 66
  cases x 0 <;> first | exact bn117_le x | exact bn21_le x
theorem bn526_le (x : Nat → Bool) : (bn526.eval x) ≤ 66 := by
  change (if x 1 then (bn349.eval x) else (bn525.eval x)) ≤ 66
  cases x 1 <;> first | exact bn525_le x | exact bn349_le x
theorem bn527_le (x : Nat → Bool) : (bn527.eval x) ≤ 66 := by
  change (if x 2 then (bn359.eval x) else (bn526.eval x)) ≤ 66
  cases x 2 <;> first | exact bn526_le x | exact bn359_le x
theorem bn528_le (x : Nat → Bool) : (bn528.eval x) ≤ 66 := by
  change (if x 4 then (bn527.eval x) else (bn360.eval x)) ≤ 66
  cases x 4 <;> first | exact bn360_le x | exact bn527_le x
theorem bn529_le (x : Nat → Bool) : (bn529.eval x) ≤ 66 := by
  change (if x 5 then (bn528.eval x) else (bn524.eval x)) ≤ 66
  cases x 5 <;> first | exact bn524_le x | exact bn528_le x
theorem bn530_le (x : Nat → Bool) : (bn530.eval x) ≤ 66 := by
  change (if x 6 then (bn529.eval x) else (bn523.eval x)) ≤ 66
  cases x 6 <;> first | exact bn523_le x | exact bn529_le x
theorem bn531_le (x : Nat → Bool) : (bn531.eval x) ≤ 66 := by
  change (if x 2 then (bn431.eval x) else (bn526.eval x)) ≤ 66
  cases x 2 <;> first | exact bn526_le x | exact bn431_le x
theorem bn532_le (x : Nat → Bool) : (bn532.eval x) ≤ 66 := by
  change (if x 2 then (bn434.eval x) else (bn526.eval x)) ≤ 66
  cases x 2 <;> first | exact bn526_le x | exact bn434_le x
theorem bn533_le (x : Nat → Bool) : (bn533.eval x) ≤ 66 := by
  change (if x 3 then (bn532.eval x) else (bn531.eval x)) ≤ 66
  cases x 3 <;> first | exact bn531_le x | exact bn532_le x
theorem bn534_le (x : Nat → Bool) : (bn534.eval x) ≤ 66 := by
  change (if x 4 then (bn533.eval x) else (bn360.eval x)) ≤ 66
  cases x 4 <;> first | exact bn360_le x | exact bn533_le x
theorem bn535_le (x : Nat → Bool) : (bn535.eval x) ≤ 66 := by
  change (if x 5 then (bn534.eval x) else (bn361.eval x)) ≤ 66
  cases x 5 <;> first | exact bn361_le x | exact bn534_le x
theorem bn536_le (x : Nat → Bool) : (bn536.eval x) ≤ 66 := by
  change (if x 6 then (bn376.eval x) else (bn535.eval x)) ≤ 66
  cases x 6 <;> first | exact bn535_le x | exact bn376_le x
theorem bn537_le (x : Nat → Bool) : (bn537.eval x) ≤ 66 := by
  change (if x 7 then (bn536.eval x) else (bn530.eval x)) ≤ 66
  cases x 7 <;> first | exact bn530_le x | exact bn536_le x
theorem bn538_le (x : Nat → Bool) : (bn538.eval x) ≤ 66 := by
  change (if x 5 then (bn390.eval x) else (bn391.eval x)) ≤ 66
  cases x 5 <;> first | exact bn391_le x | exact bn390_le x
theorem bn539_le (x : Nat → Bool) : (bn539.eval x) ≤ 66 := by
  change (if x 6 then (bn401.eval x) else (bn538.eval x)) ≤ 66
  cases x 6 <;> first | exact bn538_le x | exact bn401_le x
theorem bn540_le (x : Nat → Bool) : (bn540.eval x) ≤ 66 := by
  change (if x 6 then (bn411.eval x) else (bn402.eval x)) ≤ 66
  cases x 6 <;> first | exact bn402_le x | exact bn411_le x
theorem bn541_le (x : Nat → Bool) : (bn541.eval x) ≤ 66 := by
  change (if x 7 then (bn540.eval x) else (bn539.eval x)) ≤ 66
  cases x 7 <;> first | exact bn539_le x | exact bn540_le x
theorem bn542_le (x : Nat → Bool) : (bn542.eval x) ≤ 66 := by
  change (if x 8 then (bn541.eval x) else (bn537.eval x)) ≤ 66
  cases x 8 <;> first | exact bn537_le x | exact bn541_le x
theorem bn543_le (x : Nat → Bool) : (bn543.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn0.eval x)) ≤ 66
  cases x 0 <;> first | exact bn0_le x | exact bn48_le x
theorem bn544_le (x : Nat → Bool) : (bn544.eval x) ≤ 66 := by
  change (if x 1 then (bn543.eval x) else (bn336.eval x)) ≤ 66
  cases x 1 <;> first | exact bn336_le x | exact bn543_le x
theorem bn545_le (x : Nat → Bool) : (bn545.eval x) ≤ 66 := by
  change (if x 2 then (bn422.eval x) else (bn544.eval x)) ≤ 66
  cases x 2 <;> first | exact bn544_le x | exact bn422_le x
theorem bn546_le (x : Nat → Bool) : (bn546.eval x) ≤ 66 := by
  change (if x 3 then (bn423.eval x) else (bn545.eval x)) ≤ 66
  cases x 3 <;> first | exact bn545_le x | exact bn423_le x
theorem bn547_le (x : Nat → Bool) : (bn547.eval x) ≤ 66 := by
  change (if x 4 then (bn423.eval x) else (bn546.eval x)) ≤ 66
  cases x 4 <;> first | exact bn546_le x | exact bn423_le x
theorem bn548_le (x : Nat → Bool) : (bn548.eval x) ≤ 66 := by
  change (if x 5 then (bn521.eval x) else (bn547.eval x)) ≤ 66
  cases x 5 <;> first | exact bn547_le x | exact bn521_le x
theorem bn549_le (x : Nat → Bool) : (bn549.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn18.eval x)) ≤ 66
  cases x 0 <;> first | exact bn18_le x | exact bn48_le x
theorem bn550_le (x : Nat → Bool) : (bn550.eval x) ≤ 66 := by
  change (if x 1 then (bn549.eval x) else (bn525.eval x)) ≤ 66
  cases x 1 <;> first | exact bn525_le x | exact bn549_le x
theorem bn551_le (x : Nat → Bool) : (bn551.eval x) ≤ 66 := by
  change (if x 2 then (bn359.eval x) else (bn550.eval x)) ≤ 66
  cases x 2 <;> first | exact bn550_le x | exact bn359_le x
theorem bn552_le (x : Nat → Bool) : (bn552.eval x) ≤ 66 := by
  change (if x 3 then (bn527.eval x) else (bn551.eval x)) ≤ 66
  cases x 3 <;> first | exact bn551_le x | exact bn527_le x
theorem bn553_le (x : Nat → Bool) : (bn553.eval x) ≤ 66 := by
  change (if x 4 then (bn527.eval x) else (bn552.eval x)) ≤ 66
  cases x 4 <;> first | exact bn552_le x | exact bn527_le x
theorem bn554_le (x : Nat → Bool) : (bn554.eval x) ≤ 66 := by
  change (if x 5 then (bn553.eval x) else (bn366.eval x)) ≤ 66
  cases x 5 <;> first | exact bn366_le x | exact bn553_le x
theorem bn555_le (x : Nat → Bool) : (bn555.eval x) ≤ 66 := by
  change (if x 6 then (bn554.eval x) else (bn548.eval x)) ≤ 66
  cases x 6 <;> first | exact bn548_le x | exact bn554_le x
theorem bn556_le (x : Nat → Bool) : (bn556.eval x) ≤ 66 := by
  change (if x 1 then (bn549.eval x) else (bn356.eval x)) ≤ 66
  cases x 1 <;> first | exact bn356_le x | exact bn549_le x
theorem bn557_le (x : Nat → Bool) : (bn557.eval x) ≤ 66 := by
  change (if x 2 then (bn359.eval x) else (bn556.eval x)) ≤ 66
  cases x 2 <;> first | exact bn556_le x | exact bn359_le x
theorem bn558_le (x : Nat → Bool) : (bn558.eval x) ≤ 66 := by
  change (if x 3 then (bn360.eval x) else (bn557.eval x)) ≤ 66
  cases x 3 <;> first | exact bn557_le x | exact bn360_le x
theorem bn559_le (x : Nat → Bool) : (bn559.eval x) ≤ 66 := by
  change (if x 4 then (bn558.eval x) else (bn360.eval x)) ≤ 66
  cases x 4 <;> first | exact bn360_le x | exact bn558_le x
theorem bn560_le (x : Nat → Bool) : (bn560.eval x) ≤ 66 := by
  change (if x 5 then (bn527.eval x) else (bn559.eval x)) ≤ 66
  cases x 5 <;> first | exact bn559_le x | exact bn527_le x
theorem bn561_le (x : Nat → Bool) : (bn561.eval x) ≤ 66 := by
  change (if x 0 then (bn143.eval x) else (bn1.eval x)) ≤ 66
  cases x 0 <;> first | exact bn1_le x | exact bn143_le x
theorem bn562_le (x : Nat → Bool) : (bn562.eval x) ≤ 66 := by
  change (if x 1 then (bn369.eval x) else (bn561.eval x)) ≤ 66
  cases x 1 <;> first | exact bn561_le x | exact bn369_le x
theorem bn563_le (x : Nat → Bool) : (bn563.eval x) ≤ 66 := by
  change (if x 2 then (bn373.eval x) else (bn562.eval x)) ≤ 66
  cases x 2 <;> first | exact bn562_le x | exact bn373_le x
theorem bn564_le (x : Nat → Bool) : (bn564.eval x) ≤ 66 := by
  change (if x 3 then (bn563.eval x) else (bn379.eval x)) ≤ 66
  cases x 3 <;> first | exact bn379_le x | exact bn563_le x
theorem bn565_le (x : Nat → Bool) : (bn565.eval x) ≤ 66 := by
  change (if x 4 then (bn375.eval x) else (bn564.eval x)) ≤ 66
  cases x 4 <;> first | exact bn564_le x | exact bn375_le x
theorem bn566_le (x : Nat → Bool) : (bn566.eval x) ≤ 66 := by
  change (if x 0 then (bn48.eval x) else (bn1.eval x)) ≤ 66
  cases x 0 <;> first | exact bn1_le x | exact bn48_le x
theorem bn567_le (x : Nat → Bool) : (bn567.eval x) ≤ 66 := by
  change (if x 1 then (bn566.eval x) else (bn186.eval x)) ≤ 66
  cases x 1 <;> first | exact bn186_le x | exact bn566_le x
theorem bn568_le (x : Nat → Bool) : (bn568.eval x) ≤ 66 := by
  change (if x 0 then (bn106.eval x) else (bn48.eval x)) ≤ 66
  cases x 0 <;> first | exact bn48_le x | exact bn106_le x
theorem bn569_le (x : Nat → Bool) : (bn569.eval x) ≤ 66 := by
  change (if x 1 then (bn568.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn568_le x
theorem bn570_le (x : Nat → Bool) : (bn570.eval x) ≤ 66 := by
  change (if x 2 then (bn569.eval x) else (bn567.eval x)) ≤ 66
  cases x 2 <;> first | exact bn567_le x | exact bn569_le x
theorem bn571_le (x : Nat → Bool) : (bn571.eval x) ≤ 66 := by
  change (if x 0 then (bn79.eval x) else (bn3.eval x)) ≤ 66
  cases x 0 <;> first | exact bn3_le x | exact bn79_le x
theorem bn572_le (x : Nat → Bool) : (bn572.eval x) ≤ 66 := by
  change (if x 1 then (bn571.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn571_le x
theorem bn573_le (x : Nat → Bool) : (bn573.eval x) ≤ 66 := by
  change (if x 2 then (bn572.eval x) else (bn369.eval x)) ≤ 66
  cases x 2 <;> first | exact bn369_le x | exact bn572_le x
theorem bn574_le (x : Nat → Bool) : (bn574.eval x) ≤ 66 := by
  change (if x 3 then (bn573.eval x) else (bn570.eval x)) ≤ 66
  cases x 3 <;> first | exact bn570_le x | exact bn573_le x
theorem bn575_le (x : Nat → Bool) : (bn575.eval x) ≤ 66 := by
  change (if x 4 then (bn574.eval x) else (bn375.eval x)) ≤ 66
  cases x 4 <;> first | exact bn375_le x | exact bn574_le x
theorem bn576_le (x : Nat → Bool) : (bn576.eval x) ≤ 66 := by
  change (if x 5 then (bn575.eval x) else (bn565.eval x)) ≤ 66
  cases x 5 <;> first | exact bn565_le x | exact bn575_le x
theorem bn577_le (x : Nat → Bool) : (bn577.eval x) ≤ 66 := by
  change (if x 6 then (bn576.eval x) else (bn560.eval x)) ≤ 66
  cases x 6 <;> first | exact bn560_le x | exact bn576_le x
theorem bn578_le (x : Nat → Bool) : (bn578.eval x) ≤ 66 := by
  change (if x 7 then (bn577.eval x) else (bn555.eval x)) ≤ 66
  cases x 7 <;> first | exact bn555_le x | exact bn577_le x
theorem bn579_le (x : Nat → Bool) : (bn579.eval x) ≤ 66 := by
  change (if x 1 then (bn543.eval x) else (bn385.eval x)) ≤ 66
  cases x 1 <;> first | exact bn385_le x | exact bn543_le x
theorem bn580_le (x : Nat → Bool) : (bn580.eval x) ≤ 66 := by
  change (if x 2 then (bn389.eval x) else (bn579.eval x)) ≤ 66
  cases x 2 <;> first | exact bn579_le x | exact bn389_le x
theorem bn581_le (x : Nat → Bool) : (bn581.eval x) ≤ 66 := by
  change (if x 3 then (bn580.eval x) else (bn390.eval x)) ≤ 66
  cases x 3 <;> first | exact bn390_le x | exact bn580_le x
theorem bn582_le (x : Nat → Bool) : (bn582.eval x) ≤ 66 := by
  change (if x 4 then (bn390.eval x) else (bn581.eval x)) ≤ 66
  cases x 4 <;> first | exact bn581_le x | exact bn390_le x
theorem bn583_le (x : Nat → Bool) : (bn583.eval x) ≤ 66 := by
  change (if x 5 then (bn390.eval x) else (bn582.eval x)) ≤ 66
  cases x 5 <;> first | exact bn582_le x | exact bn390_le x
theorem bn584_le (x : Nat → Bool) : (bn584.eval x) ≤ 66 := by
  change (if x 6 then (bn400.eval x) else (bn583.eval x)) ≤ 66
  cases x 6 <;> first | exact bn583_le x | exact bn400_le x
theorem bn585_le (x : Nat → Bool) : (bn585.eval x) ≤ 66 := by
  change (if x 1 then (bn566.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn566_le x
theorem bn586_le (x : Nat → Bool) : (bn586.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn585.eval x)) ≤ 66
  cases x 2 <;> first | exact bn585_le x | exact bn408_le x
theorem bn587_le (x : Nat → Bool) : (bn587.eval x) ≤ 66 := by
  change (if x 3 then (bn586.eval x) else (bn410.eval x)) ≤ 66
  cases x 3 <;> first | exact bn410_le x | exact bn586_le x
theorem bn588_le (x : Nat → Bool) : (bn588.eval x) ≤ 66 := by
  change (if x 4 then (bn587.eval x) else (bn410.eval x)) ≤ 66
  cases x 4 <;> first | exact bn410_le x | exact bn587_le x
theorem bn589_le (x : Nat → Bool) : (bn589.eval x) ≤ 66 := by
  change (if x 5 then (bn588.eval x) else (bn410.eval x)) ≤ 66
  cases x 5 <;> first | exact bn410_le x | exact bn588_le x
theorem bn590_le (x : Nat → Bool) : (bn590.eval x) ≤ 66 := by
  change (if x 6 then (bn589.eval x) else (bn452.eval x)) ≤ 66
  cases x 6 <;> first | exact bn452_le x | exact bn589_le x
theorem bn591_le (x : Nat → Bool) : (bn591.eval x) ≤ 66 := by
  change (if x 7 then (bn590.eval x) else (bn584.eval x)) ≤ 66
  cases x 7 <;> first | exact bn584_le x | exact bn590_le x
theorem bn592_le (x : Nat → Bool) : (bn592.eval x) ≤ 66 := by
  change (if x 8 then (bn591.eval x) else (bn578.eval x)) ≤ 66
  cases x 8 <;> first | exact bn578_le x | exact bn591_le x
theorem bn593_le (x : Nat → Bool) : (bn593.eval x) ≤ 66 := by
  change (if x 9 then (bn592.eval x) else (bn542.eval x)) ≤ 66
  cases x 9 <;> first | exact bn542_le x | exact bn592_le x
theorem bn594_le (x : Nat → Bool) : (bn594.eval x) ≤ 66 := by
  change (if x 5 then (bn528.eval x) else (bn367.eval x)) ≤ 66
  cases x 5 <;> first | exact bn367_le x | exact bn528_le x
theorem bn595_le (x : Nat → Bool) : (bn595.eval x) ≤ 66 := by
  change (if x 6 then (bn594.eval x) else (bn523.eval x)) ≤ 66
  cases x 6 <;> first | exact bn523_le x | exact bn594_le x
theorem bn596_le (x : Nat → Bool) : (bn596.eval x) ≤ 66 := by
  change (if x 5 then (bn528.eval x) else (bn361.eval x)) ≤ 66
  cases x 5 <;> first | exact bn361_le x | exact bn528_le x
theorem bn597_le (x : Nat → Bool) : (bn597.eval x) ≤ 66 := by
  change (if x 6 then (bn376.eval x) else (bn596.eval x)) ≤ 66
  cases x 6 <;> first | exact bn596_le x | exact bn376_le x
theorem bn598_le (x : Nat → Bool) : (bn598.eval x) ≤ 66 := by
  change (if x 7 then (bn597.eval x) else (bn595.eval x)) ≤ 66
  cases x 7 <;> first | exact bn595_le x | exact bn597_le x
theorem bn599_le (x : Nat → Bool) : (bn599.eval x) ≤ 66 := by
  change (if x 4 then (bn513.eval x) else (bn396.eval x)) ≤ 66
  cases x 4 <;> first | exact bn396_le x | exact bn513_le x
theorem bn600_le (x : Nat → Bool) : (bn600.eval x) ≤ 66 := by
  change (if x 5 then (bn401.eval x) else (bn599.eval x)) ≤ 66
  cases x 5 <;> first | exact bn599_le x | exact bn401_le x
theorem bn601_le (x : Nat → Bool) : (bn601.eval x) ≤ 66 := by
  change (if x 6 then (bn600.eval x) else (bn538.eval x)) ≤ 66
  cases x 6 <;> first | exact bn538_le x | exact bn600_le x
theorem bn602_le (x : Nat → Bool) : (bn602.eval x) ≤ 66 := by
  change (if x 2 then (bn504.eval x) else (bn399.eval x)) ≤ 66
  cases x 2 <;> first | exact bn399_le x | exact bn504_le x
theorem bn603_le (x : Nat → Bool) : (bn603.eval x) ≤ 66 := by
  change (if x 3 then (bn602.eval x) else (bn400.eval x)) ≤ 66
  cases x 3 <;> first | exact bn400_le x | exact bn602_le x
theorem bn604_le (x : Nat → Bool) : (bn604.eval x) ≤ 66 := by
  change (if x 4 then (bn603.eval x) else (bn396.eval x)) ≤ 66
  cases x 4 <;> first | exact bn396_le x | exact bn603_le x
theorem bn605_le (x : Nat → Bool) : (bn605.eval x) ≤ 66 := by
  change (if x 5 then (bn604.eval x) else (bn397.eval x)) ≤ 66
  cases x 5 <;> first | exact bn397_le x | exact bn604_le x
theorem bn606_le (x : Nat → Bool) : (bn606.eval x) ≤ 66 := by
  change (if x 6 then (bn411.eval x) else (bn605.eval x)) ≤ 66
  cases x 6 <;> first | exact bn605_le x | exact bn411_le x
theorem bn607_le (x : Nat → Bool) : (bn607.eval x) ≤ 66 := by
  change (if x 7 then (bn606.eval x) else (bn601.eval x)) ≤ 66
  cases x 7 <;> first | exact bn601_le x | exact bn606_le x
theorem bn608_le (x : Nat → Bool) : (bn608.eval x) ≤ 66 := by
  change (if x 8 then (bn607.eval x) else (bn598.eval x)) ≤ 66
  cases x 8 <;> first | exact bn598_le x | exact bn607_le x
theorem bn609_le (x : Nat → Bool) : (bn609.eval x) ≤ 66 := by
  change (if x 3 then (bn423.eval x) else (bn344.eval x)) ≤ 66
  cases x 3 <;> first | exact bn344_le x | exact bn423_le x
theorem bn610_le (x : Nat → Bool) : (bn610.eval x) ≤ 66 := by
  change (if x 4 then (bn423.eval x) else (bn609.eval x)) ≤ 66
  cases x 4 <;> first | exact bn609_le x | exact bn423_le x
theorem bn611_le (x : Nat → Bool) : (bn611.eval x) ≤ 66 := by
  change (if x 5 then (bn521.eval x) else (bn610.eval x)) ≤ 66
  cases x 5 <;> first | exact bn610_le x | exact bn521_le x
theorem bn612_le (x : Nat → Bool) : (bn612.eval x) ≤ 66 := by
  change (if x 3 then (bn527.eval x) else (bn532.eval x)) ≤ 66
  cases x 3 <;> first | exact bn532_le x | exact bn527_le x
theorem bn613_le (x : Nat → Bool) : (bn613.eval x) ≤ 66 := by
  change (if x 4 then (bn527.eval x) else (bn612.eval x)) ≤ 66
  cases x 4 <;> first | exact bn612_le x | exact bn527_le x
theorem bn614_le (x : Nat → Bool) : (bn614.eval x) ≤ 66 := by
  change (if x 5 then (bn613.eval x) else (bn366.eval x)) ≤ 66
  cases x 5 <;> first | exact bn366_le x | exact bn613_le x
theorem bn615_le (x : Nat → Bool) : (bn615.eval x) ≤ 66 := by
  change (if x 6 then (bn614.eval x) else (bn611.eval x)) ≤ 66
  cases x 6 <;> first | exact bn611_le x | exact bn614_le x
theorem bn616_le (x : Nat → Bool) : (bn616.eval x) ≤ 66 := by
  change (if x 3 then (bn360.eval x) else (bn435.eval x)) ≤ 66
  cases x 3 <;> first | exact bn435_le x | exact bn360_le x
theorem bn617_le (x : Nat → Bool) : (bn617.eval x) ≤ 66 := by
  change (if x 4 then (bn616.eval x) else (bn360.eval x)) ≤ 66
  cases x 4 <;> first | exact bn360_le x | exact bn616_le x
theorem bn618_le (x : Nat → Bool) : (bn618.eval x) ≤ 66 := by
  change (if x 5 then (bn527.eval x) else (bn617.eval x)) ≤ 66
  cases x 5 <;> first | exact bn617_le x | exact bn527_le x
theorem bn619_le (x : Nat → Bool) : (bn619.eval x) ≤ 66 := by
  change (if x 3 then (bn375.eval x) else (bn573.eval x)) ≤ 66
  cases x 3 <;> first | exact bn573_le x | exact bn375_le x
theorem bn620_le (x : Nat → Bool) : (bn620.eval x) ≤ 66 := by
  change (if x 4 then (bn619.eval x) else (bn375.eval x)) ≤ 66
  cases x 4 <;> first | exact bn375_le x | exact bn619_le x
theorem bn621_le (x : Nat → Bool) : (bn621.eval x) ≤ 66 := by
  change (if x 5 then (bn620.eval x) else (bn375.eval x)) ≤ 66
  cases x 5 <;> first | exact bn375_le x | exact bn620_le x
theorem bn622_le (x : Nat → Bool) : (bn622.eval x) ≤ 66 := by
  change (if x 6 then (bn621.eval x) else (bn618.eval x)) ≤ 66
  cases x 6 <;> first | exact bn618_le x | exact bn621_le x
theorem bn623_le (x : Nat → Bool) : (bn623.eval x) ≤ 66 := by
  change (if x 7 then (bn622.eval x) else (bn615.eval x)) ≤ 66
  cases x 7 <;> first | exact bn615_le x | exact bn622_le x
theorem bn624_le (x : Nat → Bool) : (bn624.eval x) ≤ 66 := by
  change (if x 3 then (bn476.eval x) else (bn390.eval x)) ≤ 66
  cases x 3 <;> first | exact bn390_le x | exact bn476_le x
theorem bn625_le (x : Nat → Bool) : (bn625.eval x) ≤ 66 := by
  change (if x 4 then (bn390.eval x) else (bn624.eval x)) ≤ 66
  cases x 4 <;> first | exact bn624_le x | exact bn390_le x
theorem bn626_le (x : Nat → Bool) : (bn626.eval x) ≤ 66 := by
  change (if x 5 then (bn390.eval x) else (bn625.eval x)) ≤ 66
  cases x 5 <;> first | exact bn625_le x | exact bn390_le x
theorem bn627_le (x : Nat → Bool) : (bn627.eval x) ≤ 66 := by
  change (if x 4 then (bn400.eval x) else (bn603.eval x)) ≤ 66
  cases x 4 <;> first | exact bn603_le x | exact bn400_le x
theorem bn628_le (x : Nat → Bool) : (bn628.eval x) ≤ 66 := by
  change (if x 5 then (bn627.eval x) else (bn400.eval x)) ≤ 66
  cases x 5 <;> first | exact bn400_le x | exact bn627_le x
theorem bn629_le (x : Nat → Bool) : (bn629.eval x) ≤ 66 := by
  change (if x 6 then (bn628.eval x) else (bn626.eval x)) ≤ 66
  cases x 6 <;> first | exact bn626_le x | exact bn628_le x
theorem bn630_le (x : Nat → Bool) : (bn630.eval x) ≤ 66 := by
  change (if x 5 then (bn400.eval x) else (bn507.eval x)) ≤ 66
  cases x 5 <;> first | exact bn507_le x | exact bn400_le x
theorem bn631_le (x : Nat → Bool) : (bn631.eval x) ≤ 66 := by
  change (if x 1 then (bn404.eval x) else (bn412.eval x)) ≤ 66
  cases x 1 <;> first | exact bn412_le x | exact bn404_le x
theorem bn632_le (x : Nat → Bool) : (bn632.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn21.eval x)) ≤ 66
  cases x 0 <;> first | exact bn21_le x | exact bn0_le x
theorem bn633_le (x : Nat → Bool) : (bn633.eval x) ≤ 66 := by
  change (if x 1 then (bn632.eval x) else (bn406.eval x)) ≤ 66
  cases x 1 <;> first | exact bn406_le x | exact bn632_le x
theorem bn634_le (x : Nat → Bool) : (bn634.eval x) ≤ 66 := by
  change (if x 2 then (bn633.eval x) else (bn631.eval x)) ≤ 66
  cases x 2 <;> first | exact bn631_le x | exact bn633_le x
theorem bn635_le (x : Nat → Bool) : (bn635.eval x) ≤ 66 := by
  change (if x 1 then (bn404.eval x) else (bn561.eval x)) ≤ 66
  cases x 1 <;> first | exact bn561_le x | exact bn404_le x
theorem bn636_le (x : Nat → Bool) : (bn636.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn635.eval x)) ≤ 66
  cases x 2 <;> first | exact bn635_le x | exact bn408_le x
theorem bn637_le (x : Nat → Bool) : (bn637.eval x) ≤ 66 := by
  change (if x 3 then (bn636.eval x) else (bn634.eval x)) ≤ 66
  cases x 3 <;> first | exact bn634_le x | exact bn636_le x
theorem bn638_le (x : Nat → Bool) : (bn638.eval x) ≤ 66 := by
  change (if x 4 then (bn410.eval x) else (bn637.eval x)) ≤ 66
  cases x 4 <;> first | exact bn637_le x | exact bn410_le x
theorem bn639_le (x : Nat → Bool) : (bn639.eval x) ≤ 66 := by
  change (if x 0 then (bn0.eval x) else (bn48.eval x)) ≤ 66
  cases x 0 <;> first | exact bn48_le x | exact bn0_le x
theorem bn640_le (x : Nat → Bool) : (bn640.eval x) ≤ 66 := by
  change (if x 1 then (bn639.eval x) else (bn406.eval x)) ≤ 66
  cases x 1 <;> first | exact bn406_le x | exact bn639_le x
theorem bn641_le (x : Nat → Bool) : (bn641.eval x) ≤ 66 := by
  change (if x 2 then (bn640.eval x) else (bn404.eval x)) ≤ 66
  cases x 2 <;> first | exact bn404_le x | exact bn640_le x
theorem bn642_le (x : Nat → Bool) : (bn642.eval x) ≤ 66 := by
  change (if x 0 then (bn9.eval x) else (bn103.eval x)) ≤ 66
  cases x 0 <;> first | exact bn103_le x | exact bn9_le x
theorem bn643_le (x : Nat → Bool) : (bn643.eval x) ≤ 66 := by
  change (if x 1 then (bn404.eval x) else (bn642.eval x)) ≤ 66
  cases x 1 <;> first | exact bn642_le x | exact bn404_le x
theorem bn644_le (x : Nat → Bool) : (bn644.eval x) ≤ 66 := by
  change (if x 2 then (bn408.eval x) else (bn643.eval x)) ≤ 66
  cases x 2 <;> first | exact bn643_le x | exact bn408_le x
theorem bn645_le (x : Nat → Bool) : (bn645.eval x) ≤ 66 := by
  change (if x 3 then (bn644.eval x) else (bn641.eval x)) ≤ 66
  cases x 3 <;> first | exact bn641_le x | exact bn644_le x
theorem bn646_le (x : Nat → Bool) : (bn646.eval x) ≤ 66 := by
  change (if x 4 then (bn645.eval x) else (bn410.eval x)) ≤ 66
  cases x 4 <;> first | exact bn410_le x | exact bn645_le x
theorem bn647_le (x : Nat → Bool) : (bn647.eval x) ≤ 66 := by
  change (if x 5 then (bn646.eval x) else (bn638.eval x)) ≤ 66
  cases x 5 <;> first | exact bn638_le x | exact bn646_le x
theorem bn648_le (x : Nat → Bool) : (bn648.eval x) ≤ 66 := by
  change (if x 6 then (bn647.eval x) else (bn630.eval x)) ≤ 66
  cases x 6 <;> first | exact bn630_le x | exact bn647_le x
theorem bn649_le (x : Nat → Bool) : (bn649.eval x) ≤ 66 := by
  change (if x 7 then (bn648.eval x) else (bn629.eval x)) ≤ 66
  cases x 7 <;> first | exact bn629_le x | exact bn648_le x
theorem bn650_le (x : Nat → Bool) : (bn650.eval x) ≤ 66 := by
  change (if x 8 then (bn649.eval x) else (bn623.eval x)) ≤ 66
  cases x 8 <;> first | exact bn623_le x | exact bn649_le x
theorem bn651_le (x : Nat → Bool) : (bn651.eval x) ≤ 66 := by
  change (if x 9 then (bn650.eval x) else (bn608.eval x)) ≤ 66
  cases x 9 <;> first | exact bn608_le x | exact bn650_le x
theorem bn652_le (x : Nat → Bool) : (bn652.eval x) ≤ 66 := by
  change (if x 10 then (bn651.eval x) else (bn593.eval x)) ≤ 66
  cases x 10 <;> first | exact bn593_le x | exact bn651_le x
theorem bn653_le (x : Nat → Bool) : (bn653.eval x) ≤ 66 := by
  change (if x 11 then (bn652.eval x) else (bn520.eval x)) ≤ 66
  cases x 11 <;> first | exact bn520_le x | exact bn652_le x
theorem bn654_le (x : Nat → Bool) : (bn654.eval x) ≤ 66 := by
  change (if x 1 then (bn339.eval x) else (bn336.eval x)) ≤ 66
  cases x 1 <;> first | exact bn336_le x | exact bn339_le x
theorem bn655_le (x : Nat → Bool) : (bn655.eval x) ≤ 66 := by
  change (if x 1 then (bn340.eval x) else (bn337.eval x)) ≤ 66
  cases x 1 <;> first | exact bn337_le x | exact bn340_le x
theorem bn656_le (x : Nat → Bool) : (bn656.eval x) ≤ 66 := by
  change (if x 2 then (bn655.eval x) else (bn654.eval x)) ≤ 66
  cases x 2 <;> first | exact bn654_le x | exact bn655_le x
theorem bn657_le (x : Nat → Bool) : (bn657.eval x) ≤ 66 := by
  change (if x 1 then (bn133.eval x) else (bn337.eval x)) ≤ 66
  cases x 1 <;> first | exact bn337_le x | exact bn133_le x
theorem bn658_le (x : Nat → Bool) : (bn658.eval x) ≤ 66 := by
  change (if x 2 then (bn657.eval x) else (bn654.eval x)) ≤ 66
  cases x 2 <;> first | exact bn654_le x | exact bn657_le x
theorem bn659_le (x : Nat → Bool) : (bn659.eval x) ≤ 66 := by
  change (if x 3 then (bn658.eval x) else (bn656.eval x)) ≤ 66
  cases x 3 <;> first | exact bn656_le x | exact bn658_le x
theorem bn660_le (x : Nat → Bool) : (bn660.eval x) ≤ 66 := by
  change (if x 4 then (bn659.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn659_le x
theorem bn661_le (x : Nat → Bool) : (bn661.eval x) ≤ 66 := by
  change (if x 5 then (bn660.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn660_le x
theorem bn662_le (x : Nat → Bool) : (bn662.eval x) ≤ 66 := by
  change (if x 1 then (bn388.eval x) else (bn337.eval x)) ≤ 66
  cases x 1 <;> first | exact bn337_le x | exact bn388_le x
theorem bn663_le (x : Nat → Bool) : (bn663.eval x) ≤ 66 := by
  change (if x 2 then (bn662.eval x) else (bn654.eval x)) ≤ 66
  cases x 2 <;> first | exact bn654_le x | exact bn662_le x
theorem bn664_le (x : Nat → Bool) : (bn664.eval x) ≤ 66 := by
  change (if x 4 then (bn663.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn663_le x
theorem bn665_le (x : Nat → Bool) : (bn665.eval x) ≤ 66 := by
  change (if x 6 then (bn664.eval x) else (bn661.eval x)) ≤ 66
  cases x 6 <;> first | exact bn661_le x | exact bn664_le x
theorem bn666_le (x : Nat → Bool) : (bn666.eval x) ≤ 66 := by
  change (if x 4 then (bn662.eval x) else (bn663.eval x)) ≤ 66
  cases x 4 <;> first | exact bn663_le x | exact bn662_le x
theorem bn667_le (x : Nat → Bool) : (bn667.eval x) ≤ 66 := by
  change (if x 5 then (bn666.eval x) else (bn664.eval x)) ≤ 66
  cases x 5 <;> first | exact bn664_le x | exact bn666_le x
theorem bn668_le (x : Nat → Bool) : (bn668.eval x) ≤ 66 := by
  change (if x 1 then (bn388.eval x) else (bn543.eval x)) ≤ 66
  cases x 1 <;> first | exact bn543_le x | exact bn388_le x
theorem bn669_le (x : Nat → Bool) : (bn669.eval x) ≤ 66 := by
  change (if x 2 then (bn668.eval x) else (bn654.eval x)) ≤ 66
  cases x 2 <;> first | exact bn654_le x | exact bn668_le x
theorem bn670_le (x : Nat → Bool) : (bn670.eval x) ≤ 66 := by
  change (if x 3 then (bn663.eval x) else (bn669.eval x)) ≤ 66
  cases x 3 <;> first | exact bn669_le x | exact bn663_le x
theorem bn671_le (x : Nat → Bool) : (bn671.eval x) ≤ 66 := by
  change (if x 4 then (bn662.eval x) else (bn670.eval x)) ≤ 66
  cases x 4 <;> first | exact bn670_le x | exact bn662_le x
theorem bn672_le (x : Nat → Bool) : (bn672.eval x) ≤ 66 := by
  change (if x 5 then (bn666.eval x) else (bn671.eval x)) ≤ 66
  cases x 5 <;> first | exact bn671_le x | exact bn666_le x
theorem bn673_le (x : Nat → Bool) : (bn673.eval x) ≤ 66 := by
  change (if x 6 then (bn672.eval x) else (bn667.eval x)) ≤ 66
  cases x 6 <;> first | exact bn667_le x | exact bn672_le x
theorem bn674_le (x : Nat → Bool) : (bn674.eval x) ≤ 66 := by
  change (if x 7 then (bn673.eval x) else (bn665.eval x)) ≤ 66
  cases x 7 <;> first | exact bn665_le x | exact bn673_le x
theorem bn675_le (x : Nat → Bool) : (bn675.eval x) ≤ 66 := by
  change (if x 5 then (bn664.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn664_le x
theorem bn676_le (x : Nat → Bool) : (bn676.eval x) ≤ 66 := by
  change (if x 6 then (bn664.eval x) else (bn675.eval x)) ≤ 66
  cases x 6 <;> first | exact bn675_le x | exact bn664_le x
theorem bn677_le (x : Nat → Bool) : (bn677.eval x) ≤ 66 := by
  change (if x 3 then (bn663.eval x) else (bn658.eval x)) ≤ 66
  cases x 3 <;> first | exact bn658_le x | exact bn663_le x
theorem bn678_le (x : Nat → Bool) : (bn678.eval x) ≤ 66 := by
  change (if x 4 then (bn662.eval x) else (bn677.eval x)) ≤ 66
  cases x 4 <;> first | exact bn677_le x | exact bn662_le x
theorem bn679_le (x : Nat → Bool) : (bn679.eval x) ≤ 66 := by
  change (if x 5 then (bn666.eval x) else (bn678.eval x)) ≤ 66
  cases x 5 <;> first | exact bn678_le x | exact bn666_le x
theorem bn680_le (x : Nat → Bool) : (bn680.eval x) ≤ 66 := by
  change (if x 6 then (bn679.eval x) else (bn667.eval x)) ≤ 66
  cases x 6 <;> first | exact bn667_le x | exact bn679_le x
theorem bn681_le (x : Nat → Bool) : (bn681.eval x) ≤ 66 := by
  change (if x 7 then (bn680.eval x) else (bn676.eval x)) ≤ 66
  cases x 7 <;> first | exact bn676_le x | exact bn680_le x
theorem bn682_le (x : Nat → Bool) : (bn682.eval x) ≤ 66 := by
  change (if x 8 then (bn681.eval x) else (bn674.eval x)) ≤ 66
  cases x 8 <;> first | exact bn674_le x | exact bn681_le x
theorem bn683_le (x : Nat → Bool) : (bn683.eval x) ≤ 66 := by
  change (if x 1 then (bn351.eval x) else (bn348.eval x)) ≤ 66
  cases x 1 <;> first | exact bn348_le x | exact bn351_le x
theorem bn684_le (x : Nat → Bool) : (bn684.eval x) ≤ 66 := by
  change (if x 1 then (bn352.eval x) else (bn349.eval x)) ≤ 66
  cases x 1 <;> first | exact bn349_le x | exact bn352_le x
theorem bn685_le (x : Nat → Bool) : (bn685.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn683.eval x)) ≤ 66
  cases x 2 <;> first | exact bn683_le x | exact bn684_le x
theorem bn686_le (x : Nat → Bool) : (bn686.eval x) ≤ 66 := by
  change (if x 1 then (bn358.eval x) else (bn356.eval x)) ≤ 66
  cases x 1 <;> first | exact bn356_le x | exact bn358_le x
theorem bn687_le (x : Nat → Bool) : (bn687.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn686.eval x)) ≤ 66
  cases x 2 <;> first | exact bn686_le x | exact bn684_le x
theorem bn688_le (x : Nat → Bool) : (bn688.eval x) ≤ 66 := by
  change (if x 4 then (bn687.eval x) else (bn685.eval x)) ≤ 66
  cases x 4 <;> first | exact bn685_le x | exact bn687_le x
theorem bn689_le (x : Nat → Bool) : (bn689.eval x) ≤ 66 := by
  change (if x 5 then (bn688.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn688_le x
theorem bn690_le (x : Nat → Bool) : (bn690.eval x) ≤ 66 := by
  change (if x 1 then (bn351.eval x) else (bn425.eval x)) ≤ 66
  cases x 1 <;> first | exact bn425_le x | exact bn351_le x
theorem bn691_le (x : Nat → Bool) : (bn691.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn690.eval x)) ≤ 66
  cases x 2 <;> first | exact bn690_le x | exact bn684_le x
theorem bn692_le (x : Nat → Bool) : (bn692.eval x) ≤ 66 := by
  change (if x 3 then (bn691.eval x) else (bn685.eval x)) ≤ 66
  cases x 3 <;> first | exact bn685_le x | exact bn691_le x
theorem bn693_le (x : Nat → Bool) : (bn693.eval x) ≤ 66 := by
  change (if x 4 then (bn687.eval x) else (bn692.eval x)) ≤ 66
  cases x 4 <;> first | exact bn692_le x | exact bn687_le x
theorem bn694_le (x : Nat → Bool) : (bn694.eval x) ≤ 66 := by
  change (if x 1 then (bn430.eval x) else (bn349.eval x)) ≤ 66
  cases x 1 <;> first | exact bn349_le x | exact bn430_le x
theorem bn695_le (x : Nat → Bool) : (bn695.eval x) ≤ 66 := by
  change (if x 2 then (bn694.eval x) else (bn686.eval x)) ≤ 66
  cases x 2 <;> first | exact bn686_le x | exact bn694_le x
theorem bn696_le (x : Nat → Bool) : (bn696.eval x) ≤ 66 := by
  change (if x 1 then (bn433.eval x) else (bn349.eval x)) ≤ 66
  cases x 1 <;> first | exact bn349_le x | exact bn433_le x
theorem bn697_le (x : Nat → Bool) : (bn697.eval x) ≤ 66 := by
  change (if x 2 then (bn696.eval x) else (bn686.eval x)) ≤ 66
  cases x 2 <;> first | exact bn686_le x | exact bn696_le x
theorem bn698_le (x : Nat → Bool) : (bn698.eval x) ≤ 66 := by
  change (if x 3 then (bn697.eval x) else (bn695.eval x)) ≤ 66
  cases x 3 <;> first | exact bn695_le x | exact bn697_le x
theorem bn699_le (x : Nat → Bool) : (bn699.eval x) ≤ 66 := by
  change (if x 4 then (bn698.eval x) else (bn685.eval x)) ≤ 66
  cases x 4 <;> first | exact bn685_le x | exact bn698_le x
theorem bn700_le (x : Nat → Bool) : (bn700.eval x) ≤ 66 := by
  change (if x 5 then (bn699.eval x) else (bn693.eval x)) ≤ 66
  cases x 5 <;> first | exact bn693_le x | exact bn699_le x
theorem bn701_le (x : Nat → Bool) : (bn701.eval x) ≤ 66 := by
  change (if x 6 then (bn700.eval x) else (bn689.eval x)) ≤ 66
  cases x 6 <;> first | exact bn689_le x | exact bn700_le x
theorem bn702_le (x : Nat → Bool) : (bn702.eval x) ≤ 66 := by
  change (if x 1 then (bn351.eval x) else (bn440.eval x)) ≤ 66
  cases x 1 <;> first | exact bn440_le x | exact bn351_le x
theorem bn703_le (x : Nat → Bool) : (bn703.eval x) ≤ 66 := by
  change (if x 1 then (bn442.eval x) else (bn349.eval x)) ≤ 66
  cases x 1 <;> first | exact bn349_le x | exact bn442_le x
theorem bn704_le (x : Nat → Bool) : (bn704.eval x) ≤ 66 := by
  change (if x 2 then (bn703.eval x) else (bn702.eval x)) ≤ 66
  cases x 2 <;> first | exact bn702_le x | exact bn703_le x
theorem bn705_le (x : Nat → Bool) : (bn705.eval x) ≤ 66 := by
  change (if x 1 then (bn351.eval x) else (bn364.eval x)) ≤ 66
  cases x 1 <;> first | exact bn364_le x | exact bn351_le x
theorem bn706_le (x : Nat → Bool) : (bn706.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn705.eval x)) ≤ 66
  cases x 2 <;> first | exact bn705_le x | exact bn684_le x
theorem bn707_le (x : Nat → Bool) : (bn707.eval x) ≤ 66 := by
  change (if x 3 then (bn706.eval x) else (bn704.eval x)) ≤ 66
  cases x 3 <;> first | exact bn704_le x | exact bn706_le x
theorem bn708_le (x : Nat → Bool) : (bn708.eval x) ≤ 66 := by
  change (if x 1 then (bn358.eval x) else (bn525.eval x)) ≤ 66
  cases x 1 <;> first | exact bn525_le x | exact bn358_le x
theorem bn709_le (x : Nat → Bool) : (bn709.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn708.eval x)) ≤ 66
  cases x 2 <;> first | exact bn708_le x | exact bn684_le x
theorem bn710_le (x : Nat → Bool) : (bn710.eval x) ≤ 66 := by
  change (if x 4 then (bn709.eval x) else (bn707.eval x)) ≤ 66
  cases x 4 <;> first | exact bn707_le x | exact bn709_le x
theorem bn711_le (x : Nat → Bool) : (bn711.eval x) ≤ 66 := by
  change (if x 5 then (bn710.eval x) else (bn688.eval x)) ≤ 66
  cases x 5 <;> first | exact bn688_le x | exact bn710_le x
theorem bn712_le (x : Nat → Bool) : (bn712.eval x) ≤ 66 := by
  change (if x 1 then (bn352.eval x) else (bn549.eval x)) ≤ 66
  cases x 1 <;> first | exact bn549_le x | exact bn352_le x
theorem bn713_le (x : Nat → Bool) : (bn713.eval x) ≤ 66 := by
  change (if x 2 then (bn712.eval x) else (bn708.eval x)) ≤ 66
  cases x 2 <;> first | exact bn708_le x | exact bn712_le x
theorem bn714_le (x : Nat → Bool) : (bn714.eval x) ≤ 66 := by
  change (if x 3 then (bn709.eval x) else (bn713.eval x)) ≤ 66
  cases x 3 <;> first | exact bn713_le x | exact bn709_le x
theorem bn715_le (x : Nat → Bool) : (bn715.eval x) ≤ 66 := by
  change (if x 4 then (bn714.eval x) else (bn706.eval x)) ≤ 66
  cases x 4 <;> first | exact bn706_le x | exact bn714_le x
theorem bn716_le (x : Nat → Bool) : (bn716.eval x) ≤ 66 := by
  change (if x 4 then (bn709.eval x) else (bn706.eval x)) ≤ 66
  cases x 4 <;> first | exact bn706_le x | exact bn709_le x
theorem bn717_le (x : Nat → Bool) : (bn717.eval x) ≤ 66 := by
  change (if x 5 then (bn716.eval x) else (bn715.eval x)) ≤ 66
  cases x 5 <;> first | exact bn715_le x | exact bn716_le x
theorem bn718_le (x : Nat → Bool) : (bn718.eval x) ≤ 66 := by
  change (if x 6 then (bn717.eval x) else (bn711.eval x)) ≤ 66
  cases x 6 <;> first | exact bn711_le x | exact bn717_le x
theorem bn719_le (x : Nat → Bool) : (bn719.eval x) ≤ 66 := by
  change (if x 7 then (bn718.eval x) else (bn701.eval x)) ≤ 66
  cases x 7 <;> first | exact bn701_le x | exact bn718_le x
theorem bn720_le (x : Nat → Bool) : (bn720.eval x) ≤ 66 := by
  change (if x 6 then (bn688.eval x) else (bn689.eval x)) ≤ 66
  cases x 6 <;> first | exact bn689_le x | exact bn688_le x
theorem bn721_le (x : Nat → Bool) : (bn721.eval x) ≤ 66 := by
  change (if x 5 then (bn716.eval x) else (bn688.eval x)) ≤ 66
  cases x 5 <;> first | exact bn688_le x | exact bn716_le x
theorem bn722_le (x : Nat → Bool) : (bn722.eval x) ≤ 66 := by
  change (if x 2 then (bn696.eval x) else (bn708.eval x)) ≤ 66
  cases x 2 <;> first | exact bn708_le x | exact bn696_le x
theorem bn723_le (x : Nat → Bool) : (bn723.eval x) ≤ 66 := by
  change (if x 3 then (bn709.eval x) else (bn722.eval x)) ≤ 66
  cases x 3 <;> first | exact bn722_le x | exact bn709_le x
theorem bn724_le (x : Nat → Bool) : (bn724.eval x) ≤ 66 := by
  change (if x 4 then (bn723.eval x) else (bn706.eval x)) ≤ 66
  cases x 4 <;> first | exact bn706_le x | exact bn723_le x
theorem bn725_le (x : Nat → Bool) : (bn725.eval x) ≤ 66 := by
  change (if x 5 then (bn716.eval x) else (bn724.eval x)) ≤ 66
  cases x 5 <;> first | exact bn724_le x | exact bn716_le x
theorem bn726_le (x : Nat → Bool) : (bn726.eval x) ≤ 66 := by
  change (if x 6 then (bn725.eval x) else (bn721.eval x)) ≤ 66
  cases x 6 <;> first | exact bn721_le x | exact bn725_le x
theorem bn727_le (x : Nat → Bool) : (bn727.eval x) ≤ 66 := by
  change (if x 7 then (bn726.eval x) else (bn720.eval x)) ≤ 66
  cases x 7 <;> first | exact bn720_le x | exact bn726_le x
theorem bn728_le (x : Nat → Bool) : (bn728.eval x) ≤ 66 := by
  change (if x 8 then (bn727.eval x) else (bn719.eval x)) ≤ 66
  cases x 8 <;> first | exact bn719_le x | exact bn727_le x
theorem bn729_le (x : Nat → Bool) : (bn729.eval x) ≤ 66 := by
  change (if x 9 then (bn728.eval x) else (bn682.eval x)) ≤ 66
  cases x 9 <;> first | exact bn682_le x | exact bn728_le x
theorem bn730_le (x : Nat → Bool) : (bn730.eval x) ≤ 66 := by
  change (if x 1 then (bn387.eval x) else (bn385.eval x)) ≤ 66
  cases x 1 <;> first | exact bn385_le x | exact bn387_le x
theorem bn731_le (x : Nat → Bool) : (bn731.eval x) ≤ 66 := by
  change (if x 2 then (bn662.eval x) else (bn730.eval x)) ≤ 66
  cases x 2 <;> first | exact bn730_le x | exact bn662_le x
theorem bn732_le (x : Nat → Bool) : (bn732.eval x) ≤ 66 := by
  change (if x 4 then (bn731.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn731_le x
theorem bn733_le (x : Nat → Bool) : (bn733.eval x) ≤ 66 := by
  change (if x 5 then (bn732.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn732_le x
theorem bn734_le (x : Nat → Bool) : (bn734.eval x) ≤ 66 := by
  change (if x 6 then (bn732.eval x) else (bn733.eval x)) ≤ 66
  cases x 6 <;> first | exact bn733_le x | exact bn732_le x
theorem bn735_le (x : Nat → Bool) : (bn735.eval x) ≤ 66 := by
  change (if x 5 then (bn731.eval x) else (bn732.eval x)) ≤ 66
  cases x 5 <;> first | exact bn732_le x | exact bn731_le x
theorem bn736_le (x : Nat → Bool) : (bn736.eval x) ≤ 66 := by
  change (if x 2 then (bn668.eval x) else (bn730.eval x)) ≤ 66
  cases x 2 <;> first | exact bn730_le x | exact bn668_le x
theorem bn737_le (x : Nat → Bool) : (bn737.eval x) ≤ 66 := by
  change (if x 3 then (bn736.eval x) else (bn731.eval x)) ≤ 66
  cases x 3 <;> first | exact bn731_le x | exact bn736_le x
theorem bn738_le (x : Nat → Bool) : (bn738.eval x) ≤ 66 := by
  change (if x 4 then (bn731.eval x) else (bn737.eval x)) ≤ 66
  cases x 4 <;> first | exact bn737_le x | exact bn731_le x
theorem bn739_le (x : Nat → Bool) : (bn739.eval x) ≤ 66 := by
  change (if x 5 then (bn731.eval x) else (bn738.eval x)) ≤ 66
  cases x 5 <;> first | exact bn738_le x | exact bn731_le x
theorem bn740_le (x : Nat → Bool) : (bn740.eval x) ≤ 66 := by
  change (if x 6 then (bn739.eval x) else (bn735.eval x)) ≤ 66
  cases x 6 <;> first | exact bn735_le x | exact bn739_le x
theorem bn741_le (x : Nat → Bool) : (bn741.eval x) ≤ 66 := by
  change (if x 7 then (bn740.eval x) else (bn734.eval x)) ≤ 66
  cases x 7 <;> first | exact bn734_le x | exact bn740_le x
theorem bn742_le (x : Nat → Bool) : (bn742.eval x) ≤ 66 := by
  change (if x 2 then (bn655.eval x) else (bn730.eval x)) ≤ 66
  cases x 2 <;> first | exact bn730_le x | exact bn655_le x
theorem bn743_le (x : Nat → Bool) : (bn743.eval x) ≤ 66 := by
  change (if x 2 then (bn657.eval x) else (bn730.eval x)) ≤ 66
  cases x 2 <;> first | exact bn730_le x | exact bn657_le x
theorem bn744_le (x : Nat → Bool) : (bn744.eval x) ≤ 66 := by
  change (if x 3 then (bn743.eval x) else (bn742.eval x)) ≤ 66
  cases x 3 <;> first | exact bn742_le x | exact bn743_le x
theorem bn745_le (x : Nat → Bool) : (bn745.eval x) ≤ 66 := by
  change (if x 4 then (bn744.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn744_le x
theorem bn746_le (x : Nat → Bool) : (bn746.eval x) ≤ 66 := by
  change (if x 5 then (bn745.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn745_le x
theorem bn747_le (x : Nat → Bool) : (bn747.eval x) ≤ 66 := by
  change (if x 6 then (bn732.eval x) else (bn746.eval x)) ≤ 66
  cases x 6 <;> first | exact bn746_le x | exact bn732_le x
theorem bn748_le (x : Nat → Bool) : (bn748.eval x) ≤ 66 := by
  change (if x 3 then (bn743.eval x) else (bn731.eval x)) ≤ 66
  cases x 3 <;> first | exact bn731_le x | exact bn743_le x
theorem bn749_le (x : Nat → Bool) : (bn749.eval x) ≤ 66 := by
  change (if x 4 then (bn731.eval x) else (bn748.eval x)) ≤ 66
  cases x 4 <;> first | exact bn748_le x | exact bn731_le x
theorem bn750_le (x : Nat → Bool) : (bn750.eval x) ≤ 66 := by
  change (if x 5 then (bn731.eval x) else (bn749.eval x)) ≤ 66
  cases x 5 <;> first | exact bn749_le x | exact bn731_le x
theorem bn751_le (x : Nat → Bool) : (bn751.eval x) ≤ 66 := by
  change (if x 6 then (bn750.eval x) else (bn735.eval x)) ≤ 66
  cases x 6 <;> first | exact bn735_le x | exact bn750_le x
theorem bn752_le (x : Nat → Bool) : (bn752.eval x) ≤ 66 := by
  change (if x 7 then (bn751.eval x) else (bn747.eval x)) ≤ 66
  cases x 7 <;> first | exact bn747_le x | exact bn751_le x
theorem bn753_le (x : Nat → Bool) : (bn753.eval x) ≤ 66 := by
  change (if x 8 then (bn752.eval x) else (bn741.eval x)) ≤ 66
  cases x 8 <;> first | exact bn741_le x | exact bn752_le x
theorem bn754_le (x : Nat → Bool) : (bn754.eval x) ≤ 66 := by
  change (if x 1 then (bn394.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn394_le x
theorem bn755_le (x : Nat → Bool) : (bn755.eval x) ≤ 66 := by
  change (if x 2 then (bn754.eval x) else (bn683.eval x)) ≤ 66
  cases x 2 <;> first | exact bn683_le x | exact bn754_le x
theorem bn756_le (x : Nat → Bool) : (bn756.eval x) ≤ 66 := by
  change (if x 5 then (bn755.eval x) else (bn0.eval x)) ≤ 66
  cases x 5 <;> first | exact bn0_le x | exact bn755_le x
theorem bn757_le (x : Nat → Bool) : (bn757.eval x) ≤ 66 := by
  change (if x 6 then (bn755.eval x) else (bn756.eval x)) ≤ 66
  cases x 6 <;> first | exact bn756_le x | exact bn755_le x
theorem bn758_le (x : Nat → Bool) : (bn758.eval x) ≤ 66 := by
  change (if x 2 then (bn754.eval x) else (bn705.eval x)) ≤ 66
  cases x 2 <;> first | exact bn705_le x | exact bn754_le x
theorem bn759_le (x : Nat → Bool) : (bn759.eval x) ≤ 66 := by
  change (if x 5 then (bn758.eval x) else (bn755.eval x)) ≤ 66
  cases x 5 <;> first | exact bn755_le x | exact bn758_le x
theorem bn760_le (x : Nat → Bool) : (bn760.eval x) ≤ 66 := by
  change (if x 6 then (bn758.eval x) else (bn759.eval x)) ≤ 66
  cases x 6 <;> first | exact bn759_le x | exact bn758_le x
theorem bn761_le (x : Nat → Bool) : (bn761.eval x) ≤ 66 := by
  change (if x 7 then (bn760.eval x) else (bn757.eval x)) ≤ 66
  cases x 7 <;> first | exact bn757_le x | exact bn760_le x
theorem bn762_le (x : Nat → Bool) : (bn762.eval x) ≤ 66 := by
  change (if x 2 then (bn754.eval x) else (bn690.eval x)) ≤ 66
  cases x 2 <;> first | exact bn690_le x | exact bn754_le x
theorem bn763_le (x : Nat → Bool) : (bn763.eval x) ≤ 66 := by
  change (if x 3 then (bn762.eval x) else (bn755.eval x)) ≤ 66
  cases x 3 <;> first | exact bn755_le x | exact bn762_le x
theorem bn764_le (x : Nat → Bool) : (bn764.eval x) ≤ 66 := by
  change (if x 4 then (bn755.eval x) else (bn763.eval x)) ≤ 66
  cases x 4 <;> first | exact bn763_le x | exact bn755_le x
theorem bn765_le (x : Nat → Bool) : (bn765.eval x) ≤ 66 := by
  change (if x 1 then (bn266.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn266_le x
theorem bn766_le (x : Nat → Bool) : (bn766.eval x) ≤ 66 := by
  change (if x 2 then (bn765.eval x) else (bn683.eval x)) ≤ 66
  cases x 2 <;> first | exact bn683_le x | exact bn765_le x
theorem bn767_le (x : Nat → Bool) : (bn767.eval x) ≤ 66 := by
  change (if x 3 then (bn766.eval x) else (bn755.eval x)) ≤ 66
  cases x 3 <;> first | exact bn755_le x | exact bn766_le x
theorem bn768_le (x : Nat → Bool) : (bn768.eval x) ≤ 66 := by
  change (if x 4 then (bn767.eval x) else (bn755.eval x)) ≤ 66
  cases x 4 <;> first | exact bn755_le x | exact bn767_le x
theorem bn769_le (x : Nat → Bool) : (bn769.eval x) ≤ 66 := by
  change (if x 5 then (bn768.eval x) else (bn764.eval x)) ≤ 66
  cases x 5 <;> first | exact bn764_le x | exact bn768_le x
theorem bn770_le (x : Nat → Bool) : (bn770.eval x) ≤ 66 := by
  change (if x 6 then (bn769.eval x) else (bn756.eval x)) ≤ 66
  cases x 6 <;> first | exact bn756_le x | exact bn769_le x
theorem bn771_le (x : Nat → Bool) : (bn771.eval x) ≤ 66 := by
  change (if x 1 then (bn248.eval x) else (bn371.eval x)) ≤ 66
  cases x 1 <;> first | exact bn371_le x | exact bn248_le x
theorem bn772_le (x : Nat → Bool) : (bn772.eval x) ≤ 66 := by
  change (if x 2 then (bn771.eval x) else (bn702.eval x)) ≤ 66
  cases x 2 <;> first | exact bn702_le x | exact bn771_le x
theorem bn773_le (x : Nat → Bool) : (bn773.eval x) ≤ 66 := by
  change (if x 3 then (bn772.eval x) else (bn758.eval x)) ≤ 66
  cases x 3 <;> first | exact bn758_le x | exact bn772_le x
theorem bn774_le (x : Nat → Bool) : (bn774.eval x) ≤ 66 := by
  change (if x 4 then (bn758.eval x) else (bn773.eval x)) ≤ 66
  cases x 4 <;> first | exact bn773_le x | exact bn758_le x
theorem bn775_le (x : Nat → Bool) : (bn775.eval x) ≤ 66 := by
  change (if x 5 then (bn774.eval x) else (bn755.eval x)) ≤ 66
  cases x 5 <;> first | exact bn755_le x | exact bn774_le x
theorem bn776_le (x : Nat → Bool) : (bn776.eval x) ≤ 66 := by
  change (if x 2 then (bn765.eval x) else (bn705.eval x)) ≤ 66
  cases x 2 <;> first | exact bn705_le x | exact bn765_le x
theorem bn777_le (x : Nat → Bool) : (bn777.eval x) ≤ 66 := by
  change (if x 3 then (bn776.eval x) else (bn758.eval x)) ≤ 66
  cases x 3 <;> first | exact bn758_le x | exact bn776_le x
theorem bn778_le (x : Nat → Bool) : (bn778.eval x) ≤ 66 := by
  change (if x 4 then (bn777.eval x) else (bn758.eval x)) ≤ 66
  cases x 4 <;> first | exact bn758_le x | exact bn777_le x
theorem bn779_le (x : Nat → Bool) : (bn779.eval x) ≤ 66 := by
  change (if x 5 then (bn758.eval x) else (bn778.eval x)) ≤ 66
  cases x 5 <;> first | exact bn778_le x | exact bn758_le x
theorem bn780_le (x : Nat → Bool) : (bn780.eval x) ≤ 66 := by
  change (if x 6 then (bn779.eval x) else (bn775.eval x)) ≤ 66
  cases x 6 <;> first | exact bn775_le x | exact bn779_le x
theorem bn781_le (x : Nat → Bool) : (bn781.eval x) ≤ 66 := by
  change (if x 7 then (bn780.eval x) else (bn770.eval x)) ≤ 66
  cases x 7 <;> first | exact bn770_le x | exact bn780_le x
theorem bn782_le (x : Nat → Bool) : (bn782.eval x) ≤ 66 := by
  change (if x 8 then (bn781.eval x) else (bn761.eval x)) ≤ 66
  cases x 8 <;> first | exact bn761_le x | exact bn781_le x
theorem bn783_le (x : Nat → Bool) : (bn783.eval x) ≤ 66 := by
  change (if x 9 then (bn782.eval x) else (bn753.eval x)) ≤ 66
  cases x 9 <;> first | exact bn753_le x | exact bn782_le x
theorem bn784_le (x : Nat → Bool) : (bn784.eval x) ≤ 66 := by
  change (if x 10 then (bn783.eval x) else (bn729.eval x)) ≤ 66
  cases x 10 <;> first | exact bn729_le x | exact bn783_le x
theorem bn785_le (x : Nat → Bool) : (bn785.eval x) ≤ 66 := by
  change (if x 4 then (bn685.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn685_le x
theorem bn786_le (x : Nat → Bool) : (bn786.eval x) ≤ 66 := by
  change (if x 4 then (bn706.eval x) else (bn685.eval x)) ≤ 66
  cases x 4 <;> first | exact bn685_le x | exact bn706_le x
theorem bn787_le (x : Nat → Bool) : (bn787.eval x) ≤ 66 := by
  change (if x 5 then (bn786.eval x) else (bn785.eval x)) ≤ 66
  cases x 5 <;> first | exact bn785_le x | exact bn786_le x
theorem bn788_le (x : Nat → Bool) : (bn788.eval x) ≤ 66 := by
  change (if x 4 then (bn707.eval x) else (bn685.eval x)) ≤ 66
  cases x 4 <;> first | exact bn685_le x | exact bn707_le x
theorem bn789_le (x : Nat → Bool) : (bn789.eval x) ≤ 66 := by
  change (if x 5 then (bn786.eval x) else (bn788.eval x)) ≤ 66
  cases x 5 <;> first | exact bn788_le x | exact bn786_le x
theorem bn790_le (x : Nat → Bool) : (bn790.eval x) ≤ 66 := by
  change (if x 6 then (bn789.eval x) else (bn787.eval x)) ≤ 66
  cases x 6 <;> first | exact bn787_le x | exact bn789_le x
theorem bn791_le (x : Nat → Bool) : (bn791.eval x) ≤ 66 := by
  change (if x 4 then (bn687.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn687_le x
theorem bn792_le (x : Nat → Bool) : (bn792.eval x) ≤ 66 := by
  change (if x 2 then (bn694.eval x) else (bn708.eval x)) ≤ 66
  cases x 2 <;> first | exact bn708_le x | exact bn694_le x
theorem bn793_le (x : Nat → Bool) : (bn793.eval x) ≤ 66 := by
  change (if x 3 then (bn722.eval x) else (bn792.eval x)) ≤ 66
  cases x 3 <;> first | exact bn792_le x | exact bn722_le x
theorem bn794_le (x : Nat → Bool) : (bn794.eval x) ≤ 66 := by
  change (if x 4 then (bn793.eval x) else (bn687.eval x)) ≤ 66
  cases x 4 <;> first | exact bn687_le x | exact bn793_le x
theorem bn795_le (x : Nat → Bool) : (bn795.eval x) ≤ 66 := by
  change (if x 5 then (bn794.eval x) else (bn791.eval x)) ≤ 66
  cases x 5 <;> first | exact bn791_le x | exact bn794_le x
theorem bn796_le (x : Nat → Bool) : (bn796.eval x) ≤ 66 := by
  change (if x 4 then (bn709.eval x) else (bn687.eval x)) ≤ 66
  cases x 4 <;> first | exact bn687_le x | exact bn709_le x
theorem bn797_le (x : Nat → Bool) : (bn797.eval x) ≤ 66 := by
  change (if x 2 then (bn712.eval x) else (bn686.eval x)) ≤ 66
  cases x 2 <;> first | exact bn686_le x | exact bn712_le x
theorem bn798_le (x : Nat → Bool) : (bn798.eval x) ≤ 66 := by
  change (if x 3 then (bn687.eval x) else (bn797.eval x)) ≤ 66
  cases x 3 <;> first | exact bn797_le x | exact bn687_le x
theorem bn799_le (x : Nat → Bool) : (bn799.eval x) ≤ 66 := by
  change (if x 4 then (bn709.eval x) else (bn798.eval x)) ≤ 66
  cases x 4 <;> first | exact bn798_le x | exact bn709_le x
theorem bn800_le (x : Nat → Bool) : (bn800.eval x) ≤ 66 := by
  change (if x 5 then (bn799.eval x) else (bn796.eval x)) ≤ 66
  cases x 5 <;> first | exact bn796_le x | exact bn799_le x
theorem bn801_le (x : Nat → Bool) : (bn801.eval x) ≤ 66 := by
  change (if x 6 then (bn800.eval x) else (bn795.eval x)) ≤ 66
  cases x 6 <;> first | exact bn795_le x | exact bn800_le x
theorem bn802_le (x : Nat → Bool) : (bn802.eval x) ≤ 66 := by
  change (if x 7 then (bn801.eval x) else (bn790.eval x)) ≤ 66
  cases x 7 <;> first | exact bn790_le x | exact bn801_le x
theorem bn803_le (x : Nat → Bool) : (bn803.eval x) ≤ 66 := by
  change (if x 1 then (bn460.eval x) else (bn348.eval x)) ≤ 66
  cases x 1 <;> first | exact bn348_le x | exact bn460_le x
theorem bn804_le (x : Nat → Bool) : (bn804.eval x) ≤ 66 := by
  change (if x 2 then (bn684.eval x) else (bn803.eval x)) ≤ 66
  cases x 2 <;> first | exact bn803_le x | exact bn684_le x
theorem bn805_le (x : Nat → Bool) : (bn805.eval x) ≤ 66 := by
  change (if x 3 then (bn685.eval x) else (bn804.eval x)) ≤ 66
  cases x 3 <;> first | exact bn804_le x | exact bn685_le x
theorem bn806_le (x : Nat → Bool) : (bn806.eval x) ≤ 66 := by
  change (if x 4 then (bn706.eval x) else (bn805.eval x)) ≤ 66
  cases x 4 <;> first | exact bn805_le x | exact bn706_le x
theorem bn807_le (x : Nat → Bool) : (bn807.eval x) ≤ 66 := by
  change (if x 5 then (bn806.eval x) else (bn785.eval x)) ≤ 66
  cases x 5 <;> first | exact bn785_le x | exact bn806_le x
theorem bn808_le (x : Nat → Bool) : (bn808.eval x) ≤ 66 := by
  change (if x 6 then (bn786.eval x) else (bn807.eval x)) ≤ 66
  cases x 6 <;> first | exact bn807_le x | exact bn786_le x
theorem bn809_le (x : Nat → Bool) : (bn809.eval x) ≤ 66 := by
  change (if x 5 then (bn796.eval x) else (bn791.eval x)) ≤ 66
  cases x 5 <;> first | exact bn791_le x | exact bn796_le x
theorem bn810_le (x : Nat → Bool) : (bn810.eval x) ≤ 66 := by
  change (if x 3 then (bn687.eval x) else (bn697.eval x)) ≤ 66
  cases x 3 <;> first | exact bn697_le x | exact bn687_le x
theorem bn811_le (x : Nat → Bool) : (bn811.eval x) ≤ 66 := by
  change (if x 4 then (bn709.eval x) else (bn810.eval x)) ≤ 66
  cases x 4 <;> first | exact bn810_le x | exact bn709_le x
theorem bn812_le (x : Nat → Bool) : (bn812.eval x) ≤ 66 := by
  change (if x 5 then (bn811.eval x) else (bn796.eval x)) ≤ 66
  cases x 5 <;> first | exact bn796_le x | exact bn811_le x
theorem bn813_le (x : Nat → Bool) : (bn813.eval x) ≤ 66 := by
  change (if x 6 then (bn812.eval x) else (bn809.eval x)) ≤ 66
  cases x 6 <;> first | exact bn809_le x | exact bn812_le x
theorem bn814_le (x : Nat → Bool) : (bn814.eval x) ≤ 66 := by
  change (if x 7 then (bn813.eval x) else (bn808.eval x)) ≤ 66
  cases x 7 <;> first | exact bn808_le x | exact bn813_le x
theorem bn815_le (x : Nat → Bool) : (bn815.eval x) ≤ 66 := by
  change (if x 8 then (bn814.eval x) else (bn802.eval x)) ≤ 66
  cases x 8 <;> first | exact bn802_le x | exact bn814_le x
theorem bn816_le (x : Nat → Bool) : (bn816.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn29.eval x)) ≤ 66
  cases x 1 <;> first | exact bn29_le x | exact bn371_le x
theorem bn817_le (x : Nat → Bool) : (bn817.eval x) ≤ 66 := by
  change (if x 1 then (bn372.eval x) else (bn369.eval x)) ≤ 66
  cases x 1 <;> first | exact bn369_le x | exact bn372_le x
theorem bn818_le (x : Nat → Bool) : (bn818.eval x) ≤ 66 := by
  change (if x 2 then (bn817.eval x) else (bn816.eval x)) ≤ 66
  cases x 2 <;> first | exact bn816_le x | exact bn817_le x
theorem bn819_le (x : Nat → Bool) : (bn819.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn369.eval x)) ≤ 66
  cases x 1 <;> first | exact bn369_le x | exact bn371_le x
theorem bn820_le (x : Nat → Bool) : (bn820.eval x) ≤ 66 := by
  change (if x 2 then (bn817.eval x) else (bn819.eval x)) ≤ 66
  cases x 2 <;> first | exact bn819_le x | exact bn817_le x
theorem bn821_le (x : Nat → Bool) : (bn821.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn377.eval x)) ≤ 66
  cases x 1 <;> first | exact bn377_le x | exact bn371_le x
theorem bn822_le (x : Nat → Bool) : (bn822.eval x) ≤ 66 := by
  change (if x 2 then (bn817.eval x) else (bn821.eval x)) ≤ 66
  cases x 2 <;> first | exact bn821_le x | exact bn817_le x
theorem bn823_le (x : Nat → Bool) : (bn823.eval x) ≤ 66 := by
  change (if x 3 then (bn820.eval x) else (bn822.eval x)) ≤ 66
  cases x 3 <;> first | exact bn822_le x | exact bn820_le x
theorem bn824_le (x : Nat → Bool) : (bn824.eval x) ≤ 66 := by
  change (if x 4 then (bn823.eval x) else (bn820.eval x)) ≤ 66
  cases x 4 <;> first | exact bn820_le x | exact bn823_le x
theorem bn825_le (x : Nat → Bool) : (bn825.eval x) ≤ 66 := by
  change (if x 5 then (bn824.eval x) else (bn818.eval x)) ≤ 66
  cases x 5 <;> first | exact bn818_le x | exact bn824_le x
theorem bn826_le (x : Nat → Bool) : (bn826.eval x) ≤ 66 := by
  change (if x 6 then (bn820.eval x) else (bn825.eval x)) ≤ 66
  cases x 6 <;> first | exact bn825_le x | exact bn820_le x
theorem bn827_le (x : Nat → Bool) : (bn827.eval x) ≤ 66 := by
  change (if x 5 then (bn820.eval x) else (bn818.eval x)) ≤ 66
  cases x 5 <;> first | exact bn818_le x | exact bn820_le x
theorem bn828_le (x : Nat → Bool) : (bn828.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn561.eval x)) ≤ 66
  cases x 1 <;> first | exact bn561_le x | exact bn371_le x
theorem bn829_le (x : Nat → Bool) : (bn829.eval x) ≤ 66 := by
  change (if x 2 then (bn817.eval x) else (bn828.eval x)) ≤ 66
  cases x 2 <;> first | exact bn828_le x | exact bn817_le x
theorem bn830_le (x : Nat → Bool) : (bn830.eval x) ≤ 66 := by
  change (if x 3 then (bn829.eval x) else (bn822.eval x)) ≤ 66
  cases x 3 <;> first | exact bn822_le x | exact bn829_le x
theorem bn831_le (x : Nat → Bool) : (bn831.eval x) ≤ 66 := by
  change (if x 4 then (bn820.eval x) else (bn830.eval x)) ≤ 66
  cases x 4 <;> first | exact bn830_le x | exact bn820_le x
theorem bn832_le (x : Nat → Bool) : (bn832.eval x) ≤ 66 := by
  change (if x 1 then (bn371.eval x) else (bn186.eval x)) ≤ 66
  cases x 1 <;> first | exact bn186_le x | exact bn371_le x
theorem bn833_le (x : Nat → Bool) : (bn833.eval x) ≤ 66 := by
  change (if x 1 then (bn568.eval x) else (bn566.eval x)) ≤ 66
  cases x 1 <;> first | exact bn566_le x | exact bn568_le x
theorem bn834_le (x : Nat → Bool) : (bn834.eval x) ≤ 66 := by
  change (if x 2 then (bn833.eval x) else (bn832.eval x)) ≤ 66
  cases x 2 <;> first | exact bn832_le x | exact bn833_le x
theorem bn835_le (x : Nat → Bool) : (bn835.eval x) ≤ 66 := by
  change (if x 1 then (bn571.eval x) else (bn369.eval x)) ≤ 66
  cases x 1 <;> first | exact bn369_le x | exact bn571_le x
theorem bn836_le (x : Nat → Bool) : (bn836.eval x) ≤ 66 := by
  change (if x 2 then (bn835.eval x) else (bn819.eval x)) ≤ 66
  cases x 2 <;> first | exact bn819_le x | exact bn835_le x
theorem bn837_le (x : Nat → Bool) : (bn837.eval x) ≤ 66 := by
  change (if x 3 then (bn836.eval x) else (bn834.eval x)) ≤ 66
  cases x 3 <;> first | exact bn834_le x | exact bn836_le x
theorem bn838_le (x : Nat → Bool) : (bn838.eval x) ≤ 66 := by
  change (if x 4 then (bn837.eval x) else (bn820.eval x)) ≤ 66
  cases x 4 <;> first | exact bn820_le x | exact bn837_le x
theorem bn839_le (x : Nat → Bool) : (bn839.eval x) ≤ 66 := by
  change (if x 5 then (bn838.eval x) else (bn831.eval x)) ≤ 66
  cases x 5 <;> first | exact bn831_le x | exact bn838_le x
theorem bn840_le (x : Nat → Bool) : (bn840.eval x) ≤ 66 := by
  change (if x 6 then (bn839.eval x) else (bn827.eval x)) ≤ 66
  cases x 6 <;> first | exact bn827_le x | exact bn839_le x
theorem bn841_le (x : Nat → Bool) : (bn841.eval x) ≤ 66 := by
  change (if x 7 then (bn840.eval x) else (bn826.eval x)) ≤ 66
  cases x 7 <;> first | exact bn826_le x | exact bn840_le x
theorem bn842_le (x : Nat → Bool) : (bn842.eval x) ≤ 66 := by
  change (if x 1 then (bn163.eval x) else (bn369.eval x)) ≤ 66
  cases x 1 <;> first | exact bn369_le x | exact bn163_le x
theorem bn843_le (x : Nat → Bool) : (bn843.eval x) ≤ 66 := by
  change (if x 2 then (bn817.eval x) else (bn842.eval x)) ≤ 66
  cases x 2 <;> first | exact bn842_le x | exact bn817_le x
theorem bn844_le (x : Nat → Bool) : (bn844.eval x) ≤ 66 := by
  change (if x 3 then (bn820.eval x) else (bn843.eval x)) ≤ 66
  cases x 3 <;> first | exact bn843_le x | exact bn820_le x
theorem bn845_le (x : Nat → Bool) : (bn845.eval x) ≤ 66 := by
  change (if x 4 then (bn844.eval x) else (bn820.eval x)) ≤ 66
  cases x 4 <;> first | exact bn820_le x | exact bn844_le x
theorem bn846_le (x : Nat → Bool) : (bn846.eval x) ≤ 66 := by
  change (if x 5 then (bn845.eval x) else (bn818.eval x)) ≤ 66
  cases x 5 <;> first | exact bn818_le x | exact bn845_le x
theorem bn847_le (x : Nat → Bool) : (bn847.eval x) ≤ 66 := by
  change (if x 6 then (bn820.eval x) else (bn846.eval x)) ≤ 66
  cases x 6 <;> first | exact bn846_le x | exact bn820_le x
theorem bn848_le (x : Nat → Bool) : (bn848.eval x) ≤ 66 := by
  change (if x 3 then (bn820.eval x) else (bn836.eval x)) ≤ 66
  cases x 3 <;> first | exact bn836_le x | exact bn820_le x
theorem bn849_le (x : Nat → Bool) : (bn849.eval x) ≤ 66 := by
  change (if x 4 then (bn848.eval x) else (bn820.eval x)) ≤ 66
  cases x 4 <;> first | exact bn820_le x | exact bn848_le x
theorem bn850_le (x : Nat → Bool) : (bn850.eval x) ≤ 66 := by
  change (if x 5 then (bn849.eval x) else (bn820.eval x)) ≤ 66
  cases x 5 <;> first | exact bn820_le x | exact bn849_le x
theorem bn851_le (x : Nat → Bool) : (bn851.eval x) ≤ 66 := by
  change (if x 6 then (bn850.eval x) else (bn827.eval x)) ≤ 66
  cases x 6 <;> first | exact bn827_le x | exact bn850_le x
theorem bn852_le (x : Nat → Bool) : (bn852.eval x) ≤ 66 := by
  change (if x 7 then (bn851.eval x) else (bn847.eval x)) ≤ 66
  cases x 7 <;> first | exact bn847_le x | exact bn851_le x
theorem bn853_le (x : Nat → Bool) : (bn853.eval x) ≤ 66 := by
  change (if x 8 then (bn852.eval x) else (bn841.eval x)) ≤ 66
  cases x 8 <;> first | exact bn841_le x | exact bn852_le x
theorem bn854_le (x : Nat → Bool) : (bn854.eval x) ≤ 66 := by
  change (if x 9 then (bn853.eval x) else (bn815.eval x)) ≤ 66
  cases x 9 <;> first | exact bn815_le x | exact bn853_le x
theorem bn855_le (x : Nat → Bool) : (bn855.eval x) ≤ 66 := by
  change (if x 4 then (bn755.eval x) else (bn0.eval x)) ≤ 66
  cases x 4 <;> first | exact bn0_le x | exact bn755_le x
theorem bn856_le (x : Nat → Bool) : (bn856.eval x) ≤ 66 := by
  change (if x 4 then (bn758.eval x) else (bn755.eval x)) ≤ 66
  cases x 4 <;> first | exact bn755_le x | exact bn758_le x
theorem bn857_le (x : Nat → Bool) : (bn857.eval x) ≤ 66 := by
  change (if x 5 then (bn856.eval x) else (bn855.eval x)) ≤ 66
  cases x 5 <;> first | exact bn855_le x | exact bn856_le x
theorem bn858_le (x : Nat → Bool) : (bn858.eval x) ≤ 66 := by
  change (if x 6 then (bn856.eval x) else (bn857.eval x)) ≤ 66
  cases x 6 <;> first | exact bn857_le x | exact bn856_le x
theorem bn859_le (x : Nat → Bool) : (bn859.eval x) ≤ 66 := by
  change (if x 2 then (bn754.eval x) else (bn803.eval x)) ≤ 66
  cases x 2 <;> first | exact bn803_le x | exact bn754_le x
theorem bn860_le (x : Nat → Bool) : (bn860.eval x) ≤ 66 := by
  change (if x 3 then (bn859.eval x) else (bn755.eval x)) ≤ 66
  cases x 3 <;> first | exact bn755_le x | exact bn859_le x
theorem bn861_le (x : Nat → Bool) : (bn861.eval x) ≤ 66 := by
  change (if x 4 then (bn758.eval x) else (bn860.eval x)) ≤ 66
  cases x 4 <;> first | exact bn860_le x | exact bn758_le x
theorem bn862_le (x : Nat → Bool) : (bn862.eval x) ≤ 66 := by
  change (if x 5 then (bn861.eval x) else (bn855.eval x)) ≤ 66
  cases x 5 <;> first | exact bn855_le x | exact bn861_le x
theorem bn863_le (x : Nat → Bool) : (bn863.eval x) ≤ 66 := by
  change (if x 4 then (bn773.eval x) else (bn755.eval x)) ≤ 66
  cases x 4 <;> first | exact bn755_le x | exact bn773_le x
theorem bn864_le (x : Nat → Bool) : (bn864.eval x) ≤ 66 := by
  change (if x 5 then (bn856.eval x) else (bn863.eval x)) ≤ 66
  cases x 5 <;> first | exact bn863_le x | exact bn856_le x
theorem bn865_le (x : Nat → Bool) : (bn865.eval x) ≤ 66 := by
  change (if x 6 then (bn864.eval x) else (bn862.eval x)) ≤ 66
  cases x 6 <;> first | exact bn862_le x | exact bn864_le x
theorem bn866_le (x : Nat → Bool) : (bn866.eval x) ≤ 66 := by
  change (if x 4 then (bn777.eval x) else (bn755.eval x)) ≤ 66
  cases x 4 <;> first | exact bn755_le x | exact bn777_le x
theorem bn867_le (x : Nat → Bool) : (bn867.eval x) ≤ 66 := by
  change (if x 5 then (bn866.eval x) else (bn855.eval x)) ≤ 66
  cases x 5 <;> first | exact bn855_le x | exact bn866_le x
theorem bn868_le (x : Nat → Bool) : (bn868.eval x) ≤ 66 := by
  change (if x 4 then (bn758.eval x) else (bn767.eval x)) ≤ 66
  cases x 4 <;> first | exact bn767_le x | exact bn758_le x
theorem bn869_le (x : Nat → Bool) : (bn869.eval x) ≤ 66 := by
  change (if x 5 then (bn868.eval x) else (bn856.eval x)) ≤ 66
  cases x 5 <;> first | exact bn856_le x | exact bn868_le x
theorem bn870_le (x : Nat → Bool) : (bn870.eval x) ≤ 66 := by
  change (if x 6 then (bn869.eval x) else (bn867.eval x)) ≤ 66
  cases x 6 <;> first | exact bn867_le x | exact bn869_le x
theorem bn871_le (x : Nat → Bool) : (bn871.eval x) ≤ 66 := by
  change (if x 7 then (bn870.eval x) else (bn865.eval x)) ≤ 66
  cases x 7 <;> first | exact bn865_le x | exact bn870_le x
theorem bn872_le (x : Nat → Bool) : (bn872.eval x) ≤ 66 := by
  change (if x 8 then (bn871.eval x) else (bn858.eval x)) ≤ 66
  cases x 8 <;> first | exact bn858_le x | exact bn871_le x
theorem bn873_le (x : Nat → Bool) : (bn873.eval x) ≤ 66 := by
  change (if x 1 then (bn406.eval x) else (bn403.eval x)) ≤ 66
  cases x 1 <;> first | exact bn403_le x | exact bn406_le x
theorem bn874_le (x : Nat → Bool) : (bn874.eval x) ≤ 66 := by
  change (if x 1 then (bn407.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn407_le x
theorem bn875_le (x : Nat → Bool) : (bn875.eval x) ≤ 66 := by
  change (if x 2 then (bn874.eval x) else (bn873.eval x)) ≤ 66
  cases x 2 <;> first | exact bn873_le x | exact bn874_le x
theorem bn876_le (x : Nat → Bool) : (bn876.eval x) ≤ 66 := by
  change (if x 1 then (bn406.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn406_le x
theorem bn877_le (x : Nat → Bool) : (bn877.eval x) ≤ 66 := by
  change (if x 2 then (bn874.eval x) else (bn876.eval x)) ≤ 66
  cases x 2 <;> first | exact bn876_le x | exact bn874_le x
theorem bn878_le (x : Nat → Bool) : (bn878.eval x) ≤ 66 := by
  change (if x 1 then (bn406.eval x) else (bn412.eval x)) ≤ 66
  cases x 1 <;> first | exact bn412_le x | exact bn406_le x
theorem bn879_le (x : Nat → Bool) : (bn879.eval x) ≤ 66 := by
  change (if x 1 then (bn407.eval x) else (bn413.eval x)) ≤ 66
  cases x 1 <;> first | exact bn413_le x | exact bn407_le x
theorem bn880_le (x : Nat → Bool) : (bn880.eval x) ≤ 66 := by
  change (if x 2 then (bn879.eval x) else (bn878.eval x)) ≤ 66
  cases x 2 <;> first | exact bn878_le x | exact bn879_le x
theorem bn881_le (x : Nat → Bool) : (bn881.eval x) ≤ 66 := by
  change (if x 3 then (bn880.eval x) else (bn877.eval x)) ≤ 66
  cases x 3 <;> first | exact bn877_le x | exact bn880_le x
theorem bn882_le (x : Nat → Bool) : (bn882.eval x) ≤ 66 := by
  change (if x 4 then (bn881.eval x) else (bn877.eval x)) ≤ 66
  cases x 4 <;> first | exact bn877_le x | exact bn881_le x
theorem bn883_le (x : Nat → Bool) : (bn883.eval x) ≤ 66 := by
  change (if x 5 then (bn882.eval x) else (bn875.eval x)) ≤ 66
  cases x 5 <;> first | exact bn875_le x | exact bn882_le x
theorem bn884_le (x : Nat → Bool) : (bn884.eval x) ≤ 66 := by
  change (if x 6 then (bn877.eval x) else (bn883.eval x)) ≤ 66
  cases x 6 <;> first | exact bn883_le x | exact bn877_le x
theorem bn885_le (x : Nat → Bool) : (bn885.eval x) ≤ 66 := by
  change (if x 5 then (bn877.eval x) else (bn875.eval x)) ≤ 66
  cases x 5 <;> first | exact bn875_le x | exact bn877_le x
theorem bn886_le (x : Nat → Bool) : (bn886.eval x) ≤ 66 := by
  change (if x 1 then (bn407.eval x) else (bn566.eval x)) ≤ 66
  cases x 1 <;> first | exact bn566_le x | exact bn407_le x
theorem bn887_le (x : Nat → Bool) : (bn887.eval x) ≤ 66 := by
  change (if x 2 then (bn886.eval x) else (bn876.eval x)) ≤ 66
  cases x 2 <;> first | exact bn876_le x | exact bn886_le x
theorem bn888_le (x : Nat → Bool) : (bn888.eval x) ≤ 66 := by
  change (if x 3 then (bn887.eval x) else (bn877.eval x)) ≤ 66
  cases x 3 <;> first | exact bn877_le x | exact bn887_le x
theorem bn889_le (x : Nat → Bool) : (bn889.eval x) ≤ 66 := by
  change (if x 4 then (bn888.eval x) else (bn877.eval x)) ≤ 66
  cases x 4 <;> first | exact bn877_le x | exact bn888_le x
theorem bn890_le (x : Nat → Bool) : (bn890.eval x) ≤ 66 := by
  change (if x 5 then (bn889.eval x) else (bn877.eval x)) ≤ 66
  cases x 5 <;> first | exact bn877_le x | exact bn889_le x
theorem bn891_le (x : Nat → Bool) : (bn891.eval x) ≤ 66 := by
  change (if x 6 then (bn890.eval x) else (bn885.eval x)) ≤ 66
  cases x 6 <;> first | exact bn885_le x | exact bn890_le x
theorem bn892_le (x : Nat → Bool) : (bn892.eval x) ≤ 66 := by
  change (if x 7 then (bn891.eval x) else (bn884.eval x)) ≤ 66
  cases x 7 <;> first | exact bn884_le x | exact bn891_le x
theorem bn893_le (x : Nat → Bool) : (bn893.eval x) ≤ 66 := by
  change (if x 1 then (bn486.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn486_le x
theorem bn894_le (x : Nat → Bool) : (bn894.eval x) ≤ 66 := by
  change (if x 2 then (bn874.eval x) else (bn893.eval x)) ≤ 66
  cases x 2 <;> first | exact bn893_le x | exact bn874_le x
theorem bn895_le (x : Nat → Bool) : (bn895.eval x) ≤ 66 := by
  change (if x 3 then (bn894.eval x) else (bn877.eval x)) ≤ 66
  cases x 3 <;> first | exact bn877_le x | exact bn894_le x
theorem bn896_le (x : Nat → Bool) : (bn896.eval x) ≤ 66 := by
  change (if x 4 then (bn895.eval x) else (bn877.eval x)) ≤ 66
  cases x 4 <;> first | exact bn877_le x | exact bn895_le x
theorem bn897_le (x : Nat → Bool) : (bn897.eval x) ≤ 66 := by
  change (if x 5 then (bn896.eval x) else (bn875.eval x)) ≤ 66
  cases x 5 <;> first | exact bn875_le x | exact bn896_le x
theorem bn898_le (x : Nat → Bool) : (bn898.eval x) ≤ 66 := by
  change (if x 6 then (bn877.eval x) else (bn897.eval x)) ≤ 66
  cases x 6 <;> first | exact bn897_le x | exact bn877_le x
theorem bn899_le (x : Nat → Bool) : (bn899.eval x) ≤ 66 := by
  change (if x 1 then (bn632.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn632_le x
theorem bn900_le (x : Nat → Bool) : (bn900.eval x) ≤ 66 := by
  change (if x 2 then (bn899.eval x) else (bn878.eval x)) ≤ 66
  cases x 2 <;> first | exact bn878_le x | exact bn899_le x
theorem bn901_le (x : Nat → Bool) : (bn901.eval x) ≤ 66 := by
  change (if x 1 then (bn406.eval x) else (bn561.eval x)) ≤ 66
  cases x 1 <;> first | exact bn561_le x | exact bn406_le x
theorem bn902_le (x : Nat → Bool) : (bn902.eval x) ≤ 66 := by
  change (if x 2 then (bn874.eval x) else (bn901.eval x)) ≤ 66
  cases x 2 <;> first | exact bn901_le x | exact bn874_le x
theorem bn903_le (x : Nat → Bool) : (bn903.eval x) ≤ 66 := by
  change (if x 3 then (bn902.eval x) else (bn900.eval x)) ≤ 66
  cases x 3 <;> first | exact bn900_le x | exact bn902_le x
theorem bn904_le (x : Nat → Bool) : (bn904.eval x) ≤ 66 := by
  change (if x 4 then (bn877.eval x) else (bn903.eval x)) ≤ 66
  cases x 4 <;> first | exact bn903_le x | exact bn877_le x
theorem bn905_le (x : Nat → Bool) : (bn905.eval x) ≤ 66 := by
  change (if x 1 then (bn639.eval x) else (bn404.eval x)) ≤ 66
  cases x 1 <;> first | exact bn404_le x | exact bn639_le x
theorem bn906_le (x : Nat → Bool) : (bn906.eval x) ≤ 66 := by
  change (if x 2 then (bn905.eval x) else (bn876.eval x)) ≤ 66
  cases x 2 <;> first | exact bn876_le x | exact bn905_le x
theorem bn907_le (x : Nat → Bool) : (bn907.eval x) ≤ 66 := by
  change (if x 1 then (bn406.eval x) else (bn642.eval x)) ≤ 66
  cases x 1 <;> first | exact bn642_le x | exact bn406_le x
theorem bn908_le (x : Nat → Bool) : (bn908.eval x) ≤ 66 := by
  change (if x 2 then (bn874.eval x) else (bn907.eval x)) ≤ 66
  cases x 2 <;> first | exact bn907_le x | exact bn874_le x
theorem bn909_le (x : Nat → Bool) : (bn909.eval x) ≤ 66 := by
  change (if x 3 then (bn908.eval x) else (bn906.eval x)) ≤ 66
  cases x 3 <;> first | exact bn906_le x | exact bn908_le x
theorem bn910_le (x : Nat → Bool) : (bn910.eval x) ≤ 66 := by
  change (if x 4 then (bn909.eval x) else (bn877.eval x)) ≤ 66
  cases x 4 <;> first | exact bn877_le x | exact bn909_le x
theorem bn911_le (x : Nat → Bool) : (bn911.eval x) ≤ 66 := by
  change (if x 5 then (bn910.eval x) else (bn904.eval x)) ≤ 66
  cases x 5 <;> first | exact bn904_le x | exact bn910_le x
theorem bn912_le (x : Nat → Bool) : (bn912.eval x) ≤ 66 := by
  change (if x 6 then (bn911.eval x) else (bn885.eval x)) ≤ 66
  cases x 6 <;> first | exact bn885_le x | exact bn911_le x
theorem bn913_le (x : Nat → Bool) : (bn913.eval x) ≤ 66 := by
  change (if x 7 then (bn912.eval x) else (bn898.eval x)) ≤ 66
  cases x 7 <;> first | exact bn898_le x | exact bn912_le x
theorem bn914_le (x : Nat → Bool) : (bn914.eval x) ≤ 66 := by
  change (if x 8 then (bn913.eval x) else (bn892.eval x)) ≤ 66
  cases x 8 <;> first | exact bn892_le x | exact bn913_le x
theorem bn915_le (x : Nat → Bool) : (bn915.eval x) ≤ 66 := by
  change (if x 9 then (bn914.eval x) else (bn872.eval x)) ≤ 66
  cases x 9 <;> first | exact bn872_le x | exact bn914_le x
theorem bn916_le (x : Nat → Bool) : (bn916.eval x) ≤ 66 := by
  change (if x 10 then (bn915.eval x) else (bn854.eval x)) ≤ 66
  cases x 10 <;> first | exact bn854_le x | exact bn915_le x
theorem bn917_le (x : Nat → Bool) : (bn917.eval x) ≤ 66 := by
  change (if x 11 then (bn916.eval x) else (bn784.eval x)) ≤ 66
  cases x 11 <;> first | exact bn784_le x | exact bn916_le x
theorem bn918_le (x : Nat → Bool) : (bn918.eval x) ≤ 66 := by
  change (if x 6 then (bn95.eval x) else (bn17.eval x)) ≤ 66
  cases x 6 <;> first | exact bn17_le x | exact bn95_le x
theorem bn919_le (x : Nat → Bool) : (bn919.eval x) ≤ 66 := by
  change (if x 6 then (bn233.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn233_le x
theorem bn920_le (x : Nat → Bool) : (bn920.eval x) ≤ 66 := by
  change (if x 6 then (bn301.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn301_le x
theorem bn921_le (x : Nat → Bool) : (bn921.eval x) ≤ 66 := by
  change (if x 7 then (bn920.eval x) else (bn919.eval x)) ≤ 66
  cases x 7 <;> first | exact bn919_le x | exact bn920_le x
theorem bn922_le (x : Nat → Bool) : (bn922.eval x) ≤ 66 := by
  change (if x 8 then (bn921.eval x) else (bn918.eval x)) ≤ 66
  cases x 8 <;> first | exact bn918_le x | exact bn921_le x
theorem bn923_le (x : Nat → Bool) : (bn923.eval x) ≤ 66 := by
  change (if x 6 then (bn101.eval x) else (bn36.eval x)) ≤ 66
  cases x 6 <;> first | exact bn36_le x | exact bn101_le x
theorem bn924_le (x : Nat → Bool) : (bn924.eval x) ≤ 66 := by
  change (if x 6 then (bn238.eval x) else (bn205.eval x)) ≤ 66
  cases x 6 <;> first | exact bn205_le x | exact bn238_le x
theorem bn925_le (x : Nat → Bool) : (bn925.eval x) ≤ 66 := by
  change (if x 6 then (bn303.eval x) else (bn219.eval x)) ≤ 66
  cases x 6 <;> first | exact bn219_le x | exact bn303_le x
theorem bn926_le (x : Nat → Bool) : (bn926.eval x) ≤ 66 := by
  change (if x 7 then (bn925.eval x) else (bn924.eval x)) ≤ 66
  cases x 7 <;> first | exact bn924_le x | exact bn925_le x
theorem bn927_le (x : Nat → Bool) : (bn927.eval x) ≤ 66 := by
  change (if x 8 then (bn926.eval x) else (bn923.eval x)) ≤ 66
  cases x 8 <;> first | exact bn923_le x | exact bn926_le x
theorem bn928_le (x : Nat → Bool) : (bn928.eval x) ≤ 66 := by
  change (if x 9 then (bn927.eval x) else (bn922.eval x)) ≤ 66
  cases x 9 <;> first | exact bn922_le x | exact bn927_le x
theorem bn929_le (x : Nat → Bool) : (bn929.eval x) ≤ 66 := by
  change (if x 6 then (bn112.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn112_le x
theorem bn930_le (x : Nat → Bool) : (bn930.eval x) ≤ 66 := by
  change (if x 6 then (bn132.eval x) else (bn149.eval x)) ≤ 66
  cases x 6 <;> first | exact bn149_le x | exact bn132_le x
theorem bn931_le (x : Nat → Bool) : (bn931.eval x) ≤ 66 := by
  change (if x 7 then (bn930.eval x) else (bn929.eval x)) ≤ 66
  cases x 7 <;> first | exact bn929_le x | exact bn930_le x
theorem bn932_le (x : Nat → Bool) : (bn932.eval x) ≤ 66 := by
  change (if x 6 then (bn244.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn244_le x
theorem bn933_le (x : Nat → Bool) : (bn933.eval x) ≤ 66 := by
  change (if x 6 then (bn306.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn306_le x
theorem bn934_le (x : Nat → Bool) : (bn934.eval x) ≤ 66 := by
  change (if x 7 then (bn933.eval x) else (bn932.eval x)) ≤ 66
  cases x 7 <;> first | exact bn932_le x | exact bn933_le x
theorem bn935_le (x : Nat → Bool) : (bn935.eval x) ≤ 66 := by
  change (if x 8 then (bn934.eval x) else (bn931.eval x)) ≤ 66
  cases x 8 <;> first | exact bn931_le x | exact bn934_le x
theorem bn936_le (x : Nat → Bool) : (bn936.eval x) ≤ 66 := by
  change (if x 6 then (bn128.eval x) else (bn76.eval x)) ≤ 66
  cases x 6 <;> first | exact bn76_le x | exact bn128_le x
theorem bn937_le (x : Nat → Bool) : (bn937.eval x) ≤ 66 := by
  change (if x 6 then (bn183.eval x) else (bn160.eval x)) ≤ 66
  cases x 6 <;> first | exact bn160_le x | exact bn183_le x
theorem bn938_le (x : Nat → Bool) : (bn938.eval x) ≤ 66 := by
  change (if x 7 then (bn937.eval x) else (bn936.eval x)) ≤ 66
  cases x 7 <;> first | exact bn936_le x | exact bn937_le x
theorem bn939_le (x : Nat → Bool) : (bn939.eval x) ≤ 66 := by
  change (if x 6 then (bn253.eval x) else (bn211.eval x)) ≤ 66
  cases x 6 <;> first | exact bn211_le x | exact bn253_le x
theorem bn940_le (x : Nat → Bool) : (bn940.eval x) ≤ 66 := by
  change (if x 6 then (bn311.eval x) else (bn219.eval x)) ≤ 66
  cases x 6 <;> first | exact bn219_le x | exact bn311_le x
theorem bn941_le (x : Nat → Bool) : (bn941.eval x) ≤ 66 := by
  change (if x 7 then (bn940.eval x) else (bn939.eval x)) ≤ 66
  cases x 7 <;> first | exact bn939_le x | exact bn940_le x
theorem bn942_le (x : Nat → Bool) : (bn942.eval x) ≤ 66 := by
  change (if x 8 then (bn941.eval x) else (bn938.eval x)) ≤ 66
  cases x 8 <;> first | exact bn938_le x | exact bn941_le x
theorem bn943_le (x : Nat → Bool) : (bn943.eval x) ≤ 66 := by
  change (if x 9 then (bn942.eval x) else (bn935.eval x)) ≤ 66
  cases x 9 <;> first | exact bn935_le x | exact bn942_le x
theorem bn944_le (x : Nat → Bool) : (bn944.eval x) ≤ 66 := by
  change (if x 10 then (bn943.eval x) else (bn928.eval x)) ≤ 66
  cases x 10 <;> first | exact bn928_le x | exact bn943_le x
theorem bn945_le (x : Nat → Bool) : (bn945.eval x) ≤ 66 := by
  change (if x 6 then (bn264.eval x) else (bn218.eval x)) ≤ 66
  cases x 6 <;> first | exact bn218_le x | exact bn264_le x
theorem bn946_le (x : Nat → Bool) : (bn946.eval x) ≤ 66 := by
  change (if x 6 then (bn319.eval x) else (bn284.eval x)) ≤ 66
  cases x 6 <;> first | exact bn284_le x | exact bn319_le x
theorem bn947_le (x : Nat → Bool) : (bn947.eval x) ≤ 66 := by
  change (if x 7 then (bn946.eval x) else (bn945.eval x)) ≤ 66
  cases x 7 <;> first | exact bn945_le x | exact bn946_le x
theorem bn948_le (x : Nat → Bool) : (bn948.eval x) ≤ 66 := by
  change (if x 8 then (bn947.eval x) else (bn918.eval x)) ≤ 66
  cases x 8 <;> first | exact bn918_le x | exact bn947_le x
theorem bn949_le (x : Nat → Bool) : (bn949.eval x) ≤ 66 := by
  change (if x 6 then (bn183.eval x) else (bn219.eval x)) ≤ 66
  cases x 6 <;> first | exact bn219_le x | exact bn183_le x
theorem bn950_le (x : Nat → Bool) : (bn950.eval x) ≤ 66 := by
  change (if x 6 then (bn321.eval x) else (bn286.eval x)) ≤ 66
  cases x 6 <;> first | exact bn286_le x | exact bn321_le x
theorem bn951_le (x : Nat → Bool) : (bn951.eval x) ≤ 66 := by
  change (if x 7 then (bn950.eval x) else (bn949.eval x)) ≤ 66
  cases x 7 <;> first | exact bn949_le x | exact bn950_le x
theorem bn952_le (x : Nat → Bool) : (bn952.eval x) ≤ 66 := by
  change (if x 8 then (bn951.eval x) else (bn923.eval x)) ≤ 66
  cases x 8 <;> first | exact bn923_le x | exact bn951_le x
theorem bn953_le (x : Nat → Bool) : (bn953.eval x) ≤ 66 := by
  change (if x 9 then (bn952.eval x) else (bn948.eval x)) ≤ 66
  cases x 9 <;> first | exact bn948_le x | exact bn952_le x
theorem bn954_le (x : Nat → Bool) : (bn954.eval x) ≤ 66 := by
  change (if x 6 then (bn132.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn132_le x
theorem bn955_le (x : Nat → Bool) : (bn955.eval x) ≤ 66 := by
  change (if x 6 then (bn192.eval x) else (bn168.eval x)) ≤ 66
  cases x 6 <;> first | exact bn168_le x | exact bn192_le x
theorem bn956_le (x : Nat → Bool) : (bn956.eval x) ≤ 66 := by
  change (if x 7 then (bn955.eval x) else (bn954.eval x)) ≤ 66
  cases x 7 <;> first | exact bn954_le x | exact bn955_le x
theorem bn957_le (x : Nat → Bool) : (bn957.eval x) ≤ 66 := by
  change (if x 6 then (bn324.eval x) else (bn44.eval x)) ≤ 66
  cases x 6 <;> first | exact bn44_le x | exact bn324_le x
theorem bn958_le (x : Nat → Bool) : (bn958.eval x) ≤ 66 := by
  change (if x 7 then (bn957.eval x) else (bn954.eval x)) ≤ 66
  cases x 7 <;> first | exact bn954_le x | exact bn957_le x
theorem bn959_le (x : Nat → Bool) : (bn959.eval x) ≤ 66 := by
  change (if x 8 then (bn958.eval x) else (bn956.eval x)) ≤ 66
  cases x 8 <;> first | exact bn956_le x | exact bn958_le x
theorem bn960_le (x : Nat → Bool) : (bn960.eval x) ≤ 66 := by
  change (if x 6 then (bn138.eval x) else (bn90.eval x)) ≤ 66
  cases x 6 <;> first | exact bn90_le x | exact bn138_le x
theorem bn961_le (x : Nat → Bool) : (bn961.eval x) ≤ 66 := by
  change (if x 6 then (bn197.eval x) else (bn178.eval x)) ≤ 66
  cases x 6 <;> first | exact bn178_le x | exact bn197_le x
theorem bn962_le (x : Nat → Bool) : (bn962.eval x) ≤ 66 := by
  change (if x 7 then (bn961.eval x) else (bn960.eval x)) ≤ 66
  cases x 7 <;> first | exact bn960_le x | exact bn961_le x
theorem bn963_le (x : Nat → Bool) : (bn963.eval x) ≤ 66 := by
  change (if x 6 then (bn274.eval x) else (bn224.eval x)) ≤ 66
  cases x 6 <;> first | exact bn224_le x | exact bn274_le x
theorem bn964_le (x : Nat → Bool) : (bn964.eval x) ≤ 66 := by
  change (if x 6 then (bn329.eval x) else (bn291.eval x)) ≤ 66
  cases x 6 <;> first | exact bn291_le x | exact bn329_le x
theorem bn965_le (x : Nat → Bool) : (bn965.eval x) ≤ 66 := by
  change (if x 7 then (bn964.eval x) else (bn963.eval x)) ≤ 66
  cases x 7 <;> first | exact bn963_le x | exact bn964_le x
theorem bn966_le (x : Nat → Bool) : (bn966.eval x) ≤ 66 := by
  change (if x 8 then (bn965.eval x) else (bn962.eval x)) ≤ 66
  cases x 8 <;> first | exact bn962_le x | exact bn965_le x
theorem bn967_le (x : Nat → Bool) : (bn967.eval x) ≤ 66 := by
  change (if x 9 then (bn966.eval x) else (bn959.eval x)) ≤ 66
  cases x 9 <;> first | exact bn959_le x | exact bn966_le x
theorem bn968_le (x : Nat → Bool) : (bn968.eval x) ≤ 66 := by
  change (if x 10 then (bn967.eval x) else (bn953.eval x)) ≤ 66
  cases x 10 <;> first | exact bn953_le x | exact bn967_le x
theorem bn969_le (x : Nat → Bool) : (bn969.eval x) ≤ 66 := by
  change (if x 11 then (bn968.eval x) else (bn944.eval x)) ≤ 66
  cases x 11 <;> first | exact bn944_le x | exact bn968_le x
theorem bn970_le (x : Nat → Bool) : (bn970.eval x) ≤ 66 := by
  change (if x 6 then (bn689.eval x) else (bn661.eval x)) ≤ 66
  cases x 6 <;> first | exact bn661_le x | exact bn689_le x
theorem bn971_le (x : Nat → Bool) : (bn971.eval x) ≤ 66 := by
  change (if x 6 then (bn756.eval x) else (bn733.eval x)) ≤ 66
  cases x 6 <;> first | exact bn733_le x | exact bn756_le x
theorem bn972_le (x : Nat → Bool) : (bn972.eval x) ≤ 66 := by
  change (if x 7 then (bn971.eval x) else (bn970.eval x)) ≤ 66
  cases x 7 <;> first | exact bn970_le x | exact bn971_le x
theorem bn973_le (x : Nat → Bool) : (bn973.eval x) ≤ 66 := by
  change (if x 6 then (bn825.eval x) else (bn787.eval x)) ≤ 66
  cases x 6 <;> first | exact bn787_le x | exact bn825_le x
theorem bn974_le (x : Nat → Bool) : (bn974.eval x) ≤ 66 := by
  change (if x 6 then (bn883.eval x) else (bn857.eval x)) ≤ 66
  cases x 6 <;> first | exact bn857_le x | exact bn883_le x
theorem bn975_le (x : Nat → Bool) : (bn975.eval x) ≤ 66 := by
  change (if x 7 then (bn974.eval x) else (bn973.eval x)) ≤ 66
  cases x 7 <;> first | exact bn973_le x | exact bn974_le x
theorem bn976_le (x : Nat → Bool) : (bn976.eval x) ≤ 66 := by
  change (if x 8 then (bn975.eval x) else (bn972.eval x)) ≤ 66
  cases x 8 <;> first | exact bn972_le x | exact bn975_le x
theorem bn977_le (x : Nat → Bool) : (bn977.eval x) ≤ 66 := by
  change (if x 6 then (bn700.eval x) else (bn664.eval x)) ≤ 66
  cases x 6 <;> first | exact bn664_le x | exact bn700_le x
theorem bn978_le (x : Nat → Bool) : (bn978.eval x) ≤ 66 := by
  change (if x 6 then (bn755.eval x) else (bn732.eval x)) ≤ 66
  cases x 6 <;> first | exact bn732_le x | exact bn755_le x
theorem bn979_le (x : Nat → Bool) : (bn979.eval x) ≤ 66 := by
  change (if x 7 then (bn978.eval x) else (bn977.eval x)) ≤ 66
  cases x 7 <;> first | exact bn977_le x | exact bn978_le x
theorem bn980_le (x : Nat → Bool) : (bn980.eval x) ≤ 66 := by
  change (if x 6 then (bn820.eval x) else (bn789.eval x)) ≤ 66
  cases x 6 <;> first | exact bn789_le x | exact bn820_le x
theorem bn981_le (x : Nat → Bool) : (bn981.eval x) ≤ 66 := by
  change (if x 6 then (bn877.eval x) else (bn856.eval x)) ≤ 66
  cases x 6 <;> first | exact bn856_le x | exact bn877_le x
theorem bn982_le (x : Nat → Bool) : (bn982.eval x) ≤ 66 := by
  change (if x 7 then (bn981.eval x) else (bn980.eval x)) ≤ 66
  cases x 7 <;> first | exact bn980_le x | exact bn981_le x
theorem bn983_le (x : Nat → Bool) : (bn983.eval x) ≤ 66 := by
  change (if x 8 then (bn982.eval x) else (bn979.eval x)) ≤ 66
  cases x 8 <;> first | exact bn979_le x | exact bn982_le x
theorem bn984_le (x : Nat → Bool) : (bn984.eval x) ≤ 66 := by
  change (if x 9 then (bn983.eval x) else (bn976.eval x)) ≤ 66
  cases x 9 <;> first | exact bn976_le x | exact bn983_le x
theorem bn985_le (x : Nat → Bool) : (bn985.eval x) ≤ 66 := by
  change (if x 6 then (bn711.eval x) else (bn667.eval x)) ≤ 66
  cases x 6 <;> first | exact bn667_le x | exact bn711_le x
theorem bn986_le (x : Nat → Bool) : (bn986.eval x) ≤ 66 := by
  change (if x 6 then (bn759.eval x) else (bn735.eval x)) ≤ 66
  cases x 6 <;> first | exact bn735_le x | exact bn759_le x
theorem bn987_le (x : Nat → Bool) : (bn987.eval x) ≤ 66 := by
  change (if x 7 then (bn986.eval x) else (bn985.eval x)) ≤ 66
  cases x 7 <;> first | exact bn985_le x | exact bn986_le x
theorem bn988_le (x : Nat → Bool) : (bn988.eval x) ≤ 66 := by
  change (if x 6 then (bn827.eval x) else (bn795.eval x)) ≤ 66
  cases x 6 <;> first | exact bn795_le x | exact bn827_le x
theorem bn989_le (x : Nat → Bool) : (bn989.eval x) ≤ 66 := by
  change (if x 6 then (bn885.eval x) else (bn857.eval x)) ≤ 66
  cases x 6 <;> first | exact bn857_le x | exact bn885_le x
theorem bn990_le (x : Nat → Bool) : (bn990.eval x) ≤ 66 := by
  change (if x 7 then (bn989.eval x) else (bn988.eval x)) ≤ 66
  cases x 7 <;> first | exact bn988_le x | exact bn989_le x
theorem bn991_le (x : Nat → Bool) : (bn991.eval x) ≤ 66 := by
  change (if x 8 then (bn990.eval x) else (bn987.eval x)) ≤ 66
  cases x 8 <;> first | exact bn987_le x | exact bn990_le x
theorem bn992_le (x : Nat → Bool) : (bn992.eval x) ≤ 66 := by
  change (if x 6 then (bn717.eval x) else (bn672.eval x)) ≤ 66
  cases x 6 <;> first | exact bn672_le x | exact bn717_le x
theorem bn993_le (x : Nat → Bool) : (bn993.eval x) ≤ 66 := by
  change (if x 6 then (bn758.eval x) else (bn739.eval x)) ≤ 66
  cases x 6 <;> first | exact bn739_le x | exact bn758_le x
theorem bn994_le (x : Nat → Bool) : (bn994.eval x) ≤ 66 := by
  change (if x 7 then (bn993.eval x) else (bn992.eval x)) ≤ 66
  cases x 7 <;> first | exact bn992_le x | exact bn993_le x
theorem bn995_le (x : Nat → Bool) : (bn995.eval x) ≤ 66 := by
  change (if x 6 then (bn839.eval x) else (bn800.eval x)) ≤ 66
  cases x 6 <;> first | exact bn800_le x | exact bn839_le x
theorem bn996_le (x : Nat → Bool) : (bn996.eval x) ≤ 66 := by
  change (if x 6 then (bn890.eval x) else (bn856.eval x)) ≤ 66
  cases x 6 <;> first | exact bn856_le x | exact bn890_le x
theorem bn997_le (x : Nat → Bool) : (bn997.eval x) ≤ 66 := by
  change (if x 7 then (bn996.eval x) else (bn995.eval x)) ≤ 66
  cases x 7 <;> first | exact bn995_le x | exact bn996_le x
theorem bn998_le (x : Nat → Bool) : (bn998.eval x) ≤ 66 := by
  change (if x 8 then (bn997.eval x) else (bn994.eval x)) ≤ 66
  cases x 8 <;> first | exact bn994_le x | exact bn997_le x
theorem bn999_le (x : Nat → Bool) : (bn999.eval x) ≤ 66 := by
  change (if x 9 then (bn998.eval x) else (bn991.eval x)) ≤ 66
  cases x 9 <;> first | exact bn991_le x | exact bn998_le x
theorem bn1000_le (x : Nat → Bool) : (bn1000.eval x) ≤ 66 := by
  change (if x 10 then (bn999.eval x) else (bn984.eval x)) ≤ 66
  cases x 10 <;> first | exact bn984_le x | exact bn999_le x
theorem bn1001_le (x : Nat → Bool) : (bn1001.eval x) ≤ 66 := by
  change (if x 6 then (bn689.eval x) else (bn675.eval x)) ≤ 66
  cases x 6 <;> first | exact bn675_le x | exact bn689_le x
theorem bn1002_le (x : Nat → Bool) : (bn1002.eval x) ≤ 66 := by
  change (if x 6 then (bn756.eval x) else (bn746.eval x)) ≤ 66
  cases x 6 <;> first | exact bn746_le x | exact bn756_le x
theorem bn1003_le (x : Nat → Bool) : (bn1003.eval x) ≤ 66 := by
  change (if x 7 then (bn1002.eval x) else (bn1001.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1001_le x | exact bn1002_le x
theorem bn1004_le (x : Nat → Bool) : (bn1004.eval x) ≤ 66 := by
  change (if x 6 then (bn846.eval x) else (bn807.eval x)) ≤ 66
  cases x 6 <;> first | exact bn807_le x | exact bn846_le x
theorem bn1005_le (x : Nat → Bool) : (bn1005.eval x) ≤ 66 := by
  change (if x 6 then (bn897.eval x) else (bn862.eval x)) ≤ 66
  cases x 6 <;> first | exact bn862_le x | exact bn897_le x
theorem bn1006_le (x : Nat → Bool) : (bn1006.eval x) ≤ 66 := by
  change (if x 7 then (bn1005.eval x) else (bn1004.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1004_le x | exact bn1005_le x
theorem bn1007_le (x : Nat → Bool) : (bn1007.eval x) ≤ 66 := by
  change (if x 8 then (bn1006.eval x) else (bn1003.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1003_le x | exact bn1006_le x
theorem bn1008_le (x : Nat → Bool) : (bn1008.eval x) ≤ 66 := by
  change (if x 6 then (bn688.eval x) else (bn664.eval x)) ≤ 66
  cases x 6 <;> first | exact bn664_le x | exact bn688_le x
theorem bn1009_le (x : Nat → Bool) : (bn1009.eval x) ≤ 66 := by
  change (if x 6 then (bn769.eval x) else (bn732.eval x)) ≤ 66
  cases x 6 <;> first | exact bn732_le x | exact bn769_le x
theorem bn1010_le (x : Nat → Bool) : (bn1010.eval x) ≤ 66 := by
  change (if x 7 then (bn1009.eval x) else (bn1008.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1008_le x | exact bn1009_le x
theorem bn1011_le (x : Nat → Bool) : (bn1011.eval x) ≤ 66 := by
  change (if x 6 then (bn820.eval x) else (bn786.eval x)) ≤ 66
  cases x 6 <;> first | exact bn786_le x | exact bn820_le x
theorem bn1012_le (x : Nat → Bool) : (bn1012.eval x) ≤ 66 := by
  change (if x 6 then (bn877.eval x) else (bn864.eval x)) ≤ 66
  cases x 6 <;> first | exact bn864_le x | exact bn877_le x
theorem bn1013_le (x : Nat → Bool) : (bn1013.eval x) ≤ 66 := by
  change (if x 7 then (bn1012.eval x) else (bn1011.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1011_le x | exact bn1012_le x
theorem bn1014_le (x : Nat → Bool) : (bn1014.eval x) ≤ 66 := by
  change (if x 8 then (bn1013.eval x) else (bn1010.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1010_le x | exact bn1013_le x
theorem bn1015_le (x : Nat → Bool) : (bn1015.eval x) ≤ 66 := by
  change (if x 9 then (bn1014.eval x) else (bn1007.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1007_le x | exact bn1014_le x
theorem bn1016_le (x : Nat → Bool) : (bn1016.eval x) ≤ 66 := by
  change (if x 6 then (bn721.eval x) else (bn667.eval x)) ≤ 66
  cases x 6 <;> first | exact bn667_le x | exact bn721_le x
theorem bn1017_le (x : Nat → Bool) : (bn1017.eval x) ≤ 66 := by
  change (if x 6 then (bn775.eval x) else (bn735.eval x)) ≤ 66
  cases x 6 <;> first | exact bn735_le x | exact bn775_le x
theorem bn1018_le (x : Nat → Bool) : (bn1018.eval x) ≤ 66 := by
  change (if x 7 then (bn1017.eval x) else (bn1016.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1016_le x | exact bn1017_le x
theorem bn1019_le (x : Nat → Bool) : (bn1019.eval x) ≤ 66 := by
  change (if x 6 then (bn827.eval x) else (bn809.eval x)) ≤ 66
  cases x 6 <;> first | exact bn809_le x | exact bn827_le x
theorem bn1020_le (x : Nat → Bool) : (bn1020.eval x) ≤ 66 := by
  change (if x 6 then (bn885.eval x) else (bn867.eval x)) ≤ 66
  cases x 6 <;> first | exact bn867_le x | exact bn885_le x
theorem bn1021_le (x : Nat → Bool) : (bn1021.eval x) ≤ 66 := by
  change (if x 7 then (bn1020.eval x) else (bn1019.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1019_le x | exact bn1020_le x
theorem bn1022_le (x : Nat → Bool) : (bn1022.eval x) ≤ 66 := by
  change (if x 8 then (bn1021.eval x) else (bn1018.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1018_le x | exact bn1021_le x
theorem bn1023_le (x : Nat → Bool) : (bn1023.eval x) ≤ 66 := by
  change (if x 6 then (bn725.eval x) else (bn679.eval x)) ≤ 66
  cases x 6 <;> first | exact bn679_le x | exact bn725_le x
theorem bn1024_le (x : Nat → Bool) : (bn1024.eval x) ≤ 66 := by
  change (if x 6 then (bn779.eval x) else (bn750.eval x)) ≤ 66
  cases x 6 <;> first | exact bn750_le x | exact bn779_le x
theorem bn1025_le (x : Nat → Bool) : (bn1025.eval x) ≤ 66 := by
  change (if x 7 then (bn1024.eval x) else (bn1023.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1023_le x | exact bn1024_le x
theorem bn1026_le (x : Nat → Bool) : (bn1026.eval x) ≤ 66 := by
  change (if x 6 then (bn850.eval x) else (bn812.eval x)) ≤ 66
  cases x 6 <;> first | exact bn812_le x | exact bn850_le x
theorem bn1027_le (x : Nat → Bool) : (bn1027.eval x) ≤ 66 := by
  change (if x 6 then (bn911.eval x) else (bn869.eval x)) ≤ 66
  cases x 6 <;> first | exact bn869_le x | exact bn911_le x
theorem bn1028_le (x : Nat → Bool) : (bn1028.eval x) ≤ 66 := by
  change (if x 7 then (bn1027.eval x) else (bn1026.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1026_le x | exact bn1027_le x
theorem bn1029_le (x : Nat → Bool) : (bn1029.eval x) ≤ 66 := by
  change (if x 8 then (bn1028.eval x) else (bn1025.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1025_le x | exact bn1028_le x
theorem bn1030_le (x : Nat → Bool) : (bn1030.eval x) ≤ 66 := by
  change (if x 9 then (bn1029.eval x) else (bn1022.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1022_le x | exact bn1029_le x
theorem bn1031_le (x : Nat → Bool) : (bn1031.eval x) ≤ 66 := by
  change (if x 10 then (bn1030.eval x) else (bn1015.eval x)) ≤ 66
  cases x 10 <;> first | exact bn1015_le x | exact bn1030_le x
theorem bn1032_le (x : Nat → Bool) : (bn1032.eval x) ≤ 66 := by
  change (if x 11 then (bn1031.eval x) else (bn1000.eval x)) ≤ 66
  cases x 11 <;> first | exact bn1000_le x | exact bn1031_le x
theorem bn1033_le (x : Nat → Bool) : (bn1033.eval x) ≤ 66 := by
  change (if x 6 then (bn424.eval x) else (bn347.eval x)) ≤ 66
  cases x 6 <;> first | exact bn347_le x | exact bn424_le x
theorem bn1034_le (x : Nat → Bool) : (bn1034.eval x) ≤ 66 := by
  change (if x 6 then (bn424.eval x) else (bn458.eval x)) ≤ 66
  cases x 6 <;> first | exact bn458_le x | exact bn424_le x
theorem bn1035_le (x : Nat → Bool) : (bn1035.eval x) ≤ 66 := by
  change (if x 7 then (bn1034.eval x) else (bn1033.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1033_le x | exact bn1034_le x
theorem bn1036_le (x : Nat → Bool) : (bn1036.eval x) ≤ 66 := by
  change (if x 6 then (bn548.eval x) else (bn523.eval x)) ≤ 66
  cases x 6 <;> first | exact bn523_le x | exact bn548_le x
theorem bn1037_le (x : Nat → Bool) : (bn1037.eval x) ≤ 66 := by
  change (if x 6 then (bn611.eval x) else (bn523.eval x)) ≤ 66
  cases x 6 <;> first | exact bn523_le x | exact bn611_le x
theorem bn1038_le (x : Nat → Bool) : (bn1038.eval x) ≤ 66 := by
  change (if x 7 then (bn1037.eval x) else (bn1036.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1036_le x | exact bn1037_le x
theorem bn1039_le (x : Nat → Bool) : (bn1039.eval x) ≤ 66 := by
  change (if x 8 then (bn1038.eval x) else (bn1035.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1035_le x | exact bn1038_le x
theorem bn1040_le (x : Nat → Bool) : (bn1040.eval x) ≤ 66 := by
  change (if x 6 then (bn438.eval x) else (bn362.eval x)) ≤ 66
  cases x 6 <;> first | exact bn362_le x | exact bn438_le x
theorem bn1041_le (x : Nat → Bool) : (bn1041.eval x) ≤ 66 := by
  change (if x 6 then (bn495.eval x) else (bn362.eval x)) ≤ 66
  cases x 6 <;> first | exact bn362_le x | exact bn495_le x
theorem bn1042_le (x : Nat → Bool) : (bn1042.eval x) ≤ 66 := by
  change (if x 7 then (bn1041.eval x) else (bn1040.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1040_le x | exact bn1041_le x
theorem bn1043_le (x : Nat → Bool) : (bn1043.eval x) ≤ 66 := by
  change (if x 6 then (bn554.eval x) else (bn529.eval x)) ≤ 66
  cases x 6 <;> first | exact bn529_le x | exact bn554_le x
theorem bn1044_le (x : Nat → Bool) : (bn1044.eval x) ≤ 66 := by
  change (if x 6 then (bn614.eval x) else (bn594.eval x)) ≤ 66
  cases x 6 <;> first | exact bn594_le x | exact bn614_le x
theorem bn1045_le (x : Nat → Bool) : (bn1045.eval x) ≤ 66 := by
  change (if x 7 then (bn1044.eval x) else (bn1043.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1043_le x | exact bn1044_le x
theorem bn1046_le (x : Nat → Bool) : (bn1046.eval x) ≤ 66 := by
  change (if x 8 then (bn1045.eval x) else (bn1042.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1042_le x | exact bn1045_le x
theorem bn1047_le (x : Nat → Bool) : (bn1047.eval x) ≤ 66 := by
  change (if x 9 then (bn1046.eval x) else (bn1039.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1039_le x | exact bn1046_le x
theorem bn1048_le (x : Nat → Bool) : (bn1048.eval x) ≤ 66 := by
  change (if x 6 then (bn447.eval x) else (bn368.eval x)) ≤ 66
  cases x 6 <;> first | exact bn368_le x | exact bn447_le x
theorem bn1049_le (x : Nat → Bool) : (bn1049.eval x) ≤ 66 := by
  change (if x 6 then (bn497.eval x) else (bn465.eval x)) ≤ 66
  cases x 6 <;> first | exact bn465_le x | exact bn497_le x
theorem bn1050_le (x : Nat → Bool) : (bn1050.eval x) ≤ 66 := by
  change (if x 7 then (bn1049.eval x) else (bn1048.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1048_le x | exact bn1049_le x
theorem bn1051_le (x : Nat → Bool) : (bn1051.eval x) ≤ 66 := by
  change (if x 6 then (bn560.eval x) else (bn535.eval x)) ≤ 66
  cases x 6 <;> first | exact bn535_le x | exact bn560_le x
theorem bn1052_le (x : Nat → Bool) : (bn1052.eval x) ≤ 66 := by
  change (if x 6 then (bn618.eval x) else (bn596.eval x)) ≤ 66
  cases x 6 <;> first | exact bn596_le x | exact bn618_le x
theorem bn1053_le (x : Nat → Bool) : (bn1053.eval x) ≤ 66 := by
  change (if x 7 then (bn1052.eval x) else (bn1051.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1051_le x | exact bn1052_le x
theorem bn1054_le (x : Nat → Bool) : (bn1054.eval x) ≤ 66 := by
  change (if x 8 then (bn1053.eval x) else (bn1050.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1050_le x | exact bn1053_le x
theorem bn1055_le (x : Nat → Bool) : (bn1055.eval x) ≤ 66 := by
  change (if x 6 then (bn375.eval x) else (bn382.eval x)) ≤ 66
  cases x 6 <;> first | exact bn382_le x | exact bn375_le x
theorem bn1056_le (x : Nat → Bool) : (bn1056.eval x) ≤ 66 := by
  change (if x 6 then (bn375.eval x) else (bn470.eval x)) ≤ 66
  cases x 6 <;> first | exact bn470_le x | exact bn375_le x
theorem bn1057_le (x : Nat → Bool) : (bn1057.eval x) ≤ 66 := by
  change (if x 7 then (bn1056.eval x) else (bn1055.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1055_le x | exact bn1056_le x
theorem bn1058_le (x : Nat → Bool) : (bn1058.eval x) ≤ 66 := by
  change (if x 6 then (bn576.eval x) else (bn376.eval x)) ≤ 66
  cases x 6 <;> first | exact bn376_le x | exact bn576_le x
theorem bn1059_le (x : Nat → Bool) : (bn1059.eval x) ≤ 66 := by
  change (if x 6 then (bn621.eval x) else (bn376.eval x)) ≤ 66
  cases x 6 <;> first | exact bn376_le x | exact bn621_le x
theorem bn1060_le (x : Nat → Bool) : (bn1060.eval x) ≤ 66 := by
  change (if x 7 then (bn1059.eval x) else (bn1058.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1058_le x | exact bn1059_le x
theorem bn1061_le (x : Nat → Bool) : (bn1061.eval x) ≤ 66 := by
  change (if x 8 then (bn1060.eval x) else (bn1057.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1057_le x | exact bn1060_le x
theorem bn1062_le (x : Nat → Bool) : (bn1062.eval x) ≤ 66 := by
  change (if x 9 then (bn1061.eval x) else (bn1054.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1054_le x | exact bn1061_le x
theorem bn1063_le (x : Nat → Bool) : (bn1063.eval x) ≤ 66 := by
  change (if x 10 then (bn1062.eval x) else (bn1047.eval x)) ≤ 66
  cases x 10 <;> first | exact bn1047_le x | exact bn1062_le x
theorem bn1064_le (x : Nat → Bool) : (bn1064.eval x) ≤ 66 := by
  change (if x 6 then (bn450.eval x) else (bn392.eval x)) ≤ 66
  cases x 6 <;> first | exact bn392_le x | exact bn450_le x
theorem bn1065_le (x : Nat → Bool) : (bn1065.eval x) ≤ 66 := by
  change (if x 6 then (bn450.eval x) else (bn479.eval x)) ≤ 66
  cases x 6 <;> first | exact bn479_le x | exact bn450_le x
theorem bn1066_le (x : Nat → Bool) : (bn1066.eval x) ≤ 66 := by
  change (if x 7 then (bn1065.eval x) else (bn1064.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1064_le x | exact bn1065_le x
theorem bn1067_le (x : Nat → Bool) : (bn1067.eval x) ≤ 66 := by
  change (if x 6 then (bn583.eval x) else (bn538.eval x)) ≤ 66
  cases x 6 <;> first | exact bn538_le x | exact bn583_le x
theorem bn1068_le (x : Nat → Bool) : (bn1068.eval x) ≤ 66 := by
  change (if x 6 then (bn626.eval x) else (bn538.eval x)) ≤ 66
  cases x 6 <;> first | exact bn538_le x | exact bn626_le x
theorem bn1069_le (x : Nat → Bool) : (bn1069.eval x) ≤ 66 := by
  change (if x 7 then (bn1068.eval x) else (bn1067.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1067_le x | exact bn1068_le x
theorem bn1070_le (x : Nat → Bool) : (bn1070.eval x) ≤ 66 := by
  change (if x 8 then (bn1069.eval x) else (bn1066.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1066_le x | exact bn1069_le x
theorem bn1071_le (x : Nat → Bool) : (bn1071.eval x) ≤ 66 := by
  change (if x 6 then (bn396.eval x) else (bn397.eval x)) ≤ 66
  cases x 6 <;> first | exact bn397_le x | exact bn396_le x
theorem bn1072_le (x : Nat → Bool) : (bn1072.eval x) ≤ 66 := by
  change (if x 6 then (bn508.eval x) else (bn397.eval x)) ≤ 66
  cases x 6 <;> first | exact bn397_le x | exact bn508_le x
theorem bn1073_le (x : Nat → Bool) : (bn1073.eval x) ≤ 66 := by
  change (if x 7 then (bn1072.eval x) else (bn1071.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1071_le x | exact bn1072_le x
theorem bn1074_le (x : Nat → Bool) : (bn1074.eval x) ≤ 66 := by
  change (if x 6 then (bn400.eval x) else (bn401.eval x)) ≤ 66
  cases x 6 <;> first | exact bn401_le x | exact bn400_le x
theorem bn1075_le (x : Nat → Bool) : (bn1075.eval x) ≤ 66 := by
  change (if x 6 then (bn628.eval x) else (bn600.eval x)) ≤ 66
  cases x 6 <;> first | exact bn600_le x | exact bn628_le x
theorem bn1076_le (x : Nat → Bool) : (bn1076.eval x) ≤ 66 := by
  change (if x 7 then (bn1075.eval x) else (bn1074.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1074_le x | exact bn1075_le x
theorem bn1077_le (x : Nat → Bool) : (bn1077.eval x) ≤ 66 := by
  change (if x 8 then (bn1076.eval x) else (bn1073.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1073_le x | exact bn1076_le x
theorem bn1078_le (x : Nat → Bool) : (bn1078.eval x) ≤ 66 := by
  change (if x 9 then (bn1077.eval x) else (bn1070.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1070_le x | exact bn1077_le x
theorem bn1079_le (x : Nat → Bool) : (bn1079.eval x) ≤ 66 := by
  change (if x 6 then (bn452.eval x) else (bn402.eval x)) ≤ 66
  cases x 6 <;> first | exact bn402_le x | exact bn452_le x
theorem bn1080_le (x : Nat → Bool) : (bn1080.eval x) ≤ 66 := by
  change (if x 6 then (bn515.eval x) else (bn485.eval x)) ≤ 66
  cases x 6 <;> first | exact bn485_le x | exact bn515_le x
theorem bn1081_le (x : Nat → Bool) : (bn1081.eval x) ≤ 66 := by
  change (if x 7 then (bn1080.eval x) else (bn1079.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1079_le x | exact bn1080_le x
theorem bn1082_le (x : Nat → Bool) : (bn1082.eval x) ≤ 66 := by
  change (if x 6 then (bn630.eval x) else (bn605.eval x)) ≤ 66
  cases x 6 <;> first | exact bn605_le x | exact bn630_le x
theorem bn1083_le (x : Nat → Bool) : (bn1083.eval x) ≤ 66 := by
  change (if x 7 then (bn1082.eval x) else (bn1079.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1079_le x | exact bn1082_le x
theorem bn1084_le (x : Nat → Bool) : (bn1084.eval x) ≤ 66 := by
  change (if x 8 then (bn1083.eval x) else (bn1081.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1081_le x | exact bn1083_le x
theorem bn1085_le (x : Nat → Bool) : (bn1085.eval x) ≤ 66 := by
  change (if x 6 then (bn410.eval x) else (bn418.eval x)) ≤ 66
  cases x 6 <;> first | exact bn418_le x | exact bn410_le x
theorem bn1086_le (x : Nat → Bool) : (bn1086.eval x) ≤ 66 := by
  change (if x 6 then (bn410.eval x) else (bn491.eval x)) ≤ 66
  cases x 6 <;> first | exact bn491_le x | exact bn410_le x
theorem bn1087_le (x : Nat → Bool) : (bn1087.eval x) ≤ 66 := by
  change (if x 7 then (bn1086.eval x) else (bn1085.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1085_le x | exact bn1086_le x
theorem bn1088_le (x : Nat → Bool) : (bn1088.eval x) ≤ 66 := by
  change (if x 6 then (bn589.eval x) else (bn411.eval x)) ≤ 66
  cases x 6 <;> first | exact bn411_le x | exact bn589_le x
theorem bn1089_le (x : Nat → Bool) : (bn1089.eval x) ≤ 66 := by
  change (if x 6 then (bn647.eval x) else (bn411.eval x)) ≤ 66
  cases x 6 <;> first | exact bn411_le x | exact bn647_le x
theorem bn1090_le (x : Nat → Bool) : (bn1090.eval x) ≤ 66 := by
  change (if x 7 then (bn1089.eval x) else (bn1088.eval x)) ≤ 66
  cases x 7 <;> first | exact bn1088_le x | exact bn1089_le x
theorem bn1091_le (x : Nat → Bool) : (bn1091.eval x) ≤ 66 := by
  change (if x 8 then (bn1090.eval x) else (bn1087.eval x)) ≤ 66
  cases x 8 <;> first | exact bn1087_le x | exact bn1090_le x
theorem bn1092_le (x : Nat → Bool) : (bn1092.eval x) ≤ 66 := by
  change (if x 9 then (bn1091.eval x) else (bn1084.eval x)) ≤ 66
  cases x 9 <;> first | exact bn1084_le x | exact bn1091_le x
theorem bn1093_le (x : Nat → Bool) : (bn1093.eval x) ≤ 66 := by
  change (if x 10 then (bn1092.eval x) else (bn1078.eval x)) ≤ 66
  cases x 10 <;> first | exact bn1078_le x | exact bn1092_le x
theorem bn1094_le (x : Nat → Bool) : (bn1094.eval x) ≤ 66 := by
  change (if x 11 then (bn1093.eval x) else (bn1063.eval x)) ≤ 66
  cases x 11 <;> first | exact bn1063_le x | exact bn1093_le x

end RhombDag
