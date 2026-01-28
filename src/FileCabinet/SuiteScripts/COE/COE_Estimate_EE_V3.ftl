<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>

  <head>
    <#if .locale=="it_IT">
      <#assign l_piva="IVA">
        <#assign l_piva_testata="PARTITA IVA">
          <#assign l_piva_LINEA="IVA">
            <#assign l_fis="C.F.">
              <#assign l_scap="Capitale sociale">
                <#assign l_paym="Metodo di Pagamento">
                  <#assign l_acch="Intestario conto">
                    <#assign l_bank="Banca">
                      <#assign l_ordernote="Note Ordine">
                        <#assign l_scadenza="Scadenza">
                          <#assign l_corriere="Corriere">
                            <#assign l_riferimento="Riferimento">
                              <#assign l_metodospediz="Metodo di spedizione">
                                <#assign l_branch="Filiale">
                                  <#assign l_c_vatnum="N.TVA">
                                    <#assign l_vat0="Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
                                      <#assign l_rate="Aliquota">
                                        <#assign l_qty="Quantità">
                                          <#assign l_amount="Importo">
                                            <#assign l_tot="Totale">
                                              <#assign l_subtot="Totale Parziale">
                                                <#assign l_unit="Unità">
                                                  <#assign l_item="Articoli">
                                                    <#assign l_price="Prezzo Unitario">
                                                      <#assign l_taxtot="Totale Tasse">
                                                        <#else>
                                                          <#assign l_piva="VAT NUMBER">
                                                            <#assign l_piva_testata="VAT">
                                                              <#assign l_piva_LINEA="VAT NUMBER">
                                                                <#assign l_fis="Fiscal Code">
                                                                  <#assign l_scap="Share Capital">
                                                                    <#assign l_paym="Payment Method">
                                                                      <#assign l_acch="Account Holder">
                                                                        <#assign l_scadenza="Due Date">
                                                                          <#assign l_corriere="Courier">
                                                                            <#assign l_riferimento="Reference">
                                                                              <#assign l_metodospediz="Shipping Method">
                                                                                <#assign l_ordernote="Order Note">
                                                                                  <#assign l_bank="Bank">
                                                                                    <#assign l_branch="Branch">
                                                                                      <#assign l_vat0="For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
                                                                                        <#assign l_rate="Tax rate">
                                                                                          <#assign l_c_vatnum="VAT NUMBER">
                                                                                            <#assign l_qty="Qty">
                                                                                              <#assign l_amount="Amount">
                                                                                                <#assign l_tot="Total">
                                                                                                  <#assign l_subtot="Subtotal">
                                                                                                    <#assign l_unit="Units">
                                                                                                      <#assign l_item="Item">
                                                                                                        <#assign l_price="Unit Price">
                                                                                                          <#assign l_taxtot="Tax Total">
    </#if>
    <!-- Condizione sul cliente italiano o straniero -->
    <#if record.entity.language=='Italiano'>
      <#assign l_piva="IVA">
        <#assign l_title="Preventivo">
          <#assign l_piva_testata="PARTITA IVA">
            <#assign l_piva_LINEA="IVA">
              <#assign l_fis="C.F.">
                <#assign l_prezzo="Prezzo">
                  <#assign l_scap="Capitale sociale">
                    <#assign l_paym="Metodo di Pagamento">
                      <#assign l_acch="Intestario conto">
                        <#assign l_bank="Banca">
                          <#assign l_ordernote="Note Ordine">
                            <#assign l_scadenza="Scadenza">
                              <#assign l_corriere="Corriere">
                                <#assign l_metodospediz="Metodo di spedizione">
                                  <#assign l_branch="Filiale">
                                    <#assign l_c_vatnum="N.TVA">
                                      <#assign l_vat0="Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
                                        <#assign l_rate="Aliquota">
                                          <!-- Campi aggiuntivi -->
                                          <#assign l_qty="Quantità">
                                            <#assign l_amount="Importo">
                                              <#assign l_tot="Totale">
                                                <#assign l_subtot="Totale Parziale">
                                                  <#assign l_unit="Unità">
                                                    <#assign l_item="Articoli">
                                                      <#assign l_price="Prezzo Unitario">
                                                        <#assign l_taxtot="Totale Tasse">
                                                          <#else>
                                                            <!-- Campi aggiuntivi -->
                                                            <#assign l_prezzo="Rate">
                                                              <#assign l_title="Estimate">
                                                                <#assign l_qty="Qty">
                                                                  <#assign l_amount="Amount">
                                                                    <#assign l_tot="Total">
                                                                      <#assign l_subtot="Subtotal">
                                                                        <#assign l_unit="Units">
                                                                          <#assign l_item="Item">
                                                                            <#assign l_price="Unit Price">
                                                                              <#assign l_taxtot="Tax Total">
                                                                                <#assign l_piva="VAT NUMBER">
                                                                                  <#assign l_piva_testata="VAT">
                                                                                    <#assign l_piva_LINEA="VAT NUMBER">
                                                                                      <#assign l_fis="Fiscal Code">
                                                                                        <#assign l_scap="Share Capital">
                                                                                          <#assign l_paym="Payment Method">
                                                                                            <#assign l_acch="Account Holder">
                                                                                              <#assign l_scadenza="Due Date">
                                                                                                <#assign l_corriere="Courier">
                                                                                                  <#assign l_metodospediz="Shipping Method">
                                                                                                    <#assign l_ordernote="Order Note">
                                                                                                      <#assign l_bank="Bank">
                                                                                                        <#assign l_branch="Branch">
                                                                                                          <#assign l_vat0="For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
                                                                                                            <#assign l_rate="Tax rate">
    </#if>
    <link name="NotoSans" type="font" subtype="truetype" src="${nsfont.NotoSans_Regular}" src-bold="${nsfont.NotoSans_Bold}" src-italic="${nsfont.NotoSans_Italic}" src-bolditalic="${nsfont.NotoSans_BoldItalic}" bytes="2" />
    <#if .locale=="zh_CN">
      <link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
      <#elseif .locale=="zh_TW">
        <link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
        <#elseif .locale=="ja_JP">
          <link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
          <#elseif .locale=="ko_KR">
            <link name="NotoSansCJKkr" type="font" subtype="opentype" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
            <#elseif .locale=="th_TH">
              <link name="NotoSansThai" type="font" subtype="opentype" src="${nsfont.NotoSansThai_Regular}" src-bold="${nsfont.NotoSansThai_Bold}" bytes="2" />
    </#if>
    <macrolist>
      <macro id="nlheader">
        <table class="header" style="width: 100%;  margin-bottom: 10px;">
          <tr>
            <td rowspan="3">
              <#if subsidiary.logo?length !=0>
                ${subsidiary.logo}
              </#if> <span style="font-size:10px;"><br />
                ${subsidiary.mainaddress_text}
                <br />
                ${l_piva_testata}:&nbsp;${subsidiary.federalidnumber}
                <br />
                ${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num}
                <br />Sales Rep: ${record.salesrep}
                <br /></span>
            </td>
            <td align="right"><span class="title">
                <#if record.custbody4=='100% Preordine'>Pre-ordine<#else>
                    ${l_title}
                </#if>
                <!--${record@title}-->
              </span><br /><br /><span class="number">#${record.tranid}
              </span><br /><br />
              ${record.trandate} validità 3 giorni*<br />
              <span style="font-size:6px;">*da restituire timbrata e firmata + versamento eventuale acconto da mettere sotto validità 3 giorni</span>
            </td>
          </tr>
          <!--
	<tr>
		<td align="right"><span class="number">#${record.tranid}
