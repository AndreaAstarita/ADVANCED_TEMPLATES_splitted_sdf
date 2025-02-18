<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
<#if .locale == "it_IT">
        <#assign l_piva = "IVA">
        <#assign l_piva_testata = "PARTITA IVA">
        <#assign l_piva_LINEA = "IVA">
        <#assign l_fis = "C.F.">
        <#assign l_scap = "Capitale sociale">
        <#assign l_paym = "Metodo di Pagamento">
        <#assign l_acch = "Intestario conto">
        <#assign l_bank = "Banca">
        <#assign l_ordernote = "Note Ordine">
        <#assign l_scadenza = "Scadenza">
        <#assign l_corriere = "Corriere">
        <#assign l_metodospediz = "Metodo di spedizione">
        <#assign l_branch = "Filiale">
        <#assign l_c_vatnum = "N.TVA">
        <#assign l_vat0 = "Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
        <#assign l_rate = "Aliquota">
          <#assign l_qty = "Quantità">
            <#assign l_amount = "Importo">
              <#assign l_tot = "Totale">
                <#assign l_subtot = "Totale Parziale">
                <#assign l_unit =  "Unità">
                  <#assign l_item = "Articoli">
                    <#assign l_price = "Prezzo">
                      <#assign l_taxtot = "Totale Tasse">
	<#else>
        <#assign l_piva = "VAT NUMBER">
        <#assign l_piva_testata = "VAT">
        <#assign l_piva_LINEA = "VAT NUMBER">
        <#assign l_fis =  "Fiscal Code">
        <#assign l_scap = "Share Capital">
        <#assign l_paym = "Payment Method">
        <#assign l_acch = "Account Holder">
        <#assign l_scadenza = "Due Date">
        <#assign l_corriere = "Courier">
        <#assign l_metodospediz = "Shipping Method">
        <#assign l_ordernote = "Order Note">
        <#assign l_bank = "Bank">
        <#assign l_branch = "Branch">
        <#assign l_vat0 = "For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
        <#assign l_rate = "Tax rate">
         <#assign l_c_vatnum = "VAT NUMBER">
            <#assign l_qty = "Qty">
            <#assign l_amount = "Amount">
              <#assign l_tot = "Total">
                <#assign l_subtot = "Subtotal">
                <#assign l_unit =  "Units">
                  <#assign l_item = "Item">
                    <#assign l_price = "Unit Price">
                      <#assign l_taxtot = "Tax Total">
	</#if>
     <!-- Condizione sul cliente italiano o straniero -->
     <#if record.entity.language == 'Italiano'>
     	<#assign l_piva = "IVA">
          <#assign l_item = "Articolo">
        <#assign l_piva_testata = "PARTITA IVA">
        <#assign l_piva_LINEA = "IVA">
        <#assign l_fis = "C.F.">
        <#assign l_scap = "Capitale sociale">
        <#assign l_paym = "Metodo di Pagamento">
        <#assign l_acch = "Intestario conto">
        <#assign l_bank = "Banca">
        <#assign l_ordernote = "Note Ordine">
        <#assign l_scadenza = "Scadenza">
        <#assign l_corriere = "Corriere">
        <#assign l_metodospediz = "Metodo di spedizione">
        <#assign l_branch = "Filiale">
        <#assign l_c_vatnum = "N.TVA">
        <#assign l_vat0 = "Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
        <#assign l_rate = "Aliquota">
          <!-- Campi aggiuntivi -->
          <#assign l_qty = "Quantità">
            <#assign l_amount = "Importo">
              <#assign l_tot = "Totale">
                <#assign l_subtot = "Totale Parziale">
                <#assign l_unit =  "Unità">
                  <#assign l_item = "Articoli">
                    <#assign l_price = "Prezzo">
                      <#assign l_taxtot = "Totale Tasse">
