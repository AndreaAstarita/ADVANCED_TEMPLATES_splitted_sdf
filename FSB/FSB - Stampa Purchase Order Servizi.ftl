<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
    <#if .locale == "it_IT">
        <#assign l_piva = "P.IVA">
        <#assign l_fis = "C.F.">
         <#assign l_sdi= "SDI Code">
           <#assign l_text = "<b>Riportare questo <U>Numero d'Ordine</U> in fattura. <br/>Fatture senza riferimento non verranno liquidate.</b>">
	<#else>
        <#assign l_piva = "VAT REG">
        <#assign l_fis = "F.C.">
           <#assign l_text = "<b>Report this <U>Purchase Order Num.</U> on the invoice. <br/>Invoices without reference will not be cleared.</b>">
             <#assign l_sdi= "SDI Code">
	</#if>
	<link name="Arial" type="font" subtype="truetype" src="${nsfont.Arial_Regular}" src-bold="${nsfont.Arial_Bold}" src-italic="${nsfont.Arial_Italic}" src-bolditalic="${nsfont.Arial_BoldItalic}" bytes="2" />
	<#if .locale == "zh_CN">
		<link name="ArialCJKsc" type="font" subtype="opentype" src="${nsfont.ArialCJKsc_Regular}" src-bold="${nsfont.ArialCJKsc_Bold}" bytes="2" />
	<#elseif .locale == "zh_TW">
		<link name="ArialCJKtc" type="font" subtype="opentype" src="${nsfont.ArialCJKtc_Regular}" src-bold="${nsfont.ArialCJKtc_Bold}" bytes="2" />
	<#elseif .locale == "ja_JP">
		<link name="ArialCJKjp" type="font" subtype="opentype" src="${nsfont.ArialCJKjp_Regular}" src-bold="${nsfont.ArialCJKjp_Bold}" bytes="2" />
	<#elseif .locale == "ko_KR">
		<link name="ArialCJKkr" type="font" subtype="opentype" src="${nsfont.ArialCJKkr_Regular}" src-bold="${nsfont.ArialCJKkr_Bold}" bytes="2" />
	<#elseif .locale == "th_TH">
		<link name="ArialThai" type="font" subtype="opentype" src="${nsfont.ArialThai_Regular}" src-bold="${nsfont.ArialThai_Bold}" bytes="2" />
	</#if>
    <macrolist>
      <macro id="nlheader">
        <p align="center"><img src="http://8490501-sb1.shop.netsuite.com/core/media/media.nl?id=8584&c=8490501_SB1&h=Z4XQzxyB6wXfwZZtHFvSREVCdxJThQ_zld0mlhDeDNyq7J_5" style="width: 30%; height: 30%;"/>
        </p>
        <table class="header" style="width: 100%; border-collapse: collapse; background-color: black;" cellpadding="5">
            <tbody>
                <tr>
                    <td style="width: 100%;" align='center'><span style="color: white;">PURCHASE ORDER</span></td>
                </tr>
            </tbody>
        </table>
        <!--
        <table class="header" style="width: 100%; padding-left: 2em; margin-bottom: 0; margin-right: -5em; " padding="0.05in 0.5in 0.5in 0.5in" top="0">
            <tr>
                <th colspan="3" style="background-color: #ffffff">
                      <img src="https://8490501.app.netsuite.com/core/media/media.nl?id=6421&amp;c=8490501&amp;h=PYOxx_2Re0bzY1vN26U6BWE1A3pMIsNjfnyEhMOx8ucPcTus" style="width: 200px; height: 30px;" />
              </th>
                <th colspan="6" style="background-color: #ffffff;" align="left">
                	<table  style="width: 100%; border: 0; top: 0;">
                    	<tr>
                    		<td align="right"><span class="title">${record@title}</span></td>
      					</tr>
     					<tr>
            				<td align="right"><span class="number">#${record.tranid}</span></td>
                    	</tr>
                    	<tr>
            				<td align="right">${record.trandate}<br /> <br/>
                      <table><tr>
                      <td align="right">${l_text}<br/></td>
                        </tr></table></td>
                       </tr>
                 	</table>
                </th>
          	</tr>
          	<tr>
	<th colspan="3" style="background-color: #ffffff">
      <br/>
	<p class="nameandaddress">${subsidiary.mainaddress_text}<br />${l_piva}:&nbsp;${subsidiary.federalidnumber}<br />${l_fis}:&nbsp;${subsidiary.custrecord_nexil_fiscalcode}<br/>
     ${l_sdi}:&nbsp;${subsidiary.custrecordxxns_cab_sdi_code}</p>
	</th>
	</tr>
         </table>-->
      </macro>
      <macro id="nlfooter">
             <table  align="center" class="footer" style="width: 100%;">
              <tr>
                <td align="center"><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=8578&amp;c=8490501_SB1&amp;h=hPTlzDud-ufepbGcBZgerpJGxd0d5SxffRaJmQzuuBDs-xyP&amp;fcts=20230531054036&amp;whence=" style="width: 75%; height: 75%;"/></td>
              </tr>
              <tr>
                <td align="center"><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=8579&amp;c=8490501_SB1&amp;h=lAFtMfcx-lEjPXGFrKouHMnlzms6MgB-KNYJ8jLFiEtgQNwa&amp;fcts=20230531054057&amp;whence=" style="width:60%; height: 60%;"/></td>
              </tr>
              <tr>
                <td align="center" ><barcode codetype="code128" showtext="true" value="${record.tranid}"/></td>
                <!-- <td align="right"><pagenumber/> of <totalpages/></td> -->
              </tr>
        </table>
        </macro>
    </macrolist>
    <style type="text/css">* {
		<#if .locale == "zh_CN">
			font-family: Arial, ArialCJKsc, sans-serif;
		<#elseif .locale == "zh_TW">
			font-family: Arial, ArialCJKtc, sans-serif;
		<#elseif .locale == "ja_JP">
			font-family: Arial, ArialCJKjp, sans-serif;
		<#elseif .locale == "ko_KR">
			font-family: Arial, ArialCJKkr, sans-serif;
		<#elseif .locale == "th_TH">
			font-family: Arial, ArialThai, sans-serif;
		<#else>
			font-family: Arial, sans-serif;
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
<body header="nlheader"  header-height="10%" footer="nlfooter" footer-height="13%" padding="0.5in 0.5in 0.5in 0.5in" top="100" size="A4"> <!-- size="A4" -->
  
  <table class="header" style="width: 100%; padding-left: 0; margin-bottom: 0; margin-right: 0; " padding="0.05in 0in 0in 0in" top="0">
         <tr>
			<th colspan="3" style="background-color: #ffffff">
              <br/>
              <p class="nameandaddress">${subsidiary.mainaddress_text}<br /><br />${l_piva}:&nbsp;${subsidiary.federalidnumber}<br />${l_fis}:&nbsp;${subsidiary.custrecord_nexil_fiscalcode}<br/>
               ${l_sdi}:&nbsp;${subsidiary.custrecordxxns_cab_sdi_code}</p>
			</th>
           <th colspan="3" style="background-color: #ffffff">
              <br/>
             <!-- Assegno la data attuale -->
             <#assign aDateTime = .now>
              <p class="nameandaddress" align="right">Milan, ${aDateTime?date}</p>
			</th>
		</tr>
         </table>
  <p><strong>
    PURCHASE ORDER DETAILS<br />
	PO Number: #${record.tranid} ${record.duedate?date}</strong>
  </p>
  <p><span style="background-color: yellow; font-size:10px;"> ! Report this Purchase Order Number on the invoice. Invoices without reference will not be processed and payed !</span></p>
  <#if record.item?has_content>
<#assign class = record.item[0].class>
<#assign department = record.item[0].department>
<#assign infoProj = 0>
<!-- <p> stampo class e department: ${class} - ${department}</p> -->
    <#list record.item as item>
      <#if item.class != class || item.department != department>
        <#assign infoProj = 1>
        </#if>
    </#list>
</#if>
  <table align="center" border="1" bordercolor="#ccc" cellpadding="5" cellspacing="0" style="border-collapse:collapse;">
      <tbody>
        <tr style="height: 171px;">
        <td style="height: 171px; width: 308.547px;">
        <p style="text-align: left;"><strong>VENDOR INFO</strong></p>
        <p style="text-align: left;">Company name: ${record.entityname}</p>
        <p style="text-align: left;">Vendor ID: 000324</p>
        <p style="text-align: left;">Vat Num: ${record.custbody_nexil_vat_reg_number}</p>
        <p style="text-align: left;">F.Code: ${record.entity.custentity_nexil_fiscal_code}</p>
        <p style="text-align: left;">Address:  ${record.entity.billaddress}</p>
        <p style="text-align: left;">E-mail: ${record.entity.email}</p>
        <p style="text-align: left;">Phone: ${record.entity.phone}</p>
        </td>
        <td style="height: 171px; width: 253.453px;">
        <p style="text-align: left;"><strong>PROJECT INFO</strong></p>
        <p style="text-align: left;">Business Unit: ${record.location}</p>
        <!-- Questi sono campi di linea e vanno scritti solo se sono uguali per tutte le linee. -->
        <#if infoProj = 0>
            <p style="text-align: left;">Business Line: ${class}</p>
            <p style="text-align: left;">Project: ${department}</p>
        </#if>
        <p style="text-align: left;">Account / P.M.: ${record.employee}</p>
        </td>
        </tr>
      </tbody>
</table>
  <!--
    <table border="1" bordercolor="#ccc" cellpadding="5" cellspacing="0" style="border-collapse:collapse;"><tr>
	<td class="addressheader" colspan="6" style="width: 423px;"><b>Vendor</b></td>
	</tr>
	<tr>
	<td class="address" colspan="6" rowspan="1" style="width: 423px;">${record.entityname}<br/><#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>Vat Num: ${record.custbody_nexil_vat_reg_number}<br /></#if>
													<#if (record.custbody_nexil_fiscal_code)?? && record.custbody_nexil_fiscal_code!=''>F.Code: ${record.custbody_nexil_fiscal_code}<br /></#if>
      ${record.billaddress}</td>
	</tr>
	<tr>
	<td class="address" colspan="6" style="width: 423px; height: 65px;"><span style="font-size:9px;">E-mail:&nbsp;${record.entity.email}<br />Phone:&nbsp;${record.entity.phone}</span></td>
	<td class="address" style="width: 357px; height: 65px;"><span style="font-size:9px;">${record.custbody_dl_buyer@label}</span></td>
	</tr></table>
-->

<p><strong>
    ORDER INFO</strong>
  </p>

<#if record.item?has_content>

<table class="itemtable" style="width: 100%;"><!-- start items --><#list record.item as item><#if item_index==0>
<thead>
	<tr>
	<th colspan="3" style="width: 143px;"><span style="font-size:9px;">Item</span></th>
	<th colspan="3" style="width: 139px;"><font size="1">Description</font></th>
	<!--<th align="center" colspan="3" style="width: 73px;"><span style="font-size:9px;">${item.quantity@label}</span></th>
	<th align="right" colspan="4" style="width: 77px;"><span style="font-size:9px;">${item.rate@label}</span></th>
	--><th align="right" colspan="4" style="width: 89px;"><span style="font-size:9px;">${item.amount@label}</span></th>
	</tr>
</thead>
</#if><tr>
	<td colspan="3" style="width: 139px;"><span style="font-size:9px;">${item.item}</span></td>
	<td colspan="3" style="width: 139px;"><span style="font-size:9px;">${item.description}</span></td>
	<!-- <td align="center" colspan="3" line-height="150%" style="width: 73px;"><span style="font-size:9px;">${item.quantity}</span></td>
	<td align="right" colspan="4" style="width: 77px;"><span style="font-size:9px;">${item.rate}</span></td>
	--><td align="right" colspan="4" style="width: 89px;"><span style="font-size:9px;">${item.amount}</span></td>
	</tr>
	</#list><!-- end items --></table>
</#if><#if record.expense?has_content>

<table class="itemtable" style="width: 100%;"><!-- start expenses --><#list record.expense as expense ><#if expense_index==0>
<thead>
	<tr>
	<th colspan="12"><span style="font-size:9px;">${expense.category@label}</span></th>
	<th colspan="10" style="width: 250px;"><span style="font-size:9px;">${expense.account@label}</span></th>
	<th align="right" colspan="4" style="width: 111px;"><span style="font-size:9px;">${expense.amount@label}</span></th>
	</tr>
</thead>
</#if><tr>
	<td colspan="12"><span style="font-size:9px;">${expense.category}</span></td>
	<td colspan="10" style="width: 250px;"><span style="font-size:9px;"><span class="itemname">${expense.account}</span></span></td>
	<td align="right" colspan="4" style="width: 111px;"><span style="font-size:9px;">${expense.amount}</span></td>
	</tr>
	</#list><!-- end expenses --></table>
</#if>

<hr />
  <!--
<table class="total" style="width: 100%;">
	<tr class="totalrow">
	<td background-color="#ffffff" colspan="4">&nbsp;</td>
	<td align="right"><b>${record.total@label}</b></td>
	<td align="right">${record.total}</td>
	</tr></table>
-->
&nbsp;
<table class="body" style="width: 100%;"><tr>
    <th>${record.terms@label}</th>
    <th>Tax / Vat</th>
	<!--<th>${record.duedate@label}</th>
	<th>Vendor Ref</th> -->
	</tr>
	<tr>
    <td>${record.terms}</td>
	<!-- <td>${record.duedate}</td>
	<td>${record.otherrefnum}</td> -->
      <td><span style="background-color: yellow; font-size:10px;">! NO VAT INCLUDED IN THIS ORDER !</span></td>
    <!-- <td>${record.vatregnum}</td> -->
	</tr></table>
<br />
</body>
</pdf>