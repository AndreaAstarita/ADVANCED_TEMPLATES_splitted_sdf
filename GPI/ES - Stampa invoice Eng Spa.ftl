<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
  <#assign eurAmountLines = 0>
  <#assign eurAmountLinesNoTax = 0>
    <#if (record.csegxxns_es_cust_zo == "EU" && record.billcountry == "ES") || record.csegxxns_es_cust_zo == "LATIN AMERICA">
	<!-- start  label standard - gestione custom per clienti Spagna e America Latina -->
		<#assign l_title = "Factura">
		<#assign l_trandate	= "Fecha">
		<#assign l_billaddress = "Facturar a">
		<#assign l_total = "Total">
		<#assign l_terms = "Términos">
		<#assign l_duedate = "Fecha de vencimiento">
		<#assign l_otherrefnum = "Nº de orden de compra">
		<#assign l_salesrep = "Representante de ventas">
		<#assign l_shipmethod = "Método de envío">
		<#assign l_partner = "">
		<#assign l_quantity = "Cantidad">
		<#assign l_item = "Artículo">
		<#assign l_tax1amt = "Importe del impuesto">
		<#assign l_unitprice = "Precio unitario">
		<#assign l_amount = "Importe">
		<#assign l_subtotal = "Subtotal">
		<#assign l_discounttotal = "Artículo de descuento">
		<#assign l_taxtotal = "Impuesto IVA">
		<#assign l_total = "Total">
	<!-- end label standard - gestione custom per clienti Spagna e America Latina -->
        <#assign l_piva = "NIF-IVA">
        <#assign l_fis = "EI NIF">
        <#assign l_scap = "Capital social">
        <#assign l_paym = "Forma de pago">
        <#assign l_acch = "Titular de la cuenta">
        <#assign l_bank = "Banco">
        <#assign l_branch = "Sucursal">
        <#assign l_iban = "IBAN">
        <#assign l_bic = "BIC">
        <#assign l_rate = "IVA">
        <#assign l_c_vatnum= "NIF-IVA">
        <#assign l_desc0 = "<b>Responsable:</b> GPI IBERIA HEALTH SOLUTIONS S.L. <b>CIF:</b> B82874173  <b>Dirección postal:</b> C/ Antonio López 249. Edificio Vértice. 4ª Planta. 28041. Madrid <b>Teléfono:</b> +34915001087. <b>Correo electrónico:</b> data.protection@gpi-iberia.com<br />
En nombre de la empresa tratamos la información que nos facilita con el fin de prestarles el servicio solicitado y realizar la facturación del mismo. Los datos proporcionados se conservarán mientras se mantenga la relación comercial o durante los años necesarios para cumplir con las obligaciones legales. Los datos no se cederán a terceros salvo en los casos en que exista una obligación legal. Puede ejercer sus derechos de acceso, rectificación, oposición, supresión, limitación del tratamiento, portabilidad y de no ser objeto de decisiones individualizadas a través de correo físico o electrónico adjuntando fotocopia de su DNI.
">
		<#assign l_desc1 = "Operación localizada en sede del destinatario en virtud del Art. 69 de la ley 37/1992 del IVA y Art. 6.1.m del Real Decreto 1619/2012 de 30 de noviembre">
        <#assign l_desc2 = "Operaciónintracomunitaria localizada en sede del destinatario en virtud del Art. 69 de la ley 37/1992 del IVA y Art. 6.1.m del Real Decreto 1619/2012 de 30 de noviembre">
		<#assign l_desc_payment= "Para pago por transferencia:">
        <#assign l_invoice_note= "Observaciones:">
    
	<#else>
	<!-- start  label standard - gestione custom per clienti UE non Spagna e America -->
		<#assign l_title = "Invoice">
		<#assign l_trandate	= "Date">
		<#assign l_billaddress = "Bill to">
		<#assign l_total = "TOTAL">
		<#assign l_terms = "Terms">
		<#assign l_duedate = "Due Date">
		<#assign l_otherrefnum = "PO #">
		<#assign l_salesrep = "Sales Rep">
		<#assign l_shipmethod = "Shipping Method">
		<#assign l_partner = "">
		<#assign l_quantity = "Quantity">
		<#assign l_item = "Item">
		<#assign l_tax1amt = "Tax Amt">
		<#assign l_unitprice = "Unit Price">
		<#assign l_amount = "Amount">
		<#assign l_subtotal = "Subtotal">
		<#assign l_discounttotal = "Discount Item">
		<#assign l_taxtotal = "Tax">
		<#assign l_total = "Total">	
	<!-- end label standard - gestione custom per clienti UE non Spagna e America -->
        <#assign l_piva = "VAT REG">
        <#assign l_fis =  "REG.NUM.">
        <#assign l_scap = "Share Capital">
        <#assign l_paym = "Payment Method">
        <#assign l_acch = "Account Holder">
        <#assign l_bank = "Bank">
        <#assign l_branch = "Branch">
        <#assign l_iban = "IBAN">
        <#assign l_bic = "BIC">
        <#assign l_desc0 = "<b>Responsible:</b> GPI IBERIA HEALTH SOLUTIONS S.L. <b>CIF:</b> B82874173  <b>Mailing address:</b> C/ Antonio López 249. Edificio Vértice. 4th Floor. 28041. Madrid <b>Telephone:</b> +34915001087. <b>E-mail:</b> data.protection@gpi-iberia.com<br />