<#else>
          <!-- Campi aggiuntivi -->
          <#assign l_qty = "Qty">
            <#assign l_item = "Item">
            <#assign l_amount = "Amount">
              <#assign l_tot = "Total">
                <#assign l_subtot = "Subtotal">
                <#assign l_unit =  "Units">
                  <#assign l_item = "Item">
                    <#assign l_price = "Rate">
                      <#assign l_taxtot = "Tax Total">
                        <#assign l_piva = "VAT NUMBER">
        <#assign l_piva_testata = "VAT">
        <#assign l_piva_LINEA = "VAT NUMBER">
        <#assign l_fis =  "Fiscal Code">
        <#assign l_scap = "Share Capital">
        <#assign l_paym = "Payment Method">
        <#assign l_acch = "Account Holder">
        <#assign l_scadenza = "Due Date">
        <#assign l_corriere = "Courier">
        <#assign l_metodospediz = "Shipping Method">
        <#assign l_ordernote = "Order Note">
        <#assign l_bank = "Bank">
        <#assign l_branch = "Branch">
        <#assign l_vat0 = "For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
        <#assign l_rate = "Tax rate">
    </#if>
	<link name="NotoSans" type="font" subtype="truetype" src="${nsfont.NotoSans_Regular}" src-bold="${nsfont.NotoSans_Bold}" src-italic="${nsfont.NotoSans_Italic}" src-bolditalic="${nsfont.NotoSans_BoldItalic}" bytes="2" />
	<#if .locale == "zh_CN">
		<link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
	<#elseif .locale == "zh_TW">
		<link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
	<#elseif .locale == "ja_JP">
		<link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
	<#elseif .locale == "ko_KR">
		<link name="NotoSansCJKkr" type="font" subtype="opentype" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
	<#elseif .locale == "th_TH">
		<link name="NotoSansThai" type="font" subtype="opentype" src="${nsfont.NotoSansThai_Regular}" src-bold="${nsfont.NotoSansThai_Bold}" bytes="2" />
	</#if>
<macrolist>
 <macro id="nlheader">
 <table class="header" style="width: 100%;  margin-bottom: 10px;">
   <tr>
		<td rowspan="3"><#if subsidiary.logo?length != 0>${subsidiary.logo}</#if> <span style="font-size:10px;"><br />${subsidiary.mainaddress_text}<br/>${l_piva_testata}:&nbsp;${subsidiary.federalidnumber}    <br/>${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num} </span>
    	</td>
          <#if !record.custbodyxxns_fattura_proforma>
            <td align="right"><span class="title">${record@title}</span><br/><br/><span class="number">#${record.tranid}</span><br/><br/>${record.trandate}
     	</td>
