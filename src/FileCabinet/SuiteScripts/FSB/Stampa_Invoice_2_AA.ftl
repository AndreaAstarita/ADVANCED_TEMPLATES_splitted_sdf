<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
  	<#assign l_sdi = "SDI Code">
    <#if .locale == "it_IT">
        <#assign l_piva = "P.IVA">
        <#assign l_fis = "C.F.">
          <#assign l_tax_code = "Tax Ref.">
          <#assign l_text = "Pippo">
	<#else>
        <#assign l_piva = "VAT REG">
        <#assign l_fis = "F.C.">
            <#assign l_tax_code = "Tax Ref.">
              <#assign l_text = "Pippo">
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
        <table  align="center" class="header" style="width: 100%;">
              <tr><#if record.location= "The Airline">
                <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6421&amp;c=&amp;h=PYOxx_2Re0bzY1vN26U6BWE1A3pMIsNjfnyEhMOx8ucPcTus&amp;fcts=20230505051326&amp;whence=" style="width: 13%; height: 13%;"/></td>
                <#elseif record.location= "Fasten Seat Belt">
                   <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6416&amp;c=&amp;h=lEq6tR1_sq3KWJ-SbxmDqF25SwlFQqWiQEuO_7na1i8e9gL5&amp;fcts=20230505051255&amp;whence=" style="width: 13%; height: 13%;"/></td>
                 <#elseif record.location= "Pilot Room">
                   <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6417&amp;c=&amp;h=ia2vN5g_9JeFEZ6QC1CcNgypqY4d5-2JWuQjPxecRJPNE0UG&amp;fcts=20230505051305&amp;whence=" style="width: 13%; height: 13%;"/></td>
                   <#elseif record.location= "Ready 2 Fly">
                   <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6418&amp;c=&amp;h=0cft88FhAMWNzGy8MkazXAcvAj7TD___HIrw8lHuO1WAUkfa&amp;fcts=20230505051310&amp;whence=" style="width: 13%; height: 13%;"/></td>
                   <#elseif record.location= "Red Eye">
                   <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6419&amp;c=&amp;h=1LryyrEw-NoaGtCZZdgH7g3QgBAghORm75QLNIIKgDiThOFi&amp;fcts=20230505051315&amp;whence=" style="width: 13%; height: 13%;"/></td>
                   <#elseif record.location= "Take Off">
                   <td align="left"><br/><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=6420&amp;c=&amp;h=1wMVDSFC-PvJ0BieFrf8L18ewZWFLhd8TMPynWAjkc_f-zhP&amp;fcts=20230505051320&amp;whence=" style="width: 13%; height: 13%;"/></td>
                <#else>
                  <td></td>
                </#if>
                <td align="center"><barcode codetype="code128" showtext="true" value="${record.tranid}"/></td>
                <td align="right"><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=8579&amp;c=8490501_SB1&amp;h=lAFtMfcx-lEjPXGFrKouHMnlzms6MgB-KNYJ8jLFiEtgQNwa&amp;fcts=20230531054057&amp;whence=" style="width:65%; height: 65%;"/></td>
              </tr>
             </table>
             <table  align="center" class="header" style="width: 100%;">
              <tr>
                <td align="center"><img src="https://8490501-sb1.app.netsuite.com/core/media/media.nl?id=8578&amp;c=8490501_SB1&amp;h=hPTlzDud-ufepbGcBZgerpJGxd0d5SxffRaJmQzuuBDs-xyP&amp;fcts=20230531054036&amp;whence=" style="width: 75%; height: 75%;"/></td>
             </tr>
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
            				<td align="right">${record.trandate}<br /> <br/></td>
                       </tr>
                 	</table>
                </th>
          	</tr>
          	<tr>
	<th colspan="3" style="background-color: #ffffff">
      <br/>
	<p class="nameandaddress">${subsidiary.mainaddress_text}<br />${l_piva}:&nbsp;${subsidiary.federalidnumber}<br />${l_fis}:&nbsp;${subsidiary.custrecord_nexil_fiscalcode}<br/></p>
	</th>
	</tr>
         </table>
        <br/>
        <br/> -->
      </macro>
      <macro id="nlfooter">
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
<body header="nlheader" header-height="15%" footer="nlfooter" footer-height="4%" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
  <p align="center" style="font-weight: bold; font-size: 22px;">
        INVOICE
        </p>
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
    INVOICE DETAILS<br />
	#${record.tranid} ${record.duedate?date}</strong>
  </p>
  <#if record.item?has_content>
<#assign class = record.item[0].class>
<#assign department = record.item[0].department>
<#assign projectManager = record.item[0].custcol_project_manager>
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
        <p style="text-align: left;"><strong>CLIENT INFO</strong></p>
        <p style="text-align: left;">Company name: ${record.entityname}</p>
        <p style="text-align: left;">Vat Num: ${record.custbody_nexil_vat_reg_number}</p>
        <p style="text-align: left;">F.Code: ${record.entity.custentity_nexil_fiscal_code}</p>
        <p style="text-align: left;">Address:  ${record.entity.billaddress}</p>
        </td>
        <td style="height: 171px; width: 253.453px;">
        <p style="text-align: left;"><strong>PROJECT INFO</strong></p>
        <p style="text-align: left;">Business Unit: ${record.location}</p>
        <!-- Questi sono campi di linea e vanno scritti solo se sono uguali per tutte le linee. -->
        <#if infoProj = 0>
            <p style="text-align: left;">Business Line: ${class}</p>
            <p style="text-align: left;">Project: ${department}</p>
          <p style="text-align: left;">Account / P.M.: ${projectManager}</p>
        </#if>
        </td>
        </tr>
      </tbody>