</span></td>
	</tr>
	<tr>
		<td align="right">
${record.trandate} validità 3 giorni</td>
	</tr> -->
        </table>
      </macro>
      <macro id="nlfooter">
        <table style="width: 100%; padding-top: 40;">
          <tr>
            <td colspan="4" style="font-size: 8pt; padding: 6px 0 2px; color: #333333;"><span style="font-size:7px;">Secondo le condizioni generali di vendita e fornitura a tergo (versione 01-2011 e successive modifiche) le classi di potenza dei moduli fotovoltaici potrebbero subire variazioni in funzione della disponibilità del produttore contemplando un margine di tolleranza di +/- 10 W<br /><b>Coenergia S.r.l. a Socio Unico: Sede Operativa: Via Bondeno Est 3 - 46023 Bondeno di Gonzaga (MN) Italy | Sede Legale: Foro Buonaparte 55 - 20121 Milano (MI) Italy Tel. +39 0376 598512 | Fax. +39 0376 19. 999.91 | www.coenergia.com | info@coenergia.com P.Iva 02199360203 | R.E.A. : MI-2640157 Iscrizione registro AEE: IT14040000008371 | Iscrizione Registro Pile e Accumulatori: IT17030P00004387 Eco-Contributo CONAI, RAEE e RiPA assolto ove dovuto</b></span></td>
            <td colspan="2" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;"><b style="font-size:9px;">Per Accettazione:</b><br /><span style="font-size:7px;">La presente conferma d’ordine dovrà essere Timbrata e firmata in tutte le pagine che la Compongono, comprese le condizioni di vendita Allegate, e trasmessa a Coenergia entro 3 giorni lavorativi data emissione. In caso Contrario la conferma d’ordine sarà ritenuta Nulla Compilare e firmare la “Richiesta di applicazione dell’Iva ad aliquota ridotta” quando dovuto.</span></td>
          </tr>
          <#if record.custbody4=='100% Preordine'>
            <tr>
              <td colspan="6" style="font-size: 6pt; padding: 6px 0 2px; color: #333333;"> le parti convengono e stipulano quanto segue: l'accettazione da parte dell'acquirente della proposta contenuta nel pre-order di Coenergia s.r.l., dovrà ritenersi definitiva ed irrevocabile e verrà ritenuta, ad ogni effetto di legge, alla stregua di accettazione della proposta contrattuale. Con la comunicazione della suddetta accettazione, il pre-order diverrà definitivo e il contratto si riterrà perfezionato ad ogni effetto, ai sensi dell'art. 1326 e ss. c.c.
                Le parti convengono, altresì, che una volta pervenuta a Coenergia l'accettazione da parte dell'acquirente del pre-order, quest'ultimo non potrà piu' essere modificato successivamente dall'acquirente che lo abbia accettato.
                In particolare, l'indicazione della tipologia di merce ordinata, la quantità di merce, il numero di prodotti acquistati, il prezzo pattuito, l'eventuale data di consegna ed il luogo di consegna della merce, inseriti nel pre-order, dovranno ritenersi definitivi ed immodificabili, da parte dell'acquirente che abbia inviato l'accettazione del medesimo pre-ordier e verranno pedissequamente recepiti nell'order finale
                ha il menu contestuale </td>
            </tr>
          </#if>
        </table>
        <table class="footer" style="width: 100%;">
          <tr>
            <td>
              <barcode codetype="code128" showtext="true" value="${record.tranid}" />
            </td>
            <td align="right">
              <pagenumber /> of
              <totalpages />
            </td>
          </tr>
        </table>
      </macro>
    </macrolist>
    <style type="text/css">
    * {
      <#if .locale=="zh_CN">font-family: NotoSans, NotoSansCJKsc, sans-serif;
      <#elseif .locale=="zh_TW">font-family: NotoSans, NotoSansCJKtc, sans-serif;
      <#elseif .locale=="ja_JP">font-family: NotoSans, NotoSansCJKjp, sans-serif;
      <#elseif .locale=="ko_KR">font-family: NotoSans, NotoSansCJKkr, sans-serif;
      <#elseif .locale=="th_TH">font-family: NotoSans, NotoSansThai, sans-serif;
      <#else>font-family: NotoSans, sans-serif;
      </#if>
    }

    table {
      font-size: 9pt;
      table-layout: fixed;
    }

    th {
      font-weight: bold;
      font-size: 8pt;
      vertical-align: middle;
      padding: 5px 6px 3px;
      background-color: #e3e3e3;
      color: #333333;
    }

    td {
      padding: 4px 6px;
    }

    td p {
      align: left
    }

    b {
      font-weight: bold;
      color: #333333;
    }

    table.header td {
      padding: 0;
      font-size: 10pt;
    }

    table.footer td {
      padding: 0;
      font-size: 8pt;
    }

    table.itemtable th {
      padding-bottom: 10px;
      padding-top: 10px;
    }

    table.body td {
      padding-top: 2px;
    }

    table.total {
      page-break-inside: avoid;
    }

    tr.totalrow {
      background-color: #e3e3e3;
      line-height: 200%;
    }

    td.totalboxtop {
      font-size: 12pt;
      background-color: #e3e3e3;
    }

    td.addressheader {
      font-size: 8pt;
      padding-top: 6px;
      padding-bottom: 2px;
    }

    td.address {
      padding-top: 0;
    }

    td.totalboxmid {
      font-size: 28pt;
      padding-top: 20px;
      background-color: #e3e3e3;
    }

    td.totalboxbot {
      background-color: #e3e3e3;
      font-weight: bold;
    }

    span.title {
      font-size: 28pt;
    }

    span.number {
      font-size: 16pt;
    }

    span.itemname {
      font-weight: bold;
      line-height: 150%;
    }

    hr {
      width: 100%;
      color: #d3d3d3;
      background-color: #d3d3d3;
      height: 1px;
    }
    </style>
  </head>

  <body header="nlheader" header-height="20%" footer="nlfooter" footer-height="130pt" padding="0.3in 0.5in 0.3in 0.3in" size="Letter">
    <#setting number_format=",##0.00 €">
      <#setting locale="it_IT">
        <table style="width: 100%; padding-top: 40;">
          <tr>
            <td colspan="4" style="font-size: 9pt; padding: 6px 0 2px; font-weight: bold; color: #333333;">
              ${record.billaddress@label}
            </td>
            <td colspan="4" style="font-size: 9pt; padding: 6px 0 2px; font-weight: bold; color: #333333;">
              ${record.shipaddress@label}
            </td>
            <!-- <td colspan="5" style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold;">
