<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
  <#if .locale == "it_IT">
    	<#assign l_fis = "C.F.">
        <#assign l_piva = "P.IVA">
	<#else>
      <#assign l_fis = "C.F.">
      <#assign l_piva = "VAT REG">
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
             <table class="header" style="width: 100%;  margin-bottom: 20px;"><tr>
<td rowspan="3"><#if subsidiary.logo?length != 0>${subsidiary.logo}</#if> <span style="font-size:9px;"><br />${subsidiary.mainaddress_text}<br />${l_fis}:&nbsp;${subsidiary.custrecord_nexil_fiscalcode}<br/>${l_piva}:&nbsp;${subsidiary.federalidnumber}<br/>
</span></td>
<td align="right"><span class="title">${record@title}</span></td>
</tr>
<tr>
<td align="right"><span class="number">#${record.tranid}</span></td>
</tr>
<tr>
<td align="right">${record.trandate}</td>
</tr></table>
        </macro>
        <macro id="nlfooter">
            <table class="footer" style="width: 100%;"><tr>
	<td align="right"><pagenumber/> of <totalpages/></td>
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
<body header="nlheader" header-height="10%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
    <table style="width: 100%; padding-top: 80px;"><tr>
	<td class="addressheader" colspan="3"><b>${record.billaddress@label}</b></td>
	<td class="totalboxtop" colspan="5"><b>${record.total@label?upper_case}</b></td>
	</tr>
	<tr>
	<td class="address" colspan="3" rowspan="2"><span style="font-size:9px;">${record.billaddress}<br /><#if (record.custbody_nexil_fiscal_code)?? && record.custbody_nexil_fiscal_code?trim != "">
  ${l_fis}:&nbsp;${record.custbody_nexil_fiscal_code}<br />
</#if>
<#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number?trim != "">
  ${l_piva}:&nbsp;${record.custbody_nexil_vat_reg_number}<br />
</#if></span></td>
	<td align="right" class="totalboxmid" colspan="5">${record.total}</td>
	</tr>
	<tr>
	</tr></table>

<table class="body" style="width: 100%; margin-top: 10px;">
    <tr>
        <th style="width: 15%;">${record.terms@label}</th>
        <th style="width: 15%;">${record.duedate@label}</th>
        <th style="width: 15%;">${record.otherrefnum@label}</th>
        <th style="width: 55%;">${record.memo@label}</th>
    </tr>
    <tr>
        <td>${record.terms}</td>
        <td>${record.duedate}</td>
        <td>${record.otherrefnum}</td>
        <td>${record.memo}</td>
    </tr>
</table>
<#if record.item?has_content>

<table class="itemtable" style="width: 100%; margin-top: 10px;"><!-- start items --><#list record.item as item><#if item_index==0>
<thead>
	<tr>
	<th align="center" colspan="3" style="width: 79px; height: 1px;">${item.quantity@label}</th>
	<th colspan="12" style="width: 224px; height: 1px;">${item.item@label}</th>
    <th style="width: 82px; height: 1px;"><p style="text-align: left;">${item.amount@label}</p></th>
    <th style="width: 73px; height: 1px;"><p style="text-align: left;">${item.taxcode@label}</p></th>
    <#if item.custcol_xxns_tipo_iva?? && item.custcol_xxns_tipo_iva?trim != "">
    <th style="width: 73px; height: 1px;"><p style="text-align: left;"></p></th>
    </#if>
    <#--  <th style="width: 73px; height: 1px;"><p style="text-align: left;">${item.taxrate1@label}</p></th>  -->
    
    <#--  <th style="width: 73px; height: 1px;"><p style="text-align: left;">Natura Iva</p></th>  -->
	
	<#--  <th align="right" colspan="4" style="width: 63px; height: 1px;">${item.rate@label}</th>  -->
	<th align="right" colspan="4" style="width: 109px; height: 1px;">${item.tax1amt@label}</th>
	</tr>
