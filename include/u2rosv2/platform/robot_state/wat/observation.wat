;; Generated from robot_state/projection.c by render.py. See projection.h.
(module
  (type $t0 (func (param i32 i32 i32 i32 i32 i32) (result f64)))
  (type $t1 (func (param i32) (result f64)))
  (type $t2 (func (param i32 i32) (result i32)))
  (func $wros_state_read (type $t0) (param $p0 i32) (param $p1 i32) (param $p2 i32) (param $p3 i32) (param $p4 i32) (param $p5 i32) (result f64)
    (local $l6 i32) (local $l7 f64) (local $l8 i32) (local $l9 i32) (local $l10 i32) (local $l11 i32) (local $l12 i32) (local $l13 i32) (local $l14 i32) (local $l15 i32) (local $l16 i32) (local $l17 i32) (local $l18 i32) (local $l19 i32) (local $l20 i32) (local $l21 i32) (local $l22 i32) (local $l23 f64) (local $l24 f64)
    global.get $g0
    i32.const 1072
    i32.sub
    local.tee $l6
    global.set $g0
    block $B0
      block $B1
        local.get $p0
        i32.eqz
        br_if $B1
        local.get $p1
        i32.const -15381
        i32.add
        i32.const -15373
        i32.lt_u
        br_if $B1
        local.get $p3
        i32.const 28
        i32.gt_u
        br_if $B1
        block $B2
          local.get $p5
          i32.eqz
          br_if $B2
          f64.const nan (;=nan;)
          local.set $l7
          local.get $p3
          i32.const -6
          i32.add
          br_table $B2 $B0 $B2 $B0
        end
        block $B3
          block $B4
            block $B5
              block $B6
                local.get $p2
                i32.const -218771525
                i32.gt_s
                br_if $B6
                block $B7
                  local.get $p2
                  i32.const -1114326758
                  i32.gt_s
                  br_if $B7
                  block $B8
                    local.get $p2
                    i32.const -1582461571
                    i32.gt_s
                    br_if $B8
                    block $B9
                      local.get $p2
                      i32.const -1794792145
                      i32.gt_s
                      br_if $B9
                      block $B10
                        local.get $p2
                        i32.const -1952429076
                        i32.gt_s
                        br_if $B10
                        local.get $p2
                        i32.const -2132073209
                        i32.eq
                        br_if $B5
                        local.get $p2
                        i32.const -2120911908
                        i32.eq
                        br_if $B3
                        br $B1
                      end
                      local.get $p2
                      i32.const -1952429075
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -1893067766
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -1892826996
                      i32.eq
                      br_if $B5
                      br $B1
                    end
                    block $B11
                      local.get $p2
                      i32.const -1697624934
                      i32.gt_s
                      br_if $B11
                      local.get $p2
                      i32.const -1794792144
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -1757296571
                      i32.eq
                      br_if $B5
                      br $B1
                    end
                    local.get $p2
                    i32.const -1697624933
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -1696708926
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -1644091528
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  block $B12
                    local.get $p2
                    i32.const -1364190959
                    i32.gt_s
                    br_if $B12
                    block $B13
                      local.get $p2
                      i32.const -1480934570
                      i32.gt_s
                      br_if $B13
                      local.get $p2
                      i32.const -1582461570
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -1492047801
                      i32.eq
                      br_if $B5
                      br $B1
                    end
                    local.get $p2
                    i32.const -1480934569
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -1468135962
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -1367087691
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  block $B14
                    local.get $p2
                    i32.const -1218583403
                    i32.gt_s
                    br_if $B14
                    local.get $p2
                    i32.const -1364190958
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -1312241202
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const -1218583402
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -1199283581
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -1142713389
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B15
                  local.get $p2
                  i32.const -548594272
                  i32.gt_s
                  br_if $B15
                  block $B16
                    local.get $p2
                    i32.const -941326518
                    i32.gt_s
                    br_if $B16
                    block $B17
                      local.get $p2
                      i32.const -1009887521
                      i32.gt_s
                      br_if $B17
                      local.get $p2
                      i32.const -1114326757
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -1061560052
                      i32.eq
                      br_if $B5
                      br $B1
                    end
                    local.get $p2
                    i32.const -1009887520
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -994391314
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -965953878
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  block $B18
                    local.get $p2
                    i32.const -844164361
                    i32.gt_s
                    br_if $B18
                    local.get $p2
                    i32.const -941326517
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -926592185
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const -844164360
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -738481236
                  i32.eq
                  br_if $B4
                  local.get $p2
                  i32.const -604107119
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B19
                  local.get $p2
                  i32.const -435311660
                  i32.gt_s
                  br_if $B19
                  block $B20
                    local.get $p2
                    i32.const -527708773
                    i32.gt_s
                    br_if $B20
                    local.get $p2
                    i32.const -548594271
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -541553537
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const -527708772
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -489267587
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -481294782
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B21
                  local.get $p2
                  i32.const -295990836
                  i32.gt_s
                  br_if $B21
                  local.get $p2
                  i32.const -435311659
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const -309833733
                  i32.ne
                  br_if $B1
                  br $B3
                end
                local.get $p2
                i32.const -295990835
                i32.eq
                br_if $B5
                local.get $p2
                i32.const -280080411
                i32.eq
                br_if $B5
                local.get $p2
                i32.const -243367326
                i32.eq
                br_if $B5
                br $B1
              end
              block $B22
                local.get $p2
                i32.const 1021567773
                i32.gt_s
                br_if $B22
                block $B23
                  local.get $p2
                  i32.const 244422446
                  i32.gt_s
                  br_if $B23
                  block $B24
                    local.get $p2
                    i32.const -3869283
                    i32.gt_s
                    br_if $B24
                    block $B25
                      local.get $p2
                      i32.const -164236402
                      i32.gt_s
                      br_if $B25
                      local.get $p2
                      i32.const -218771524
                      i32.eq
                      br_if $B5
                      local.get $p2
                      i32.const -205349552
                      i32.eq
                      br_if $B5
                      br $B1
                    end
                    local.get $p2
                    i32.const -164236401
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -120888356
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const -10830951
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  block $B26
                    local.get $p2
                    i32.const 27947537
                    i32.gt_s
                    br_if $B26
                    local.get $p2
                    i32.const -3869282
                    i32.eq
                    br_if $B3
                    local.get $p2
                    i32.const 11657121
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const 27947538
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 188735780
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 232052321
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B27
                  local.get $p2
                  i32.const 659928177
                  i32.gt_s
                  br_if $B27
                  block $B28
                    local.get $p2
                    i32.const 448388384
                    i32.gt_s
                    br_if $B28
                    local.get $p2
                    i32.const 244422447
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const 445272595
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const 448388385
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 477655819
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 637135452
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B29
                  local.get $p2
                  i32.const 789176166
                  i32.gt_s
                  br_if $B29
                  local.get $p2
                  i32.const 659928178
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 668058368
                  i32.eq
                  br_if $B5
                  br $B1
                end
                local.get $p2
                i32.const 789176167
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 955218943
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 1004269330
                i32.eq
                br_if $B5
                br $B1
              end
              block $B30
                local.get $p2
                i32.const 1599367480
                i32.gt_s
                br_if $B30
                block $B31
                  local.get $p2
                  i32.const 1265040992
                  i32.gt_s
                  br_if $B31
                  block $B32
                    local.get $p2
                    i32.const 1178636762
                    i32.gt_s
                    br_if $B32
                    local.get $p2
                    i32.const 1021567774
                    i32.eq
                    br_if $B5
                    local.get $p2
                    i32.const 1092700045
                    i32.eq
                    br_if $B5
                    br $B1
                  end
                  local.get $p2
                  i32.const 1178636763
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 1191587145
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 1213889200
                  i32.eq
                  br_if $B5
                  br $B1
                end
                block $B33
                  local.get $p2
                  i32.const 1347319494
                  i32.gt_s
                  br_if $B33
                  local.get $p2
                  i32.const 1265040993
                  i32.eq
                  br_if $B5
                  local.get $p2
                  i32.const 1292898139
                  i32.eq
                  br_if $B5
                  br $B1
                end
                local.get $p2
                i32.const 1347319495
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 1460301915
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 1498712297
                i32.eq
                br_if $B5
                br $B1
              end
              block $B34
                local.get $p2
                i32.const 1979200438
                i32.gt_s
                br_if $B34
                block $B35
                  local.get $p2
                  i32.const 1679239622
                  i32.gt_s
                  br_if $B35
                  local.get $p2
                  i32.const 1599367481
                  i32.eq
                  br_if $B3
                  local.get $p2
                  i32.const 1638869661
                  i32.eq
                  br_if $B5
                  br $B1
                end
                local.get $p2
                i32.const 1679239623
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 1716719503
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 1935638617
                i32.eq
                br_if $B5
                br $B1
              end
              block $B36
                local.get $p2
                i32.const 2023009381
                i32.gt_s
                br_if $B36
                local.get $p2
                i32.const 1979200439
                i32.eq
                br_if $B5
                local.get $p2
                i32.const 2018360458
                i32.eq
                br_if $B5
                br $B1
              end
              local.get $p2
              i32.const 2023009382
              i32.eq
              br_if $B5
              local.get $p2
              i32.const 2090993658
              i32.eq
              br_if $B5
              local.get $p2
              i32.const 2090083898
              i32.ne
              br_if $B1
            end
            local.get $p2
            i32.eqz
            br_if $B1
            local.get $p1
            i32.const 20
            i32.lt_u
            br_if $B1
            local.get $p0
            i32.load align=1
            i32.const 827544151
            i32.ne
            br_if $B1
            local.get $p0
            i32.load offset=4 align=1
            local.get $p2
            i32.ne
            br_if $B1
            local.get $p0
            i32.load16_u offset=16 align=1
            local.tee $l8
            i32.const -129
            i32.add
            i32.const -128
            i32.lt_u
            br_if $B1
            local.get $p0
            i32.load8_u offset=19
            i32.const 8
            i32.shl
            local.get $p0
            i32.load8_u offset=18
            local.tee $l9
            i32.or
            i32.const 3
            i32.gt_u
            br_if $B1
            i32.const 20
            local.set $l10
            local.get $p1
            i32.const 20
            i32.eq
            br_if $B1
            local.get $l9
            i32.const 1
            i32.and
            local.tee $l11
            local.get $l9
            i32.const 1
            i32.shr_u
            i32.add
            i32.const 3
            i32.shl
            i32.const 8
            i32.add
            local.set $l12
            local.get $p0
            i32.const 2
            i32.add
            local.set $l13
            i32.const 0
            local.set $l14
            i32.const 0
            local.set $l15
            i32.const 0
            local.set $l16
            loop $L37
              local.get $p0
              local.get $l10
              i32.add
              i32.load8_u
              local.tee $l17
              i32.const -96
              i32.add
              i32.const 255
              i32.and
              i32.const 161
              i32.lt_u
              br_if $B1
              local.get $p1
              local.get $l10
              i32.const 1
              i32.add
              local.tee $l18
              i32.sub
              local.get $l12
              local.get $l17
              i32.add
              i32.lt_u
              br_if $B1
              local.get $p0
              local.get $l18
              i32.add
              local.tee $l19
              local.set $p2
              local.get $l17
              local.set $l20
              loop $L38
                block $B39
                  local.get $p2
                  i32.load8_u
                  local.tee $l21
                  i32.const 223
                  i32.and
                  i32.const -65
                  i32.add
                  i32.const 255
                  i32.and
                  i32.const 26
                  i32.lt_u
                  br_if $B39
                  local.get $l21
                  i32.const 95
                  i32.eq
                  br_if $B39
                  local.get $l21
                  i32.const -45
                  i32.add
                  i32.const 255
                  i32.and
                  i32.const 12
                  i32.gt_u
                  br_if $B1
                end
                local.get $p2
                i32.const 1
                i32.add
                local.set $p2
                local.get $l20
                i32.const -1
                i32.add
                local.tee $l20
                br_if $L38
              end
              block $B40
                local.get $l14
                i32.eqz
                br_if $B40
                local.get $l16
                i32.eqz
                br_if $B40
                i32.const 1
                local.set $l20
                i32.const 0
                local.set $p2
                block $B41
                  local.get $l19
                  i32.load8_u
                  local.get $l14
                  i32.load8_u
                  i32.ne
                  br_if $B41
                  block $B42
                    block $B43
                      block $B44
                        local.get $l16
                        i32.const -1
                        i32.add
                        local.tee $p2
                        local.get $l17
                        i32.const -1
                        i32.add
                        local.tee $l20
                        local.get $p2
                        local.get $l20
                        i32.lt_u
                        select
                        local.tee $l20
                        br_if $B44
                        i32.const 1
                        local.set $l21
                        br $B43
                      end
                      local.get $l13
                      local.get $l10
                      i32.add
                      local.set $l21
                      local.get $l14
                      i32.const 1
                      i32.add
                      local.set $l22
                      i32.const 0
                      local.set $p2
                      loop $L45
                        local.get $l21
                        local.get $p2
                        i32.add
                        i32.load8_u
                        local.get $l22
                        local.get $p2
                        i32.add
                        i32.load8_u
                        i32.ne
                        br_if $B42
                        local.get $l20
                        local.get $p2
                        i32.const 1
                        i32.add
                        local.tee $p2
                        i32.ne
                        br_if $L45
                      end
                      local.get $p2
                      i32.const 1
                      i32.add
                      local.set $l21
                    end
                    local.get $l20
                    i32.const 1
                    i32.add
                    local.set $p2
                    local.get $l21
                    local.get $l16
                    i32.lt_u
                    local.set $l20
                    br $B41
                  end
                  local.get $p2
                  i32.const 1
                  i32.add
                  local.tee $p2
                  local.get $l16
                  i32.lt_u
                  local.set $l20
                end
                local.get $p2
                local.get $l17
                i32.eq
                br_if $B1
                local.get $l20
                i32.eqz
                br_if $B40
                local.get $l14
                local.get $p2
                i32.add
                i32.load8_u
                local.get $l19
                local.get $p2
                i32.add
                i32.load8_u
                i32.gt_u
                br_if $B1
              end
              local.get $l18
              local.get $l17
              i32.add
              local.set $l18
              local.get $p0
              local.get $l10
              local.get $l17
              i32.add
              i32.add
              local.set $l21
              i32.const 0
              local.set $p2
              loop $L46
                local.get $l21
                local.get $p2
                i32.add
                local.tee $l20
                i32.const 8
                i32.add
                i64.load8_u
                i64.const 8
                i64.shl
                local.get $l20
                i32.const 7
                i32.add
                i64.load8_u
                i64.or
                i64.const 32752
                i64.and
                i64.const 32752
                i64.eq
                br_if $B1
                local.get $p2
                i32.const 8
                i32.add
                local.tee $p2
                local.get $l12
                i32.lt_u
                br_if $L46
              end
              local.get $l18
              local.get $l12
              i32.add
              local.set $l10
              block $B47
                local.get $l15
                i32.const 1
                i32.add
                local.tee $l15
                local.get $l8
                i32.ge_u
                br_if $B47
                local.get $l19
                local.set $l14
                local.get $l17
                local.set $l16
                local.get $l10
                local.get $p1
                i32.ne
                br_if $L37
              end
            end
            local.get $l15
            local.get $l8
            i32.lt_u
            br_if $B1
            local.get $l10
            local.get $p1
            i32.ne
            br_if $B1
            block $B48
              local.get $p4
              br_if $B48
              f64.const 0x1p+0 (;=1;)
              local.set $l7
              block $B49
                block $B50
                  block $B51
                    local.get $p3
                    br_table $B0 $B51 $B48 $B48 $B48 $B48 $B48 $B48 $B48 $B48 $B48 $B50 $B49 $B48
                  end
                  local.get $l8
                  f64.convert_i32_u
                  local.set $l7
                  br $B0
                end
                local.get $p0
                i32.load offset=8 align=1
                f64.convert_i32_u
                local.set $l7
                br $B0
              end
              local.get $p0
              i32.load offset=12 align=1
              f64.convert_i32_u
              local.set $l7
              br $B0
            end
            local.get $p4
            local.get $l8
            i32.ge_u
            br_if $B1
            local.get $p0
            i32.const 20
            i32.add
            local.set $p2
            block $B52
              block $B53
                local.get $l11
                br_if $B53
                block $B54
                  local.get $l9
                  i32.const 2
                  i32.lt_u
                  br_if $B54
                  i32.const 0
                  local.set $p1
                  loop $L55
                    local.get $l8
                    local.get $p1
                    i32.eq
                    br_if $B1
                    local.get $p2
                    i32.const 1
                    i32.add
                    local.tee $l21
                    local.get $p2
                    i32.load8_u
                    local.tee $l20
                    i32.add
                    local.tee $p0
                    i32.const 16
                    i32.add
                    local.set $p2
                    local.get $p1
                    local.get $p4
                    i32.lt_u
                    local.set $l12
                    local.get $p1
                    i32.const 1
                    i32.add
                    local.set $p1
                    local.get $l12
                    br_if $L55
                  end
                  local.get $p0
                  f64.load offset=8 align=1
                  local.set $l23
                  f64.const 0x0p+0 (;=0;)
                  local.set $l24
                  br $B52
                end
                i32.const 0
                local.set $p1
                loop $L56
                  local.get $l8
                  local.get $p1
                  i32.eq
                  br_if $B1
                  local.get $p2
                  i32.const 1
                  i32.add
                  local.tee $l21
                  local.get $p2
                  i32.load8_u
                  local.tee $l20
                  i32.add
                  local.tee $p0
                  i32.const 8
                  i32.add
                  local.set $p2
                  local.get $p1
                  local.get $p4
                  i32.lt_u
                  local.set $l12
                  local.get $p1
                  i32.const 1
                  i32.add
                  local.set $p1
                  local.get $l12
                  br_if $L56
                end
                f64.const 0x0p+0 (;=0;)
                local.set $l23
                f64.const 0x0p+0 (;=0;)
                local.set $l24
                br $B52
              end
              block $B57
                block $B58
                  local.get $l9
                  i32.const 2
                  i32.lt_u
                  br_if $B58
                  i32.const 0
                  local.set $p1
                  loop $L59
                    local.get $l8
                    local.get $p1
                    i32.eq
                    br_if $B1
                    local.get $p2
                    i32.const 1
                    i32.add
                    local.tee $l21
                    local.get $p2
                    i32.load8_u
                    local.tee $l20
                    i32.add
                    local.tee $p0
                    i32.const 24
                    i32.add
                    local.set $p2
                    local.get $p1
                    local.get $p4
                    i32.lt_u
                    local.set $l12
                    local.get $p1
                    i32.const 1
                    i32.add
                    local.set $p1
                    local.get $l12
                    br_if $L59
                  end
                  local.get $p0
                  f64.load offset=16 align=1
                  local.set $l23
                  br $B57
                end
                i32.const 0
                local.set $p1
                loop $L60
                  local.get $l8
                  local.get $p1
                  i32.eq
                  br_if $B1
                  local.get $p2
                  i32.const 1
                  i32.add
                  local.tee $l21
                  local.get $p2
                  i32.load8_u
                  local.tee $l20
                  i32.add
                  local.tee $p0
                  i32.const 16
                  i32.add
                  local.set $p2
                  local.get $p1
                  local.get $p4
                  i32.lt_u
                  local.set $l12
                  local.get $p1
                  i32.const 1
                  i32.add
                  local.set $p1
                  local.get $l12
                  br_if $L60
                end
                f64.const 0x0p+0 (;=0;)
                local.set $l23
              end
              local.get $p0
              f64.load offset=8 align=1
              local.set $l24
            end
            local.get $p0
            f64.load align=1
            local.set $l7
            block $B61
              block $B62
                block $B63
                  block $B64
                    local.get $p3
                    i32.const -2
                    i32.add
                    br_table $B0 $B62 $B61 $B64 $B63 $B1
                  end
                  local.get $l20
                  f64.convert_i32_u
                  local.set $l7
                  br $B0
                end
                f64.const nan (;=nan;)
                local.set $l7
                local.get $p5
                local.get $l20
                i32.ge_u
                br_if $B0
                local.get $l21
                local.get $p5
                i32.add
                i32.load8_u
                f64.convert_i32_u
                local.set $l7
                br $B0
              end
              local.get $l24
              local.set $l7
              local.get $l11
              i32.eqz
              br_if $B1
              br $B0
            end
            local.get $l23
            local.set $l7
            local.get $l9
            i32.const 1
            i32.le_u
            br_if $B1
            br $B0
          end
          local.get $p1
          i32.const 872
          i32.ne
          br_if $B1
          local.get $p0
          i32.load align=1
          i32.const 827278423
          i32.ne
          br_if $B1
          local.get $p0
          i32.load offset=4 align=1
          i32.const -738481236
          i32.ne
          br_if $B1
          local.get $p0
          i64.load8_u offset=9
          i64.const 8
          i64.shl
          local.get $p0
          i32.load8_u offset=8
          local.tee $p5
          i64.extend_i32_u
          i64.or
          i64.const 1
          i64.gt_u
          br_if $B1
          local.get $p0
          i64.load8_u offset=11
          i64.const 8
          i64.shl
          local.get $p0
          i32.load8_u offset=10
          local.tee $l20
          i64.extend_i32_u
          i64.or
          i64.const 100
          i64.gt_u
          br_if $B1
          local.get $p0
          i32.load offset=12 align=1
          br_if $B1
          local.get $p0
          i32.load8_s offset=23
          i32.const 0
          i32.lt_s
          br_if $B1
          i32.const 16
          local.set $p2
          loop $L65
            local.get $p0
            local.get $p2
            i32.add
            local.tee $p1
            i32.const 7
            i32.add
            i64.load8_u
            i64.const 8
            i64.shl
            local.get $p1
            i32.const 6
            i32.add
            i64.load8_u
            i64.or
            i64.const 32752
            i64.and
            i64.const 32752
            i64.eq
            br_if $B1
            block $B66
              local.get $p2
              i32.const 863
              i32.gt_u
              br_if $B66
              local.get $p1
              i32.const 15
              i32.add
              i64.load8_u
              i64.const 8
              i64.shl
              local.get $p1
              i32.const 14
              i32.add
              i64.load8_u
              i64.or
              i64.const 32752
              i64.and
              i64.const 32752
              i64.eq
              br_if $B1
              local.get $p2
              i32.const 16
              i32.add
              local.set $p2
              br $L65
            end
          end
          local.get $p0
          i32.const 16
          i32.add
          call $f1
          local.set $l23
          local.get $l6
          local.get $l20
          i32.store offset=20
          local.get $l6
          local.get $p5
          i32.store offset=16
          local.get $l6
          local.get $l23
          f64.store offset=8
          local.get $l6
          local.get $p0
          i64.load offset=24 align=1
          i64.store offset=24
          local.get $l6
          local.get $p0
          i64.load offset=32 align=1
          i64.store offset=32
          local.get $l6
          local.get $p0
          i64.load offset=40 align=1
          i64.store offset=40
          local.get $l6
          local.get $p0
          i64.load offset=48 align=1
          i64.store offset=48
          local.get $l6
          local.get $p0
          i64.load offset=56 align=1
          i64.store offset=56
          local.get $l6
          local.get $p0
          i64.load offset=64 align=1
          i64.store offset=64
          local.get $l6
          local.get $p0
          i64.load offset=72 align=1
          i64.store offset=72
          local.get $l6
          local.get $p0
          i64.load offset=80 align=1
          i64.store offset=80
          local.get $l6
          local.get $p0
          i64.load offset=88 align=1
          i64.store offset=88
          local.get $l6
          local.get $p0
          i64.load offset=96 align=1
          i64.store offset=96
          local.get $l6
          local.get $p0
          i64.load offset=104 align=1
          i64.store offset=104
          local.get $l6
          local.get $p0
          i64.load offset=112 align=1
          i64.store offset=112
          local.get $l6
          local.get $p0
          i64.load offset=120 align=1
          i64.store offset=120
          local.get $l6
          local.get $p0
          i64.load offset=128 align=1
          i64.store offset=128
          local.get $l6
          local.get $p0
          i64.load offset=136 align=1
          i64.store offset=136
          local.get $l6
          local.get $p0
          i64.load offset=144 align=1
          i64.store offset=144
          local.get $l6
          local.get $p0
          i64.load offset=152 align=1
          i64.store offset=152
          local.get $l6
          local.get $p0
          i64.load offset=160 align=1
          i64.store offset=160
          local.get $l6
          local.get $p0
          i64.load offset=168 align=1
          i64.store offset=168
          local.get $l6
          local.get $p0
          i64.load offset=176 align=1
          i64.store offset=176
          local.get $l6
          local.get $p0
          i64.load offset=184 align=1
          i64.store offset=184
          local.get $l6
          local.get $p0
          i64.load offset=192 align=1
          i64.store offset=192
          local.get $l6
          local.get $p0
          i64.load offset=200 align=1
          i64.store offset=200
          local.get $l6
          local.get $p0
          i64.load offset=208 align=1
          i64.store offset=208
          local.get $l6
          local.get $p0
          i64.load offset=216 align=1
          i64.store offset=216
          local.get $l6
          local.get $p0
          i64.load offset=224 align=1
          i64.store offset=224
          local.get $l6
          local.get $p0
          i64.load offset=232 align=1
          i64.store offset=232
          local.get $l6
          local.get $p0
          i64.load offset=240 align=1
          i64.store offset=240
          local.get $l6
          local.get $p0
          i64.load offset=248 align=1
          i64.store offset=248
          local.get $l6
          local.get $p0
          i64.load offset=256 align=1
          i64.store offset=256
          local.get $l6
          local.get $p0
          i64.load offset=264 align=1
          i64.store offset=264
          local.get $l6
          local.get $p0
          i64.load offset=272 align=1
          i64.store offset=272
          local.get $l6
          local.get $p0
          i64.load offset=280 align=1
          i64.store offset=280
          local.get $l6
          local.get $p0
          i64.load offset=288 align=1
          i64.store offset=288
          local.get $l6
          local.get $p0
          i64.load offset=296 align=1
          i64.store offset=296
          local.get $l6
          local.get $p0
          i64.load offset=304 align=1
          i64.store offset=304
          local.get $l6
          local.get $p0
          i64.load offset=312 align=1
          i64.store offset=312
          local.get $l6
          local.get $p0
          i64.load offset=320 align=1
          i64.store offset=320
          local.get $l6
          local.get $p0
          i64.load offset=328 align=1
          i64.store offset=328
          local.get $l6
          local.get $p0
          i64.load offset=336 align=1
          i64.store offset=336
          local.get $l6
          local.get $p0
          i64.load offset=344 align=1
          i64.store offset=344
          local.get $l6
          local.get $p0
          i64.load offset=352 align=1
          i64.store offset=352
          local.get $l6
          local.get $p0
          i64.load offset=360 align=1
          i64.store offset=360
          local.get $l6
          local.get $p0
          i64.load offset=368 align=1
          i64.store offset=368
          local.get $l6
          local.get $p0
          i64.load offset=376 align=1
          i64.store offset=376
          local.get $l6
          local.get $p0
          i64.load offset=384 align=1
          i64.store offset=384
          local.get $l6
          local.get $p0
          i64.load offset=392 align=1
          i64.store offset=392
          local.get $l6
          local.get $p0
          i64.load offset=400 align=1
          i64.store offset=400
          local.get $l6
          local.get $p0
          i64.load offset=408 align=1
          i64.store offset=408
          local.get $l6
          local.get $p0
          i64.load offset=416 align=1
          i64.store offset=416
          local.get $l6
          local.get $p0
          i64.load offset=424 align=1
          i64.store offset=424
          local.get $l6
          local.get $p0
          i64.load offset=432 align=1
          i64.store offset=432
          local.get $l6
          local.get $p0
          i64.load offset=440 align=1
          i64.store offset=440
          local.get $l6
          local.get $p0
          i64.load offset=448 align=1
          i64.store offset=448
          local.get $l6
          local.get $p0
          i64.load offset=456 align=1
          i64.store offset=456
          local.get $l6
          local.get $p0
          i64.load offset=464 align=1
          i64.store offset=464
          local.get $l6
          local.get $p0
          i64.load offset=472 align=1
          i64.store offset=472
          local.get $l6
          local.get $p0
          i64.load offset=480 align=1
          i64.store offset=480
          local.get $l6
          local.get $p0
          i64.load offset=488 align=1
          i64.store offset=488
          local.get $l6
          local.get $p0
          i64.load offset=496 align=1
          i64.store offset=496
          local.get $l6
          local.get $p0
          i64.load offset=504 align=1
          i64.store offset=504
          local.get $l6
          local.get $p0
          i64.load offset=512 align=1
          i64.store offset=512
          local.get $l6
          local.get $p0
          i64.load offset=520 align=1
          i64.store offset=520
          local.get $l6
          local.get $p0
          i64.load offset=528 align=1
          i64.store offset=528
          local.get $l6
          local.get $p0
          i64.load offset=536 align=1
          i64.store offset=536
          local.get $l6
          local.get $p0
          i64.load offset=544 align=1
          i64.store offset=544
          local.get $l6
          local.get $p0
          i64.load offset=552 align=1
          i64.store offset=552
          local.get $l6
          local.get $p0
          i64.load offset=560 align=1
          i64.store offset=560
          local.get $l6
          local.get $p0
          i64.load offset=568 align=1
          i64.store offset=568
          local.get $l6
          local.get $p0
          i64.load offset=576 align=1
          i64.store offset=576
          local.get $l6
          local.get $p0
          i64.load offset=584 align=1
          i64.store offset=584
          local.get $l6
          local.get $p0
          i64.load offset=592 align=1
          i64.store offset=592
          local.get $l6
          local.get $p0
          i64.load offset=600 align=1
          i64.store offset=600
          local.get $l6
          local.get $p0
          i64.load offset=608 align=1
          i64.store offset=608
          local.get $l6
          local.get $p0
          i64.load offset=616 align=1
          i64.store offset=616
          local.get $l6
          local.get $p0
          i64.load offset=624 align=1
          i64.store offset=624
          local.get $l6
          local.get $p0
          i64.load offset=632 align=1
          i64.store offset=632
          local.get $l6
          local.get $p0
          i64.load offset=640 align=1
          i64.store offset=640
          local.get $l6
          local.get $p0
          i64.load offset=648 align=1
          i64.store offset=648
          local.get $l6
          local.get $p0
          i64.load offset=656 align=1
          i64.store offset=656
          local.get $l6
          local.get $p0
          i64.load offset=664 align=1
          i64.store offset=664
          local.get $l6
          local.get $p0
          i64.load offset=672 align=1
          i64.store offset=672
          local.get $l6
          local.get $p0
          i64.load offset=680 align=1
          i64.store offset=680
          local.get $l6
          local.get $p0
          i64.load offset=688 align=1
          i64.store offset=688
          local.get $l6
          local.get $p0
          i64.load offset=696 align=1
          i64.store offset=696
          local.get $l6
          local.get $p0
          i64.load offset=704 align=1
          i64.store offset=704
          local.get $l6
          local.get $p0
          i64.load offset=712 align=1
          i64.store offset=712
          local.get $l6
          local.get $p0
          i64.load offset=720 align=1
          i64.store offset=720
          local.get $l6
          local.get $p0
          i64.load offset=728 align=1
          i64.store offset=728
          local.get $l6
          local.get $p0
          i64.load offset=736 align=1
          i64.store offset=736
          local.get $l6
          local.get $p0
          i64.load offset=744 align=1
          i64.store offset=744
          local.get $l6
          local.get $p0
          i64.load offset=752 align=1
          i64.store offset=752
          local.get $l6
          local.get $p0
          i64.load offset=760 align=1
          i64.store offset=760
          local.get $l6
          local.get $p0
          i64.load offset=768 align=1
          i64.store offset=768
          local.get $l6
          local.get $p0
          i64.load offset=776 align=1
          i64.store offset=776
          local.get $l6
          local.get $p0
          i64.load offset=784 align=1
          i64.store offset=784
          local.get $l6
          local.get $p0
          i64.load offset=792 align=1
          i64.store offset=792
          local.get $l6
          local.get $p0
          i64.load offset=800 align=1
          i64.store offset=800
          local.get $l6
          local.get $p0
          i64.load offset=808 align=1
          i64.store offset=808
          local.get $l6
          local.get $p0
          i64.load offset=816 align=1
          i64.store offset=816
          local.get $l6
          local.get $p0
          i64.load offset=824 align=1
          i64.store offset=824
          local.get $l6
          local.get $p0
          i64.load offset=832 align=1
          i64.store offset=832
          local.get $l6
          local.get $p0
          i64.load offset=840 align=1
          i64.store offset=840
          local.get $l6
          local.get $p0
          i64.load offset=848 align=1
          i64.store offset=848
          local.get $l6
          local.get $p0
          i64.load offset=856 align=1
          i64.store offset=856
          local.get $l6
          local.get $p0
          i64.load offset=864 align=1
          i64.store offset=864
          block $B67
            block $B68
              block $B69
                block $B70
                  block $B71
                    block $B72
                      block $B73
                        block $B74
                          block $B75
                            block $B76
                              block $B77
                                block $B78
                                  block $B79
                                    block $B80
                                      block $B81
                                        block $B82
                                          block $B83
                                            block $B84
                                              block $B85
                                                block $B86
                                                  block $B87
                                                    block $B88
                                                      block $B89
                                                        block $B90
                                                          block $B91
                                                            block $B92
                                                              local.get $p4
                                                              br_if $B92
                                                              f64.const 0x1.8p+1 (;=3;)
                                                              local.set $l7
                                                              block $B93
                                                                block $B94
                                                                  block $B95
                                                                    local.get $p3
                                                                    br_table $B0 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B1 $B95 $B94 $B93 $B91 $B89 $B87 $B85 $B83 $B81 $B79 $B77 $B75 $B73 $B71 $B69 $B67 $B1
                                                                  end
                                                                  local.get $l23
                                                                  local.set $l7
                                                                  br $B0
                                                                end
                                                                local.get $p5
                                                                f64.convert_i32_u
                                                                local.set $l7
                                                                br $B0
                                                              end
                                                              local.get $l20
                                                              f64.convert_i32_u
                                                              local.set $l7
                                                              br $B0
                                                            end
                                                            block $B96
                                                              local.get $p3
                                                              i32.const -16
                                                              i32.add
                                                              br_table $B96 $B90 $B88 $B86 $B84 $B82 $B80 $B78 $B76 $B74 $B72 $B70 $B68 $B1
                                                            end
                                                            local.get $p4
                                                            i32.const 2
                                                            i32.gt_u
                                                            br_if $B1
                                                          end
                                                          local.get $l6
                                                          i32.const 8
                                                          i32.add
                                                          i32.const 16
                                                          i32.add
                                                          local.get $p4
                                                          i32.const 3
                                                          i32.shl
                                                          i32.add
                                                          f64.load
                                                          local.set $l7
                                                          br $B0
                                                        end
                                                        local.get $p4
                                                        i32.const 3
                                                        i32.gt_u
                                                        br_if $B1
                                                      end
                                                      local.get $l6
                                                      i32.const 48
                                                      i32.add
                                                      local.get $p4
                                                      i32.const 3
                                                      i32.shl
                                                      i32.add
                                                      f64.load
                                                      local.set $l7
                                                      br $B0
                                                    end
                                                    local.get $p4
                                                    i32.const 2
                                                    i32.gt_u
                                                    br_if $B1
                                                  end
                                                  local.get $l6
                                                  i32.const 80
                                                  i32.add
                                                  local.get $p4
                                                  i32.const 3
                                                  i32.shl
                                                  i32.add
                                                  f64.load
                                                  local.set $l7
                                                  br $B0
                                                end
                                                local.get $p4
                                                i32.const 2
                                                i32.gt_u
                                                br_if $B1
                                              end
                                              local.get $l6
                                              i32.const 104
                                              i32.add
                                              local.get $p4
                                              i32.const 3
                                              i32.shl
                                              i32.add
                                              f64.load
                                              local.set $l7
                                              br $B0
                                            end
                                            local.get $p4
                                            i32.const 3
                                            i32.gt_u
                                            br_if $B1
                                          end
                                          local.get $l6
                                          i32.const 128
                                          i32.add
                                          local.get $p4
                                          i32.const 3
                                          i32.shl
                                          i32.add
                                          f64.load
                                          local.set $l7
                                          br $B0
                                        end
                                        local.get $p4
                                        i32.const 2
                                        i32.gt_u
                                        br_if $B1
                                      end
                                      local.get $l6
                                      i32.const 160
                                      i32.add
                                      local.get $p4
                                      i32.const 3
                                      i32.shl
                                      i32.add
                                      f64.load
                                      local.set $l7
                                      br $B0
                                    end
                                    local.get $p4
                                    i32.const 2
                                    i32.gt_u
                                    br_if $B1
                                  end
                                  local.get $l6
                                  i32.const 184
                                  i32.add
                                  local.get $p4
                                  i32.const 3
                                  i32.shl
                                  i32.add
                                  f64.load
                                  local.set $l7
                                  br $B0
                                end
                                local.get $p4
                                i32.const 2
                                i32.gt_u
                                br_if $B1
                              end
                              local.get $l6
                              i32.const 208
                              i32.add
                              local.get $p4
                              i32.const 3
                              i32.shl
                              i32.add
                              f64.load
                              local.set $l7
                              br $B0
                            end
                            local.get $p4
                            i32.const 19
                            i32.gt_u
                            br_if $B1
                          end
                          local.get $l6
                          i32.const 232
                          i32.add
                          local.get $p4
                          i32.const 3
                          i32.shl
                          i32.add
                          f64.load
                          local.set $l7
                          br $B0
                        end
                        local.get $p4
                        i32.const 19
                        i32.gt_u
                        br_if $B1
                      end
                      local.get $l6
                      i32.const 392
                      i32.add
                      local.get $p4
                      i32.const 3
                      i32.shl
                      i32.add
                      f64.load
                      local.set $l7
                      br $B0
                    end
                    local.get $p4
                    i32.const 19
                    i32.gt_u
                    br_if $B1
                  end
                  local.get $l6
                  i32.const 552
                  i32.add
                  local.get $p4
                  i32.const 3
                  i32.shl
                  i32.add
                  f64.load
                  local.set $l7
                  br $B0
                end
                local.get $p4
                i32.const 9
                i32.gt_u
                br_if $B1
              end
              local.get $l6
              i32.const 712
              i32.add
              local.get $p4
              i32.const 3
              i32.shl
              i32.add
              f64.load
              local.set $l7
              br $B0
            end
            local.get $p4
            i32.const 9
            i32.gt_u
            br_if $B1
          end
          local.get $l6
          i32.const 792
          i32.add
          local.get $p4
          i32.const 3
          i32.shl
          i32.add
          f64.load
          local.set $l7
          br $B0
        end
        local.get $p2
        i32.eqz
        br_if $B1
        local.get $p1
        i32.const 24
        i32.lt_u
        br_if $B1
        local.get $p0
        i32.load align=1
        i32.const 826954327
        i32.ne
        br_if $B1
        local.get $p0
        i32.load offset=4 align=1
        local.get $p2
        i32.ne
        br_if $B1
        local.get $p0
        i32.load8_u offset=14
        local.tee $p2
        i64.extend_i32_u
        i64.const 16
        i64.shl
        local.get $p0
        i32.load8_u offset=13
        local.tee $l20
        i64.extend_i32_u
        i64.const 8
        i64.shl
        i64.or
        local.get $p0
        i32.load8_u offset=15
        local.tee $l21
        i64.extend_i32_u
        i64.const 24
        i64.shl
        i64.or
        i64.const 999999999
        i64.gt_u
        br_if $B1
        local.get $p0
        i32.load8_u offset=23
        local.get $p0
        i32.load8_u offset=22
        i32.or
        br_if $B1
        local.get $p0
        i32.load8_u offset=17
        i32.const 8
        i32.shl
        local.get $p0
        i32.load8_u offset=16
        local.tee $l16
        i32.or
        local.tee $l9
        i32.const 128
        i32.gt_u
        br_if $B1
        local.get $p0
        i32.load8_u offset=19
        i32.const 8
        i32.shl
        local.get $p0
        i32.load8_u offset=18
        local.tee $l19
        i32.or
        local.tee $l14
        i32.const 7
        i32.gt_u
        br_if $B1
        local.get $l9
        i32.eqz
        local.tee $l12
        local.get $l14
        i32.const 0
        i32.ne
        i32.and
        br_if $B1
        local.get $p0
        i32.load8_u offset=21
        local.tee $l17
        br_if $B1
        local.get $p1
        i32.const -24
        i32.add
        local.get $l17
        i32.const 8
        i32.shl
        local.get $p0
        i32.load8_u offset=20
        i32.or
        local.tee $l22
        i32.lt_u
        br_if $B1
        local.get $p0
        i32.const 24
        i32.add
        local.tee $l15
        local.get $l22
        call $f2
        i32.eqz
        br_if $B1
        local.get $l22
        i32.const 24
        i32.add
        local.set $l17
        block $B97
          local.get $l9
          i32.eqz
          br_if $B97
          local.get $l17
          local.get $p1
          i32.eq
          br_if $B97
          local.get $l6
          i32.const 28
          i32.add
          local.set $l10
          i32.const 1
          local.set $l8
          loop $L98
            local.get $p0
            local.get $l17
            i32.add
            i32.load8_u
            local.tee $l12
            i32.const -96
            i32.add
            i32.const 255
            i32.and
            i32.const 161
            i32.lt_u
            br_if $B1
            local.get $p1
            local.get $l17
            i32.const 1
            i32.add
            local.tee $l17
            i32.sub
            local.get $l12
            i32.lt_u
            br_if $B1
            local.get $p0
            local.get $l17
            i32.add
            local.tee $l18
            local.get $l12
            call $f2
            i32.eqz
            br_if $B1
            local.get $l10
            local.get $l12
            i32.store
            local.get $l10
            i32.const -4
            i32.add
            local.get $l18
            i32.store
            local.get $l17
            local.get $l12
            i32.add
            local.set $l17
            local.get $l8
            local.get $l9
            i32.ge_u
            local.tee $l12
            br_if $B97
            local.get $l10
            i32.const 8
            i32.add
            local.set $l10
            local.get $l8
            i32.const 1
            i32.add
            local.set $l8
            local.get $l17
            local.get $p1
            i32.ne
            br_if $L98
          end
        end
        local.get $l12
        i32.eqz
        br_if $B1
        local.get $p1
        local.get $l17
        i32.sub
        local.get $l19
        i32.const 2
        i32.shr_u
        local.get $l19
        i32.const 1
        i32.and
        local.tee $l8
        i32.add
        local.get $l19
        i32.const 1
        i32.shr_u
        i32.const 1
        i32.and
        i32.add
        local.get $l16
        i32.const 3
        i32.shl
        local.tee $l18
        i32.mul
        i32.ne
        br_if $B1
        block $B99
          local.get $p1
          local.get $l17
          i32.le_u
          br_if $B99
          local.get $l17
          local.set $l12
          loop $L100
            local.get $p0
            local.get $l12
            i32.add
            local.tee $l10
            i32.const 7
            i32.add
            i64.load8_u
            i64.const 8
            i64.shl
            local.get $l10
            i32.const 6
            i32.add
            i64.load8_u
            i64.or
            i64.const 32752
            i64.and
            i64.const 32752
            i64.eq
            br_if $B1
            local.get $l12
            i32.const 8
            i32.add
            local.tee $l12
            local.get $p1
            i32.lt_u
            br_if $L100
          end
        end
        local.get $l6
        local.get $p0
        local.get $l17
        i32.add
        local.tee $p1
        i32.const 0
        local.get $l8
        select
        i32.store offset=1056
        local.get $l6
        local.get $l19
        i32.const 30
        i32.shl
        i32.const 31
        i32.shr_s
        local.tee $l12
        local.get $p1
        local.get $l18
        i32.const 0
        local.get $l8
        select
        i32.add
        local.tee $p1
        i32.and
        i32.store offset=1060
        local.get $l6
        i32.const 0
        local.get $p1
        local.get $l12
        local.get $l18
        i32.and
        i32.add
        local.get $l14
        i32.const 4
        i32.lt_u
        select
        i32.store offset=1064
        block $B101
          local.get $p4
          br_if $B101
          f64.const 0x1p+1 (;=2;)
          local.set $l7
          block $B102
            block $B103
              block $B104
                block $B105
                  block $B106
                    local.get $p3
                    br_table $B0 $B106 $B101 $B101 $B101 $B101 $B101 $B103 $B102 $B105 $B104 $B101
                  end
                  local.get $l9
                  f64.convert_i32_u
                  local.set $l7
                  br $B0
                end
                local.get $p0
                i32.load offset=8 align=1
                f64.convert_i32_s
                local.set $l7
                br $B0
              end
              local.get $p2
              i32.const 16
              i32.shl
              local.get $l20
              i32.const 8
              i32.shl
              i32.or
              local.get $l21
              i32.const 24
              i32.shl
              i32.or
              local.get $p0
              i32.load8_u offset=12
              i32.or
              f64.convert_i32_u
              local.set $l7
              br $B0
            end
            local.get $l22
            f64.convert_i32_u
            local.set $l7
            br $B0
          end
          local.get $p5
          local.get $l22
          i32.ge_u
          br_if $B1
          local.get $l15
          local.get $p5
          i32.add
          i32.load8_u
          f64.convert_i32_u
          local.set $l7
          br $B0
        end
        f64.const nan (;=nan;)
        local.set $l7
        local.get $p4
        local.get $l9
        i32.ge_u
        br_if $B0
        block $B107
          block $B108
            block $B109
              local.get $p3
              i32.const -5
              i32.add
              br_table $B109 $B108 $B107
            end
            local.get $l6
            i32.const 8
            i32.add
            local.get $p4
            i32.const 3
            i32.shl
            i32.add
            i32.load offset=20
            f64.convert_i32_u
            local.set $l7
            br $B0
          end
          local.get $p5
          local.get $l6
          i32.const 8
          i32.add
          local.get $p4
          i32.const 3
          i32.shl
          i32.add
          local.tee $p2
          i32.load offset=20
          i32.ge_u
          br_if $B0
          local.get $p2
          i32.const 16
          i32.add
          i32.load
          local.get $p5
          i32.add
          i32.load8_u
          f64.convert_i32_u
          local.set $l7
          br $B0
        end
        local.get $p3
        i32.const -2
        i32.add
        local.tee $p2
        i32.const 2
        i32.gt_u
        br_if $B0
        local.get $l6
        i32.const 1056
        i32.add
        local.set $p0
        block $B110
          block $B111
            block $B112
              i32.const 1
              local.get $p2
              i32.shl
              i32.const -1
              i32.add
              br_table $B110 $B112 $B0 $B111 $B0
            end
            local.get $l6
            i32.const 1060
            i32.add
            local.set $p0
            br $B110
          end
          local.get $l6
          i32.const 1064
          i32.add
          local.set $p0
        end
        local.get $p0
        i32.load
        local.tee $p2
        i32.eqz
        br_if $B0
        local.get $p2
        local.get $p4
        i32.const 3
        i32.shl
        i32.add
        f64.load align=1
        local.set $l7
        br $B0
      end
      f64.const nan (;=nan;)
      local.set $l7
    end
    local.get $l6
    i32.const 1072
    i32.add
    global.set $g0
    local.get $l7)
  (func $f1 (type $t1) (param $p0 i32) (result f64)
    local.get $p0
    f64.load align=1)
  (func $f2 (type $t2) (param $p0 i32) (param $p1 i32) (result i32)
    (local $l2 i32) (local $l3 i32) (local $l4 i32) (local $l5 i32) (local $l6 i32)
    block $B0
      local.get $p1
      i32.eqz
      br_if $B0
      local.get $p0
      i32.const 1
      i32.add
      local.set $l2
      i32.const 0
      local.set $l3
      loop $L1
        block $B2
          block $B3
            local.get $p0
            local.get $l3
            i32.add
            i32.load8_u
            local.tee $l4
            i32.eqz
            br_if $B3
            local.get $l3
            i32.const 1
            i32.add
            local.set $l5
            block $B4
              local.get $l4
              i32.extend8_s
              i32.const -1
              i32.le_s
              br_if $B4
              local.get $l5
              local.set $l3
              br $B2
            end
            local.get $l4
            i32.const 11
            i32.add
            i32.const 255
            i32.and
            i32.const 205
            i32.lt_u
            br_if $B3
            i32.const 1
            i32.const 2
            i32.const 3
            local.get $l4
            i32.const 240
            i32.lt_u
            select
            local.get $l4
            i32.const 224
            i32.lt_u
            select
            local.tee $l6
            local.get $p1
            local.get $l5
            i32.sub
            i32.gt_u
            br_if $B3
            block $B5
              block $B6
                block $B7
                  block $B8
                    block $B9
                      local.get $l4
                      i32.const -224
                      i32.add
                      br_table $B9 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B5 $B8 $B5 $B5 $B7 $B5 $B5 $B5 $B6 $B5
                    end
                    local.get $p0
                    local.get $l5
                    i32.add
                    i32.load8_u
                    i32.const 160
                    i32.ge_u
                    br_if $B5
                    br $B3
                  end
                  local.get $p0
                  local.get $l5
                  i32.add
                  i32.load8_u
                  i32.const 159
                  i32.le_u
                  br_if $B5
                  br $B3
                end
                local.get $p0
                local.get $l5
                i32.add
                i32.load8_u
                i32.const 144
                i32.ge_u
                br_if $B5
                br $B3
              end
              local.get $p0
              local.get $l5
              i32.add
              i32.load8_u
              i32.const 143
              i32.gt_u
              br_if $B3
            end
            local.get $l2
            local.get $l3
            i32.add
            local.set $l4
            local.get $l6
            local.get $l3
            i32.add
            i32.const 1
            i32.add
            local.set $l3
            loop $L10
              local.get $l4
              i32.load8_s
              i32.const -64
              i32.ge_s
              br_if $B3
              local.get $l4
              i32.const 1
              i32.add
              local.set $l4
              local.get $l6
              i32.const -1
              i32.add
              local.tee $l6
              i32.eqz
              br_if $B2
              br $L10
            end
          end
          i32.const 0
          return
        end
        local.get $l3
        local.get $p1
        i32.lt_u
        br_if $L1
      end
    end
    i32.const 1)
  (memory $memory 1)
  (global $g0 (mut i32) (i32.const 16384))
  (export "memory" (memory $memory))
  (export "wros_state_read" (func $wros_state_read)))
