%% Shared LilyPond 2.24+ settings for continuous horizontal scrolling SVG output.
%% Included automatically by scripts/build_piece.py via -dinclude-settings during Pass 2.
%% Attaches data-moment (whole-note fraction) and data-measure to score grobs for audio sync.

#(define (vc-attach-sync-attrs grob context)
   (let* ((mom (ly:context-current-moment context))
          (grace (ly:moment-grace-numerator mom))
          (existing (ly:grob-property grob 'output-attributes '())))
     (if (and (= grace 0)
              (not (assq 'data-moment existing)))
         (let* ((num (ly:moment-main-numerator mom))
                (den (ly:moment-main-denominator mom))
                (bar (ly:context-property context 'currentBarNumber 1))
                (mom-str (format #f "~a/~a" num den))
                (bar-str (format #f "~a" bar))
                (attrs (append
                        (list (cons 'data-moment mom-str)
                              (cons 'data-measure bar-str))
                        existing)))
           (ly:grob-set-property! grob 'output-attributes attrs)))))

#(define Sync_moment_engraver
   (make-engraver
    (acknowledgers
     ((note-head-interface engraver grob source-engraver)
      (vc-attach-sync-attrs grob (ly:translator-context engraver)))
     ((rest-interface engraver grob source-engraver)
      (vc-attach-sync-attrs grob (ly:translator-context engraver)))
     ((multi-measure-rest-interface engraver grob source-engraver)
      (vc-attach-sync-attrs grob (ly:translator-context engraver)))
     ((bar-line-interface engraver grob source-engraver)
      (vc-attach-sync-attrs grob (ly:translator-context engraver))))))

\layout {
  \context {
    \Score
    \consists #Sync_moment_engraver
  }
}

\paper {
  page-breaking = #ly:one-line-auto-height-breaking
  indent = 10\mm
  short-indent = 6\mm
  left-margin = 8\mm
  right-margin = 8\mm
  top-margin = 6\mm
  bottom-margin = 6\mm
  print-page-number = ##f
  tagline = ##f
  bookTitleMarkup = ##f
  scoreTitleMarkup = ##f
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
}