</table>
  <!--
    <table style="width: 100%; padding-top: 40;"><tr>
	<td class="addressheader" colspan="3"><b>${record.billaddress@label}</b></td>
	<td class="totalboxtop" colspan="5"><b>${record.total@label?upper_case}</b></td>
	</tr>
	<tr>
	<td class="address" colspan="3" rowspan="2"><#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>Vat Num: ${record.custbody_nexil_vat_reg_number}<br /></#if>
                                                <#if (record.custbody_nexil_fiscal_code)?? && record.custbody_nexil_fiscal_code!=''>F.Code: ${record.custbody_nexil_fiscal_code}<br /></#if> 
      ${record.billaddress}</td>
	<td align="right" class="totalboxmid" colspan="5">${record.total}</td>
	</tr>
	<tr>
	<td align="right" class="totalboxbot" colspan="5"><b>${record.status@label}:</b> ${record.status}</td>
	</tr></table>
  -->
    <#if record.custpage_nexil_dicintjson?has_content>
    <table class="letter" style="width: 100%; margin-top: 10px;"><!-- start letter --><#assign dicInt = record.custpage_nexil_dicintjson />
    <#assign dicInt = dicInt?eval /><#list dicInt as di><#if di_index==0>
    <thead>
        <tr>
        <th align="left" colspan="3" style="width: 79px; height: 1px;">Letter ref.</th>
        <th align="left" colspan="3" style="width: 79px; height: 1px;">Letter ref. Date</th>
        </tr>
    </thead>
    </#if><tr>
        <td align="" colspan="3" line-height="150%" style="width: 79px;"><span style="font-size:10px;">${di.protocollo}</span></td>
        <td align="" colspan="3" line-height="150%" style="width: 79px;"><span style="font-size:10px;">${di.data}</span></td>
        </tr>
        </#list><!-- end letter --></table>
            </#if>


<table class="body" style="width: 100%; margin-top: 10px;"><tr>
    <th>Payment method</th>
	<th>${record.terms@label}</th>
	<th>${record.duedate@label}</th>
	<th>PO#</th>
	</tr>
	<tr>
    <td>${record.custbody_nexil_payment_method}</td>
	<td>${record.terms}</td>
	<td>${record.duedate}</td>
	<td>${record.custbody_nexil_yourref}</td>
	</tr></table>

<#if record.item?has_content>

<table class="itemtable" style="width: 100%; margin-top: 10px;"><!-- start items --><#list record.item as item><#if item_index==0>
<thead>
	<tr>
	<th align="center" colspan="3" style="width: 65px; height: 1px;">${item.item@label}</th>
	<th colspan="12" style="width: 224px; height: 1px;">${item.description@label}</th>
    <th style="width: 82px; height: 1px;">${item.taxrate1@label}</th>
	<th style="width: 60px; height: 1px;">${l_tax_code}</th>
	<th align="right" colspan="4" style="width: 109px; height: 1px;">${item.amount@label}</th>
	</tr>
</thead>
</#if><tr>
	<td align="center" colspan="3" line-height="150%" style="width: 65px;">${item.item}</td>
	<td colspan="12" style="width: 224px;">${item.description}</td>
	<td style="width: 60px;">${item.taxrate1}</td>
	<td style="width: 82px;">${item.taxcode}</td>
	<td align="right" colspan="4" style="width: 109px;">${item.amount}</td>
	</tr>
	</#list><!-- end items --></table>
<!--
<br /><span style="font-size:10px;"><#if record.custbody_nexil_numb_ftxref?contains(" PA ")> <strong> Questa fattura applica lo &quot;Split Payment&quot;, pertanto l&#39;IVA deve essere versata dall&#39;Ente pubblico ai sensi dell&#39;art. 17-ter, DPR n. 633/72.</strong> </#if><br /><#if record.billcountry == 'IT'> Documento privo di valenza fiscale ai sensi dell&#39;art. 21 Dpr 633/72. L&#39;originale &egrave; disponibile all&#39;indirizzo telematico da Lei fornito oppure nella Sua area riservata dell&#39;Agenzia delle Entrate.</#if></span> &nbsp;<br />&nbsp;
-->
 <hr />
<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td>
	<table cellpadding="1" cellspacing="1" style="width:50%;"><tr>
		<td><span style="font-size:11px;">Payment Method: ${record.custbody_nexil_payment_method}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">IBAN: ${record.custbodyiban}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">Intestatario: ${record.subsidiary}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">Banca: ${record.custbody_nexil_ep_sale_companybank}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">BIC/SWIFT: ${record.custbodybic}</span></td>
		</tr>
		<tr>
		<td><span style="font-size:11px;">Filiale: ${record.custbodyagency}</span></td>
		</tr></table>
	</td>
  <td>
    </#if>
<table class="total" style="width: 100%; margin-top: 10px;"><tr class="totalrow">
	<td align="right"><b>${record.subtotal@label}</b></td>
	<td align="right">${record.subtotal}</td>
	</tr>
	<tr class="totalrow">
	<td align="right"><b>${record.taxtotal@label} (${record.taxrate}%)</b></td>
	<td align="right">${record.taxtotal}</td>
	</tr>
	<tr class="totalrow">
	<td align="right"><b>${record.total@label}</b></td>
	<td align="right"><b>${record.total}</b></td>
	</tr>
	<#if record.custbody_nexil_numb_ftxref?contains(" PA ")>
	<tr class="totalrow">
	<td align="right"><b>Tot pay amount</b></td>
	<td align="right">${record.subtotal}</td>
	</tr>
	</#if></table>
  </td>
	</tr></table>
&nbsp;


</body>
</pdf>