<#else>
		<td align="right"><span class="title"><br/><br/>                Fattura Proforma</span><br/><br/></td>
        </#if>
  </tr>
   <!--
	<tr>
		<td align="right"><span class="number">#${record.tranid}</span></td>
	</tr>
	<tr>
		<td align="right">${record.trandate} validità 3 giorni</td>
	</tr> --></table>
        </macro>
        <macro id="nlfooter">
        <table style="width: 100%; padding-top: 40;">
          	<tr>
             <td colspan="4" style="font-size: 8pt; padding: 6px 0 2px; color: #333333;"><span style="font-size:7px;"><!--Secondo le condizioni generali di vendita e fornitura a tergo (versione 01-2011 e successive modifiche) le classi di potenza dei moduli fotovoltaici potrebbero subire variazioni in funzione della disponibilità del produttore contemplando un margine di tolleranza di +/- 10 W<br />--><b>Coenergia S.r.l. a Socio Unico: Sede Operativa Strada Pavesa, 13 Bondeno di Gonzaga (MN) Italy | Sede Legale Foro Bonaparte, 55 Milano (MI) Italy Tel. +39 0376 598512 | Fax. +39 0376 19. 999.91 | www.coenergia.com | info@coenergia.com P.Iva 02199360203 | R.E.A. : MI-2640157 Iscrizione registro AEE: IT14040000008371 | Iscrizione Registro Pile e Accumulatori: IT17030P00004387 Eco-Contributo CONAI, RAEE e RiPA assolto ove dovuto</b></span></td>
             <!-- <td colspan="2" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;"><b style="font-size:9px;">Per Accettazione:</b><br /><span style="font-size:7px;">La presente conferma d’ordine dovrà essere Timbrata e firmata in tutte le pagine che la Compongono, comprese le condizioni di vendita Allegate, e trasmessa a Coenergia entro 3 giorni lavorativi data emissione. In caso Contrario la conferma d’ordine sarà ritenuta Nulla Compilare e firmare la “Richiesta di applicazione dell’Iva ad aliquota ridotta” quando dovuto.</span></td> -->
            </tr>
    	</table>
        <!--
          <p>
     <b style="font-size:9px;">Per Accettazione:</b><br />
      <span style="font-size:7px;">La presente conferma d’ordine dovrà essere
      Timbrata e firmata in tutte le pagine che la Compongono, comprese le condizioni di vendita Allegate, e trasmessa a Coenergia entro 3 giorni lavorativi data emissione. In caso Contrario la conferma d’ordine sarà ritenuta Nulla Compilare e firmare la “Richiesta di applicazione dell’Iva ad aliquota ridotta” quando dovuto.</span>
  <br />
      </p>-->
            <table style="width: 100%; font-size: 8pt;"><tr>
	<td style="padding: 0;"><barcode codetype="code128" showtext="true" value="${record.tranid}"/></td>
	<td align="right" style="padding: 0;"><pagenumber/> of <totalpages/></td>
	</tr></table>
        </macro>
    </macrolist>
    <style type="text/css">* {
		<#if .locale == "zh_CN">
			font-family: NotoSans, NotoSansCJKsc, sans-serif;
		<#elseif .locale == "zh_TW">
			font-family: NotoSans, NotoSansCJKtc, sans-serif;
		<#elseif .locale == "ja_JP">
			font-family: NotoSans, NotoSansCJKjp, sans-serif;
		<#elseif .locale == "ko_KR">
			font-family: NotoSans, NotoSansCJKkr, sans-serif;
		<#elseif .locale == "th_TH">
			font-family: NotoSans, NotoSansThai, sans-serif;
		<#else>
			font-family: NotoSans, sans-serif;
		</#if>
		}
		table {
			font-size: 9pt;
			table-layout: fixed;
		}
        span.title {
            font-size: 28pt;
        }
        span.number {
            font-size: 16pt;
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
		td p { align:left }
</style>
</head>
<body header="nlheader" header-height="18%" footer="nlfooter" footer-height="110pt" padding="0.2in 0.3in 0.2in 0.2in" size="Letter">
  <!-- <p>
    Lingua cliente: ${record.entity.language}
  </p> -->
  
	<#setting number_format=",##0.00 ${record.custbodyxxns_symbol}"><#setting locale="it_IT">
    <table style="width: 100%; padding-top: 40;"><tr>
	<td colspan="6" style="font-size: 9pt; padding: 6px 0 2px; font-weight: bold; color: #333333;">${record.billaddress@label}</td>
    <td colspan="6" style="font-size: 9pt; padding: 6px 0 2px; font-weight: bold; color: #333333;">${record.shipaddress@label}</td>
	<!-- <td colspan="5" style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold;">${record.total@label?upper_case}</td> -->
	</tr>
	<tr>
	<td colspan="6" style="padding: 0; font-size: 9pt;">
      	${record.entity} <br/>
      <!-- ${record.billaddress}<br/> -->
      <#assign billaddress_lines = record.billaddress?split("<br />")>
      <#list billaddress_lines as line>
        <#if line_index gt 1>${line}<br/></#if>
      </#list>
      <#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''
           && record.custbody_nexil_fiscal_code ==''>${l_c_vatnum}: ${record.custbody_nexil_vat_reg_number}<br />
        <#elseif ((record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!='' && record.custbody_nexil_fiscal_code !='')>${l_piva_testata}: ${record.custbody_nexil_vat_reg_number} <br /> ${l_fis}: ${record.custbody_nexil_fiscal_code}<br />
          <#elseif (record.custbody_nexil_vat_reg_number=='' && record.custbody_nexil_fiscal_code !='')>${l_fis}: ${record.custbody_nexil_fiscal_code}<br /></#if> </td>
    <td colspan="6" style="padding: 0; font-size: 9pt;">${record.shipaddress}</td>
	<!-- <td align="right" colspan="5" style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;">${record.total}</td> -->
	</tr></table>
<table style="width: 100%; margin-top: 10px;"><tr>
      <!-- <th>${record.terms@label}</th> -->
      <!-- <th>${l_scadenza}</th> -->
      <th>${l_corriere}</th>
      <th>${l_metodospediz}</th>
   	  <th>${l_ordernote}</th>
	</tr>
	<tr>
	  <!-- <td style="padding-top: 2px;">${record.terms}</td> -->
     <!-- <td style="padding-top: 2px;">${record.custbodyxxns_scadenza}</td> -->
      <td style="padding-top: 2px;">${record.custbodyxxns_schipping_carrier}</td>
      <td style="padding-top: 2px;">${record.custbodycustbody1}</td>
      <td style="padding-top: 2px; font-size:10px;">${record.custbodystampa}</td>
	</tr></table>
<#if record.item?has_content>
<#assign x = 0>
<#assign y = 0>
<#assign accIva = 0>
<#assign depIva = 0>
<table style="width: 100%; margin-top: 10px; font-size: 8px;"><!-- start items --><#list record.item@list as item><#if item_index==0>
<thead>
	<tr>
    <!-- <th align="center" colspan="5" style="padding: 10px 6px;"></th> -->
      <th colspan="20" style="padding: 10px 6px;">${l_item}</th>
      <th colspan="7" style="padding: 10px 6px;">Vendor Code</th>
      <th align="center" colspan="4" style="padding: 10px 6px;">${item.units@label}</th>
	  <th align="center" colspan="5" style="padding: 10px 6px;">Qty</th>  
      <!-- <th colspan="9" style="padding: 10px 6px;">${item.description@label}</th> -->
      <th align="right" colspan="6" style="padding: 10px 6px;">${l_price}</th>
      <!-- <th align="right" colspan="4" style="padding: 10px 6px;">Sconto</th> -->
      <th align="right" colspan="6" style="padding: 10px 6px;">${item.amount@label}</th>
      <th align="right" colspan="5" style="padding: 10px 6px;"><#if record.entity.language == 'Italiano'>IVA<#else>${item.taxcode@label}</#if></th>
        <!-- <th align="right" colspan="5" style="padding: 10px 6px;">${item.custcoldescrizione_tax_code_line@label}</th>
      <th align="right" colspan="6" style="padding: 10px 6px;">${item.tax1amt@label}</th> -->
      <!-- <th align="right" colspan="7" style="padding: 10px 6px;"><#if record.entity.language == 'Italiano'>Data sped/rit indicativa<#else>${item.expectedshipdate@label}</#if></th> -->
      <th align="center" colspan="5" style="padding: 10px 6px;">${item.expectedreceiptdate@label}</th>
	</tr>
</thead>
</#if>
  <!-- <tr><td>${item.item}</td></tr> -->
  <#if record.custbodyfatt_stampa_solo_acconto == false ||
         (record.custbodyfatt_stampa_solo_acconto == true &&
         		(item.custcolxxns_dispalynamecodcoe == 'ACCONTO' || item.custcolxxns_dispalynamecodcoe == 'DEPOSITO'))>
  <tr>
  <!-- Per caricare immagini ed allegati devo inserire @url alla fine del campo, dentro le parentesi graffe!!! -->
  <!-- <td align="center" colspan="5">
    <#if item.custcol_xxns_immagine1?starts_with("http")>
	<img src="${item.custcol_xxns_immagine1}" style="height: 20px; width: 30px;"></img>
</#if>
  </td> -->
    
  <td colspan="20"><span style="font-weight: bold; line-height: 150%; color: #333333;"><#if item.description?? && item.description !="">${item.custcolxxns_dispalynamecodcoe} - ${item.description}<#else>${item.item}</#if></span></td>
    <td align="center" colspan="7" line-height="150%">${item.vendorname}</td>
    <td align="center" colspan="4" line-height="150%">${item.units}</td>
  <td align="center" colspan="5" line-height="150%">${item.quantity?string.number}</td> <!-- Lo trasformo in una stringa in modo che non contenga i decimali e l'euro di tutti gli altri formati numerici -->
  <!-- <td colspan="9">${item.description}</td> -->
    
    <td align="right" colspan="6"><#if item.custcolprint_no_prince == false>${item.rate}</#if></td>
    <!-- <td align="right" colspan="4"><#if (item.price?split("(")[1])??>${item.price?split("(")[1]?split(")")[0]}</#if></td> -->
    <td align="right" colspan="6"><#if item.custcolprint_no_prince == false>
      <#if item.custcolxxns_dispalynamecodcoe == 'ACCONTO' || item.custcolxxns_dispalynamecodcoe == 'DEPOSITO'>${item.custcolacconto}<#else>${item.amount}</#if>
        </#if>
    </td>

    <td align="right" colspan="5"><#if item.taxcode!=''>${item.taxcode?split(":")[1]}</#if></td>

  <!-- <td align="right" colspan="7">${item.expectedshipdate}</td> -->
  <!-- <td align="right" colspan="6">${item.custcoldescrizione_tax_code_line}</td>
    <td align="right" colspan="6">${item.tax1amt}</td> -->
    <td align="right" colspan="5" style="padding: 10px 6px;">${item.expectedreceiptdate}</td>
	</tr>
    </#if>
  <#if item.custcolxxns_dispalynamecodcoe == 'ACCONTO'><#assign x = x + item.custcolacconto><#assign accIva = item.taxrate1></#if>
  <#if item.custcolxxns_dispalynamecodcoe == 'DEPOSITO'><#assign y = y + item.custcolacconto><#assign depIva = item.taxrate1></#if>
	</#list><!-- end items --></table>
   <!-- <p>
      x = ${x}
      accIva = ${accIva}
    </p> -->
<hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" /></#if>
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
                         ${l_tot}: ${item.custcoldescrizione_tax_code_line} <#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if>
                       </td>
                       <td align="right" colspan="8">
                         <#setting number_format=",##0.00 ${record.custbodyxxns_symbol}"><#setting locale="it_IT">
                         IMPORTO: ${sum}<br />IVA: ${tax_sum}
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
                                 ${l_tot}: ${item.custcoldescrizione_tax_code_line}<#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if>
                               </td>
                               <td align="right" colspan="8">
                                 <#setting number_format=",##0.00 ${record.custbodyxxns_symbol}"><#setting locale="it_IT">
                                 IMPORTO: ${sum}<br />IVA: ${tax_sum}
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
                                 <#if q_sum??><#local q_sum +=item.quantity></#if>
                                 <#local amount_sum=q_sum*item.rate>
                                       <!--Se non cambio gruppo ed è l'ultimo -->
                    <#elseif item?is_last && sortedItems[item_index-1].custcoldescrizione_tax_code_line==item.custcoldescrizione_tax_code_line>
                                         <#local sum +=item.amount>
                                         <#local q_sum +=item.quantity>
                                         <#local amount_sum=q_sum*item.rate>
                                         <#local tax_sum+=item.tax1amt>
                                         <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                           <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                              ${l_tot}: ${item.custcoldescrizione_tax_code_line} <#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if>
                                           </td>
                                           <td align="right" colspan="8">
                                             <#setting number_format=",##0.00 ${record.custbodyxxns_symbol}"><#setting locale="it_IT">
                                             IMPORTO: ${sum}<br />IVA: ${tax_sum}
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
                                                        ${l_tot}: ${item.custcoldescrizione_tax_code_line}<#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if>
                                                     </td>
                                                     <td align="right" colspan="8">
                                                       <#setting number_format=",##0.00 ${record.custbodyxxns_symbol}"><#setting locale="it_IT">
                                                       IMPORTO: ${sum}<br />IVA: ${tax_sum}
                                                     </td>
                                                   </tr>
                            </#if>
             </#if>
            </#list>
            </table>
</#macro>
      <table style="width: 100%;">
       <tr>
         <td colspan="2">
           <#if record.custbodyfatt_stampa_solo_acconto == false>
             <@m_somma_per_tax_code record.item 'custcoldescrizione_tax_code_line';/>
           </#if>
         </td>
       	 <td colspan="2">
           <table  align="right" style="page-break-inside: avoid; width: 70%; margin-top: 10px;">
             <#if record.custbodyfatt_stampa_solo_acconto == false>
                     <tr>
                   <!-- <td colspan="4">&nbsp;</td> -->
                   <td align="right" style="font-weight: bold; color: #333333;">${record.subtotal@label}</td>
                   <td align="right">${record.subtotal}</td>
                   </tr>
                   <tr>
                     <!-- <td colspan="4">&nbsp;</td> -->
                     <td align="right" style="font-weight: bold; color: #333333;"><p style="text-align: right;">${record.taxtotal@label}</p></td>
                     <td align="right">${record.taxtotal}</td>
                   </tr>
             </#if>
               <#if x != 0>
                 <tr>
                        <td align="right"> <b><!--Acconto: <br />IVA Acconto:<br />-->Acconto da versare (I.C):</b></td>
                        <td align="right"><!-- ${x?string}<br />${x*accIva}<br /> -->${(x*accIva)+x}</td> <!-- TRasformandolo in stringa prende direttamente il formato standard del template: PERFETTO!! -->
                 </tr>
               </#if>
               <#if y != 0>
                   <tr>
               		<td align="right"> <b><!--Deposito:<br />IVA Deposito:<br />-->Deposito da versare (I.C):</b></td>
                  	<td align="right"><!-- ${y?string}<br />${y*depIVA}<br /> -->${(y*depIVA)+y} </td> <!-- TRasformandolo in stringa prende direttamente il formato standard del template: PERFETTO!! -->
             	   </tr>
               </#if>
             <#if record.custbodyfatt_stampa_solo_acconto == false>
                 <tr style="background-color: #e3e3e3; line-height: 200%;">
                   <!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
                   <td align="right" style="font-weight: bold; color: #333333;">${record.total@label}</td>
                   <td align="right">${record.total}</td>
                 </tr>
             </#if>
           </table>
         </td>
       </tr>
</table>
<!--                     
<#if record.taxtotal==0>
<span style="font-size:10px;">${l_vat0}&nbsp;</span>
</#if> 
-->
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
                            <td><span style="font-size:11px;">Termini di pagamento / Terms</span></td>
                            <td><span style="font-size:11px;">
                                    ${record.terms}
                                </span></td>
                        </tr>
                        <tr>
                            <td><span style="font-size:11px;">Ricezione entro / Receive By</span></td>
                            <td><span style="font-size:11px;">
                                    ${record.duedate}
                                </span></td>
                        </tr>
                        <tr>
                            <td><span style="font-size:11px;">Riferimento / Reference</span></td>
                            <td><span style="font-size:11px;">
                                    ${record.custbody6}
                                </span></td>
                        </tr>
                      <!--
                        <tr>
                            <td><span style="font-size:11px;">
                                    #PO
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
						-->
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
                    </table>
                </td>
            </tr>
        </table>
</body>
</pdf>