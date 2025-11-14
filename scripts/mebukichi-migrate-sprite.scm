; mebukichi-migrate-sprite
(script-fu-register-filter
  "script-fu-mebukichi-migrate-sprite"  ;func name
  "Mebukichi migrate sprite"            ;menu label
  "480x1200 -> 512x1280"                ;description
  "TakeAsh"                             ;author
  "copyright 2025, TakeAsh"             ;copyright notice
  "2025-11-15"                          ;date created
  "RGB*"                                ;image type that the script works on
  SF-ONE-DRAWABLE                       ;use active image
)
(script-fu-menu-register "script-fu-mebukichi-migrate-sprite" "<Image>/Filters/Create")
(define (script-fu-mebukichi-migrate-sprite img)
  (let*
    (
      (u 3) (x 0) (dx 0)
      (v 9) (y 0) (dy 0)
      (width-img  (car (gimp-image-get-width  img)))
      (height-img (car (gimp-image-get-height img)))
      (leyer-src (vector-ref (car (gimp-image-get-selected-layers img)) 0))
    )
    (while (>= u 0)
      (set! x (* u 120))
      (set! dx (+ (- (* u 128) x) 4))
      (script-fu-move-rect img leyer-src x 0 120 height-img dx 0)
      (set! u (- u 1))
    )
    (set! leyer-src (car (gimp-image-merge-visible-layers img CLIP-TO-IMAGE)))
    (while (>= v 0)
      (set! y (* v 120))
      (set! dy (+ (- (* v 128) y) 4))
      (script-fu-move-rect img leyer-src 0 y width-img 120 0 dy)
      (set! v (- v 1))
    )
    (set! leyer-src (car (gimp-image-merge-visible-layers img CLIP-TO-IMAGE)))
    (gimp-displays-flush)
  )
)

(define (script-fu-move-rect img layer x y width height dx dy)
  (let*
    (
      ; 画像の幅と高さ
      (width-img  (car (gimp-image-get-width  img)))
      (height-img (car (gimp-image-get-height img)))
      ; 作業用レイヤー
      (layer-work (car (gimp-layer-new img "_work" width-img height-img RGBA-IMAGE 100 LAYER-MODE-NORMAL)))
      ; フローティング選択
      (floating-sel 0)
    )
    ; 新レイヤーを画像に追加
    (gimp-image-insert-layer img layer-work 0 -1)
    ; 選択範囲解除
    (gimp-selection-none img)
    ; 指定範囲を選択
    (gimp-image-select-rectangle img CHANNEL-OP-ADD x y width height)
    ; 選択範囲をカット
    (gimp-edit-cut (vector layer))
    ; 作業用レイヤーに貼り付け
    (set! floating-sel (car (gimp-edit-paste layer-work TRUE)))
    ; フローティング選択を固定
    (gimp-floating-sel-anchor (vector-ref floating-sel 0))
    ; 移動
    (gimp-layer-set-offsets layer-work dx dy)
  )
)