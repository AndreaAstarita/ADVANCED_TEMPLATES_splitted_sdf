<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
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
            <table class="header" style="width: 100%; font-size: 10pt;">
                <tr>
                    <td align="left" colspan="2">
                        <#if subsidiary.logo?length !=0>
                            <img src="${subsidiary.logo@url}" style="margin: 7px; float: left; height: 15%; width: 15%;" />
                            <#elseif companyInformation.logoUrl?length !=0>
                                <img src="${companyInformation.logoUrl}" style="margin: 7px; float: left; height: 15%; width: 15%;" />
                        </#if>
                    </td>
                    <td align="center" style="width: 60%; line-height: 125%;">
                        <span class="nameandaddress">
                            <#if subsidiary.mainaddress_text?length !=0>
                                ${subsidiary.mainaddress_text}
                                <br />
                                ${subsidiary.email}
                                <br />
                                ${subsidiary.federalidnumber}
                                <#elseif companyInformation.addressText?length !=0>
                                    ${companyInformation.addressText}
                                    <br />
                                    ${companyInformation.adminemail}
                            </#if>
                        </span>
                    </td>
                </tr>
                
            </table>

            <table style="width: 100%;">
                <tr>
                    <td>
                        <table class="addresstable" style="width: 100%; border: 2px solid #d3d3d3; padding: 5px;">
                                <tr>
                                    <td class="addressheader" colspan="5"><b>
                                            <#if .locale=="it_IT">
                                                CLIENTE
                                            <#else>
                                                CUSTOMER
                                            </#if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="address" colspan="5">
                                        ${record.billaddress}
                                    </td>
                                </tr>
                        </table>
                    </td>
                    <td>
                        <table class="addresstable" style="width: 100%; border: 2px solid #d3d3d3; padding: 5px;">
                                <tr>
                                    <td class="addressheader" colspan="5"><b>
                                            <#if .locale=="it_IT">
                                                DESTINAZIONE
                                            <#else>
                                                DESTINATION
                                            </#if>
                                        </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="address" colspan="5">
                                        ${record.shipaddress}
                                    </td>
                                </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </macro>

        <macro id="nlfooter">
            <table class="footer" style="width: 100%;"><tr>
	<td align="right"><pagenumber/> of <totalpages/></td>
	</tr></table>
        </macro>

    
    <#macro m_somma_per_tax_code items groupField>
        <#local sum=0>
            <#local amount_sum=0>
                <#local q_sum=0>
                    <#local tax_sum=0>
                        <table class="total" style="width: 100%;">
                            <thead>
                                <tr align="middle" class = "totalrow" style="line-height: 100%; font-size: 9px; font-weight: bold;">
                                    <#if .locale=="it_IT">
                                    <td style="text-align: middle;">Codice Iva</td>
                                    <td style="text-align: middle;">Importo Tassa</td>
                                    <td style="text-align: middle;">Totale tassa</td>
                                    <#else>
                                    <td style="text-align: middle;">VAT</td>
                                    <td style="text-align: middle;">TAX</td>
                                    <td style="text-align: middle;">To. VAT</td>
                                    </#if>
                                </tr>
                            </thead>
                            <tbody>
                                <#local sortedItems=items?sort_by(groupField)>
                                    <#local groupStart=0>
                                        <#list sortedItems as item>
                                            <#-- Get the field value dynamically using groupField -->
                                                <#local fieldValue=item[groupField]>
                                                    <#if fieldValue!=''>
                                                        <!-- Se ha un solo elemento -->
                                                        <#if item?is_first && item?is_last>
                                                            <#local sum +=item.amount>
                                                                <#local q_sum +=item.quantity>
                                                                    <#local amount_sum=q_sum*item.rate>
                                                                        <#local tax_sum+=item.tax1amt>
                                                                        <tr class = "totalrow" style="line-height: 100%; font-size: 9px;">
                                                                            <td style="text-align: right;">${fieldValue}</td>
                                                                            <td style="text-align: right;">
                                                                                <#setting number_format=",##0.00 €">
                                                                                    <#setting locale="it_IT">
                                                                                        ${sum}
                                                                            </td>
                                                                            <td style="text-align: right;">
                                                                                <#setting number_format=",##0.00 €">
                                                                                    <#setting locale="it_IT">
                                                                                        ${tax_sum}
                                                                            </td>
                                                                        </tr>
                                                                        <!-- Se cambio gruppo e non è l'ultimo -->
                                                                        <#elseif !item?is_last && sortedItems[item_index+1]
                                                                            [groupField]
                                                                            !=fieldValue>
                                                                            <#local sum +=item.amount>
                                                                                <#local q_sum +=item.quantity>
                                                                                    <#local amount_sum=q_sum*item.rate>
                                                                                        <#local tax_sum+=item.tax1amt>
                                                                                        <tr class = "totalrow" style="line-height: 100%; font-size: 9px;">
                                                                                            <td style="text-align: right;">${fieldValue}</td>
                                                                                            <td style="text-align: right;">
                                                                                                <#setting number_format=",##0.00 €">
                                                                                                    <#setting locale="it_IT">
                                                                                                        ${sum}
                                                                                            </td>
                                                                                            <td style="text-align: right;">
                                                                                                <#setting number_format=",##0.00 €">
                                                                                                    <#setting locale="it_IT">
                                                                                                        ${tax_sum}
                                                                                            </td>
                                                                                        </tr>
                                                                                        <#local sum=0>
                                                                                            <#local q_sum=0>
                                                                                                <#local amount_sum=0>
                                                                                                    <#local tax_sum=0>
                                                                                                    <!-- Se non cambio gruppo e non è l'ultimo -->
                                                                                                    <#elseif !item?is_last && sortedItems[item_index+1]
                                                                                                        [groupField]==fieldValue>
                                                                                                        <#local sum +=item.amount>
                                                                                                            <#local tax_sum+=item.tax1amt>
                                                                                                                <#if q_sum??>
                                                                                                                    <#local q_sum +=item.quantity>
                                                                                                                </#if>
                                                                                                                <#local amount_sum=q_sum*item.rate>
                                                                                                                    <!-- Se non cambio gruppo ed è l'ultimo -->
                                                                                                                    <#elseif item?is_last && sortedItems[item_index-1]
                                                                                                                        [groupField]==fieldValue>
                                                                                                                        <#local sum +=item.amount>
                                                                                                                            <#local q_sum +=item.quantity>
                                                                                                                                <#local amount_sum=q_sum*item.rate>
                                                                                                                                    <#local tax_sum+=item.tax1amt>
                                                                                                                                    <tr class = "totalrow" style="line-height: 100%; font-size: 9px;">
                                                                                                                                        <td style="text-align: right;">${fieldValue}</td>
                                                                                                                                        <td style="text-align: right;">
                                                                                                                                            <#setting number_format=",##0.00 €">
                                                                                                                                                <#setting locale="it_IT">
                                                                                                                                                    ${sum}
                                                                                                                                        </td>
                                                                                                                                        <td style="text-align: right;">
                                                                                                                                            <#setting number_format=",##0.00 €">
                                                                                                                                                <#setting locale="it_IT">
                                                                                                                                                    ${tax_sum}
                                                                                                                                        </td>
                                                                                                                                    </tr>
                                                                                                                                    <!-- Se cambio gruppo ed è l'ultimo -->
                                                                                                                                    <#elseif item?is_last && sortedItems[item_index-1]
                                                                                                                                        [groupField]
                                                                                                                                        !=fieldValue>
                                                                                                                                        <#local sum=item.amount>
                                                                                                                                            <#local q_sum=item.quantity>
                                                                                                                                                <#local amount_sum=q_sum*item.rate>
                                                                                                                                                    <#local tax_sum=item.tax1amt>
                                                                                                                                                    <tr class = "totalrow" style="line-height: 100%; font-size: 9px;">
                                                                                                                                                        <td style="text-align: right;">${fieldValue}</td>
                                                                                                                                                        <td style="text-align: right;">
                                                                                                                                                            <#setting number_format=",##0.00 €">
                                                                                                                                                                <#setting locale="it_IT">
                                                                                                                                                                    ${sum}
                                                                                                                                                        </td>
                                                                                                                                                        <td style="text-align: right;">
                                                                                                                                                            <#setting number_format=",##0.00 €">
                                                                                                                                                                <#setting locale="it_IT">
                                                                                                                                                                    ${tax_sum}
                                                                                                                                                        </td>
                                                                                                                                                    </tr>
                                                    </#if>
                                                </#if>
                                    </#list>
                            </tbody>
                        </table>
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
			font-family: Arial, NotoSans, sans-serif;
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
      	table.addresstable {
            border: 0px;
          	padding-top: 0px;
            padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
        }
        table.total {
            page-break-inside: avoid;
            border-collapse: collapse;
        }
        tr.totalrow {
            background-color: #ffffff;
            line-height: 100%;
        }
        table.total td {
            border: 0.2mm solid #657796;
            text-align: right;
            padding: 4px;
        }
        td.totalboxtop {
            font-size: 12pt;
            background-color: #e3e3e3;
        }
        td.addressheader {
            font-size: 10pt;
            padding-top: 0px;
            padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
          	vertical-align: bottom;
        }
        td.address {
            font-size: 9pt;
          	padding-top: 0px;
          	padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
          	line-height: 150%;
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
        table.remarks {
            font-size: 9pt;
            border-collapse: collapse;
        }
        span.title {
            font-size: 24pt;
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
<body header="nlheader" header-height="27%" footer="nlfooter" footer-height="20pt" padding="0.3in" size="Letter">
  <table style="width: 100%; margin-top: 10px; text-align: center;">
        <tr>
            <td class="addressheader" style="vertical-align: middle;"><b>
                <#if .locale=="it_IT">
                    TIPO DOCUMENTO
                <#else>
                    DOCUMENT TYPE
                </#if>
            </b></td>
            <td class="addressheader" style="vertical-align: middle;"><b>${record.trandate@label}</b></td>
            <td class="addressheader" style="vertical-align: middle;"><b>${record.tranid@label}</b></td>
            <td class="addressheader" style="vertical-align: middle;"><b>${record.salesrep@label}</b></td>
        </tr>
        <tr> 
                <#if .locale=="it_IT">
                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">Ordine di Vendita</td>
                <#else>
                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">SALES ORDER</td>
                </#if>
            <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.trandate}</td>
            <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.tranid}</td>
            <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.salesrep}</td>
        </tr>
    </table>
    <table style="width: 100%; margin-top: 10px; text-align: center;">
        <tr>
            <td colspan="1" class="addressheader" style="border-spacing: 1px; margin: 0.5px; text-align: center; vertical-align: middle;"><b>${record.custbody_xxns_otl_odv_ref@label}</b></td>
            <td colspan="3" class="address" style="border: 1px solid black; border-spacing: 1px; margin: 0.5px; text-align: center; vertical-align: middle;">${record.custbody_xxns_otl_odv_ref}</td>
        </tr>
        <tr>
            <td colspan="1" class="addressheader" style="border-spacing: 1px; margin: 0.5px; text-align: center; vertical-align: middle;"><b>${record.custbody_xxns_otl_odv_doc_ref@label}</b></td>
            <td colspan="3" class="address" style="border: 1px solid black; border-spacing: 1px; margin: 0.5px; text-align: center; vertical-align: middle;">${record.custbody_xxns_otl_odv_doc_ref}</td>
        </tr>
        <tr>
            <td colspan="3" style="vertical-align: middle;"></td>
          <#if .locale=="it_IT">
            <td colspan="1" align="right" style="padding: 0.5px; margin: 1px; text-align: right; vertical-align: middle;">Valuta Riferimento: ${record.currency}</td>
         <#else>
         <td colspan="1" align="right" style="padding: 0.5px; margin: 1px; text-align: right; vertical-align: middle;">Reference Currency: ${record.currency}</td>
         </#if>
        </tr>
    </table>