On behalf of the company we process the information you provide in order to supply the requested service and perform its invoicing. The data provided will be kept as long as the business relationship is maintained or for the years necessary to comply with legal obligations. The data will not be transferred to third parties except in cases where there is a legal obligation. You can exercise your rights of access, modification, opposition, deletion, restriction of processing, portability and not to be subject to individualized decisions through physical or electronic mail attaching a copy of your National Identity Card.">
        <#assign l_rate = "Tax rate">
        <#assign l_c_vatnum= "Vat Num">
        <#assign l_desc1 = "Transaction located at the recipient's location under Article 69 of VAT Law 37/1992 and Art. 6.1.m of R.D. 1619/2012 of 30 November">
        <#assign l_desc2 = "Transaction located at the recipient's location under Article 69 of VAT Law 37/1992 and Art. 6.1.m of R.D. 1619/2012 of 30 November and Art. 44 / Art. 196 - Dir. 2006/112/EC.">
		<#assign l_desc_payment= "Payment details:">
        <#assign l_invoice_note= "Notes:">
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
            <table class="header" style="width: 100%;  margin-bottom: 25px;"><tr>
	<td rowspan="3"><#if subsidiary.logo?length != 0>${subsidiary.logo}</#if> <span style="font-size:9px;"><br />${subsidiary.mainaddress_text}<br />${l_piva}:&nbsp;${subsidiary.federalidnumber}    <br/>${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num}<br/>
     <!--  ${l_scap}:&nbsp;${subsidiary.custrecord_nexil_info_sharecapital}  -->
      </span></td>
	<td align="right"><span class="title">${l_title}</span></td>
	</tr>
	<tr>
	<td align="right"><span class="number">${l_title} #${record.tranid}</span></td>
	</tr>
	<tr>
	<td align="right">${l_trandate}: ${record.trandate}</td>
	</tr></table>
<br />&nbsp;
        </macro>
        <macro id="nlfooter">
            <table class="footer" style="width: 100%;"><tr>
	<td><barcode codetype="code128" showtext="true" value="${record.tranid}"/></td>
	<!--  <td align="right"><pagenumber/> of <totalpages/></td> -->
	</tr></table>
        </macro>