${record.total@label?upper_case}
</td> -->
            <td colspan="4"></td>
          </tr>
          <tr>
            <td colspan="4" style="padding: 0; font-size: 9pt;">
              ${record.entity}
              <br />
              <!-- ${record.billaddress}
<br/> -->
              <#assign billaddress_lines=record.billaddress?split("<br />")>
              <#list billaddress_lines as line>
                <#if line_index gt 1>
                  ${line}
                  <br />
                </#if>
              </#list>
              <#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''
                && record.custbody_nexil_fiscal_code==''>
                ${l_c_vatnum}: ${record.custbody_nexil_vat_reg_number}
                <br />
                <#elseif ((record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!='' && record.custbody_nexil_fiscal_code !='' )>
                  ${l_piva_testata}: ${record.custbody_nexil_vat_reg_number}
                  <br />
                  ${l_fis}: ${record.custbody_nexil_fiscal_code}
                  <br />
                  <#elseif (record.custbody_nexil_vat_reg_number=='' && record.custbody_nexil_fiscal_code !='' )>
                    ${l_fis}: ${record.custbody_nexil_fiscal_code}
                    <br />
              </#if>
            </td>
            <td colspan="4" style="padding: 0; font-size: 9pt;">
              ${record.shipaddress}
            </td>
            <td colspan="4" style="font-color: red;">
              <a href="${record.custbody_modulo_dichiarazioni_2024@url}" target="_blank" style="color:rgb(128, 0, 0);">
                cliccare qui per scaricare il modulo richiesta iva agevolata
                <#--  In caso di segnalazioni particolari riguardo l'indirizzo di destinazione , si prega di compilare il seguente modulo e inviarlo al commerciale di riferimento.  -->
              </a>
                          <!-- <#if record.custbody4 == "100% Preordine" > -->
            <!-- </#if> -->  
            </td>
            <!-- <td align="right" colspan="5" style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;">
${record.total}
</td> -->
          </tr>
        </table>
        <table style="width: 100%; margin-top: 10px;">
          <tr>
            <!-- <th>
${record.terms@label}
</th> -->
            <!-- <th>
${l_scadenza}
</th> -->
            <th>
              ${l_riferimento}
            </th>
            <th>
              ${l_metodospediz}
            </th>
            <!-- <th>
${l_ordernote}
</th> -->
          </tr>
          <tr>
            <!-- <td style="padding-top: 2px;">
${record.terms}
</td> -->
            <!-- <td style="padding-top: 2px;">
${record.custbodyxxns_scadenza}
</td> -->
            <td style="padding-top: 2px;">
              ${record.custbody6}
            </td>
            <td style="padding-top: 2px;">
              ${record.record.custbodycustbody1}
            </td>
            <!-- <td style="padding-top: 2px; font-size:10px;">
${record.custbodystampa}
</td> -->
          </tr>
        </table>
        <table style="width: 100%; margin-top: 10px;">
          <tr>
            <th>
              ${l_ordernote}
            </th>
          </tr>
          <tr>
            <td>
              ${record.custbodystampa}
            </td>
          </tr>
        </table>
        <#if record.item?has_content>
          <#assign x=0>
            <#assign y=0>
              <#assign accIva=0>
                <#assign depIva=0>
                  <table style="width: 100%; margin-top: 10px;">
                    <!-- start items -->
                    <#list record.item@list as item>
                      <#if item_index==0>
                        <thead>
                          <tr>
                            <!-- <th align="center" colspan="5" style="padding: 10px 6px;"></th> -->
                            <th colspan="20" style="padding: 10px 6px;">
                              ${item.item@label}
                            </th>
                            <th align="center" colspan="4" style="padding: 10px 6px;">
                              ${item.units@label}
                            </th>
                            <th align="center" colspan="6" style="padding: 10px 6px;">
                              ${item.quantity@label}
                            </th>
                            <!-- <th colspan="9" style="padding: 10px 6px;">
