<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
  <#assign l_sdi = "SDI Code">
  <#assign l_piva="P.IVA">
			<#assign l_fis="COD. FISCALE">
				<#assign l_shipfrom="Date Ship from">
					<#assign l_shipto="Date Ship to">
						<#assign l_totnovat="Total no VAT">
							<#assign l_draftso="Draft Sales Order">
								<#assign l_paymetd="Payment Method">
									<#assign l_terms="Terms">
										<#assign l_incoterm="Incoterm">
											<#assign l_sign="Signature">
												<#assign l_date="Date">
													<#assign l_tax_code = "Tax Ref.">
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
          <p align="center">
        <img src="http://8490501-sb1.shop.netsuite.com/core/media/media.nl?id=8584&amp;c=8490501_SB1&amp;h=Z4XQzxyB6wXfwZZtHFvSREVCdxJThQ_zld0mlhDeDNyq7J_5" style="width: 20%; height: 20%;"/>
        </p>
        <table class="header" style="width: 100%; border-collapse: collapse; background-color: black;" cellpadding="5">
            <tbody>
                <tr>
                    <td style="width: 100%;" align='center'><span style="color: white;">SALES ORDER</span></td>
                </tr>
            </tbody>
        </table>

          <!--<table class="header" padding="0.05in 0.5in 0.5in 0.5in" style="width: 100%; padding-left: 2em; margin-bottom: 2em; " top="0"><tr>
	<th colspan="3" style="background-color: #ffffff">
      <img src="https://8490501.app.netsuite.com/core/media/media.nl?id=6421&amp;c=8490501&amp;h=PYOxx_2Re0bzY1vN26U6BWE1A3pMIsNjfnyEhMOx8ucPcTus" style="width: 200px; height: 30px;" /></th>
	<#if record.orderstatus=='Pending Approval'>
	<th colspan="6" style="background-color: #ffffff">
	<table style="width: 100%; border: 0; top: 0"><tr>
		<td align="right"><span class="title">${record@title}</span></td>
		</tr>
		<tr>
		<td align="right"><span class="number">${l_draftso};</span></td>
		</tr>
		<tr>
		<td align="right">${record.trandate}</td>
		</tr></table>
	</th>
	</#if><#if record.orderstatus!='Pending Approval'>
	<th colspan="6" style="background-color: #ffffff">
	<table style="width: 100%; border: 0; top: 0"><tr>
		<td align="right"><span class="title">${record@title}</span></td>
		</tr>
		<tr>
		<td align="right"><span class="number">#${record.tranid}</span></td>
		</tr>
		<tr>
		<td align="right">${record.trandate}</td>
		</tr></table>
	</th>
	</#if></tr>
	<tr>
	<th colspan="3" style="background-color: #ffffff">
      <br/>
	<p class="nameandaddress">${subsidiary.mainaddress_text}<br />${l_piva}:&nbsp;${subsidiary.federalidnumber}<br />${l_fis}:&nbsp;${subsidiary.custrecord_nexil_fiscalcode}</p>
	</th>
	</tr></table>-->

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
   <style type="text/css">
* {
    <#if .locale=="zh_CN">font-family: Arial, ArialCJKsc, sans-serif;
    <#elseif .locale=="zh_TW">font-family: Arial, ArialCJKtc, sans-serif;
    <#elseif .locale=="ja_JP">font-family: Arial, ArialCJKjp, sans-serif;
    <#elseif .locale=="ko_KR">font-family: Arial, ArialCJKkr, sans-serif;
    <#elseif .locale=="th_TH">font-family: Arial, ArialThai, sans-serif;
    <#else>font-family: Arial, sans-serif;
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

tr.totalrow {
    background-color: #e3e3e3;
    line-height: 200%;
}
</style>
</head>
<body header="nlheader"  header-height="8%" footer="nlfooter" footer-height="15%" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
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
    SALES ORDER DETAILS<br />
	#${record.tranid} ${record.trandate?date}</strong>
  </p>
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
        </#if>
        <p style="text-align: left;">Account / P.M.: ${record.employee}</p>
        </td>
        </tr>
      </tbody>
</table>
  <!--
    <table style="width: 100%; padding-top: 40;"><tr>
	<td colspan="3" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;">${record.billaddress@label}</td>
	<td colspan="5" style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold;">${record.total@label?upper_case}</td>
	</tr>
	<tr>
	<td class="address" colspan="3" rowspan="2"><#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>Vat Num: ${record.custbody_nexil_vat_reg_number}<br /></#if> <#if (record.custbody_nexil_fiscal_code)?? && record.custbody_nexil_fiscal_code!=''>F.Code: ${record.custbody_nexil_fiscal_code}<br /></#if> ${record.billaddress}</td>
	<td align="right" colspan="5" style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;">${record.total}</td>
	</tr></table>
-->
<table style="width: 100%; margin-top: 10px;"><tr>
	<th>${l_paymetd}</th>
	<th>${l_terms}</th>
	<th>${record.otherrefnum@label}</th>
	</tr>
	<tr>
	<td style="padding-top: 2px;">${record.custbody_nexil_payment_method}</td>
	<td style="padding-top: 2px;">${record.terms}</td>
	<td style="padding-top: 2px;">${record.custbody_nexil_yourref}</td>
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

<hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" /></#if>
<!--
  <table style="page-break-inside: avoid; width: 100%; margin-top: 10px;"><tr style="background-color: #e3e3e3; line-height: 200%;">
	<td background-color="#ffffff" colspan="4">&nbsp;</td>
	<td align="right" style="font-weight: bold; color: #333333;">${l_totnovat}</td>
	<td align="right">${record.subtotal}</td>
	</tr></table>
<br /> -->
  <#if record.billingschedule?has_content>
<p>Billing Schedules</p>

<table style="width: 100%; margin-top: 10px;">
<thead>
	<tr>
	<th><strong>Date</strong></th>
	<th><strong>Amount</strong></th>
	</tr>
</thead>
<#list record.custbodyxxns_invoice_plan_text?split(";;;") as row><tr><#list row?split("---") as val>
	<td>${val}</td>
	</#list></tr>
	</#list></table>
</#if>
<table border="0" cellpadding="1" cellspacing="1" style="width:100%;"><tr>
	<td>
	<table align="left" style="font-size:12px; font-weight:bold;"><tr>
	<td>${l_date}:</td>
	<td>.............................</td>
	</tr>
	<tr>
	<td>&nbsp;</td>
	<td>&nbsp;</td>
	</tr>
	<tr>
	<td>&nbsp;</td>
	<td>&nbsp;</td>
	</tr>
	<tr>
	<td>${l_sign}:</td>
	<td>.............................</td>
	</tr></table>
	</td>
  <td>
<table class="total" style="width: 100%; margin-top: 10px;"><tr>
	<td align="right"><b>${record.subtotal@label}</b></td>
	<td align="right">${record.subtotal}</td>
	</tr>
	<tr>
	<td align="right"><b>${record.taxtotal@label} (${record.taxrate}%)</b></td>
	<td align="right">${record.taxtotal}</td>
	</tr>
	<tr class="totalrow">
	<td align="right"><b>${record.total@label}</b></td>
	<td align="right"><b>${record.total}</b></td>
	</tr>
	<#if record.custbody_nexil_numb_ftxref?contains(" PA ")>
	<tr class="
               ">
	<td align="right"><b>Tot pay amount</b></td>
	<td align="right">${record.subtotal}</td>
	</tr>
	</#if></table>
  </td>
	</tr></table>

</body>
</pdf>