<!-- Macro che restituisce il valore in euro della valuta corrente e la assegna alla variabile esterna -->
<#macro getEuro>
        <#list record.item as item>
            <#if item_index==0>
              <#local tmp = (item.amount * record.exchangerate)>
              <#local tmpNoTax = (item.grossamt * record.exchangerate)>
              <#local amountRate = ((tmp*100)?round/100)> <!-- TRucco per approssimare la somma, visto che non ci sono funzioni che vadano bene in FreeMarker -->
              <#local amountRateNoTax = ((tmpNoTax*100)?round/100)> <!-- TRucco per approssimare la somma, visto che non ci sono funzioni che vadano bene in FreeMarker -->

                <!--${item.amount} - ${amountRate} - recordExchange: ${record.exchangerate}<br />
                Prodotto: ${item.amount*record.exchangerate}<br  -->
                  <#else>
                    <#local tmp = (item.amount * record.exchangerate)>
                    <#local tmpNoTax = (item.grossamt * record.exchangerate)>
                    <#local amountRate += ((tmp*100)?round/100)>
                    <#local amountRateNoTax += ((tmpNoTax*100)?round/100)> <!-- TRucco per approssimare la somma, visto che non ci sono funzioni che vadano bene in FreeMarker -->
                <!-- ${item.amount} - ${amountRate} - recordExchange: ${record.exchangerate}<br />
                Prodotto: ${item.amount*record.exchangerate}<br /> -->
            </#if>
        </#list>
        <#assign eurAmountLines = amountRate>
        <#assign eurAmountLinesNoTax = amountRateNoTax>
</#macro>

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
        b {
            font-weight: bold;
            color: #333333;
        }
        table.header td {
            padding: 0px;
            font-size: 10pt;
        }
        table.footer td {
            padding: 0px;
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
            padding-top: 0px;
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
<body header="nlheader" header-height="15%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
  <@getEuro/>
  <!-- <p>
   AmountEuro dopo esecuzione macro: ${(123.2477)?string(",##0.00")}
  </p> -->
    <table style="width: 100%; padding-top: 20;"><tr>
	<td class="addressheader" colspan="3"><b>${l_billaddress}</b></td>
	<td class="totalboxtop" colspan="5"><b>${l_total}</b></td>
	</tr>
	<tr>
	<td class="address" colspan="3" rowspan="2">
      ${record.billaddress} <br/>
      <#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>${l_c_vatnum}: ${record.custbody_nexil_vat_reg_number}<br /><#else> ${l_fis}: ${record.custbody_nexil_fiscal_code}<br /></#if> </td>
      <!-- <td align="right" class="totalboxmid" colspan="5">€ ${eurAmountLines?string["0.##"]}</td>-->
	<td align="right" class="totalboxmid" colspan="5">${record.total}</td>
	</tr></table>

<table class="body" style="width: 100%; margin-top: 10px;"><tr>
	<th>${l_terms}</th>
	<!-- <th>${record.duedate@label}</th>  -->
	<th><p style="text-align: left;">${l_duedate}</p></th>
	<th><p style="text-align: left;">${l_otherrefnum}</p></th>
	<th><p style="text-align: left;">${l_salesrep}</p></th>
	<th>${l_shipmethod}</th>
	<th>${record.partner@label}</th>
	</tr>
	<tr>
	<!-- <td>${record.terms}</td> -->
    <td>${record.cseges_pay_term_ar}</td>  
	<td>${record.duedate}</td>
	<td>${record.otherrefnum}</td>
	<td>${record.salesrep}</td>
	<td>${record.shipmethod}</td>
	<td>${record.partner}</td>
	</tr></table>
<#if record.item?has_content>

<table class="itemtable" style="width: 100%; margin-top: 10px; margin-bottom: 10px;"><!-- start items --><#list record.item as item><#if item_index==0>
<thead>
	<tr>
	<th align="center" colspan="3" style="width: 79px; height: 1px;">${l_quantity}</th>
	<th colspan="12" style="width: 224px; height: 1px;">${l_item}</th>
	<!-- <th style="width: 73px; height: 1px;">${item.taxrate1@label}</th>-->
    <th style="width: 73px; height: 1px;">${l_rate}</th>
    <th style="width: 82px; height: 1px;"><p style="text-align: left;">${l_tax1amt}</p></th>
	<th align="right" colspan="4" style="width: 63px; height: 1px;"><p style="text-align: right;">${l_unitprice}</p></th>
	<th align="right" colspan="4" style="width: 109px; height: 1px;">${l_amount}</th>
	</tr>
</thead>
</#if><tr>
	<td align="center" colspan="3" line-height="150%" style="width: 79px;"><span style="font-size:10px;">${item.quantity}</span></td>
	<td colspan="12" style="width: 224px;"><span style="font-size:10px;"><span class="itemname">${item.item}</span><br />${item.description}</span></td>
	<td style="width: 73px;"><span style="font-size:10px;">${item.taxrate1}</span></td>
	<td style="width: 82px;"><span style="font-size:10px;">${item.tax1amt}</span></td>
	<td align="right" colspan="4" style="width: 63px;"><span style="font-size:10px;">${item.rate}</span></td>
	<td align="right" colspan="4" style="width: 109px;"><span style="font-size:10px;">${item.amount}</span></td>
	</tr>
	</#list><!-- end items --></table>

<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
<td style="width: 398px;">
	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
    	<td><span style="font-size:11px;"><b>${l_invoice_note}&nbsp;</b></span></td>
    	</tr>
    	<tr>
	<td><span style="font-size:11px;">${record.custbodyxxns_invoice_note}&nbsp;</span></td>
	</tr>
    </table>
</td>
</tr></table>


<hr /></#if>
<table class="total" style="width: 100%; margin-top: 10px; margin-bottom: 20px"><tr>
	<td colspan="4">&nbsp;</td>
	<td align="left"><b>${l_subtotal}</b></td>
	<td align="right">${record.subtotal}</td>
	</tr>
	<tr>
	<td colspan="4">&nbsp;</td>
    <td><p style="text-align: left;"><b>${l_discounttotal}</b></p></td>
	<td align="right">${record.discounttotal}</td>
	</tr>
	<tr>
	<td colspan="4">&nbsp;</td>
    <td><p style="text-align: left;"><b>${l_taxtotal} (${record.taxrate}%)</b></p></td>
	<td align="right">${record.taxtotal}</td>
	</tr>
	<tr class="totalrow">
	<td background-color="#ffffff" colspan="4">&nbsp;</td>
	<td align="left"><b>${l_total}</b></td>
	<td align="right">${record.total}</td>
	</tr>
</table>
  
  <table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td style="width: 398px;">
	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
      	<td><span style="font-size:11px;"><b>${l_desc_payment}&nbsp;</b></span></td>
		<!--	<td><span style="font-size:11px;"><b>Para pago por transferencia:</b></span></td> -->
      	</tr>
      	<tr>
		<td><span style="font-size:11px;">${l_paym}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.csegfr_pay_met_ar}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_iban}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody1}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_bank}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody3}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_bic}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody2}</span></td>
		</tr>
		<!--<tr><td><span style="font-size:11px;">${l_branch}:&nbsp;</span></td><td><span style="font-size:11px;">${record.custbody2}</span></td></tr>  -->
      </table>
	</td>
	</tr></table>