${item.description@label}
</th> -->
                            <th align="right" colspan="6" style="padding: 10px 6px;">
                              ${l_prezzo}
                            </th>
                            <!--condizionare-->
                            <!-- <th align="right" colspan="4" style="padding: 10px 6px;">Sconto</th> -->
                            <th align="right" colspan="6" style="padding: 10px 6px;">Extra Sconti</th>
                            <th align="right" colspan="6" style="padding: 10px 6px;">Sconti</th>
                            <th align="right" colspan="6" style="padding: 10px 6px;">
                              ${item.amount@label}
                            </th>
                            <!--condizionare-->
                            <th align="right" colspan="3" style="padding: 10px 6px;">
                              <#if record.entity.language=='Italiano'>IVA<#else>
                                  ${item.taxcode@label}
                              </#if>
                            </th>
                            <!--condizionare-->
                            <!-- <th align="right" colspan="5" style="padding: 10px 6px;">
${item.custcoldescrizione_tax_code_line@label}
</th> -->
                            <th align="right" colspan="7" style="padding: 10px 6px;">
                              <#if record.entity.language=='Italiano'>Data evasione indicativa<#else>
                                  ${item.expectedshipdate@label}
                              </#if>
                            </th>
                            <!--condizionare-->
                          </tr>
                        </thead>
                      </#if>
                      <#if (record.custbody_xxns_ordine_markup==false) ||
                        (!(item.item?lower_case?contains("markup")) && !(item.item?lower_case?contains("subtotal")))>
                        <#if record.custbodyfatt_stampa_solo_acconto==false ||
                          (record.custbodyfatt_stampa_solo_acconto==true &&
                          (item.custcolxxns_dispalynamecodcoe=='ACCONTO' || item.custcolxxns_dispalynamecodcoe=='DEPOSITO' ))>
                          <#if !item.item?starts_with("ACCONTO -")>
                            <tr>
                              <!-- Per caricare immagini ed allegati devo inserire @url alla fine del campo, dentro le parentesi graffe!!! -->
                              <!-- <td align="center" colspan="5">
                                  <#if item.custcol_xxns_immagine1?starts_with("http")>
                                  <img src="${item.custcol_xxns_immagine1}" style="height: 20px; width: 30px;"></img>
                              </#if>
                                </td> -->
                              <#if record.custbody_xxns_ordine_markup==true>
                                <#assign cust_account=item.custcolxxns_markup_effective_amount>
                                <#assign cust_rate=item.custcolxxns_markup_effective_rate>
                              <#else>
                                <#assign cust_account=item.amount>
                                <#assign cust_rate=item.rate>
                              </#if>
                              <td colspan="20"><span style="font-weight: bold; line-height: 150%; color: #333333;">
                                 <#if (item.description?? && item.description !="") && (item.custcolxxns_dispalynamecodcoe?? && item.custcolxxns_dispalynamecodcoe !="")>
                                    ${item.custcolxxns_dispalynamecodcoe} - ${item.description}                                                                  
                                 <#elseif (item.description?? && item.description !="")>
                                    ${item.description}
                                 <#else>
                                      ${item.item}
                                 </#if>
                                </span></td>
                              <td align="center" colspan="4" line-height="150%">
                                ${item.units}
                              </td>
                              <td align="center" colspan="5" line-height="150%">
                                ${item.quantity?string.number}
                              </td> <!-- Lo trasformo in una stringa in modo che non contenga i decimali e l'euro di tutti gli altri formati numerici -->
                              <!-- <td colspan="9">
${item.description}
</td> -->
                              <td align="right" colspan="7">
                                <#if item.custcolprint_no_prince==false>
                                  ${cust_rate}
                                </#if>
                              </td>
                              <#assign percentuale1=item.custcolxxns_so_discount_1 * 100>
                                <#assign percentuale2=item.custcolxxns_so_discount_2 * 100>
                                  <td align="right" colspan="6">
                                    ${percentuale1?string("0.##")}%</td>
                                  <td align="right" colspan="6">
                                    ${percentuale2?string("0.##")}%</td>
                                  <td align="right" colspan="7">
                                    <#setting number_format=",##0.00 €">
                                      <#if item.custcolprint_no_prince==false>
                                        <#if item.custcolxxns_dispalynamecodcoe=='ACCONTO' || item.custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                                          ${item.custcolacconto}
                                          <#else>
                                            ${cust_account}
                                        </#if>
                                      </#if>
                                  </td>
                                  <td align="right" colspan="3">
                                    <#if item.custcolprint_no_prince==false>
                                      <#if item.taxcode!=''>
                                        ${item.taxcode?split(":")[1]}
                                      </#if>
                                    </#if>
                                  </td>
                                  <!-- <td align="right" colspan="6">
