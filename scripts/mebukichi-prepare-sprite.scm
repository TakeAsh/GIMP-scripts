; mebukichi-prepare-sprite
(script-fu-register-filter
  "script-fu-mebukichi-prepare-sprite"  ;func name
  "Mebukichi prepare sprite"            ;menu label
  "Sprite:128x128, cycle:4, direction:10, 512x1280" ;description
  "TakeAsh"                             ;author
  "copyright 2025, TakeAsh"             ;copyright notice
  "2025-11-15"                          ;date created
  "RGB*"                                ;image type that the script works on
  SF-ONE-OR-MORE-DRAWABLE               ;use active image
)
(script-fu-menu-register "script-fu-mebukichi-prepare-sprite" "<Image>/Filters/Create")
(define (script-fu-mebukichi-prepare-sprite img)
  (let*
    (
      (layers (car (gimp-image-get-layers img)))
      (count (vector-length layers))
      (index 0)
      (leyer 0)
      (guideId (car (gimp-image-find-next-guide img 0)))
      (v  8)
      (h 20)
    )
    ; 画像サイズ変更
    (gimp-image-resize img 512 1280 0 0)
    ; 全レイヤーのサイズを画像に合わせる
    (while (< index count)
      (set! leyer (vector-ref layers index))
      (gimp-layer-resize-to-image-size leyer)
      (set! index (+ index 1))
    )
    ; 全ガイドを削除
    (while (not (zero? guideId))
      (gimp-image-delete-guide img guideId)
      (set! guideId (car (gimp-image-find-next-guide img 0)))
    )
    ; 垂直ガイド追加
    (while (>= v 0)
      (gimp-image-add-vguide img (* v 64))
      (set! v (- v 1))
    )
    ; 水平ガイド追加
    (while (>= h 0)
      (gimp-image-add-hguide img (* h 64))
      (set! h (- h 1))
    )
  )
)