<br />
<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td style="width: 398px;">
<#if record.csegxxns_es_cust_zo == "EU">
		<#if record.billcountry == "ES">
			 <span style="font-size:10px;">${l_desc0}&nbsp;</span>
		<#else>
		<span style="font-size:10px;">${l_desc2}&nbsp;</span>
		<br /> <br /> 
		<span style="font-size:10px;">${l_desc0}&nbsp;</span>
		</#if>
<#else>
		<span style="font-size:10px;">${l_desc1}&nbsp;</span>
		<br /> <br /> 
		<span style="font-size:10px;">${l_desc0}&nbsp;</span>
</#if>
	</td>
	</tr></table>

</body>

<!-- Gestione stampa in spagnolo per clienti EU (non Spagna) e EXTRA EU (no America Latina) -->
<#if (record.csegxxns_es_cust_zo == "EU" && record.billcountry != "ES") || record.csegxxns_es_cust_zo == "EXTRA EU" || record.csegxxns_es_cust_zo == "LATIN AMERICA" >

<head>
    
	<!-- start  label standard - gestione custom per clienti Spagna e America Latina -->
		<#assign l_es_title = "Factura">
		<#assign l_billaddress = "Facturar a">
		<#assign l_total = "Total">
		<#assign l_terms = "Términos">
		<#assign l_duedate = "Fecha de vencimiento">
		<#assign l_otherrefnum = "Nº de orden de compra">
		<#assign l_salesrep = "Representante de ventas">
		<#assign l_shipmethod = "Método de envío">
		<#assign l_partner = "">
		<#assign l_quantity = "Cantidad">
		<#assign l_item = "Artículo">
		<#assign l_tax1amt = "Importe del impuesto">
		<#assign l_unitprice = "Precio unitario">
		<#assign l_amount = "Importe">
		<#assign l_subtotal = "Subtotal">
		<#assign l_discounttotal = "Artículo de descuento">
		<#assign l_taxtotal = "Impuesto IVA">
		<#assign l_total = "Total">
		<#assign currencyType = '€'>
	<!-- end label standard - gestione custom per clienti Spagna e America Latina -->
        <#assign l_piva = "NIF-IVA">
        <#assign l_fis = "EI NIF">
        <#assign l_scap = "Capital social">
        <#assign l_paym = "Forma de pago">
        <#assign l_acch = "Titular de la cuenta">
        <#assign l_bank = "Banco">
        <#assign l_branch = "Sucursal">
        <#assign l_iban = "IBAN">
        <#assign l_bic = "BIC">
        <#assign l_rate = "IVA">
        <#assign l_c_vatnum= "NIF-IVA">
        <#assign l_desc0 = "<b>Responsable:</b> GPI IBERIA HEALTH SOLUTIONS S.L. <b>CIF:</b> B82874173  <b>Dirección postal:</b> C/ Antonio López 249. Edificio Vértice. 4ª Planta. 28041. Madrid <b>Teléfono:</b> +34915001087. <b>Correo electrónico:</b> data.protection@gpi-iberia.com<br />