<div style="height: 1mm;"></div>


<br /><#if record.item?has_content>
<!-- check if record has tax amount/rate first -->
<#assign tax_amt = false>
<#assign tax_rate = false>
<!-- "_st" fields added for SuiteTax compatibility / different field ids are checked-->
<#assign tax_amt_st = false>
<#assign tax_rate_st = false>

<#list record.item as item>
	<#if (item.tax1amt?length != 0) ><#assign tax_amt = true></#if>
	<#if (item.taxamount?length != 0) ><#assign tax_amt_st = true></#if>
	<#if (item.taxrate1?length != 0) ><#assign tax_rate = true></#if>
	<#if (item.taxrate?length != 0) ><#assign tax_rate_st = true></#if>
</#list>
<!-- end check -->
<#assign arr_taxcode = []>
<table class="itemtable" style="width: 100%; margin-top: 10px;"><!-- start items -->
<#list record.item as item>
<#if item_index==0>
<thead>
	<tr>
	<th colspan="3">${item.item@label?upper_case}</th>
	<th colspan="9">${item.description@label?upper_case}</th>
    <th colspan="2">U.M.</th>
    <#if .locale=="it_IT">
	<th align="center" colspan="2">QTA'</th>
    <#else>
    <th align="center" colspan="2">QTY</th>
    </#if>
	<th align="right" colspan="4">${item.rate@label?upper_case}</th>
	<th align="right" colspan="4">${item.amount@label?upper_case}</th>
    <th align="right" colspan="4">${item.tax1amt@label?upper_case}</th>
	</tr>