${item.custcoldescrizione_tax_code_line}
</td> -->
                                  <td align="right" colspan="7">
                                    <#if item.custcolprint_no_prince==false>
                                      ${item.expectedshipdate}
                                    </#if>
                                  </td>
                            </tr>
                          </#if>
                        </#if>
                      </#if>
                      <#if item.custcolxxns_dispalynamecodcoe=='ACCONTO'>
                        <#assign x=x + item.custcolacconto>
                          <#assign accIva=item.taxrate1>
                      </#if>
                      <#if item.custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                        <#assign y=y + item.custcolacconto>
                          <#assign depIva=item.taxrate1>
                      </#if>
                    </#list><!-- end items -->
                  </table>
                  <hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" />
        </#if>
        <#macro m_somma_per_tax_code items groupField>
          <#local sum=0>
            <#local amount_sum=0>
              <#local q_sum=0>
                <#local tax_sum=0>
                  <table style="page-break-inside: avoid; width: 100%;">
                    <#local sortedItems=items?sort_by(groupField)>
                      <#local groupStart=0>
                        <#list sortedItems as item>
                          <#if item.taxcode!=''>
                            <!-- Se ha un solo elemento -->
                            <#if item?is_first && item?is_last>
                              <#local sum +=item.amount>
                                <#local q_sum +=item.quantity>
                                  <#local amount_sum=q_sum*item.rate>
                                    <#local tax_sum+=item.tax1amt>
                                      <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                        <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                          <!-- ATTENZIONE: per motivi che ignoro la funzione round non va. Bisogna settare per forza il formato custom del numero che vale solo per la variabile successiva (spero) -->
                                          ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                          <#if sum !=0>
                                            <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                          </#if>
                                        </td>
                                        <td align="right" colspan="8">
                                          <#setting number_format=",##0.00 €">
                                            <#setting locale="it_IT">
                                              IMPORTO: ${sum}
                                              <br />IVA: ${tax_sum}
                                        </td>
                                      </tr>
                                      <!-- Se cambio gruppo e non è l'ultimo -->
                                      <#elseif !item?is_last && sortedItems[item_index+1].custcoldescrizione_tax_code_line !=item.custcoldescrizione_tax_code_line>
                                        <#local sum +=item.amount>
                                          <#local q_sum +=item.quantity>
                                            <#local amount_sum=q_sum*item.rate>
                                              <#local tax_sum+=item.tax1amt>
                                                <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                                  <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                    ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                    <#if sum !=0>
                                                      <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                    </#if>
                                                  </td>
                                                  <td align="right" colspan="8">
                                                    <#setting number_format=",##0.00 €">
                                                      <#setting locale="it_IT">
                                                        IMPORTO: ${sum}
                                                        <br />IVA: ${tax_sum}
                                                  </td>
                                                </tr>
                                                <#local sum=0>
                                                  <#local q_sum=0>
                                                    <#local amount_sum=0>
                                                      <#local tax_sum=0>
                                                        <!-- Se non cambio gruppo e non è l'ultimo -->
                                                        <#elseif !item?is_last && sortedItems[item_index+1].custcoldescrizione_tax_code_line==item.custcoldescrizione_tax_code_line>
                                                          <#local sum +=item.amount>
                                                            <#local tax_sum+=item.tax1amt>
                                                              <#if q_sum??>
                                                                <#local q_sum +=item.quantity>
                                                              </#if>
                                                              <#local amount_sum=q_sum*item.rate>
                                                                <!--Se non cambio gruppo ed è l'ultimo -->
                                                                <#elseif item?is_last && sortedItems[item_index-1].custcoldescrizione_tax_code_line==item.custcoldescrizione_tax_code_line>
                                                                  <#local sum +=item.amount>
                                                                    <#local q_sum +=item.quantity>
                                                                      <#local amount_sum=q_sum*item.rate>
                                                                        <#local tax_sum+=item.tax1amt>
                                                                          <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                                                            <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                                              ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                                              <#if sum !=0>
                                                                                <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                                              </#if>
                                                                            </td>
                                                                            <td align="right" colspan="8">
                                                                              <#setting number_format=",##0.00 €">
                                                                                <#setting locale="it_IT">
                                                                                  IMPORTO: ${sum}
                                                                                  <br />IVA: ${tax_sum}
                                                                            </td>
                                                                          </tr>
                                                                          <!-- Se cambio gruppo ed è l'ultimo -->
                                                                          <#elseif item?is_last && sortedItems[item_index-1].custcoldescrizione_tax_code_line !=item.custcoldescrizione_tax_code_line>
                                                                            <#local sum=item.amount>
                                                                              <#local q_sum=item.quantity>
                                                                                <#local amount_sum=q_sum*item.rate>
                                                                                  <#local tax_sum=item.tax1amt>
                                                                                    <tr style="background-color: #e3e3e3; line-height: 100%;  font-size: 9px;">
                                                                                      <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                                                        ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                                                        <#if sum !=0>
                                                                                          <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                                                        </#if>
                                                                                      </td>
                                                                                      <td align="right" colspan="8">
                                                                                        <#setting number_format=",##0.00 €">
                                                                                          <#setting locale="it_IT">
                                                                                            IMPORTO: ${sum}
                                                                                            <br />IVA: ${tax_sum}
                                                                                      </td>
                                                                                    </tr>
                            </#if>
                          </#if>
                        </#list>
                  </table>
        </#macro>
        <!-- <p>
                                             x = ${x}   accIva= ${accIva}
                                           </p> -->
        <table style="width: 100%;">
          <tr>
            <td colspan="2">
              <#if record.custbodyfatt_stampa_solo_acconto==false>
                <@m_somma_per_tax_code record.item 'custcoldescrizione_tax_code_line' ; />
              </#if>
            </td>
            <td colspan="2">
              <table align="right" style="page-break-inside: avoid; width: 70%; margin-top: 10px;">
                <#if record.custbodyfatt_stampa_solo_acconto==false>
                  <tr>
                    <!-- <td colspan="4">&nbsp;</td> -->
                    <td align="right" style="font-weight: bold; color: #333333;">
                      ${record.subtotal@label}
                    </td>
                    <td align="right">
                      ${record.subtotal}
                    </td>
                  </tr>
                  <tr>
                    <!-- <td colspan="4">&nbsp;</td> -->
                    <td align="right" style="font-weight: bold; color: #333333;">
                      <p style="text-align: right;">
                        ${record.taxtotal@label}
                      </p>
                    </td>
                    <td align="right">
                      ${record.taxtotal}
                    </td>
                  </tr>
                </#if>
                <#if x !=0>
                  <tr>
                    <td align="right"> <b>
                        <!--Acconto: <br />IVA Acconto:<br />-->Acconto/Saldo da Versare (IVA Cmp):
                      </b></td>
                    <#assign accontoIVA=((x*accIva)+x)>
                      <td align="right">
                        <!-- ${x?string}