</thead>
</#if><tr>
	<td align="center" colspan="3" line-height="150%" style="width: 79px;"><span style="font-size:10px;">${item.quantity}</span></td>
	<td colspan="12" style="width: 224px;"><span style="font-size:10px;">${item.description}</span></td>
    <td style="width: 82px;"><span style="font-size:10px;">${item.amount}</span></td>
	<#--  <td style="width: 73px;"><span style="font-size:10px;">${item.taxrate1}</span></td>  -->
  	<td style="width: 73px;"><span style="font-size:10px;">${item.taxcode}</span></td>
    <!-- Condizione sull'esistenza del campo custcol_xxns_tipo_iva -->
    <#if item.custcol_xxns_tipo_iva?? && item.custcol_xxns_tipo_iva?trim != "">
    <td style="width: 73px; height: 1px;"><p style="text-align: left;">${item.custcol_xxns_tipo_iva}</p></td>
    </#if>
  	<#--  <td style="width: 73px;"><span style="font-size:10px;">${item.custcol_xxns_natura_iva}</span></td>  -->
	
	<#--  <td align="right" colspan="4" style="width: 63px;"><span style="font-size:10px;">${item.rate}</span></td>  -->
	<td align="right" colspan="4" style="width: 109px;"><span style="font-size:10px;">${item.tax1amt}</span></td>
	</tr>
	</#list><!-- end items --></table>
<br />
<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td style="width: 398px;">
	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
		<td><span style="font-size:11px;">Modalit&agrave; di Pagamento / Payment Method</span></td>
		<td><span style="font-size:11px;">${record.custbody_nexil_payment_method}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">IBAN</span></td>
		<td><span style="font-size:11px;">${record.custbody_nexil_iban}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">Intestatario / Account Holder</span></td>
		<td><span style="font-size:11px;">${record.subsidiary}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">Banca / Bank</span></td>
		<td><span style="font-size:11px;">${record.custbody_nexil_ep_sale_companybank}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">FILIALE/BRANCH</span></td>
		<td><span style="font-size:11px;">${record.custbody_nexil_agency}</span></td>
		</tr></table>
	</td>
	</tr></table>
&nbsp;

<hr /></#if>
<table class="total" style="width: 100%; margin-top: 10px; font-size: 8pt;">
  <tr>
    <td colspan="4" style="font-size: 9pt;">
      <#if record.custbody_nexil_virtual_stamp?? && record.custbody_nexil_virtual_stamp?trim != "">
        Bollo assolto ai sensi dell'art 6 del DM 17/06/14
      <#else>
        &nbsp;
      </#if>
    </td>
    <td align="right"><b>${record.subtotal@label}</b></td>
    <td align="right">${record.subtotal}</td>
  </tr>

  <tr>
    <td colspan="4">&nbsp;</td>
    <td align="right"><b>${record.taxtotal@label} (${record.taxrate}%)</b></td>
    <td align="right">${record.taxtotal}</td>
  </tr>

  <#if record.discountitem != ''>
    <tr>
      <td colspan="4">&nbsp;</td>
      <td align="right"><b style="text-align: right;">${record.discountitem@label}</b></td>
      <td align="right">${record.discountrate}</td>
    </tr>
  </#if>

  <tr class="totalrow">
    <td background-color="#ffffff" colspan="4">&nbsp;</td>
    <td align="right"><b>${record.total@label}</b></td>
    <td align="right">${record.total}</td>
  </tr>

  <#if record.item[0].taxcode?contains("SP")>
    <tr class="totalrow">
      <td background-color="#ffffff" colspan="4">&nbsp;</td>
      <td align="right"><b>Amount Due</b></td>
      <td align="right">${record.amountremaining}</td>
    </tr>
  </#if>

  <#if record.taxcode?contains(" PA ")>
    <tr class="totalrow">
      <td background-color="#ffffff" colspan="4">&nbsp;</td>
      <td align="right"><b>Tot pay amount</b></td>
      <td align="right">${record.subtotal}</td>
    </tr>
  </#if>
</table>
</body>
</pdf>