</thead>
</#if>
<tr style="background-color: <#if (item_index % 2) == 0>#ffffff<#else>#e1e6ee</#if>">
	<td colspan="3">${item.item}<#if item.custcol_otl_country_origin?? && (item.custcol_otl_country_origin?length >= 2)> - ${item.custcol_otl_country_origin?substring(0, 2)}</#if></td>
	<td colspan="9">${item.description}</td>
    <td colspan="2">${item.units}</td>
	<td align="center" colspan="2" line-height="150%">${item.quantity}</td>
	<#if item.rate?length != 0 >
		<#assign localcurrency = item.rate?string[0] />
	<#elseif item.amount?length != 0 >
		<#assign localcurrency = item.amount?string[0] />
	<#else>
		<#assign localcurrency = "$" />
	</#if>
	<#assign rateval = item.rate?string(",##0.00") />
	<#assign amtval = item.amount?string(",##0.00") />
	<td align="right" colspan="4">${localcurrency}${rateval}</td>
	<td align="right" colspan="4">${localcurrency}${amtval}</td>
    <td align="right" colspan="4">${item.tax1amt}</td>
	</tr>

    
    <#if item.taxcode == 'VAT:312 - Non imp. art.8, co. 1 lett. c. (ITA) DPR 633/72' || item.taxcode == 'VAT:320 - Non imp. art.8,co.2 DPR 633/72'>
        <#if !(arr_taxcode?seq_contains(item.taxcode))>
            <#assign arr_taxcode = arr_taxcode + [item.taxcode]>
        </#if>
    </#if>
	</#list><!-- end items --></table>