<br />
${x*accIva}
<br /> -->
                        ${((accontoIVA * 100)?round)/100}
                      </td> <!-- TRasformandolo in stringa prende direttamente il formato standard del template: PERFETTO!! -->
                  </tr>
                </#if>
                <#if y !=0>
                  <tr>
                    <td align="right"> <b>
                        <!--Deposito:<br />IVA Deposito:<br />-->Deposito da versare (I.C):
                      </b></td>
                    <#assign depositoIVA=((y*depIVA)+y)>
                      <td align="right">
                        <!-- ${y?string}
<br />
${y*depIVA}
<br /> -->
                        ${((depositoIVA * 100)?round)/100}
                      </td> <!-- TRasformandolo in stringa prende direttamente il formato standard del template: PERFETTO!! -->
                  </tr>
                </#if>
                <#if record.custbodyfatt_stampa_solo_acconto==false>
                  <tr style="background-color: #e3e3e3; line-height: 200%;">
                    <!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
                    <td align="right" style="font-weight: bold; color: #333333;">
                      ${record.total@label}
                    </td>
                    <td align="right">
                      ${record.total}
                    </td>
                  </tr>
                </#if>
              </table>
            </td>
          </tr>
        </table>
        <#if record.taxtotal==0>
          <span style="font-size:10px;">
            ${l_vat0}&nbsp;</span>
        </#if>
        <table border="0" cellpadding="1" cellspacing="1" style="width:100%;">
          <tr>
            <td style="width: 398px;">
              <table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
                <tr>
                  <td><span style="font-size:11px;">Modalit&agrave; di Pagamento / Payment Method</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_nexil_payment_method}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Terms / Termini di pagamento</span></td>
                  <td><span style="font-size:11px;">
                      ${record.terms}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">IBAN</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodycustbodyxxns_iban}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Intestatario / Account Holder</span></td>
                  <td><span style="font-size:11px;">
                      ${record.subsidiary}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Banca / Bank</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_nexil_ep_sale_companybank}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">
                      ${record.otherrefnum@label}
                    </span></td>
                  <td><span style="font-size:11px;">
                      ${record.otherrefnum}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Filiale / Branch</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodyxxns_filiale}
                    </span></td>
                </tr>
                <tr>
                  <td>
                    <!-- ${record.custbodyallegato_pdf} -->
                    <#if record.custbodyallegato_pdf?has_content>
                      <!-- RICORDA: DEVI INSERIRE @url DOPO IL NOME DEL CAMPO, ALTRIMENTI TI DA ERRORE!!!!! -->
                      <a href="${record.custbodyallegato_pdf@url}" target="_blank">Allegato PDF</a>
                    </#if>
                  </td>
                  <td>
                    <!-- ${record.custbodyallegato_pdf} -->
                    <#if record.custbodyxxns_allegato_condizioni?has_content>
                      <!-- RICORDA: DEVI INSERIRE @url DOPO IL NOME DEL CAMPO, ALTRIMENTI TI DA ERRORE!!!!! -->
                      <a href="${record.custbodyxxns_allegato_condizioni@url}" target="_blank">Allegato Condizioni di Vendita</a>
                    </#if>
                  </td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;"></span></td>
                  <td><span style="font-size:11px;">
                    </span></td>
                </tr>
              </table>
            </td>
          </tr>
        </table>
        <table border="0" cellpadding="1" cellspacing="1" style="width:100%;">
          <tr>
            <td style="width: 398px;">
            </td>
          </tr>
          <tr>
            <td style="width: 398px;">
              <table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
                <tr>
                  <td><span style="font-size:11px;">Metodo di spedizione</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodycustbody1}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Spedizioniere</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodyxxns_schipping_carrier}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Informazioni per la consegna</span></td>
                  <td style="color: red;"><span style="font-size:11px;">
                      ${record.custbodyxxns_coe_bf_info_cons}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Preavviso telefonico</span></td>
                  <td style="color: red;"><span style="font-size:11px;">
                      ${record.custbodyxxns_coe_bf_preav_tel}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Flag transpallet</span></td>
                  <td style="color: red;"><span style="font-size:11px;">
                      ${record.custbodyxxns_coe_bf_trnsplt}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Sponda idraulica</span></td>
                  <td style="color: red;"><span style="font-size:11px;">
                      ${record.custbodyxxns_coe_bf_sponda_idraulica}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Altre note</span></td>
                  <td style="color: red;"><span style="font-size:11px;">
                      ${record.custbodyxxns_coe_bf_othernotes}
                    </span></td>
                </tr>
              </table>
            </td>
          </tr>
        </table> 
        <br /><br />
        <p style="font-size: 9pt; font-color: red;">
            <a href="${record.custbody_modulo_spedizioni_2024@url}" target="_blank" style="color:rgb(128, 0, 0);">
              In caso di segnalazioni particolari riguardo l'indirizzo di destinazione , si prega di compilare il seguente modulo e inviarlo al commerciale di riferimento.
            </a>
        </p>
        <br /><br />
        <b>CONDIZIONI GENERALI DI VENDITA – Versione 01/2022</b>
        <ol style="list-style-type: none; font-size: 10px;">
          <li value="1)">PREMESSE<br />
            COENERGIA S.R.L., con sede legale in Milano (MI), Via Foro Buonaparte, 55, distribuisce materiale fotovoltaico alle condizioni generali
            di vendita che seguono. Tali condizioni generali si applicano anche alle eventuali modifiche richieste dal proponente-acquirente, anche verbalmente,
            successivamente alla sottoscrizione della proposta a tergo. Tali condizioni generali annullano ogni diversa e/o contraria clausola, stampata o
            manoscritta, presente negli ordini, nelle richieste, nella corrispondenza e, comunque, in ogni altro scritto del proponente-acquirente. La
            sottoscrizione delle presenti condizioni generali implica l’adesione del proponente-acquirente alle stesse, senza riserva alcuna. Le presenti
            condizioni generali sono redatte in lingua italiana, che ne costituisce la lingua ufficiale, e il proponente-acquirente dichiara di averle lette
            integralmente e ben comprese.
          </li>
          <li value="2)">PROPOSTA<br />
            La proposta (“Conferma d’ordine”) contrattuale del proponente-acquirente, sottoscritta a tergo, è valida ed efficace, ai sensi dell’art. 1326 codice
            civile, e il proponente-acquirente non ne richiede accettazione espressa prima dell’esecuzione, ai sensi dell’art. 1327 codice civile
          </li>
          <li value="3)">ACCETTAZIONE DELLA PROPOSTA – CONCLUSIONE DEL CONTRATTO<br />
            Il contratto di vendita si riterrà perfezionato, ai sensi dell’art. 1327 codice civile, senza accettazione espressa prima dell’esecuzione, nel momento e
            nel luogo in cui la “Coenergia S.r.l.” riceverà la proposta contrattuale sottoscritta, e cioè presso la propria sede. Eventuali modifiche della suddetta
            proposta saranno esaminate solo se comunicate dal proponente-acquirente, mediante lettera raccomandata a.r., entro il termine tassativo di 8 giorni
            dalla data riportata a tergo. La eventuale revoca della suddetta proposta dovrà essere comunicata dal proponenteacquirente, mediante lettera
            raccomandata a.r., entro il termine tassativo di 8 giorni dalla data riportata a tergo; in tal caso, la “Coenergia S.r.l.” tratterrà quanto versato dal
            proponente-acquirente quale acconto riportato a tergo, a titolo di penale, ai sensi dell’art. 1382 codice civile. In ogni caso, la “Coenergia S.r.l.” potrà
            in ogni momento modificare o annullare alcuni articoli e/o marchi per ragioni di produzione e/o approvvigionamento e/o cause tecniche non
            imputabili alla stessa, dandone comunicazione al proponente-acquirente.
          </li>
          <li value="4)">CONSEGNA<br />
            I termini di consegna (“Spedizione”) eventualmente indicati in “conferma d’ordine” sono meramente indicativi e non vincolanti. “Coenergia S.r.l.” è
            autorizzata sin d’ora a fornire al cliente il prodotto anche prima del termine di consegna pattuito o una parte del prodotto. “Coenergia S.r.l..”
            provvederà alla consegna dei prodotti entro il periodo indicato a tergo, intendendosi per consegna la partenza della merce dal magazzino della
            “Coenergia S.r.l.” mediante ritiro della merce stessa da parte del vettore. L’eventuale ritardo nella consegna non potrà essere invocato dal
            proponente-acquirente quale causa di risoluzione contrattuale o come fonte di indennizzo o di risarcimento, anche in quanto il periodo indicato a
            tergo è meramente indicativo. “Coenergia S.r.l.” non sarà tenuta al rispetto del suddetto periodo nell’ipotesi di forza maggiore. In ogni caso, ai sensi
            dell’art. 1510, II comma, codice civile, la “Coenergia S.r.l.” si libererà dall’obbligo di consegna della merce rimettendo la stessa al vettore.
            La merce viaggia a rischio e pericolo del proponente-acquirente, salvo che non sia stato diversamente stabilito da accordi intercorsi tra le parti. In
            ogni caso il proponente-acquirente rinuncia alla possibilità di esigere da Coenergia S.r.l. il pagamento di importi a titolo di penali o risarcimento danni
            in caso di ritardata consegna rispetto alla data di “Spedizione” indicata a tergo. Resi da parte del proponente-acquirente di merce conforme all’ordine
            ovvero sostituzione di prodotti conformi all’ordine saranno accettati da Coenergia S.r.l. solo previa autorizzazione scritta, con addebito di un
            contributo pari al 20% del prezzo netto prodotto acquistato come da ” conferma d’ordine”. La merce viaggia a carico e a rischio del proponente
            acquirente (Incoterm 2000 EXW) salvo diverse disposizioni determinate in “conferma d’ordine” ed accettate dal cliente.
          </li>
          <li value="5)">PAGAMENTO DEL PREZZO<br />
            Il prezzo dei prodotti acquistati dovrà essere pagato alla “Coenergia S.r.l.”, con sede legale in Milano (MI), Via Foro Buonaparte, 55, secondo le
            condizioni di pagamento stabilite a tergo. La “Coenergia S.r.l.”, laddove la solvibilità del proponente-acquirente diminuisca (ad esempio: per
            sopravvenienza di decreti ingiuntivi, di protesti, di procedure esecutive, di procedure concorsuali, etc.), avrà la facoltà di recedere dal contratto. La
            “Coenergia S.r.l.”, laddove il proponente-acquirente ritardi i pagamenti dovuti e/o laddove la solvibilità del proponente-acquirente diminuisca, potrà
            recedere dal contratto e/o revocare le dilazioni di pagamento concesse, gli sconti effettuati e le facilitazioni applicate.
          </li>
          <li value="6)"> INADEMPIMENTO DEL PROPONENTE-ACQUIRENTE<br />
            Nel caso in cui si verifichi il mancato pagamento del prezzo secondo le condizioni stabilite a tergo, anche di una sola rata, il contratto sarà risolto di
            diritto, ai sensi dell’art. 1456 codice civile, oppure la “Coenergia S.r.l.” potrà sospenderne l’esecuzione, ai sensi dell’art. 1461 codice civile.
          </li>
          <li value="7)">VIZI DELLA MERCE<br />
            Il proponente-acquirente dovrà denunciare eventuali vizi e/o mancanze della merce alla “Coenergia S.r.l.”, per iscritto tramite lettera raccomandata
            a.r., entro 8 giorni dalla data di ricevimento della stessa, specificando il codice-articolo ed i vizi e/o le mancanze in modo da renderne possibile la
            verifica. Laddove la “Coenergia S.r.l.” riconosca l’esistenza di merce viziata, il proponente-acquirente sarà autorizzato per iscritto alla restituzione
            della merce viziata mediante un vettore indicato dalla “Coenergia S.r.l.”; tale restituzione dovrà avvenire entro il termine tassativo di 10 giorni dalla
            predetta autorizzazione; successivamente, il proponente-acquirente riceverà una nota di credito. Laddove la “Coenergia S.r.l.” riconosca l’esistenza
            di merce mancante, il proponente-acquirente riceverà una nota di credito. Nessuna restituzione potrà avvenire e nessuna mancanza potrà essere
            riconosciuta senza il rispetto della suddetta procedura e, quindi, la merce acquistata si intenderà ricevuta dal proponente-acquirente esente da vizi e
            nella quantità risultante dai documenti di trasporto. Eventuali reclami per danni sul trasporto effettuato tramite corriere convenzionato “Coenergia
            s.r.l.” saranno accettati esclusivamente se sul documento di trasporto sarà stata apposta clausola di “accettazione merce con riserva” (segnalando la
            motivazione per cui
            la merce viene accettata con riserva pena la perdita diritto risarcimento) ed il reclamo perverrà a “Coenergia S.r.l.” in via scritta entro 48 ore dall’ora
            della consegna. </li>
          <li value="8)">LEGGE APPLICABILE E FORO COMPETENTE<br />
            Il contratto è regolato esclusivamente dalla legge italiana. Per ogni controversia, nessuna esclusa, inerente sia l’interpretazione sia l’esecuzione del
            contratto, sarà competente in via esclusiva il Foro di Milano. </li>
          <li value="9)">TRATTAMENTO DEI DATI PERSONALI<br />
            Il proponente-acquirente acconsente al trattamento dei dati personali, sensibili e non, esclusivamente in relazione agli obblighi contrattuali e di
            legge; tali dati saranno comunicati e diffusi solo per l’adempimento dei predetti obblighi.
          </li>
          <li value="10)">ATTIVAZIONE GARANZIE PRODOTTI TERMICI<br />
            Le garanzie dei prodotti termici Trienergia che rientrano nelle categorie Caldaia a Pellet, Boiler in PdC, Solare Termodinamico e che hanno i
            rispettivi codici “TRI-CP24K / TRI-CP34K / TRI-BE200-L / TRI-BE200-LS / TRI-BE250-L / TRI-BE250-LS / TRI-BE110-L / TRI-BE210-L / TRI-BE260-
            L / TRI-BE500-L / TRI-TE200-L / TRI-TE200-LS / TRI-TE250-L / TRI-TE250-LS / TRI-TE110-L / TRI-TE210-L / TRI-TE260-L / TRI-TE500-L” devono
            essere attivate tramite compilazione completa del rispettivo modulo che si trova all’interno del prodotto stesso e inviato alla sede operativa di
            Coenergia S.r.l. presso strada Pavesa 14 46023 Bondeno di Gonzaga MN .
            Le garanzie di tutti gli altri prodotti Termici Trienergia (Solare Termico a circolazione naturale e forzata e rispettivi accessori) devono essere attivate
            mediante compilazione dell’apposito form ONLINE presente sul sito www.trienergia.com.
          </li>
          <li value="11)">ACCORDO IN DEROGA <br />
            L'acquirente dichiara di essere edotto della disciplina vigente riguardante la gestione dei rifiuti di apparecchiature elettriche ed elettroniche (RAEE)
            contenuta nel d.lgs. 49/2014 e nella regolamentazione adottata dal GSE e, in particolare, dì conoscere i diversi regimi dì finanziamento delle
            operazioni dì raccolta e avvio al trattamento dei pannelli fotovoltaici a fine vita, la cui applicazione dipende dalla data della fornitura e dal regime
            definito dal Conto Energia eventualmente applicabile.
            COENERGIA S.R.L. dichiara di adempiere ai propri obblighi, quale Produttore di apparecchiature elettriche ed elettroniche, mediante l'adesione al
            Sistema Collettivo PV CYCLE Italia Consorzio, contribuendo a mantenere attivo un circuito dì raccolta in grado di gestire i rifiuti dì pannelli
            fotovoltaici mediante avvio a impianti adeguati.
            Il produttore, tenuto conto delle condizioni economiche complessive del presente contratto, si impegna a sostenere i costi per il mantenimento in
            efficienza di tale circuito di raccolta nel tempo e a coprire i costi di gestione del fine vita dei pannelli fotovoltaici oggetto della presente fornitura nei
            limiti di € 1,00 per ciascun pannello, che saranno versati nel Trust di PV Cycle e saranno resi disponibili all’Acquirente.
            L'acquirente, tenuto conto delle condizioni economiche complessive del presente contratto, assume espressamente, nell'ambito di una
            contrattazione tra soggetti imprenditoriali, ai sensi e per gli effetti dell'art. 24, comma 3, d.lgs. 49/2014, l 'onere di sostenere integralmente i costi
            legati alle operazioni di ritiro, trasporto e trattamento dei RAEE costituiti dai pannelli fotovoltaici a fine vita, ritirati in ragione di "uno-contro-uno" al
            momento di una nuova fornitura di tipo equivalente, anche quando preordinata alla manutenzione di impianti incentivati, per la parte che dovesse
            non essere coperta dalla quota a garanzia accantonata nel Trust dal produttore o integralmente in caso di affidamento dei servizi a soggetto diverso
            da PV Cycle.
          </li>
        </ol>
        <table>
          <tr>
            <td>(luogo e data)<br />_________________________________ </td>
            <td> (timbro e firma del proponente-acquirente)<br />_____________________________________________ </td>
          </tr>
          <tr>
            <td colspan='2'>Il proponente-acquirente, ai sensi dell’art. 1341 codice civile, approva, con apposita sottoscrizione, specificamente ed integralmente, dopo averle
              lette e ben comprese, le clausole di cui ai punti: 1) premesse; 2) proposta; 3) accettazione della proposta – conclusione del contratto; 4) consegna;
              6) inadempimento del proponente-acquirente; 7) vizi della merce; 8) legge applicabile e foro competente; 11) accordo in deroga.
              (luogo e data) (timbro e firma del proponente-acquirente) </td>
          </tr>
          <tr>
            <td>(luogo e data)<br />_________________________________ </td>
            <td> (timbro e firma del proponente-acquirente)<br />_____________________________________________ </td>
          </tr>
        </table>
  </body>
</pdf>