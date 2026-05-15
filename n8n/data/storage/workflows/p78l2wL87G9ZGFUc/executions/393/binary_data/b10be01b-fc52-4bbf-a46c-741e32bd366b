      *begin {iscobol}compiler-directives
      *end {iscobol}compiler-directives
      *begin {iscobol}prog-comment
      *ses1025.cbl
      *ses1025.cbl is generated from C:\ishsrt\importar\projeto\screen\ses1025.isp
      *end {iscobol}prog-comment
       identification division.
      *begin {iscobol}progid
       program-id. ses1025.
       author. daniel.
       date-written. Quarta-feira 19 Novembro 2025 19:25:06.
       remarks.
      *end {iscobol}progid
       environment division.
       configuration section.
       special-names.
      *begin {iscobol}activex-def
      *end {iscobol}activex-def
      *begin {iscobol}alphabet
      *end {iscobol}alphabet
      *begin {iscobol}decimal-point
      *end {iscobol}decimal-point
       repository.
      *begin {iscobol}repository
           class iscobol-html-renderer as "com.iscobol.htmlexporter.Exte
      -    "ndedHTMLRenderer"
           .
      *end {iscobol}repository
       input-output section.
       file-control.
      *begin {iscobol}file-control
       copy "CTB-EMPR.sl".
       copy "SES-CLFO.sl".
       copy "SES-MUNI.sl".
       copy "SES-BANC.sl".
       copy "SES-AGEN.sl".
       copy "SES-ESTA.sl".
       copy "SAC-IMPR.sl".
       select printf
          assign to print ptr-dev-name
          file status is stat-printf.
      *end {iscobol}file-control
       data division.
       file section.
      *begin {iscobol}file-section
       copy "CTB-EMPR.fd".
       copy "SES-CLFO.fd".
       copy "SES-MUNI.fd".
       copy "SES-BANC.fd".
       copy "SES-AGEN.fd".
       copy "SES-ESTA.fd".
       copy "SAC-IMPR.fd".
       fd printf label record omitted.
       01 printf-r.
          03 printf-01 pic x occurs 1024.
      *end {iscobol}file-section
       working-storage section.
      *begin {iscobol}is-def
       copy "isgui.def".
       copy "iscobol.def".
       copy "iscrt.def".
       copy "isfonts.def".
       copy "isresize.def".
       copy "isreport.def".
       copy "ismsg.def".
      *end {iscobol}is-def
      *begin {iscobol}copy-working
       77 key-status is special-names crt status pic 9(4) value 0.
          88 exit-pushed value 27.
          88 message-received value 95.
          88 event-occurred value 96.
          88 screen-no-input-field value 97.
          88 screen-time-out value 99.
       77 quit-mode-flag pic s9(5) comp-4 value 0.
       77 FS-CTB-EMPR pic x(2).
          88 valid-CTB-EMPR value is "00" thru "09".
       77 FS-SAC-IMPR pic x(2).
          88 valid-SAC-IMPR value is "00" thru "09".
       77 FS-SES-AGEN pic x(2).
          88 valid-SES-AGEN value is "00" thru "09".
       77 FS-SES-BANC pic x(2).
          88 valid-SES-BANC value is "00" thru "09".
       77 FS-SES-CLFO pic x(2).
          88 valid-SES-CLFO value is "00" thru "09".
       77 FS-SES-ESTA pic x(2).
          88 valid-SES-ESTA value is "00" thru "09".
       77 FS-SES-MUNI pic x(2).
          88 valid-SES-MUNI value is "00" thru "09".
       77 window-handle handle of window.
       copy "public.wrk".
       01 s01-st-tela pic 9(01).
          88 s01-st-pesquisa value 1.
          88 s01-st-inclusao value 2.
          88 s01-st-alteracao value 3.
       01 s01-fl-campos-validos pic 9(01).
          88 s01-campos-validos value 1 false 0.
       01 s01-fl-validar-todos-campos pic 9(01).
          88 s01-validar-todos-campos value 1 false 0.
       77 prog_titulo-18 pic s9(9) comp-4.
       77 info-18-png pic s9(9) comp-4.
       77 T01-st-tela handle of status-bar.
       01 screen-t01.
          03 s01-agen-chave.
             05 s01-cd-banco pic 9(03).
             05 s01-cd-agencia pic 9(05).
          03 s01-dv-agencia pic x(01) value "".
          03 s01-nm-agencia pic x(60) value "".
          03 s01-agen-endereco pic x(60) value "".
          03 s01-agen-uf pic x(02) value "".
          03 s01-cd-municipio pic 9(07).
          03 s01-nm-municipio pic x(60) value "".
          03 s01-agen-cep pic 9(08).
          03 s01-ddd-telefone pic 9(04).
          03 s01-nr-telefone pic 9(08).
          03 s01-cd-clifor pic 9(07).
          03 s01-nm-clifor pic x(120).
          03 s01-nm-contato pic x(60) value "".
       77 ajuda-16-png pic s9(9) comp-4.
       77 ajuda-18-png pic s9(9) comp-4.
       77 informacao-18-p pic s9(9) comp-4.
       77 confirmar-18-pn pic s9(9) comp-4.
       77 tela-programa-1 pic s9(9) comp-4.
       77 lupa-16-png pic s9(9) comp-4.
       01 tela-padrao handle of window.
       01 wss-data pic 9(08).
       01 wss-data-r redefines wss-data.
          03 wss-ano pic 9(04).
          03 wss-mes pic 9(02).
          03 wss-dia pic 9(02).
       01 wss-data-int unsigned-int.
       77 fechar-22-png pic s9(9) comp-4.
       77 R01-output-file-name pic x(100) value "".
       77 SansSerif-8v0-b handle of font.
       77 logo_rel-png pic s9(9) comp-4.
       77 SansSerif-6v0-b handle of font.
       77 SansSerif-6v0 handle of font.
       77 SansSerif-5v0-b handle of font.
       77 SansSerif-5v0 handle of font.
       01 wss-mask-7 pic zzzzzz9.
       01 r01-report.
          03 r01-nm-empresa pic x(120).
          03 r01-dt pic x(100).
          03 r01-cd-agencia pic zzzz9.
          03 r01-nm-agencia pic x(60) value "".
          03 r01-nm-municipio pic x(60) value "".
          03 r01-agen-uf pic x(02) value "".
          03 r01-telefone pic x(15) value "".
          03 r01-cd-clifor pic zzzzzz9.
       01 wss-contador pic 9(09).
       01 wss-hora pic 9(08).
       01 wss-nm-arquivo pic x(30).
       01 wss-nm-workspace pic x(40).
       77 impressora-22-p pic s9(9) comp-4.
       77 visualizar-22-p pic s9(9) comp-4.
       01 wss-dt-movto.
          03 wss-dt-movto-ano pic 9(04).
          03 wss-dt-movto-mes pic 9(02).
          03 wss-dt-movto-dia pic 9(02).
       01 wss-masc.
          03 wss-masc-ddd-telefone pic zzz9.
          03 wss-masc-telefone-1 pic 9(04).
          03 wss-masc-telefone-2 pic 9(04).
       01 wss-hr.
          03 wss-hh pic 9(02).
          03 wss-mm pic 9(02).
          03 wss-ss pic 9(02).
       77 adicionar-18-pn pic s9(9) comp-4.
       77 editar-18-png pic s9(9) comp-4.
       77 lixeira-18-png pic s9(9) comp-4.
       77 primeiro-18-png pic s9(9) comp-4.
       77 anterior-18-png pic s9(9) comp-4.
       77 proximo-18-png pic s9(9) comp-4.
       77 ultimo-18-png pic s9(9) comp-4.
       77 listagem-18-png pic s9(9) comp-4.
       77 confirmar-22-pn pic s9(9) comp-4.
       77 cancelar-22-png pic s9(9) comp-4.
       77 window-handle0 handle of window.
       77 w-column-2 pic S9(05)V99.
       77 w-line-2 pic S9(05)V99.
       77 w-title-2 pic x(100) value "".
       77 tela-programa-10 pic s9(9) comp-4.
       77 ajuda-18-png0 pic s9(9) comp-4.
       77 w-msg-status-2 pic x(200).
       77 info-18-png0 pic s9(9) comp-4.
       77 informacao-18-p0 pic s9(9) comp-4.
       77 confirmar-22-pn0 pic s9(9) comp-4.
       77 cancelar-22-png0 pic s9(9) comp-4.
       77 t02-st-tela handle of status-bar.
       77 SansSerif-14v0-b handle of font.
       77 Tahoma-14v0-b handle of font.
       77 Tahoma-13v0-b handle of font.
       77 Tahoma-14v0-b0 handle of font.
       01 screen-t02.
          03 s02-cd-banco-a pic 9(03).
          03 s02-cd-agencia-a pic 9(05).
          03 s02-dv-agencia-a pic x(01).
          03 s02-cd-banco-n pic 9(03).
          03 s02-cd-agencia-n pic 9(05).
          03 s02-dv-agencia-n pic x(01).
       77 lupa-16-png0 pic s9(9) comp-4.
       77 lupa-16-png1 pic s9(9) comp-4.
       77 lupa-16-png2 pic s9(9) comp-4.
       01 s02-fl-campos-validos pic 9(01).
          88 s02-campos-validos value 1 false 0.
       01 wss-cd-municipio pic 9(03).
       01 wss-page pic 9(03).
       77 Tahoma-13v0 handle of font.
       77 Tahoma-14v0 handle of font.
       77 Tahoma-14v00 handle of font.
       77 Tahoma-14v01 handle of font.
       77 Tahoma-13v00 handle of font.
       77 Tahoma-13v01 handle of font.
       77 Tahoma-14v02 handle of font.
       77 ext-cd-banco external pic 9(03).
       77 duplicar-16-png pic s9(9) comp-4.
       77 duplicar-18-png pic s9(9) comp-4.
       77 Tahoma-10v0-b handle of font.
       77 SansSerif-7v0-b handle of font.
       77 SansSerif-6v00 handle of font.
       77 SansSerif-7v0 handle of font.
       77 r01-output-pdf pic x(100).
       77 wss-nm-impressora pic x(15).
       77 pdf-destino pic x(100).
       77 wss-command pic x(200).
       77 is-htmlrnd object reference iscobol-html-renderer.
       77 is-R01-dtl-dados-bgcolor pic x(7) value "#ffffff".
       01 is-R01-groupby-buf.
          03 filler pic x.
       77 R01-doprintrtn-loop pic 9 value 0.
       01 is-R01-height.
          03 is-R01-page-height pic 9(4) value 1017.
          03 is-R01-page-width pic 9(4) value 688.
          03 is-R01-ph-1-def-height pic 9(4) value 77.
          03 is-R01-ph-1-height pic 9(4) value 77.
          03 is-R01-dtl-dados-def-height pic 9(4) value 13.
          03 is-R01-dtl-dados-height pic 9(4) value 13.
          03 is-R01-pf-1-def-height pic 9(4) value 10.
          03 is-R01-pf-1-height pic 9(4) value 10.
       77 is-R01-cleftoffset pic 9(6) value 0.
      *end {iscobol}copy-working
      *begin {iscobol}external-definitions
      *end {iscobol}external-definitions
       linkage section.
      *begin {iscobol}copy-linkage
      *end {iscobol}copy-linkage
       screen section.
      *begin {iscobol}copy-screen
       01 T01
       .
          03 T01-fr-titulo Frame
             line 1.0
             column 1.0
             size 65.6 cells 
             lines 3.0 cells 
             background-color rgb x#c7d6e1 foreground-color rgb x#000000
             foreground-color rgb x#c7d6e1
             id 1
             full-height
             fill-color rgb x#e8ecef
             .
          03 T01-bi-titulo Bitmap
             line 1.6
             column 1.6
             size 19 pixels 
             lines 18 pixels 
             id 13
             bitmap-handle tela-programa-1
             bitmap-number 1
             .
          03 T01-la-titulo Label
             line 1.6
             column 4.1
             size 44.8 cells 
             lines 1.8 cells 
             font H-FONT-LA-BOLD
             id 2
             transparent
             title "Agências bancárias"
             .
          03 T01-pb-ajuda Push-Button
             exception-value 1
             line 1.2
             column 63.6
             size 20
             lines 22
             visible 1
             enabled 0
             id 19
             no-tab
             hint "Ajuda"
             flat
             self-act
             title "Ajuda"
             bitmap-handle ajuda-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 18
             .
          03 T01-fr-tela Frame
             line 7.5
             column 1.5
             size 64.6 cells 
             lines 24.2 cells 
             foreground-color 8
             font H-FONT-FR
             id 3
             full-height
             fill-color rgb x#f7f6f6
             .
          03 T01-la-banco Label
             line 10.3
             column 7.9
             size 9.5 cells 
             lines 1.8 cells 
             font H-FONT-LA
             id 5
             right
             transparent
             title "Banco/Agência"
             .
          03 T01-ef-cd-banco Entry-Field
             line 10.3
             column 18.0
             size 6.0 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             id 7
             event procedure T01-ef-cd-banco-evt-proc
             after procedure T01-EF-CD-BANCO-AFT-PROC
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             numeric
             max-text 4
             value s01-cd-banco
             border-color 9
             bitmap-handle lupa-16-png
             bitmap-width 16
             bitmap-number 1
             .
          03 T01-la-7 Label
             line 10.2
             column 24.6
             size 0.9 cells 
             lines 2.6 cells 
             font Tahoma-13v0
             id 28
             center
             transparent
             title "/"
             .
          03 T01-ef-cd-agencia Entry-Field
             line 10.3
             column 26.1
             size 7.4 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             id 26
             event procedure T01-ef-cd-agencia-evt-proc
             after procedure T01-ef-cd-agencia-aft-proc
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             numeric
             max-text 4
             value s01-cd-agencia
             border-color 9
             bitmap-handle lupa-16-png
             bitmap-width 16
             bitmap-number 1
             .
          03 T01-la-8 Label
             line 10.1
             column 33.8
             size 1.2 cells 
             lines 2.0 cells 
             font Tahoma-14v0
             id 29
             center
             transparent
             title "-"
             .
          03 T01-ef-dv-agencia Entry-Field
             line 10.3
             column 35.3
             size 2.9 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 27
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             center
             max-text 4
             value s01-dv-agencia
             border-color 9
             .
          03 T01-la-agencia Label
             line 13.1
             column 13.3
             size 4.1 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 4
             right
             transparent
             title "Nome"
             .
          03 T01-ef-nm-agencia Entry-Field
             line 13.1
             column 18.0
             size 41.9 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 9
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             left
             value s01-nm-agencia
             border-color 9
             .
          03 T01-la-endereco Label
             line 15.9
             column 11.1
             size 6.3 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 21
             right
             transparent
             title "Endereço"
             .
          03 T01-ef-agen-endereco Entry-Field
             line 15.9
             column 18.0
             size 41.9 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 30
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             left
             value s01-agen-endereco
             border-color 9
             .
          03 T01-la-uf Label
             line 18.7
             column 14.1
             size 3.3 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 18
             right
             transparent
             title "UF"
             .
          03 T01-ef-agen-uf Entry-Field
             line 18.7
             column 18.1
             size 4.6 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 31
             event procedure T01-ef-agen-uf-evt-proc
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             center
             upper
             max-text 4
             value s01-agen-uf
             border-color 9
             bitmap-handle lupa-16-png0
             bitmap-width 16
             bitmap-number 1
             .
          03 T01-la-minicipio Label
             line 18.7
             column 23.0
             size 5.4 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 22
             right
             transparent
             title "Município"
             .
          03 T01-ef-cd-municipio Entry-Field
             line 18.7
             column 28.8
             size 9.9 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 32
             event procedure T01-ef-cd-municipio-evt-proc
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             value s01-cd-municipio
             border-color 9
             bitmap-handle lupa-16-png1
             bitmap-width 16
             bitmap-number 1
             .
          03 T01-ef-nm-municipio Entry-Field
             line 18.7
             column 39.1
             size 20.8 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 33
             boxed
             left
             value s01-nm-municipio
             border-color 9
             .
          03 T01-la-cep Label
             line 21.4
             column 14.1
             size 3.3 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 23
             right
             transparent
             title "CEP"
             .
          03 T01-ef-agen-cep Entry-Field
             line 21.4
             column 18.1
             size 10.3 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 35
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             numeric
             value s01-agen-cep
             format-string "(#####-###)"
             border-color 9
             .
          03 T01-la-fone Label
             line 21.4
             column 28.7
             size 3.1 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 24
             right
             transparent
             title "Fone"
             .
          03 T01-ef-ddd-telefone Entry-Field
             line 21.4
             column 32.5
             size 6.2 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 36
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             numeric
             value s01-ddd-telefone
             format-string "(##)"
             border-color 9
             .
          03 T01-ef-nr-telefone Entry-Field
             line 21.4
             column 39.1
             size 20.8 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 38
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             left
             numeric
             value s01-nr-telefone
             format-string "####-####"
             border-color 9
             .
          03 T01-la-parceiro Label
             line 24.2
             column 11.8
             size 5.6 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 25
             right
             transparent
             title "Parceiro"
             .
          03 T01-ef-cd-clifor Entry-Field
             line 24.2
             column 18.1
             size 10.3 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 39
             event procedure T01-ef-cd-clifor-evt-proc
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             right
             numeric
             max-text 4
             value s01-cd-clifor
             border-color 9
             bitmap-handle lupa-16-png2
             bitmap-width 16
             bitmap-number 1
             .
          03 T01-ef-nm-clifor Entry-Field
             line 24.2
             column 28.8
             size 31.1 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 40
             boxed
             value s01-nm-clifor
             border-color 9
             .
          03 T01-la-contato Label
             line 27.0
             column 12.1
             size 5.3 cells 
             lines 1.9 cells 
             font H-FONT-LA
             id 41
             right
             transparent
             title "Contato"
             .
          03 T01-ef-nm-contato Entry-Field
             line 27.0
             column 18.1
             size 41.8 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 42
             after procedure VALIDAR-CAMPOS
             before procedure CARREGAR-BARRA-INFO
             boxed
             left
             value s01-nm-contato
             border-color 9
             .
          03 T01-pb-listar Push-Button
             exception-value 1001
             line 4.3
             column 62.8
             size 24
             lines 21
             font H-FONT-PB
             enabled 0
             id 17
             no-tab
             hint "Listar"
             flat
             self-act
             bitmap-handle listagem-18-png
             square
             bitmap-number 1
             bitmap-width 22
             title-position 2
             .
          03 T01-pb-salvar Push-Button
             exception-value 1000
             line 32.3
             column 1.5
             size 85
             lines 30
             font H-FONT-PB
             enabled 0
             id 10
             hint "Salvar"
             self-act
             title "&Salvar"
             bitmap-handle confirmar-22-pn
             square
             bitmap-number 1
             bitmap-width 22
             title-position 2
             .
          03 T01-pb-cancelar Push-Button
             exception-value 27
             line 32.3
             column 11.0
             size 85
             lines 30
             font H-FONT-PB
             enabled 0
             id 52
             hint "Cancelar"
             self-act
             title "&Cancelar"
             bitmap-handle cancelar-22-png
             square
             bitmap-number 1
             bitmap-width 22
             title-position 2
             .
          03 T01-pb-f2 Push-Button
             exception-value 2
             line 1.0
             column 59.5
             size 2.4 cells 
             lines 2.7 cells 
             visible 0
             id 50
             flat
             title "F2"
             .
          03 T01-br-2 Bar
             line 36.7
             column 1.0
             size 65.6 cells 
             color 297
             id 53
             .
          03 T01-pb-novo Push-Button
             exception-value 1002
             line 4.3
             column 1.5
             size 61
             lines 21
             font H-FONT-PB
             enabled 0
             id 6
             no-tab
             hint "Novo"
             flat
             self-act
             title "&Novo"
             bitmap-handle adicionar-18-pn
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-editar Push-Button
             exception-value 1003
             line 4.3
             column 8.2
             size 61
             lines 21
             font H-FONT-PB
             enabled 0
             id 8
             no-tab
             hint "Editar"
             flat
             self-act
             title "&Editar"
             bitmap-handle editar-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-excluir Push-Button
             exception-value 1004
             line 4.3
             column 15.4
             size 61
             lines 21
             font H-FONT-PB
             enabled 0
             id 11
             no-tab
             hint "Excluir"
             flat
             self-act
             title "E&xcluir"
             bitmap-handle lixeira-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-primeiro Push-Button
             exception-value 1005
             line 4.3
             column 23.9
             size 18
             lines 18
             font H-FONT-PB
             enabled 0
             id 12
             no-tab
             hint "Primeiro"
             flat
             self-act
             bitmap-handle primeiro-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-anterior Push-Button
             exception-value 1006
             line 4.3
             column 26.8
             size 18
             lines 18
             font H-FONT-PB
             enabled 0
             id 14
             no-tab
             hint "Anterior"
             flat
             self-act
             bitmap-handle anterior-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-proximo Push-Button
             exception-value 1007
             line 4.3
             column 29.7
             size 18
             lines 18
             font H-FONT-PB
             enabled 0
             id 15
             no-tab
             hint "Proximo"
             flat
             self-act
             bitmap-handle proximo-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-pb-ultimo Push-Button
             exception-value 1008
             line 4.3
             column 32.6
             size 18
             lines 18
             font H-FONT-PB
             enabled 0
             id 16
             no-tab
             hint "Ultimo"
             flat
             self-act
             bitmap-handle ultimo-18-png
             unframed
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
          03 T01-br-3 Bar
             line 4.7
             column 22.9
             lines 2.2 cells 
             background-color rgb x#c0c0c0 foreground-color rgb x#c0c0c0
             id 20
             .
          03 T01-pb-duplicar Push-Button
             exception-value 1009
             line 4.3
             column 59.6
             size 24
             lines 21
             font H-FONT-PB
             enabled 0
             id 34
             no-tab
             hint "Duplicar"
             flat
             self-act
             bitmap-handle duplicar-18-png
             square
             bitmap-number 1
             bitmap-width 20
             title-position 2
             .
       01 t02
       .
          03 t02-fr-tela Frame
             line 4.5
             column 1.5
             size 64.5 cells 
             lines 27.6 cells 
             foreground-color 8
             font H-FONT-FR
             id 1
             full-height
             fill-color rgb x#f7f6f6
             .
          03 T02-la-agencia Label
             line 15.8
             column 15.7
             size 13.8 cells 
             lines 2.1 cells 
             font H-FONT-LA
             id 21
             right
             transparent
             title "Banco/Agência anterior"
             .
          03 t02-ef-cd-banco-a Entry-Field
             line 15.8
             column 30.0
             size 7.4 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             id 9
             after procedure t02-ef-cd-banco-a-aft-proc
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             right
             numeric
             value s02-cd-banco-a
             border-color 9
             .
          03 t02-la-1 Label
             line 15.6
             column 37.6
             size 0.9 cells 
             lines 2.6 cells 
             font Tahoma-13v00
             id 28
             center
             transparent
             title "/"
             .
          03 t02-ef-cd-agencia-a Entry-Field
             line 15.8
             column 38.8
             size 8.4 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 10
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             right
             numeric
             value s02-cd-agencia-a
             border-color 9
             .
          03 t02-la-2 Label
             line 15.5
             column 47.4
             size 1.2 cells 
             lines 2.0 cells 
             font Tahoma-14v02
             id 29
             center
             transparent
             title "-"
             .
          03 t02-ef-dv-agencia-a Entry-Field
             line 15.8
             column 48.8
             size 3.1 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 11
             after procedure t02-ef-dv-agencia-a-aft-proc
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             center
             value s02-dv-agencia-a
             border-color 9
             .
          03 t02-la-novo Label
             line 18.8
             column 17.2
             size 12.3 cells 
             lines 1.8 cells 
             font H-FONT-LA
             id 8
             right
             transparent
             title "Banco/Agência novo"
             .
          03 t02-ef-cd-banco-n Entry-Field
             line 18.8
             column 30.0
             size 7.4 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 12
             after procedure t02-ef-cd-banco-n-aft-proc
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             right
             numeric
             value s02-cd-banco-n
             border-color 9
             .
          03 t02-la-3 Label
             line 18.6
             column 37.6
             size 0.9 cells 
             lines 2.6 cells 
             font Tahoma-13v00
             id 13
             center
             transparent
             title "/"
             .
          03 t02-ef-cd-agencia-n Entry-Field
             line 18.8
             column 38.8
             size 8.4 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 15
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             right
             numeric
             value s02-cd-agencia-n
             border-color 9
             .
          03 t02-la-4 Label
             line 18.5
             column 47.4
             size 1.2 cells 
             lines 2.0 cells 
             font Tahoma-14v02
             id 14
             center
             transparent
             title "-"
             .
          03 t02-ef-dv-agencia-n Entry-Field
             line 18.8
             column 48.8
             size 3.1 cells 
             lines 2.3 cells 
             color 513
             font H-FONT-EF
             enabled 0
             id 16
             before procedure CARREGAR-BARRA-INFO-2
             boxed
             center
             value s02-dv-agencia-n
             border-color 9
             .
          03 t02-fr-titulo Frame
             line 1.0
             column 1.0
             size 65.6 cells 
             lines 3.0 cells 
             foreground-color rgb x#c7d6ff
             font H-FONT-FR
             id 2
             full-height
             transparent
             fill-color rgb x#e8ecef
             .
          03 t02-bi-titulo Bitmap
             line 1.6
             column 1.6
             size 18 pixels 
             lines 18 pixels 
             id 3
             bitmap-handle tela-programa-10
             bitmap-number 1
             .
          03 t02-la-title Label
             line 1.6
             column 4.1
             size 44.8 cells 
             lines 1.8 cells 
             font H-FONT-LA-BOLD
             id 4
             transparent
             title "Duplicar agência"
             .
          03 t02-pb-ajuda Push-Button
             exception-value 1
             line 1.1
             column 63.2
             size 24
             lines 21
             font H-FONT-PB
             visible 1
             enabled 0
             id 5
             no-tab
             hint "Ajuda"
             flat
             self-act
             title "Ajuda"
             bitmap-handle ajuda-18-png0
             square
             bitmap-number 1
             bitmap-width 18
             .
          03 t02-pb-duplicar Push-Button
             exception-value 1000
             line 32.3
             column 1.5
             size 85
             lines 30
             font H-FONT-PB
             id 6
             hint "Duplicar"
             self-act
             title "&Duplicar"
             bitmap-handle confirmar-22-pn0
             square
             bitmap-number 1
             bitmap-width 22
             title-position 2
             .
          03 t02-pb-cancelar Push-Button
             exception-value 1001
             line 32.3
             column 11.0
             size 85
             lines 30
             font H-FONT-PB
             id 7
             hint "Cancelar"
             self-act
             title "&Cancelar"
             bitmap-handle cancelar-22-png0
             square
             bitmap-number 1
             bitmap-width 22
             title-position 2
             .
          03 t02-br-1 Bar
             line 36.9
             column 1.0
             size 65.6 cells 
             color 297
             id 53
             .
      *end {iscobol}copy-screen
      *begin {iscobol}procedure-using
       procedure division.
      *end {iscobol}procedure-using
      *begin {iscobol}declarative
       declaratives.
       input-error section.
           use after standard error procedure on input.
       0100-decl.
           exit.
       i-o-error section.
           use after standard error procedure on i-o.
       0200-decl.
           exit.
       output-error section.
           use after standard error procedure on output.
       0300-decl.
           exit.
       ctb-empr-error section.
           use after standard error procedure on ctb-empr.
       sac-impr-error section.
           use after standard error procedure on sac-impr.
       ses-agen-error section.
           use after standard error procedure on ses-agen.
       ses-banc-error section.
           use after standard error procedure on ses-banc.
       ses-clfo-error section.
           use after standard error procedure on ses-clfo.
       ses-esta-error section.
           use after standard error procedure on ses-esta.
       ses-muni-error section.
           use after standard error procedure on ses-muni.
       end declaratives.
      *end {iscobol}declarative
       main-logic.
      *begin {iscobol}entry-bef-prog
      *end {iscobol}entry-bef-prog
      *begin {iscobol}initial-routines
           perform is-initial-routine
      *end {iscobol}initial-routines
      *begin {iscobol}run-main-screen
           perform is-T01-routine
      *end {iscobol}run-main-screen
      *begin {iscobol}exit-routines
           perform is-exit-rtn.
      *end {iscobol}exit-routines
      *begin {iscobol}copy-procedure
       copy "ismsg.cpy".
       is-initial-routine.
           accept system-information from system-info.
           accept terminal-abilities from terminal-info.
           perform is-load-fonts.
           perform is-load-bitmaps.
           perform is-open-files.
       is-load-fonts.
           initialize wfont-data tahoma-13v0.
           move 13 to wfont-size.
           move "Tahoma" to wfont-name.
           set wfont-bold to false.
           set wfont-italic to false.
           set wfont-underline to false.
           set wfont-strikeout to false.
           set wfont-fixed-pitch to false.
           call "w$font" using wfont-get-font tahoma-13v0 wfont-data.
           move tahoma-13v0 to tahoma-13v00.
           initialize wfont-data tahoma-14v0.
           move 14 to wfont-size.
           move "Tahoma" to wfont-name.
           set wfont-bold to false.
           set wfont-italic to false.
           set wfont-underline to false.
           set wfont-strikeout to false.
           set wfont-fixed-pitch to false.
           call "w$font" using wfont-get-font tahoma-14v0 wfont-data.
           move tahoma-14v0 to tahoma-14v02.
       is-load-bitmaps.
           call "w$bitmap" using wbitmap-load "adicionar-18.png" giving 
           adicionar-18-pn.
           call "w$bitmap" using wbitmap-load "ajuda-18.png" giving 
           ajuda-18-png.
           move ajuda-18-png to ajuda-18-png0.
           call "w$bitmap" using wbitmap-load "anterior-18.png" giving 
           anterior-18-png.
           call "w$bitmap" using wbitmap-load "cancelar-22.png" giving 
           cancelar-22-png.
           move cancelar-22-png to cancelar-22-png0.
           call "w$bitmap" using wbitmap-load "confirmar-22.png" giving 
           confirmar-22-pn.
           move confirmar-22-pn to confirmar-22-pn0.
           call "w$bitmap" using wbitmap-load "duplicar-18.png" giving 
           duplicar-18-png.
           call "w$bitmap" using wbitmap-load "editar-18.png" giving 
           editar-18-png.
           call "w$bitmap" using wbitmap-load "informacao-18.png" giving 
           informacao-18-p.
           move informacao-18-p to informacao-18-p0.
           call "w$bitmap" using wbitmap-load "listagem-18.png" giving 
           listagem-18-png.
           call "w$bitmap" using wbitmap-load "lixeira-18.png" giving 
           lixeira-18-png.
           call "w$bitmap" using wbitmap-load "lupa-16.png" giving 
           lupa-16-png.
           move lupa-16-png to lupa-16-png0.
           move lupa-16-png to lupa-16-png1.
           move lupa-16-png to lupa-16-png2.
           call "w$bitmap" using wbitmap-load "primeiro-18.png" giving 
           primeiro-18-png.
           call "w$bitmap" using wbitmap-load "proximo-18.png" giving 
           proximo-18-png.
           call "w$bitmap" using wbitmap-load "tela-programa-18.png" 
           giving tela-programa-1.
           move tela-programa-1 to tela-programa-10.
           call "w$bitmap" using wbitmap-load "ultimo-18.png" giving 
           ultimo-18-png.
       is-exit-rtn.
           perform is-close-files.
           perform is-destroy-fonts.
           perform is-destroy-bitmaps.
           exit program.
           stop run.
       is-destroy-fonts.
           destroy tahoma-13v0.
           destroy tahoma-13v00.
           destroy tahoma-14v0.
           destroy tahoma-14v02.
       is-destroy-bitmaps.
           call "w$bitmap" using wbitmap-destroy adicionar-18-pn.
           call "w$bitmap" using wbitmap-destroy ajuda-18-png.
           call "w$bitmap" using wbitmap-destroy ajuda-18-png0.
           call "w$bitmap" using wbitmap-destroy anterior-18-png.
           call "w$bitmap" using wbitmap-destroy cancelar-22-png.
           call "w$bitmap" using wbitmap-destroy cancelar-22-png0.
           call "w$bitmap" using wbitmap-destroy confirmar-22-pn.
           call "w$bitmap" using wbitmap-destroy confirmar-22-pn0.
           call "w$bitmap" using wbitmap-destroy duplicar-18-png.
           call "w$bitmap" using wbitmap-destroy editar-18-png.
           call "w$bitmap" using wbitmap-destroy informacao-18-p.
           call "w$bitmap" using wbitmap-destroy informacao-18-p0.
           call "w$bitmap" using wbitmap-destroy listagem-18-png.
           call "w$bitmap" using wbitmap-destroy lixeira-18-png.
           call "w$bitmap" using wbitmap-destroy lupa-16-png.
           call "w$bitmap" using wbitmap-destroy lupa-16-png0.
           call "w$bitmap" using wbitmap-destroy lupa-16-png1.
           call "w$bitmap" using wbitmap-destroy lupa-16-png2.
           call "w$bitmap" using wbitmap-destroy primeiro-18-png.
           call "w$bitmap" using wbitmap-destroy proximo-18-png.
           call "w$bitmap" using wbitmap-destroy tela-programa-1.
           call "w$bitmap" using wbitmap-destroy tela-programa-10.
           call "w$bitmap" using wbitmap-destroy ultimo-18-png.
       is-open-files.
           perform is-CTB-EMPR-open.
           perform is-SAC-IMPR-open.
           perform is-SES-AGEN-open.
           perform is-SES-BANC-open.
           perform is-SES-CLFO-open.
           perform is-SES-ESTA-open.
           perform is-SES-MUNI-open.
       is-CTB-EMPR-open.
           open i-o CTB-EMPR
           if FS-CTB-EMPR = "35"
              open output CTB-EMPR
              if FS-CTB-EMPR(1:1) = "0"
                 close CTB-EMPR
                 open i-o CTB-EMPR
              end-if
           end-if
           if not FS-CTB-EMPR(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SAC-IMPR-open.
           open input SAC-IMPR
           if not FS-SAC-IMPR(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SES-AGEN-open.
           open i-o SES-AGEN
           if FS-SES-AGEN = "35"
              open output SES-AGEN
              if FS-SES-AGEN(1:1) = "0"
                 close SES-AGEN
                 open i-o SES-AGEN
              end-if
           end-if
           if not FS-SES-AGEN(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SES-BANC-open.
           open i-o SES-BANC
           if FS-SES-BANC = "35"
              open output SES-BANC
              if FS-SES-BANC(1:1) = "0"
                 close SES-BANC
                 open i-o SES-BANC
              end-if
           end-if
           if not FS-SES-BANC(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SES-CLFO-open.
           open i-o SES-CLFO
           if FS-SES-CLFO = "35"
              open output SES-CLFO
              if FS-SES-CLFO(1:1) = "0"
                 close SES-CLFO
                 open i-o SES-CLFO
              end-if
           end-if
           if not FS-SES-CLFO(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SES-ESTA-open.
           open i-o SES-ESTA
           if FS-SES-ESTA = "35"
              open output SES-ESTA
              if FS-SES-ESTA(1:1) = "0"
                 close SES-ESTA
                 open i-o SES-ESTA
              end-if
           end-if
           if not FS-SES-ESTA(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-SES-MUNI-open.
           open i-o SES-MUNI
           if FS-SES-MUNI = "35"
              open output SES-MUNI
              if FS-SES-MUNI(1:1) = "0"
                 close SES-MUNI
                 open i-o SES-MUNI
              end-if
           end-if
           if not FS-SES-MUNI(1:1) = "0"
              perform is-extended-file-status
              perform is-exit-rtn
           end-if.
       is-close-files.
           close CTB-EMPR.
           close SAC-IMPR.
           close SES-AGEN.
           close SES-BANC.
           close SES-CLFO.
           close SES-ESTA.
           close SES-MUNI.
       is-ds-ctb-empr-read.
           read CTB-EMPR with no lock.
       is-ds-ctb-empr-read-next.
           read CTB-EMPR next with no lock.
       is-ds-ctb-empr-delete.
           delete file CTB-EMPR.
       is-ds-ses-clfo-read.
           read SES-CLFO with no lock.
       is-ds-ses-clfo-read-next.
           read SES-CLFO next with no lock.
       is-ds-ses-clfo-delete.
           delete file SES-CLFO.
       is-ds-ses-muni-read.
           read SES-MUNI with no lock.
       is-ds-ses-muni-read-next.
           read SES-MUNI next with no lock.
       is-ds-ses-muni-delete.
           delete file SES-MUNI.
       is-ds-ses-banc-read.
           read SES-BANC with no lock.
       is-ds-ses-banc-read-next.
           read SES-BANC next with no lock.
       is-ds-ses-banc-delete.
           delete file SES-BANC.
       is-ds-ses-agen-read.
           read SES-AGEN with no lock.
       is-ds-ses-agen-read-next.
           read SES-AGEN next with no lock.
       is-ds-ses-agen-delete.
           delete file SES-AGEN.
       is-ds-ses-esta-read.
           read SES-ESTA with no lock.
       is-ds-ses-esta-read-next.
           read SES-ESTA next with no lock.
       is-ds-ses-esta-delete.
           delete file SES-ESTA.
       is-ds-sac-impr-read.
           read SAC-IMPR with no lock.
       is-ds-sac-impr-read-next.
           read SAC-IMPR next with no lock.
       is-ds-sac-impr-delete.
           delete file SAC-IMPR.
       is-T01-routine.
           perform is-T01-scrn
           perform is-T01-proc.
       is-T01-scrn.
           perform is-T01-create
           perform is-T01-init-data.
       is-T01-create.
           perform T01-bef-create.
           display floating window background-low
              screen line w-line
              screen column w-column
              size 65.6
              lines 38.4
              cell width 10
              cell height 10
              label-offset 20
              control font H-FONT-LA
              color 257
              system menu
              title-bar
              no wrap
              title "Tecnico/Cadastro/SES1023 - H&S Software"
              handle window-handle
           .
           display status-bar
              font H-FONT-ST
              color 257
              panel-widths ( 200)
              panel-style ( 3)
              panel-alignment ( "U")
              panel-bitmap ( informacao-18-p)
              panel-bitmap-width ( 18)
              panel-bitmap-number ( 1)
              panel-bitmap-alignment ( "U")
              id 1
              handle T01-st-tela
           .
           modify T01-st-tela
              panel-index 1
           .

           display T01.
       is-T01-init-data.
           perform T01-aft-init-data.
       is-T01-display-status-msg.
           modify T01-st-tela
              font H-FONT-ST
              color 257
              panel-widths ( 200)
              panel-style ( 3)
              panel-alignment ( "U")
              panel-bitmap ( informacao-18-p)
              panel-bitmap-width ( 18)
              panel-bitmap-number ( 1)
              panel-bitmap-alignment ( "U")
           .
           modify T01-st-tela
              panel-index 1
           .
       is-T01-clear-status-msg.
           perform is-T01-display-status-msg.
       is-T01-proc.
           perform until exit-pushed
              accept T01 on exception 
                 perform is-T01-evaluate-func
              end-accept
           end-perform.
           destroy window-handle.
           initialize key-status.
       is-T01-evaluate-func.
           evaluate true
           when exit-pushed
              perform is-T01-exit
           when event-occurred
              if event-type = cmd-close
                 perform is-T01-exit
              end-if
           when key-status = 1001
              perform T01-PB-LISTAR-LINK-TO
           when key-status = 1000
              perform T01-pb-salvar-link-to
           when key-status = 27
              perform T01-pb-cancelar-link-to
           when key-status = 2
              perform T01-pb-f2-link-to
           when key-status = 1002
              perform T01-pb-novo-link-to
           when key-status = 1003
              perform T01-pb-editar-link-to
           when key-status = 1004
              perform T01-pb-excluir-link-to
           when key-status = 1005
              perform T01-pb-primeiro-link-to
           when key-status = 1006
              perform T01-pb-anterior-link-to
           when key-status = 1007
              perform T01-pb-proximo-link-to
           when key-status = 1008
              perform T01-pb-ultimo-link-to
           when key-status = 1009
              perform T01-pb-duplicar-link-to
           end-evaluate.
           perform T01-link-to.
           move 4 to accept-control.
       is-T01-exit.
           set exit-pushed to true.
       is-t02-routine.
           perform is-t02-scrn
           perform is-t02-proc.
       is-t02-scrn.
           perform is-t02-create
           perform is-t02-init-data.
       is-t02-create.
           perform t02-bef-create.
           display floating window background-low
              screen line w-line-2
              screen column w-column-2
              size 65.6
              lines 38.4
              cell width 10
              cell height 10
              label-offset 20
              color 257
              system menu
              title-bar
              no wrap
              undecorated
              title w-title-2
              handle window-handle0
           .
           display status-bar
              font H-FONT-ST
              color 257
              panel-widths ( 200)
              panel-style ( 3)
              panel-alignment ( "U")
              panel-bitmap ( informacao-18-p0)
              panel-bitmap-width ( 18)
              panel-bitmap-number ( 1)
              panel-bitmap-alignment ( "U")
              id 6
              handle t02-st-tela
           .
           modify t02-st-tela
              panel-index 1
              panel-text w-msg-status-2
           .

           display t02.
       is-t02-init-data.
       is-t02-display-status-msg.
           modify t02-st-tela
              font H-FONT-ST
              color 257
              panel-widths ( 200)
              panel-style ( 3)
              panel-alignment ( "U")
              panel-bitmap ( informacao-18-p0)
              panel-bitmap-width ( 18)
              panel-bitmap-number ( 1)
              panel-bitmap-alignment ( "U")
           .
           modify t02-st-tela
              panel-index 1
              panel-text w-msg-status-2
           .
       is-t02-clear-status-msg.
           perform is-t02-display-status-msg.
       is-t02-proc.
           perform until exit-pushed
              accept t02 on exception 
                 perform is-t02-evaluate-func
              end-accept
           end-perform.
           destroy window-handle0.
           initialize key-status.
       is-t02-evaluate-func.
           evaluate true
           when exit-pushed
              perform is-t02-exit
           when event-occurred
              if event-type = cmd-close
                 perform is-t02-exit
              end-if
           when key-status = 1000
              perform t02-pb-duplicar-link-to
           when key-status = 1001
              perform t02-pb-cancelar-link-to
           end-evaluate.
           perform t02-link-to.
           move 4 to accept-control.
       is-t02-exit.
           set exit-pushed to true.
       is-R01-html-header.
           move '<html>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '<head><title>  </title></head>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           perform is-R01-html-css
           move '<body style="background-color:#ffffff;">' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-html-footer.
           move '</body>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '</html>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-html-css.
           move '<style type="text/css">' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-12 {position:absolute; top:15; left:2
      -    '20; width:233; height:19; background-color:transparent; text
      -    '-align:center; font-size:10pt; font-family:Tahoma;}' to 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-6 {position:absolute; top:60; left:7;
      -    ' width:37; height:13; background-color:transparent; text-ali
      -    'gn:left; font-size:7pt; font-family:SansSerif;}' to 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-8 {position:absolute; top:60; left:48
      -    '; width:34; height:13; background-color:transparent; text-al
      -    'ign:center; font-size:7pt; font-family:SansSerif;}' to 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-im-R01-im-1 {position:absolute; top:16; left:7;
      -    ' width:60; height:25;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-imc-R01-im-1-1 {position:absolute; top:0; left:
      -    '0; width:60; height:25}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-bx-R01-bx-1 {position:absolute; top:56; left:1;
      -    ' width:685; height:21; border-style:solid; border-width:1px;
      -    ' border-color:#808080;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-ef-R01-ef-5 {position:absolute; top:2; left:669
      -    '; width:13; height:10; background-color:transparent; text-al
      -    'ign:right; letter-spacing:0,0; overflow:hidden; font-size:6p
      -    't; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-2 {position:absolute; top:2; left:629
      -    '; width:36; height:13; background-color:transparent; text-al
      -    'ign:right; font-size:6pt; font-family:SansSerif;}' to 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-ef-R01-ef-6 {position:absolute; top:2; left:4; 
      -    'width:217; height:10; background-color:transparent; text-ali
      -    'gn:left; letter-spacing:0,0; overflow:hidden; font-size:6pt;
      -    ' font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-3 {position:absolute; top:60; left:27
      -    '3; width:39; height:13; background-color:transparent; font-s
      -    'ize:7pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-4 {position:absolute; top:60; left:44
      -    '8; width:16; height:13; background-color:transparent; font-s
      -    'ize:7pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-5 {position:absolute; top:60; left:47
      -    '2; width:45; height:13; background-color:transparent; font-s
      -    'ize:7pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .ph1-lb-R01-lb-7 {position:absolute; top:60; left:56
      -    '8; width:80; height:13; background-color:transparent; font-s
      -    'ize:7pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-nm-produto {position:absolute; top:0;
      -    ' left:7; width:31; height:13; background-color:transparent; 
      -    'text-align:right; letter-spacing:0,0; overflow:hidden; font-
      -    'size:7pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-8 {position:absolute; top:0; left:51;
      -    ' width:215; height:13; background-color:transparent; text-al
      -    'ign:left; letter-spacing:0,0; overflow:hidden; font-size:7pt
      -    '; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-2 {position:absolute; top:0; left:273
      -    '; width:170; height:13; background-color:transparent; text-a
      -    'lign:left; letter-spacing:0,0; overflow:hidden; font-size:7p
      -    't; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-3 {position:absolute; top:0; left:447
      -    '; width:16; height:13; background-color:transparent; text-al
      -    'ign:center; letter-spacing:0,0; overflow:hidden; font-size:7
      -    'pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-7 {position:absolute; top:0; left:471
      -    '; width:85; height:13; background-color:transparent; text-al
      -    'ign:left; letter-spacing:0,0; overflow:hidden; font-size:7pt
      -    '; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ef-R01-ef-9 {position:absolute; top:0; left:568
      -    '; width:97; height:13; background-color:transparent; text-al
      -    'ign:left; letter-spacing:0,0; overflow:hidden; font-size:7pt
      -    '; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ln-R01-ln-4 {position:absolute; top:0; left:685
      -    '; width:1; height:13; border-left: 1px solid;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .dl1-ln-R01-ln-5 {position:absolute; top:0; left:1; 
      -    'width:1; height:13; border-left: 1px solid;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .pf1-ef-R01-ef-1 {position:absolute; top:1; left:302
      -    '; width:380; height:9; background-color:transparent; text-al
      -    'ign:right; letter-spacing:0,0; overflow:hidden; font-size:7p
      -    't; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .pf1-ln-R01-ln-2 {position:absolute; top:0; left:-1;
      -    ' width:685; height:1; border-top: 1px solid;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   .pf1-lb-R01-lb-1 {position:absolute; top:1; left:1; 
      -    'width:44; height:9; background-color:transparent; font-size:
      -    '6pt; font-family:SansSerif;}' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '</style>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-setup-html-renderer.
           set is-htmlrnd to iscobol-html-renderer:>new.
           call "c$fullname" using R01-output-file-name ptr-dev-name.
           is-htmlrnd:>setPaperUrl ( ptr-dev-name as string ).
           is-htmlrnd:>setPaperSize ( "A4" as string ).
           is-htmlrnd:>setLandscape ( false as boolean ).
           is-htmlrnd:>setMargins ( 0.55 as double 0.55 as double 0.55 
           as double 0.55 as double ).
           is-htmlrnd:>setHeaderFooter ( "" as string "" as string ).
       is-R01-setup-print.
           perform is-R01-setup-html-renderer.
           if is-htmlrnd:>setup (is-paper-sizeint is-paper-margin)
              compute is-paper-tmp = is-paper-width - is-margin-right - 
              is-margin-left
              set is-R01-page-width to is-htmlrnd:>inchToPixel ( 
              is-paper-tmp as float )
              compute is-paper-tmp = is-paper-height - is-margin-bottom 
              - is-margin-top
              set is-R01-page-height to is-htmlrnd:>inchToPixel ( 
              is-paper-tmp as float )
              perform is-R01-print-tofile
              perform is-R01-do-print
              set is-R01-page-width to 688
              set is-R01-page-height to 1017
           end-if.
       is-R01-preview.
           perform is-R01-print-tofile.
           perform is-R01-setup-html-renderer.
           is-htmlrnd:>setPreview ( true as boolean ).
           is-htmlrnd:>open.
       is-R01-do-print.
           is-htmlrnd:>setPreview ( false as boolean ).
           evaluate is-output-format
           when "XLS"
              is-htmlrnd:>exportXLS
           when "XLSX"
              is-htmlrnd:>exportXLSX
           when "PDF"
              is-htmlrnd:>exportPDF
           when other
              is-htmlrnd:>open
           end-evaluate.
       is-R01-print.
           move spaces to is-output-format.
           perform is-R01-print-para.
       is-R01-print-xls.
           move "XLS" to is-output-format.
           perform is-R01-print-para.
       is-R01-print-xlsx.
           move "XLSX" to is-output-format.
           perform is-R01-print-para.
       is-R01-print-pdf.
           move "PDF" to is-output-format.
           perform is-R01-print-para.
       is-R01-print-para.
           perform is-R01-print-tofile.
           perform is-R01-setup-html-renderer.
           perform is-R01-do-print.
       is-R01-print-tofile.
           move R01-output-file-name to ptr-dev-name.
           move 1 to current-col
           move 0 to is-R01-cleftoffset
           move 0 to cnt-pixels
           move 1 to ntopcolumnnum
           perform is-printf-open-routine.
           perform is-R01-html-header.
           perform is-R01-html-page-header.
           perform is-R01-print-loop.
           perform is-R01-html-footer.
           perform is-printf-close-routine.
       is-R01-print-loop.
           move 1 to tmp-printornot
           move 0 to cnt-inpagepixels
           move 1 to is-pagenum
           move 1 to is-pagenum-sys
           move 0 to sys-endprimaryfd
           move 0 to report-footer-print-after-page
           perform is-R01-master-print-loop
           perform is-R01-page-header
           if report-footer-print-after-page = 0
              move 1 to sys-endprimaryfd
              compute cnt-pixels = (is-pagenum-sys * is-R01-page-height) 
              - is-R01-pf-1-def-height
              move is-R01-page-height to cnt-inpagepixels
              perform is-R01-page-footer
           end-if.
       is-R01-html-page-header.
           move '   <!-- html page header -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           string '   <div style="position:absolute; top:' cnt-pixels ';
      -    ' left:' is-R01-cleftoffset '; height:' is-R01-page-height ';
      -    ' width:' is-R01-page-width ' ;">' delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-html-page-footer.
           move '   </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '   <!-- end html page header -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-page-header.
           perform R01-PH-1-BEF-PRINT
           if (cnt-inpagepixels < is-R01-ph-1-height) or 
           (report-header-print-before-page = 1)
              perform is-R01-ph-1-print-rtn
              add is-R01-ph-1-height to cnt-pixels
              if report-header-print-before-page = 1
                 add is-R01-ph-1-height to cnt-inpagepixels
              else
                 move is-R01-ph-1-height to cnt-inpagepixels
              end-if
           end-if.
       is-R01-page-footer.
           perform R01-pf-1-bef-print
           compute tmp-pixels = cnt-inpagepixels + current-height + 
           is-R01-pf-1-height
           if tmp-pixels > is-R01-page-height
              compute cnt-pixels = (is-pagenum-sys * is-R01-page-height) 
              - is-R01-pf-1-height
              compute cnt-inpagepixels = is-R01-page-height - 
              is-R01-pf-1-def-height
              perform is-R01-pf-1-print-rtn
              perform is-R01-page-break-rtn
              move is-R01-pf-1-def-height to is-R01-pf-1-height
           end-if.
       is-R01-page-footer-overpage.
           move 0 to rpt-return-value
           compute tmp-pixels = cnt-inpagepixels + current-height + 
           is-R01-pf-1-height
           if tmp-pixels + 1 >= is-R01-page-height
              move 1 to rpt-return-value
           end-if.
       is-R01-detail.
           perform is-R01-dtl-dados-detail-print.
       is-R01-do-print-rtn.
           move 1 to tmp-printornot.
           move is-R01-dtl-dados-height to current-height
           perform is-R01-page-footer.
           perform is-R01-page-header.
           perform is-R01-detail.
       is-R01-page-break-rtn.
           if current-col < ntopcolumnnum
              compute cnt-pixels = (is-pagenum-sys - 1) * 
              is-R01-page-height
              compute is-R01-cleftoffset = is-R01-cleftoffset + 
              detail-width
              move 0 to cnt-inpagepixels
              add 1 to current-col
           else
              compute cnt-pixels = is-pagenum-sys * is-R01-page-height
              move 0 to is-R01-cleftoffset
              move 0 to cnt-inpagepixels
              add 1 to is-pagenum-sys
              move 1 to current-col
           end-if
           perform is-R01-html-page-footer
           if sys-endprimaryfd = 0
              perform is-R01-html-page-header
           end-if.
       is-R01-dtl-dados-detail-print.
           move 698 to detail-width
           move is-R01-dtl-dados-height to current-height
           perform is-R01-page-footer
           perform is-R01-page-header
           perform is-R01-dtl-dados-print-rtn
           add is-R01-dtl-dados-height to cnt-pixels
           add is-R01-dtl-dados-height to cnt-inpagepixels
           move is-R01-dtl-dados-def-height to is-R01-dtl-dados-height.
       is-R01-ph-1-sec-head.
           compute tmp-pixels = cnt-inpagepixels - high-offset-in
           move '      <!-- R01-ph-1 head -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           iscobol-html-renderer:>getFontValue("default-font" as string 
           is-font-fullname)
           string '      <div style="position:absolute; top:' tmp-pixels 
           '; left:0; width:698; ' is-font-fullname ' color:#000000; bac
      -    'kground-color:#ffffff; ">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-ph-1-sec-foot.
           string '         <div style="position:relative; height:' 
           is-R01-ph-1-height ';"> </div>' delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      <!-- R01-ph-1 foot -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-ph-1-print-rtn.
           move 0 to section-high-stack
           move is-R01-ph-1-def-height to is-R01-ph-1-height
           perform is-R01-ph-1-sec-head.
           move '         <!-- R01-bx-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-bx-R01-bx-1" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-bx-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-12 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <div class="ph1-lb-R01-lb-12">' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Agências bancárias' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-12 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-6 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-6" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Código' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-6 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-8 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-8" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Nome' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-8 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-im-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <div class="ph1-im-R01-im-1">' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           call "c$fullname" using "logo_rel.png" is-image-fullname
           string '            <img src="file:' is-image-fullname '" cla
      -    'ss="ph1-imc-R01-im-1-1"></img>' delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-im-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-ef-R01-ef-5" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(wss-page is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <div class="ph1-lb-R01-lb-2">' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Página:' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-6 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-ef-R01-ef-6" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-nm-empresa 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-6 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-3 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-3" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Cidade' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-3 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-4 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-4" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               UF' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-4 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-5" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Telefone' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-7 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="ph1-lb-R01-lb-7" style="' 'backg
      -    'round-color:#f0f0f0;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            <strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               Código parceiro' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '            </strong>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-7 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           perform is-R01-ph-1-sec-foot.
       is-R01-dtl-dados-sec-head.
           compute tmp-pixels = cnt-inpagepixels - high-offset-in
           move '      <!-- R01-dtl-dados head -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           iscobol-html-renderer:>getFontValue("default-font" as string 
           is-font-fullname)
           string '      <div style="position:absolute; top:' tmp-pixels 
           '; left:0; width:698; ' is-font-fullname ' color:#000000; bac
      -    'kground-color:#ffffff; ">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-dtl-dados-sec-foot.
           string '         <div style="position:relative; height:' 
           is-R01-dtl-dados-height ';"> </div>' delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      <!-- R01-dtl-dados foot -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-dtl-dados-print-rtn.
           move 0 to section-high-stack
           move is-R01-dtl-dados-def-height to is-R01-dtl-dados-height
           perform is-R01-dtl-dados-sec-head.
           move '         <!-- R01-ln-4 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ln-R01-ln-4" style="' 'color
      -    ':#808080;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ln-4 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ln-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ln-R01-ln-5" style="' 'color
      -    ':#808080;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ln-5 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-nm-produto -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-nm-produto" style=
      -    '"' 'background-color:#ffffff; color:#000000;' '">' delimited 
           by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-cd-agencia 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-nm-produto -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-8 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-8" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-nm-agencia 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-8 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-2" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-nm-municipio 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-3 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-3" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-agen-uf 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-3 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-7 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-7" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-telefone 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-7 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-9 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="dl1-ef-R01-ef-9" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-cd-clifor 
           is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-9 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           perform is-R01-dtl-dados-sec-foot.
       is-R01-pf-1-sec-head.
           compute tmp-pixels = cnt-inpagepixels - high-offset-in
           move '      <!-- R01-pf-1 head -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           iscobol-html-renderer:>getFontValue("default-font" as string 
           is-font-fullname)
           string '      <div style="position:absolute; top:' tmp-pixels 
           '; left:0; width:698; ' is-font-fullname ' color:#000000; bac
      -    'kground-color:#ffffff; ">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-pf-1-sec-foot.
           string '         <div style="position:relative; height:' 
           is-R01-pf-1-height ';"> </div>' delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
           move '      <!-- R01-pf-1 foot -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default.
       is-R01-pf-1-print-rtn.
           move 0 to section-high-stack
           move is-R01-pf-1-def-height to is-R01-pf-1-height
           perform is-R01-pf-1-sec-head.
           move '         <!-- R01-ln-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="pf1-ln-R01-ln-2" style="' 'color
      -    ':#808080;' '">' delimited by size into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ln-2 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-ef-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="pf1-ef-R01-ef-1" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           iscobol-html-renderer:>escapeText(r01-dt is-escaped-text)
           string '         ' is-escaped-text delimited by size into 
           print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-ef-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- R01-lb-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           string '         <div class="pf1-lb-R01-lb-1" style="' 'backg
      -    'round-color:#ffffff; color:#000000;' '">' delimited by size 
           into print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '               SES1025' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         </div>' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           move '         <!-- end R01-lb-1 -->' to print-buf
           write printf-r from print-buf after advancing 1 line
           initialize print-buf to default
           perform is-R01-pf-1-sec-foot.
       is-printf-open-routine.
           open output printf with no rewind.
           if not valid-printf
              move "printf" to is-err-file
           end-if.
       is-printf-close-routine.
           close printf.
       is-format-print-buf.
           initialize new-print-data-size print-buf-size 
           print-buf-length print-buf-trail-spaces 
           print-buf-total-spaces print-buf-count
           set print-buf-length to length of print-buf
           inspect print-buf tallying print-buf-trail-spaces for 
           trailing spaces
           inspect print-buf tallying print-buf-total-spaces for all 
           spaces
           compute print-buf-size = print-buf-length - 
           print-buf-trail-spaces
           if print-buf-size = 0 or print-buf-total-spaces = 
           print-buf-trail-spaces
              move print-buf to new-print-data
              inspect new-print-data replacing trailing spaces by 
              low-values
              exit paragraph
           end-if
           initialize new-print-data
           perform varying print-buf-count from 1 by 1 until 
           print-buf-count > print-buf-size or new-print-data-size > 
           print-buf-length
              move print-buf(print-buf-count : 1) to print-buf-char
              if print-buf-char = " "
                 string new-print-data delimited by spaces "&nbsp;" 
                 delimited by size into new-print-data
                 end-string
                 add 6 to new-print-data-size
              else
                 string new-print-data delimited by spaces 
                 print-buf-char  delimited by size into new-print-data
                 end-string
                 add 1 to new-print-data-size
              end-if
           end-perform
           inspect new-print-data replacing trailing spaces by 
           low-values.
       T01-ef-agen-uf-evt-proc.
           evaluate event-type
           when msg-bitmap-clicked
              perform T01-PB-F2-LINK-TO
           when other
           end-evaluate
           .
       T01-ef-cd-agencia-evt-proc.
           evaluate event-type
           when msg-bitmap-clicked
              perform T01-PB-F2-LINK-TO
           when other
           end-evaluate
           .
       T01-ef-cd-banco-evt-proc.
           evaluate event-type
           when msg-bitmap-clicked
              perform T01-PB-F2-LINK-TO
           when other
           end-evaluate
           .
       T01-ef-cd-clifor-evt-proc.
           evaluate event-type
           when msg-bitmap-clicked
              perform T01-PB-F2-LINK-TO
           when other
           end-evaluate
           .
       T01-ef-cd-municipio-evt-proc.
           evaluate event-type
           when msg-bitmap-clicked
              perform T01-PB-F2-LINK-TO
           when other
           end-evaluate
           .
      *start event editor code
           copy "relatorio.evt".
      *---- 
       T01-bef-create.
           move "ses1025"             to ext-nm-programa.
           accept terminal-abilities from terminal-info.
           compute w-column equal (physical-screen-width  - 656) / 2
              on size error 
                 move 10    to w-column
           end-compute.
           compute w-line   equal (physical-screen-height - 384) / 2
              on size error 
                 move 10    to w-line
           end-compute.
      *----
       T01-aft-init-data.
           call "sac4020" using ext-nm-programa, w-acesso
              on exception
                 display message box "Programa SAC4020 não encontrado!"
                       font h-font-la-bold
                 perform is-T01-exit
           end-call.
           cancel "sac4020".
           perform habilitar-navegacao.
           perform habilitar-pb-novo.
           perform desabilitar-componentes.
           perform reset-keys.
           set s01-st-pesquisa         to true.
           call "sac4004" using ext-nm-programa, w-acesso
              on exception
                 display message box "Programa SAC4004 não encontrado!"
                       font h-font-la-bold
                 perform is-T01-exit
           end-call.
           cancel "sac4004".
           if not w-relatorio 
              modify T01-st-tela panel-text 
                                "Usuário sem permissão para relatório!"
           end-if.
           initialize reg-empr wss-page.
           read ctb-empr next with no lock.
           start ctb-empr key not less empr-chave.
      *----
       T01-link-to.
           if key-status equal 27
              if s01-st-inclusao or s01-st-alteracao
                 move 0 to key-status
                 perform cancelar-inclusao-alteracao
            end-if
           end-if.     
      *----
       T01-pb-f2-link-to.
           inquire T01-ef-cd-banco id in w-id-field.
           if W-ID-FIELD equal control-id 
              initialize s01-cd-banco
              call "ses5017" using s01-cd-banco
                 on exception 
                    display message box "Error"
                       title "Error"
                       icon mb-error-icon 
                    end-display
              end-call           
              cancel "ses5017"
              if s01-cd-banco not equal zeros
                 modify T01-ef-cd-banco value s01-cd-banco
                 perform validar-campos
              end-if
           end-if.
           
           inquire T01-ef-cd-agencia id in w-id-field.
           if W-ID-FIELD equal control-id 
              initialize s01-cd-agencia
              move s01-cd-banco to ext-cd-banco   
              call "ses5018" using s01-cd-agencia
                 on exception 
                    display message box "Error "
                       title "Error"
                       icon mb-error-icon 
                    end-display
              end-call           
              cancel "ses5018"
              if s01-cd-agencia not equal zeros
                 modify T01-ef-cd-agencia value s01-cd-agencia
                 perform validar-campos
              end-if
           end-if.
           
           inquire T01-ef-agen-uf id in w-id-field.
           if W-ID-FIELD equal control-id 
              initialize s01-agen-uf
              call "ses5051" using s01-agen-uf
                 on exception 
                    display message box "Error"
                       title "Error"
                       icon mb-error-icon 
                    end-display
              end-call           
              cancel "ses5051"
              if s01-agen-uf not equal zeros
                 modify T01-ef-agen-uf value s01-agen-uf
                 perform validar-campos
              end-if
           end-if.
           
           inquire T01-ef-cd-municipio id in w-id-field.
           if W-ID-FIELD equal control-id 
              initialize s01-cd-municipio
              call "ses5046" using s01-cd-municipio
                 on exception 
                    display message box "Error"
                       title "Error"
                       icon mb-error-icon 
                    end-display
              end-call           
              cancel "ses5046"
              if s01-cd-municipio not equal zeros
                 modify T01-ef-cd-municipio value s01-cd-municipio
                 perform validar-campos
              end-if
           end-if.
           
           inquire T01-ef-cd-clifor id in w-id-field.
           if W-ID-FIELD equal control-id 
              initialize s01-cd-clifor
              call "ses5005" using s01-cd-clifor
                 on exception 
                    display message box "Error"
                       title "Error"
                       icon mb-error-icon 
                    end-display
              end-call           
              cancel "ses5005"
              if s01-cd-clifor not equal zeros
                 modify T01-ef-cd-clifor value s01-cd-clifor
                 perform validar-campos
              end-if
           end-if.

      *---- 
       T01-pb-novo-link-to.
      *     move high-value to   mode-chave.
      *     start ses-mode key < mode-chave.
      *     read ses-mode next with no lock.
      *     move mode-cd-modelo to s01-cd-modelo.
      *     initialize reg-mode.
      *     add 1 to s01-cd-modelo.
      *     perform modificar-componentes.
           
           initialize reg-banc screen-t01.
           move s01-cd-banco to banc-cd-banco.
           read ses-banc with no lock.
           if valid-ses-banc 
              initialize reg-banc  
           end-if.           
           set s01-st-inclusao to true.
           perform modificar-componentes.
           perform desabilitar-salvar-cancelar.
           modify T01-pb-cancelar enabled  true.
           perform desabilitar-navegacao.
           perform desabilitar-editar-excluir.
           perform habilitar-componentes.
           modify t01-pb-novo       enabled false.
           inquire t01-ef-cd-banco  id in control-id.
           move 4 to accept-control. 
      *----     
       T01-pb-editar-link-to.
           set s01-st-alteracao to true.
           initialize reg-agen.
           move s01-cd-banco   to agen-cd-banco.
           move s01-cd-agencia to agen-cd-agencia.
           read ses-agen with no lock.
           if not valid-ses-agen  
              display message box 
                 "Registro não encontrado!"  
              perform desabilitar-editar-excluir
              inquire t01-ef-cd-banco id in control-id 
              move 4 to accept-control
              exit paragraph 
           end-if.
           modify t01-pb-novo enabled false.
           perform desabilitar-editar-excluir.
           perform desabilitar-navegacao.
           perform habilitar-salvar-cancelar.
           modify t01-pb-excluir    enabled true.
           modify T01-ef-cd-banco   enabled false.
           modify T01-ef-cd-agencia enabled false.
           modify t01-ef-dv-agencia enabled false.
           
           perform habilitar-componentes.
           inquire t01-ef-cd-banco id in control-id.
           move 4 to accept-control. 
      *----     
       T01-pb-excluir-link-to.
           initialize reg-agen.
           move s01-cd-banco   to agen-cd-banco.
           move s01-cd-agencia to agen-cd-agencia.
           read ses-agen with no lock.
           if not valid-ses-agen 
              display message box 
                 "Resgistro não encontrado!" x"0a"
                 "File status: "fs-ses-agen
              exit paragraph
           end-if.
           if valid-ses-agen
              display message box 
                 "Deseja excluir o registro?"
                  type 2 icon 2 font H-FONT-LA-BOLD 
                  giving return-code
              if return-code = mb-no
                 exit paragraph
              end-if
              delete ses-agen
              initialize screen-t01
              perform modificar-componentes 
              if not valid-ses-agen   
                 display message box 
                 "Problemas ao excluiro registro!" x"0a"
                 "File status: "fs-ses-agen
                 exit paragraph  
              else
                 initialize reg-agen screen-t01
                 modify t01-ef-cd-banco enabled true
                 perform habilitar-pb-novo
                 perform habilitar-navegacao
                 perform desabilitar-componentes
                 perform desabilitar-editar-excluir
                 perform desabilitar-salvar-cancelar
                 set s01-st-pesquisa to true
                 inquire t01-ef-cd-banco id in control-id 
                 move 4 to accept-control
              end-if
           end-if. 
      *----     
       T01-pb-primeiro-link-to.
           initialize reg-agen
           start ses-agen key is not less agen-chave.
           read ses-agen next with no lock.
           if valid-ses-agen 
              perform navegar-registros   
           end-if.
           inquire t01-ef-cd-banco id in control-id.
           move 4 to accept-control.  
      *----
       T01-pb-anterior-link-to.
           initialize reg-agen.
           move s01-cd-banco   to agen-cd-banco.
           move s01-cd-agencia to agen-cd-agencia.
           start ses-agen key < agen-chave.
           read ses-agen previous with no lock.
           if not valid-ses-agen  
              display message box 
                 "Primeiro registro"
           else
              perform navegar-registros 
           end-if.
           inquire t01-ef-cd-banco id in control-id.
           move 4 to accept-control. 
      *----
       T01-pb-proximo-link-to.
           initialize reg-agen.
           move s01-cd-banco   to agen-cd-banco.
           move s01-cd-agencia to agen-cd-agencia.
           start ses-agen key > agen-chave.
           read ses-agen next with no lock.
           if not valid-ses-agen  
              display message box 
                 "Último registro" 
           else
              perform navegar-registros  
           end-if.
           inquire t01-ef-cd-banco id in control-id.
           move 4 to accept-control. 
      *----
       T01-pb-ultimo-link-to.
           initialize reg-agen.
           move high-value  to agen-chave.
           start ses-agen key < agen-chave.
           read ses-agen previous with no lock.
           if valid-ses-agen  
              perform navegar-registros 
           end-if.
           inquire t01-ef-cd-banco id in control-id.
           move 4 to accept-control. 
      *----
       T01-pb-listar-link-to.
      *     set s01-validar-todos-campos to true.
      *     perform validar-campos.
      *     set s01-validar-todos-campos to false.
      *     if not s01-campos-validos 
      *        exit paragraph
      *     end-if.
           initialize wss-contador wss-page. 
           call "w$mouse" using set-mouse-shape, wait-pointer.
           modify t01-st-tela panel-text "Gerando relatório...".
           
           
           accept wss-nm-workspace from environment "CAIDTEMP".
           if wss-nm-workspace equal spaces
              move "/workspace/hs/"    to wss-nm-workspace
           end-if.
           
           initialize wss-nm-arquivo wss-hora
           accept wss-hora from time.
           string "SES1025"    delimited by size
                 wss-hora  delimited by size
              into wss-nm-arquivo 
           end-string
           
           initialize r01-output-file-name.
           string wss-nm-workspace delimited by "  "
                  wss-nm-arquivo   delimited by "  "
                  ".html"
              into r01-output-file-name
           end-string.
           string wss-nm-workspace    delimited by "  "
                   wss-nm-arquivo     delimited by "  "
                        ".pdf"        delimited by size
              into r01-output-pdf
           end-string.
           perform mover-para-cabecalio.
           initialize wss-nm-impressora.
           call "sac5016" using wss-nm-impressora. 
           cancel "sac5016".
           call "w$mouse" using set-mouse-shape, wait-pointer.
           initialize reg-impr.
           move wss-nm-impressora      to impr-nm-printer.
           read sac-impr with no lock.
           if valid-sac-impr and not impr-sair and 
              impr-nm-printer not equal spaces
              if impr-video
                 perform is-r01-preview
              else
                 perform is-r01-print-pdf
                 string "CLIENT:c:/sishs/" delimited by size
                        wss-nm-arquivo     delimited by "  "
                        ".pdf"             delimited by size
                    into pdf-destino
                 end-string
                 call "AS$COPY" using pdf-destino r01-output-pdf
                    giving return-code
                 end-call
                 if return-code not equal zeros
                    display message box "Erro ao copiar "
                                   "c:/sishs/ses1087.pdf"
                 else
                    initialize wss-command
                    String impr-comando-unix   delimited by "  "
                           " "                 delimited by size
                           r01-output-pdf      delimited by " "
                       into wss-command
                    end-string
                    call "c$system" using wss-command, csys-hidden
                    cancel "c$system"
                 end-if
              end-if
           end-if.
      *     perform is-R01-preview.
           perform desabilitar-componentes.
           
           
           initialize w-msg-status
           string "Total: " wss-contador into w-msg-status.
           modify t01-st-tela panel-text w-msg-status.
           call "w$mouse" using set-mouse-shape, arrow-pointer.
      *----
       T01-pb-duplicar-link-to.
           initialize screen-t02.
           perform is-t02-routine.     
      *----
       T01-pb-salvar-link-to.
           set s01-validar-todos-campos to true.
           perform validar-campos.
           set s01-validar-todos-campos to false.
           if not s01-campos-validos
              exit paragraph
           end-if.
           perform mover-tela-pra-reg.
           if s01-st-inclusao
              write reg-agen
              if not valid-ses-agen 
                 display message box 
                    "Problemas oa gravar o registro" 
                    x"0a" "File sttaus: " fs-ses-agen
                 exit paragraph    
              else
                 perform habilitar-navegacao
              end-if
           end-if.            
           
           if s01-st-alteracao
              rewrite reg-agen 
              if not valid-ses-agen  
                 display message box 
                    "Problemas oa gravar o registro"
                     x"0a""File Status: "fs-ses-agen  
                 exit paragraph
              end-if   
           end-if.
           set s01-st-pesquisa to true. 
           perform modificar-componentes.
           perform desabilitar-componentes.
           perform desabilitar-salvar-cancelar.
           modify t01-pb-excluir enabled false.
           perform habilitar-navegacao.
           perform habilitar-editar-excluir.
           perform habilitar-pb-novo.
           modify t01-ef-cd-banco   enabled true.
           modify T01-ef-cd-agencia enabled true.
           unlock ses-agen.
           inquire t01-ef-cd-banco id in control-id. 
           move 4 to accept-control.
      *---- 
       T01-pb-cancelar-link-to.
           perform cancelar-inclusao-alteracao. 
      *----     
       cancelar-inclusao-alteracao.
           display message box "Deseja cancelar?"
              type 2 icon 2 
              default mb-no 
              giving return-code 
              font h-font-la-bold
           if return-code = mb-no 
              exit paragraph
           else
              if w-incluir 
                 initialize screen-t01
                 perform modificar-componentes
                 set s01-st-pesquisa to true
                 perform desabilitar-componentes
                 perform desabilitar-salvar-cancelar
                 perform habilitar-editar-excluir
                 perform habilitar-pb-novo
                 modify t01-ef-cd-banco   enabled true
                 modify T01-ef-cd-agencia enabled true
                 perform habilitar-navegacao
                 unlock ses-agen
      *           move s01-cd-custo to cust-cd-ccusto
      *           read ses-cust with no lock
      *           if valid-ses-cust 
      *              perform habilitar-editar-excluir
      *           end-if
      *           perform mover-reg-pra-tela
      *           perform modificar-componentes
                 inquire t01-ef-cd-banco id in control-id
                 move 4 to accept-control
              else
                 perform modificar-componentes
                 set s01-st-pesquisa to true
                 perform desabilitar-componentes
                 perform desabilitar-salvar-cancelar
                 perform habilitar-editar-excluir
                 perform habilitar-pb-novo
                 modify t01-ef-cd-banco   enabled true
                 modify T01-ef-cd-agencia enabled true
                 perform habilitar-navegacao
                 unlock ses-agen
      *           move s01-cd-custo to cust-cd-ccusto
      *           read ses-cust with no lock
      *           if valid-ses-cust 
      *              perform habilitar-editar-excluir
      *           end-if
      *           perform mover-reg-pra-tela
      *           perform modificar-componentes
                 inquire t01-ef-cd-banco id in control-id
                 move 4 to accept-control
              end-if
           end-if.
      *---- 
       reset-keys.
           set environment "key.up"    to "exception=52 edit=previous".
           set environment "key.^tab"  to "edit=previous".
           set environment "key.down"  to "exception=53 edit=next".
           set environment "key.esc"   to "exception=27".
      *----
       T01-ef-cd-banco-aft-proc.
           modify t01-st-tela panel-text spaces. 
           initialize reg-banc 
           move s01-cd-banco to banc-cd-banco
           read ses-banc with no lock
           if not valid-ses-banc
              display message box "Banco não cadastrado"
              set s01-campos-validos to false  
              move W-ID-FIELD to control-id
              move 4 to accept-control
              exit paragraph 
           end-if.  
      *----
       T01-ef-cd-agencia-aft-proc.
           modify t01-st-tela panel-text spaces. 
           perform validar-campos.
           initialize reg-agen.
           move s01-cd-banco   to agen-cd-banco.
           move s01-cd-agencia to agen-cd-agencia.
           read ses-agen with no lock.
           if s01-st-pesquisa
              if  valid-ses-agen
                  initialize screen-t01
                  perform mover-reg-pra-tela
                  perform habilitar-editar-excluir
                  perform modificar-componentes
                  inquire T01-ef-cd-agencia id in control-id 
                  move 4 to accept-control
              else
                  display message box 
                    "Deseja incluir novo registro?"
                    type 2 icon 2 giving return-code
                  if return-code = mb-yes
                     initialize screen-t01
                     perform mover-reg-pra-tela
                     perform modificar-componentes
                     modify T01-pb-novo enabled false
                     perform desabilitar-editar-excluir
                     perform desabilitar-navegacao
                     perform habilitar-componentes
                     perform habilitar-salvar-cancelar
                     set s01-st-inclusao to true
                  else
                     initialize screen-t01
                     move agen-cd-banco   to s01-cd-banco
                     move agen-cd-agencia to s01-cd-agencia
                     perform modificar-componentes
                     perform desabilitar-editar-excluir
                     modify T01-pb-salvar enabled false
                     inquire t01-ef-cd-agencia id in control-id
                     move 4 to accept-control
                  end-if
                  exit paragraph
               end-if
           end-if.
           if s01-st-inclusao
              if valid-ses-agen 
                 display message box 
                    "Registro ja cadastrado"
                 inquire T01-ef-cd-agencia id in control-id
                 move 4 to accept-control
                 modify T01-pb-salvar enabled false
              else
                 initialize screen-t01
                 perform mover-reg-pra-tela
                 perform modificar-componentes
                 modify T01-pb-salvar enabled true
              end-if
           end-if.  
      *----
       carregar-barra-info.
           initialize W-ID-FIELD.
           evaluate control-id
              when 7
               move   
               "Informe o código do banco ou F3 para duplicar a agencia"
                                                         to w-msg-status  
                                
              when 26
                 move "informe o código da agência bancaria"
                                                         to w-msg-status
              when 27
                 move "informe o dígito verificador da agência bancaria"
                                                         to w-msg-status
              when 9
                 move "informe o nome da agência bancaria"
                                                         to w-msg-status 
              when 39
                 move "informe o endereço da agência bancaria"
                                                         to w-msg-status
              when 31
                 move "informe a UF"                     to w-msg-status
              when 32
                 move "informe o código do municipio"    to w-msg-status
              when 35
                 move "informe o CEP da cidade da agência bancaria"
                                                         to w-msg-status
              when 36
                 move "informe o DDD do telefone da agência"
                                                         to w-msg-status 
              when 38
                 move "informe o número do telefone da agência"
                                                         to w-msg-status
              when 39
                 move "informe o código do parceiro"     to w-msg-status
              when 42
                 move "informe o nome da pessoa de contato da agência"
                                                         to w-msg-status                                            
           end-evaluate.
           modify t01-st-tela panel-text w-msg-status.      
      *----     
       validar-campos.
           set s01-campos-validos to true.
           modify t01-st-tela panel-text spaces.
           if key-status equal 52
              exit paragraph
           end-if.
           inquire t01-ef-cd-agencia id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-cd-agencia equal zeros 
                 display message box
                    "informe um codigo valido"
                 set s01-campos-validos to false  
                 move w-id-field to control-id
                 move 4 to accept-control
                 exit paragraph
              end-if
           end-if.
           
           inquire t01-ef-dv-agencia id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-dv-agencia equal spaces
                 display message box
                    "informe um codigo valido"
                 set s01-campos-validos to false  
                 move W-ID-FIELD to control-id
                 move 4 to accept-control
                 exit paragraph
              else
                 perform habilitar-componentes
              end-if
           end-if.
           
           inquire t01-ef-nm-agencia id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-nm-agencia equal spaces
                 display message box
                    "informe um nome valido!"
                 set s01-campos-validos to false  
                 move W-ID-FIELD to control-id
                 move 4 to accept-control
                 exit paragraph
              else
                 perform habilitar-componentes
              end-if
           end-if.
           
           inquire t01-ef-agen-uf id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-agen-uf equal spaces 
                 display message box
                    "informe um codigo valido"
                 set s01-campos-validos to false  
                 move W-ID-FIELD to control-id
                 move 4 to accept-control
                 exit paragraph
              else
                 move s01-agen-uf to esta-uf-estado
                 read ses-esta with no lock
                 if not valid-ses-esta
                    display message box
                       "Estado não cadastrado"
                    set s01-campos-validos to false
                    move w-id-field to control-id
                    move 4 to accept-control
                    exit paragraph
                 else  
                   perform habilitar-componentes
                 end-if  
              end-if
           end-if.
           
           inquire t01-ef-cd-municipio id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-cd-municipio equal zeros
                 display message box
                    "informe um codigo valido"
                 set s01-campos-validos to false  
                 move W-ID-FIELD to control-id
                 move 4 to accept-control
                 exit paragraph
              else
                 move s01-cd-municipio to muni-chave
                 read ses-muni with no lock
                 if not valid-ses-muni
                    display message box
                       "Municipio não cadastrado!"
                    set s01-campos-validos to false
                    move w-id-field to control-id
                    move 4 to accept-control
                    exit paragraph
                 else
                    initialize reg-esta
                    move s01-cd-municipio(1:2) to esta-cd-estado
                    read ses-esta with no lock key is esta-chave-1
                    if esta-uf-estado not equal s01-agen-uf 
                       display message box
                       "O municipio não pertenece ao estado - "
                        s01-agen-uf
                       set s01-campos-validos to false
                       move w-id-field to control-id
                       move 4 to accept-control
                       exit paragraph
                    else
                       move muni-nm-municipio to s01-nm-municipio
                       perform modificar-componentes    
                       perform habilitar-componentes
                    end-if
                 end-if
              end-if
           end-if.
           
           inquire t01-ef-cd-clifor id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
              if s01-cd-clifor not  equal zeros
                 move s01-cd-clifor to clfo-cd-clifor
                 read ses-clfo with no lock
                 if not valid-ses-clfo  
                    display message box "Código não cadastrado"
                    set s01-campos-validos to false
                    move w-id-field to control-id
                    move 4 to accept-control
                    exit paragraph 
                 else
                    move clfo-nm-clifor to s01-nm-clifor
                    perform modificar-componentes
                 end-if
              else
                 display message box "Informe um código valido"
                 set s01-campos-validos to false
                 move w-id-field to control-id
                 move 4 to accept-control
                 exit paragraph
              end-if
           end-if.
           
      *----     
       modificar-componentes.
           modify t01-ef-cd-banco      value s01-cd-banco.
           modify t01-ef-cd-agencia    value s01-cd-agencia. 
           modify t01-ef-dv-agencia    value s01-dv-agencia.
           modify t01-ef-nm-agencia    value s01-nm-agencia.
           modify t01-ef-agen-endereco value s01-agen-endereco.
           modify t01-ef-agen-uf       value s01-agen-uf.
           modify t01-ef-cd-municipio  value s01-cd-municipio.
           modify t01-ef-nm-municipio  value s01-nm-municipio.
           modify t01-ef-agen-cep      value s01-agen-cep.
           modify t01-ef-ddd-telefone  value s01-ddd-telefone.
           modify t01-ef-nr-telefone   value s01-nr-telefone.
           modify t01-ef-cd-clifor     value s01-cd-clifor.
           modify t01-ef-nm-clifor     value s01-nm-clifor.
           modify t01-ef-nm-contato    value s01-nm-contato.       
      *----
       navegar-registros.
           perform mover-reg-pra-tela.
           perform modificar-componentes.
           perform habilitar-editar-excluir.
           perform habilitar-navegacao.
      *----         
       habilitar-salvar-cancelar.
           modify t01-pb-salvar   enabled true.
           modify t01-pb-cancelar enabled true.
      *----
       desabilitar-salvar-cancelar.
           modify t01-pb-salvar   enabled false.
           modify t01-pb-cancelar enabled false.
      *----
       mover-tela-pra-reg.
           move s01-cd-banco      to agen-cd-banco.      
           move s01-cd-agencia    to agen-cd-agencia.    
           move s01-dv-agencia    to agen-dv-agencia.    
           move s01-nm-agencia    to agen-nm-agencia.    
           move s01-agen-endereco to agen-endereco.      
           move s01-agen-uf       to agen-uf.            
           move s01-cd-municipio  to agen-cd-municipio.  
           move s01-agen-cep      to agen-cep.           
           move s01-ddd-telefone  to agen-ddd-telefone.  
           move s01-nr-telefone   to agen-nr-telefone.   
           move s01-cd-clifor     to agen-cd-clifor.     
           move s01-nm-contato    to agen-nm-contato.     
      *----
       mover-reg-pra-tela.  
           move agen-cd-banco     to  s01-cd-banco     . 
           move agen-cd-agencia   to  s01-cd-agencia   .
           move agen-dv-agencia   to  s01-dv-agencia   . 
           move agen-nm-agencia   to  s01-nm-agencia   . 
           move agen-endereco     to  s01-agen-endereco. 
           move agen-uf           to  s01-agen-uf      . 
           move agen-cd-municipio to  s01-cd-municipio .
           initialize reg-muni.
           move s01-cd-municipio  to  muni-chave       .
           read ses-muni with no lock                  .
           move muni-nm-municipio to  s01-nm-municipio . 
           move agen-cep          to  s01-agen-cep     . 
           move agen-ddd-telefone to  s01-ddd-telefone . 
           move agen-nr-telefone  to  s01-nr-telefone  . 
           move agen-cd-clifor    to  s01-cd-clifor    .
           initialize reg-clfo.
           move s01-cd-clifor     to  clfo-cd-clifor   .
           read ses-clfo with no lock                  .
           move clfo-nm-clifor    to  s01-nm-clifor    . 
           move agen-nm-contato   to  s01-nm-contato   .
      *----
       habilitar-componentes. 
           modify t01-ef-dv-agencia    enabled true. 
           modify t01-ef-nm-agencia    enabled true. 
           modify t01-ef-agen-endereco enabled true. 
           modify t01-ef-agen-uf       enabled true. 
           modify t01-ef-cd-municipio  enabled true.   
           modify t01-ef-agen-cep      enabled true. 
           modify t01-ef-ddd-telefone  enabled true. 
           modify t01-ef-nr-telefone   enabled true. 
           modify t01-ef-cd-clifor     enabled true.  
           modify t01-ef-nm-contato    enabled true. 
      *----
       desabilitar-componentes.  
           modify t01-ef-dv-agencia    enabled false. 
           modify t01-ef-nm-agencia    enabled false. 
           modify t01-ef-agen-endereco enabled false. 
           modify t01-ef-agen-uf       enabled false. 
           modify t01-ef-cd-municipio  enabled false.   
           modify t01-ef-agen-cep      enabled false. 
           modify t01-ef-ddd-telefone  enabled false. 
           modify t01-ef-nr-telefone   enabled false. 
           modify t01-ef-cd-clifor     enabled false.  
           modify t01-ef-nm-contato    enabled false. 
      *----  
       habilitar-editar-excluir.
           if w-alterar
              modify t01-pb-editar   enabled true
           end-if.
           if w-excluir
              modify t01-pb-excluir  enabled true
           end-if.
      *----
       desabilitar-editar-excluir. 
           modify t01-pb-editar      enabled false.
           modify t01-pb-excluir     enabled false.
      *----
       desabilitar-editar-salvar.
           modify t01-pb-editar      enabled false.
           modify t01-pb-salvar      enabled false.
      *----
       habilitar-navegacao.
           if w-pesquisar
              modify t01-pb-anterior enabled true
              modify t01-pb-proximo  enabled true
              modify t01-pb-primeiro enabled true
              modify t01-pb-ultimo   enabled true
              modify t01-pb-listar   enabled true
              modify T01-pb-duplicar enabled true
           end-if.
      *----
       desabilitar-navegacao.
           modify t01-pb-proximo   enabled false.
           modify t01-pb-anterior  enabled false.
           modify t01-pb-primeiro  enabled false.
           modify t01-pb-ultimo    enabled false.
           modify t01-pb-listar    enabled false.
           modify T01-pb-duplicar  enabled false.
      *----
       habilitar-pb-excluir.
           if w-excluir
              modify t01-pb-excluir   enabled true
           end-if.
      *----
       habilitar-pb-novo.
           if w-incluir
              modify t01-pb-novo       enabled true
           end-if.                     
      *----------------------------------------------------------- *>T02
       t02-bef-create.
           inquire window-handle screen column in w-column-2.
           inquire window-handle screen line   in w-line.
           compute w-column-2 =  w-column.
           compute w-line-2   = 25 + w-line.
      *----
       t02-link-to.
            if key-status equal 27
              perform is-T01-exit    
           end-if.
      *----
       t02-pb-duplicar-link-to.
           initialize reg-agen.
           move s02-cd-banco-a         to agen-cd-banco
           move s02-cd-agencia-a       to agen-cd-agencia
           move s02-dv-agencia-a       to agen-dv-agencia
           read ses-agen with no lock.
           if not valid-ses-agen
             display message box
                "Agencia nao encontrada!"
             set s02-campos-validos to false
             move w-id-field to control-id
             move 4 to accept-control
             exit paragraph
           else
             move s02-cd-banco-n        to agen-cd-banco
             move s02-cd-agencia-n      to agen-cd-agencia
             move s02-dv-agencia-n      to agen-dv-agencia
             write reg-agen
             display message box
                "Registro duplicado"
             perform desabilitar-duplicar-cancelar-2   
           end-if. 
      *----     
       t02-pb-cancelar-link-to.
           perform cancelar-inclusao-alteracao-2. 
      *----     
       cancelar-inclusao-alteracao-2.
           display message box "Deseja cancelar?"
              type 2 icon 2 
              default mb-no 
              giving return-code 
              font h-font-la-bold
           if return-code = mb-no 
              exit paragraph
           else
              initialize screen-t02
              perform modificar-componentes-2
              perform desabilitar-componentes-2
              perform desabilitar-duplicar-cancelar-2
              unlock ses-agen
              inquire t02-ef-cd-banco-a id in control-id
              move 4 to accept-control
           end-if. 
      *----     
       t02-ef-dv-agencia-a-aft-proc.
           modify t02-st-tela panel-text spaces. 
           if s02-dv-agencia-a equal spaces 
              display message box 
                 "Informe um código valido"
              initialize screen-t02
              perform modificar-componentes-2
              modify t02-pb-duplicar enabled false
              inquire t02-ef-dv-agencia-a id in control-id
              move 4 to accept-control
              exit paragraph
           else
              perform modificar-componentes-2
              perform habilitar-componentes-2
           end-if. 
      *----
       t02-ef-cd-banco-a-aft-proc.
           perform habilitar-componentes-2.
           perform habilitar-duplicar-cancelar-2.
      *----
       carregar-barra-info-2.     
           initialize w-id-field.
           evaluate control-id
              when 9
                 move "Informe o codigo do banco antigo" 
                                                       to w-msg-status-2
              when 10
                 move "Informe o codigo da agencia antiga"
                                                       to w-msg-status-2
              when 11
                 move "Informe o dv da agencia antiga" to w-msg-status-2
              when 12
                 move "Informe o codigo do banco novo"   
                                                       to w-msg-status-2 
              when 15
                 move "Informe o codigo da agencia nova" 
                                                       to w-msg-status-2
              when 16
                 move "Informe o dv da agencia nova"   to w-msg-status-2                                            
           end-evaluate.
           modify t02-st-tela panel-text w-msg-status-2.    
      *----     
       modificar-componentes-2.
           modify t02-ef-cd-banco-a   value s02-cd-banco-a.
           modify t02-ef-cd-agencia-a value s02-cd-agencia-a.
           modify t02-ef-dv-agencia-a value s02-dv-agencia-a.
           modify t02-ef-cd-banco-n   value s02-cd-banco-n.
           modify t02-ef-cd-agencia-n value s02-cd-agencia-n.
           modify t02-ef-dv-agencia-n value s02-dv-agencia-n. 
      *---- 
       desabilitar-componentes-2.    
           modify t02-ef-cd-banco-a   enabled false.
           modify t02-ef-cd-agencia-a enabled false.
           modify t02-ef-dv-agencia-a enabled false.
           modify t02-ef-cd-banco-n   enabled false.
           modify t02-ef-cd-agencia-n enabled false.
           modify t02-ef-dv-agencia-n enabled false.
      *----
       desabilitar-duplicar-cancelar-2.
           modify t02-pb-duplicar enabled false.
           modify t02-pb-cancelar enabled false.
      *----
       habilitar-duplicar-cancelar-2.
           modify t02-pb-duplicar enabled true.
           modify t02-pb-cancelar enabled true. 
      *----      
       habilitar-componentes-2.
           modify t02-ef-cd-banco-a   enabled true.
           modify t02-ef-cd-agencia-a enabled true.
           modify t02-ef-dv-agencia-a enabled true.
           modify t02-ef-cd-banco-n   enabled true.
           modify t02-ef-cd-agencia-n enabled true.
           modify t02-ef-dv-agencia-n enabled true.     
      *-------------------------------------------------------- *>REPORT        
       mover-para-cabecalio. 
           move empr-nm-empresa to r01-nm-empresa. 
           accept wss-dt-movto from century-date
           end-accept.
           accept wss-hr from time.
           string wss-dt-movto-dia
                  "/"
                  wss-dt-movto-mes 
                  "/"
                  wss-dt-movto-ano 
                  " - "
                  wss-hh
                  ":"
                  wss-mm
                  ":"
                  wss-ss
              into r01-dt
           end-string.       
      *----
       R01-bef-do-print.
           move 0 to R01-doprintrtn-loop.
           initialize reg-agen.
           start ses-agen key is not < agen-chave.  
           read ses-agen next with no lock.
           perform until not valid-ses-agen   
              perform mover-dados-para-rel 
              perform is-R01-dtl-dados-detail-print
              read ses-agen next with no lock
           end-perform.
           perform imprimir-final.        
           modify t01-st-tela panel-text "Gerando Visualização...".         
      *----
       mover-dados-para-rel.
           move agen-cd-agencia   to r01-cd-agencia.
           move agen-nm-agencia   to r01-nm-agencia.
           move agen-uf           to r01-agen-uf.
           move agen-ddd-telefone to wss-masc-ddd-telefone.
           if agen-nr-telefone equal zeros
              move spaces to r01-telefone
           else
              String wss-masc-ddd-telefone
                     " - "
                     agen-nr-telefone  
                into r01-telefone
              end-string
           end-if.
           move agen-cd-clifor    to r01-cd-clifor.
           initialize reg-muni.
           move agen-cd-municipio to muni-chave.
           read ses-muni with no lock.
           move muni-nm-municipio to r01-nm-municipio.       
      *----         
       R01-ph-1-bef-print.
           if (cnt-inpagepixels < is-R01-ph-1-height) or 
              (report-header-print-before-page = 1)
              add 1 to wss-page
           end-if.
      *----     
       R01-pf-1-bef-print.
           compute tmp-pixels = cnt-inpagepixels 
                              + is-R01-pf-1-height
                              + is-R01-dtl-dados-height 
           end-compute.
           
            if tmp-pixels > is-R01-page-height
              perform imprimir-final
           end-if.
      
       imprimir-final.
           compute tmp-pixels = cnt-inpagepixels 
                              + is-R01-pf-1-height
           end-compute.
           if tmp-pixels >= is-R01-page-height
              exit paragraph
           end-if.
           
           initialize current-height.
           compute current-height = is-R01-page-height
                                 - (cnt-inpagepixels
                                 + is-R01-pf-1-height)
           end-compute.
                      
           perform is-final-page-print-rtn.     
      *
       t02-ef-cd-banco-n-aft-proc.
           inquire t02-ef-cd-banco-n id in w-id-field.
           if W-ID-FIELD equal control-id or s01-validar-todos-campos
           if s02-cd-banco-n not equal zeros
              initialize reg-banc 
              move s02-cd-banco-n  to banc-cd-banco
              read ses-banc with no lock
              if not valid-ses-banc
                 display message box "Banco não cadastrado"
                 set s02-campos-validos to false
                 move w-id-field to control-id
                 move 4 to accept-control
                 exit paragraph
              else
                 modify t02-ef-cd-agencia-n enabled true
                 modify t02-ef-dv-agencia-n enabled true
              end-if
           end-if.
            
           
       
            
           
      *end {iscobol}copy-procedure
       report-composer section.
      *begin {iscobol}R01-master-print-para
       is-R01-master-print-loop.
           perform R01-bef-do-print
           perform until R01-doprintrtn-loop = 0
              perform is-R01-do-print-rtn
           end-perform.
      *end {iscobol}R01-master-print-para
      *begin {iscobol}external-copyfiles
      *end {iscobol}external-copyfiles