</#if>

<#-- Crea una mappa vuota per raggruppare gli elementi -->
<#assign groupedItems = {}>
<#assign groupedItemsPrefix = {}>
<#assign hasOriginItems = false>

<#-- Itera sugli elementi e raggruppali -->
<#list record.item as item>
    <#if item.custcol_otl_country_origin??>
        <#-- 
            Se il campo esiste, controlla che la sua lunghezza sia maggiore di 11 caratteri.
            Questo perché il valore atteso ha un prefisso di 11 caratteri che va rimosso.
        -->
        <#if (item.custcol_otl_country_origin?length > 11)>
            <#assign hasOriginItems = true>
            <#assign country = item.custcol_otl_country_origin>
            
            <#-- 
                Se la chiave "country" non è già presente nella mappa groupedItems,
                la aggiunge inizializzandola come lista vuota.
            -->
            <#if !(groupedItems?keys?seq_contains(country))>
                <#assign groupedItems = groupedItems + { (country): [] }>
            </#if>
            
            <#-- 
                Aggiunge l'item corrente alla lista degli item associati al paese "country" nella mappa groupedItems.
                In pratica, raggruppa tutti gli item per paese di origine.
            -->
            <#assign groupedItems = groupedItems + { (country): groupedItems[country] + [item] }>
        </#if>
    </#if>
</#list>