En nombre de la empresa tratamos la información que nos facilita con el fin de prestarles el servicio solicitado y realizar la facturación del mismo. Los datos proporcionados se conservarán mientras se mantenga la relación comercial o durante los años necesarios para cumplir con las obligaciones legales. Los datos no se cederán a terceros salvo en los casos en que exista una obligación legal. Puede ejercer sus derechos de acceso, rectificación, oposición, supresión, limitación del tratamiento, portabilidad y de no ser objeto de decisiones individualizadas a través de correo físico o electrónico adjuntando fotocopia de su DNI.
">
		<#assign l_desc1 = "Operación localizada en sede del destinatario en virtud del Art. 69 de la ley 37/1992 del IVA y Art. 6.1.m del Real Decreto 1619/2012 de 30 de noviembre">
        <#assign l_desc2 = "Operaciónintracomunitaria localizada en sede del destinatario en virtud del Art. 69 de la ley 37/1992 del IVA y Art. 6.1.m del Real Decreto 1619/2012 de 30 de noviembre">
		<#assign l_desc_payment= "Para pago por transferencia:">
        <#assign l_invoice_note= "Observaciones:">
    
	
	<link name="NotoSans" type="font" subtype="truetype" src="${nsfont.NotoSans_Regular}" src-bold="${nsfont.NotoSans_Bold}" src-italic="${nsfont.NotoSans_Italic}" src-bolditalic="${nsfont.NotoSans_BoldItalic}" bytes="2" />
	<#if .locale == "zh_CN">
		<link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
	<#elseif .locale == "zh_TW">
		<link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
	<#elseif .locale == "ja_JP">
		<link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
	<#elseif .locale == "ko_KR">
		<link name="NotoSansCJKkr" type="font" subtype="opentype${l_es_title}" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
	<#elseif .locale == "th_TH">
		<link name="NotoSansThai" type="font" subtype="opentype" src="${nsfont.NotoSansThai_Regular}" src-bold="${nsfont.NotoSansThai_Bold}" bytes="2" />
	</#if>
    <macrolist>
                <macro id="nlheader_es">
            <table class="header" style="width: 100%;  margin-bottom: 25px;"><tr>
	<td rowspan="3"><#if subsidiary.logo?length != 0>${subsidiary.logo}</#if> <span style="font-size:9px;"><br />${subsidiary.mainaddress_text}<br />${l_piva}:&nbsp;${subsidiary.federalidnumber}    <br/>${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num}<br/>
     <!--  ${l_scap}:&nbsp;${subsidiary.custrecord_nexil_info_sharecapital}  -->
      </span></td>
	<td align="right"><span class="title">${l_es_title}</span></td>
	</tr>
	<tr>
	<td align="right"><span class="number">${l_es_title} #${record.tranid}</span></td>
	</tr>
	<tr>
	<td align="right">Fecha: ${record.trandate}</td>
	</tr></table>
