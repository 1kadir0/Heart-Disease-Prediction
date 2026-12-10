#lang racket/gui
(require racket/system)
(require racket/string)



(define (check-heart age sex cp trestbps thalach exang)
  
 
  (define python-exe "\"C:\\Users\\ACER\\PycharmProjects\\HeartProject\\.venv\\Scripts\\python.exe\"")
  
 
  (define bridge-script "\"C:\\Users\\ACER\\PycharmProjects\\HeartProject\\bridge.py\"")
  
 
  (define cmd (string-append python-exe " " bridge-script " "
                             age " " sex " " cp " " trestbps " " thalach " " exang))
  
 
  (define result (with-output-to-string (lambda () (system cmd))))
  (string-trim result))




(define main-window (new frame% 
                         [label "Kalp Hastalığı Tahmin Sistemi (AI)"]
                         [width 450]
                         [height 550]))


(define panel (new vertical-panel% 
                   [parent main-window] 
                   [alignment '(left center)]
                   [spacing 15]   
                   [border 20]))  


(new message% [parent panel] 
     [label "Hasta Bilgilerini Giriniz:"] 
     [font (make-object font% 14 'default 'normal 'bold)])



(define txt-age (new text-field% 
                     [parent panel] 
                     [label "1. Yaş (Örnek: 25):"]))

(define txt-sex (new text-field% 
                     [parent panel] 
                     [label "2. Cinsiyet (1 = Erkek, 0 = Kadın):"]))

(define txt-cp (new text-field% 
                    [parent panel] 
                    [label "3. Göğüs Ağrısı Tipi (0 - 3):"]
                    ;; 0: Yok, 1: Tipik, 2: Atipik, 3: Şiddetli
                    ))

(define txt-bp (new text-field% 
                    [parent panel] 
                    [label "4. Kan Basıncı / Tansiyon (Örnek: 120):"]))

(define txt-hr (new text-field% 
                    [parent panel] 
                    [label "5. Maksimum Nabız (Örnek: 150):"]))

(define txt-exang (new text-field% 
                       [parent panel] 
                       [label "6. Egzersiz Ağrısı (1 = Var, 0 = Yok):"]))



(new button%
     [parent panel]
     [label "ANALİZ ET (SONUCU GÖSTER)"]
     [min-height 50] 
     [font (make-object font% 12 'default 'normal 'bold)]
     
    
     [callback (lambda (button event)
                 (analyze-data))])


(define (analyze-data)
 
  (define age (send txt-age get-value))
  (define sex (send txt-sex get-value))
  (define cp (send txt-cp get-value))
  (define bp (send txt-bp get-value))
  (define hr (send txt-hr get-value))
  (define exang (send txt-exang get-value))
  
 
  (if (or (string=? age "") (string=? sex "") (string=? cp "") 
          (string=? bp "") (string=? hr "") (string=? exang ""))
      
     
      (message-box "Uyarı" "Lütfen tüm alanları doldurunuz!" main-window '(warning ok))
      
      
      (let ([result (check-heart age sex cp bp hr exang)])
        (cond
          
          [(string=? result "1")
           (message-box "Sonuç: RİSKLİ" 
                        "⚠️ DİKKAT: Kalp hastalığı riski tespit edildi.\nLütfen doktora başvurunuz." 
                        main-window '(caution ok))]
          
          
          [(string=? result "0")
           (message-box "Sonuç: SAĞLIKLI" 
                        "✅ TEBRİKLER: Değerler normal görünüyor.\nHerhangi bir risk bulunamadı." 
                        main-window '(ok))]
          
        
          [else
           (message-box "Hata" (string-append "Beklenmedik bir hata oluştu:\n" result) main-window '(stop ok))]))))



(send main-window show #t)