<#-- Visualizza la certificazione doganale solo se ci sono origini indicate -->
<#if hasOriginItems>
<#-- Estrai i paesi unici -->
<#assign paesi = groupedItems?keys>
<#assign paesiSigle = groupedItemsPrefix?keys>
<#-- Trasforma ciascun elemento della lista "paesi" in modo che solo il primo carattere sia maiuscolo -->
<#assign paesiFormattati = []>
<#list paesi as p>
<#-- 
                Estrae la parte del paese di origine rimuovendo i primi 11 caratteri dal valore del campo.
                Ad esempio, se il valore è "customprefixIT", ottiene solo "IT". Poi rendo maiuscola solo la prima lettera e minuscole tutte le altre.
            -->
    <#assign paesiFormattati = paesiFormattati + [p?substring(11)?lower_case?cap_first]>
</#list>
<!-- Tabella CERTIFICAZIONE DOGANALE -->
<table style="width: 100%; margin-top: 10px; border-collapse: collapse;">
    <thead>
        <tr>
            <th style="text-align: center; border: 1px solid black;">
                <#if .locale=="it_IT">
                    CERTIFICAZIONE DOGANALE
                <#else>
                    CUSTOMS CERTIFICATION
                </#if>
            </th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td style="border: 1px solid black; padding: 5px;">
                GOODS ARE OF the ${paesiFormattati?join(", ")} ORIGIN.<br />
                The other items mentioned in the invoice are made in Italy.<br />
                We decided that the ORIGIN of fabrication of following items is:<br />
                <#-- Itera sui paesi e crea l'elenco -->
                <#list paesi as paese>
                    <b>Made in ${paese?substring(11)}</b><br />
                    <ul>
                    <#list groupedItems[paese] as item>
                        <li>${item.item}<#if item.custcol_otl_country_origin?? && (item.custcol_otl_country_origin?length >= 2)> - ${item.custcol_otl_country_origin?substring(0, 2)}</#if> ${item.description!""}</li>
                    </#list>
                    </ul>
                </#list>
            </td>
        </tr>
    </tbody>
</table>
</#if>

<hr style="border: 2px solid; color: #657796;" />
<!-- Variabili globali in base alla lingua -->
<#if .locale=="it_IT">
    <#assign l_piva="P.IVA">
    <#assign l_fis="C.F.">
    <#assign l_tot="Totale">
<#else>
    <#assign l_piva="VAT REG">
    <#assign l_fis="F.C.">
    <#assign l_tot="Total">
</#if>

<#if arr_taxcode?has_content>
    <span style="font-size: 8px;">${arr_taxcode?join(", ")}</span> |
    <span style="font-size: 8px;">${record.custbody_xxns_diciturastandardpo}</span>
</#if>
<table class="remarks" style="width: 100%;">
    <tr>
        <td align="left" colspan="5">
            <@m_somma_per_tax_code record.item 'taxcode' ; />
        </td>
        <td align="right" colspan="5">
            <table class="total" style="width: 100%;">
                <tr class="totalrow">
                    
                    <td align="right" colspan="2"><b>${record.subtotal@label?upper_case}</b></td>
                    <td align="right" colspan="2">${record.subtotal}</td>
                </tr>
                <tr class="totalrow">
                    
                    <td align="right" colspan="2"><b>${record.taxtotal@label?upper_case}</b></td>
                    <td align="right" colspan="2">${record.taxtotal}</td>
                </tr>
                <#if record.shippingcost?length != 0 >
                <tr class="totalrow">
                    
                    <td align="right" colspan="2"><b>${record.shippingcost@label?upper_case}</b></td>
                    <td align="right" colspan="2">${record.shippingcost}</td>
                </tr>
                </#if>
                <tr class="totalrow">
                    
                    <td align="right" colspan="2"><b>${record.total@label?upper_case}</b></td>
                    <td align="right" colspan="2">${record.total}</td>
                </tr>
            </table>
        </td>
    </tr>
</table>

<div style="height: 5mm;"></div>

<table class="total" style="width: 100%;">
    <tr>
        <td style="width: 50%;">
           <b>${record.custbody_xxns_otl_odv_note@label}:</b> ${record.custbody_xxns_otl_odv_note}
        </td>
    </tr>
</table>
</body>
</pdf>