<br />&nbsp;
        </macro>
        <macro id="nlfooter_es">
            <table class="footer" style="width: 100%;"><tr>
	<td><barcode codetype="code128" showtext="true" value="${record.tranid}"/></td>
	<!--  <td align="right"><pagenumber/> of <totalpages/></td>  -->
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
        b {
            font-weight: bold;
            color: #333333;
        }
        table.header td {
            padding: 0px;
            font-size: 10pt;
        }
        table.footer td {
            padding: 0px;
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
            padding-top: 0px;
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
<body header="nlheader_es" header-height="15%" footer="nlfooter_es" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
    <table style="width: 100%; padding-top: 20;"><tr>
	<td class="addressheader" colspan="3"><b>${l_billaddress}</b></td>
	<td class="totalboxtop" colspan="5"><b>${l_total}</b></td>
	</tr>
	<tr>
	<td class="address" colspan="3" rowspan="2">
      ${record.billaddress} <br/>
      <#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>${l_c_vatnum}: ${record.custbody_nexil_vat_reg_number}<br /><#else> ${l_fis}: ${record.custbody_nexil_fiscal_code}<br /></#if> </td>
    <td align="right" class="totalboxmid" colspan="5">€ ${eurAmountLines?string(",##0.00")}</td>
	<!-- <td align="right" class="totalboxmid" colspan="5">${currencyType} ${(record.total*record.exchangerate)?string(",##0.00")}</td> -->
	</tr></table>

<table class="body" style="width: 100%; margin-top: 10px;"><tr>
	<th>${l_terms}</th>
	<!-- <th>${record.duedate@label}</th>  -->
	<th><p style="text-align: left;">${l_duedate}</p></th>
	<th><p style="text-align: left;">${l_otherrefnum}</p></th>
	<th><p style="text-align: left;">${l_salesrep}</p></th>
	<th>${l_shipmethod}</th>
	<th>${record.partner@label}</th>
	</tr>
	<tr>
	<!-- <td>${record.terms}</td> -->
    <td>${record.cseges_pay_term_ar}</td>  
	<td>${record.duedate}</td>
	<td>${record.otherrefnum}</td>
	<td>${record.salesrep}</td>
	<td>${record.shipmethod}</td>
	<td>${record.partner}</td>
	</tr></table>
<#if record.item?has_content>

<table class="itemtable" style="width: 100%; margin-top: 10px; margin-bottom: 10px;"><!-- start items --><#list record.item as item><#if item_index==0>
<thead>
	<tr>
	<th align="center" colspan="3" style="width: 79px; height: 1px;">${l_quantity}</th>
	<th colspan="12" style="width: 224px; height: 1px;">${l_item}</th>
	<!-- <th style="width: 73px; height: 1px;">${item.taxrate1@label}</th>-->
    <th style="width: 73px; height: 1px;">${l_rate}</th>
    <th style="width: 82px; height: 1px;"><p style="text-align: left;">${l_tax1amt}</p></th>
	<th align="right" colspan="4" style="width: 63px; height: 1px;"><p style="text-align: right;">${l_unitprice}</p></th>
	<th align="right" colspan="4" style="width: 109px; height: 1px;">${l_amount}</th>
	</tr>
</thead>
</#if><tr>
	<td align="center" colspan="3" line-height="150%" style="width: 79px;"><span style="font-size:10px;">${item.quantity}</span></td>
	<td colspan="12" style="width: 224px;"><span style="font-size:10px;"><span class="itemname">${item.item}</span><br />${item.description}</span></td>
	<td style="width: 73px;"><span style="font-size:10px;">${item.taxrate1}</span></td>
	<td style="width: 82px;"><span style="font-size:10px;">${currencyType} ${(item.tax1amt*record.exchangerate)?string(",##0.00")}</span></td>
	<td align="right" colspan="4" style="width: 63px;"><span style="font-size:10px;">${currencyType} ${(item.rate*record.exchangerate)?string(",##0.00")}</span></td>
	<td align="right" colspan="4" style="width: 109px;"><span style="font-size:10px;">${currencyType} ${(item.amount*record.exchangerate)?string(",##0.00")}</span></td>
	</tr>
	</#list><!-- end items --></table>

<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
<td style="width: 398px;">
	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
    	<td><span style="font-size:11px;"><b>${l_invoice_note}&nbsp;</b></span></td>
    	</tr>
    	<tr>
	<td><span style="font-size:11px;">${record.custbodyxxns_invoice_note}&nbsp;</span></td>
	</tr>
    </table>
</td>
</tr></table>

<hr /></#if>
<table class="total" style="width: 100%; margin-top: 10px; margin-bottom: 20px"><tr>
	<td colspan="4">&nbsp;</td>
	<td align="left"><b>${l_subtotal}</b></td>
	<td align="right">${currencyType} ${(eurAmountLinesNoTax)?string(",##0.00")}</td>
    <!-- <td align="right">${currencyType} ${(record.subtotal*record.exchangerate)?string(",##0.00")}</td> -->
	</tr>
	<tr>
	<td colspan="4">&nbsp;</td>
    <td><p style="text-align: left;"><b>${l_discounttotal}</b></p></td>
	<td align="right">${currencyType} ${(record.discounttotal*record.exchangerate)?string(",##0.00")}</td>
	</tr>
	<tr>
	<td colspan="4">&nbsp;</td>
    <td><p style="text-align: left;"><b>${l_taxtotal} (${record.taxrate}%)</b></p></td>
	<td align="right">${currencyType} ${(record.taxtotal*record.exchangerate)?string(",##0.00")}</td>
	</tr>
	<tr class="totalrow">
	<td background-color="#ffffff" colspan="4">&nbsp;</td>
	<td align="left"><b>${l_total}</b></td>
	<td align="right">${currencyType} ${eurAmountLines?string(",##0.00")}</td>
    <!-- <td align="right">${currencyType} ${(record.total*record.exchangerate)?string(",##0.00")}</td> -->
	</tr>
</table>
  <table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td style="width: 398px;">
	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
      	<td><span style="font-size:11px;"><b>${l_desc_payment}&nbsp;</b></span></td>
		<!--	<td><span style="font-size:11px;"><b>Para pago por transferencia:</b></span></td> -->
      	</tr>
      	<tr>
		<td><span style="font-size:11px;">${l_paym}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.csegfr_pay_met_ar}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_iban}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody1}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_bank}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody3}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">${l_bic}:&nbsp;</span></td>
		<td><span style="font-size:11px;">${record.custbody2}</span></td>
		</tr>
		<!--<tr><td><span style="font-size:11px;">${l_branch}:&nbsp;</span></td><td><span style="font-size:11px;">${record.custbody2}</span></td></tr>  -->
      </table>
	</td>
	</tr></table>
  
<br />
<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td style="width: 398px;">
<#if record.csegxxns_es_cust_zo == "EU">
		<#if record.billcountry == "ES">
			 <span style="font-size:10px;">${l_desc0}&nbsp;</span>
		<#else>
		<span style="font-size:10px;">${l_desc2}&nbsp;</span>
		<br /> <br /> 
		<span style="font-size:10px;">${l_desc0}&nbsp;</span>
		</#if>
<#else>
		<span style="font-size:10px;">${l_desc1}&nbsp;</span>
		<br /> <br /> 
		<span style="font-size:10px;">${l_desc0}&nbsp;</span>
</#if>
	</td>
	</tr></table>

</body>
	<#else>
	</#if>

</pdf>