<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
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
            <table class="header" style="width: 100%;">
                <tr>
                    <td rowspan="10">
                    <#if subsidiary.logo?length != 0>
                        <@filecabinet nstype="image" style="float: left; margin: 3px" src="${subsidiary.logo}" />
                    </#if>
                    </td>
                    <td colspan="3" align="center">
                        <span class="nameandaddress"><b>${companyInformation.companyName}</b></span><br />
                        <span class="nameandaddress" style = "font-size:10px;">${record.custbody_xxns_indirzzzosedelegale}</span>
                    </td>
                    <td align="right"><span class="title" align="right">${record@title}</span>
                    <br /><span class="number">#${record.tranid}</span>
                    <br />${record.trandate}</td>
                </tr>
                <#--  <tr>
                    <td></td><td align="right" colspan="3"><span class="number">#${record.tranid}</span></td>
                </tr>
                <tr>
                    <td></td><td align="right" colspan="3">${record.trandate}</td>
                </tr>  -->
            </table>
        </macro>
        <macro id="nlfooter">
            <table class="footer" style="width: 100%;">
                <tr>
                    <td>
                        <barcode codetype="code128" showtext="true" value="${record.tranid}"/>
                    </td>
                    <td align="right">
                        <pagenumber/> of <totalpages/>
                    </td>
                </tr>
            </table>
        </macro>
    </macrolist>
    <style>
		* {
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
    <#--  Aggiungo classe tabella extra  -->
        table.campiextra td {
            border-left: 1px solid black;
        }
        table.campiextra td:last-child {
            border-right: 1px solid black;
        }
        table.campiextra tr {
            border-top: 1px solid black;
        }
        table.campiextra tr:last-child {
            border-bottom: 1px solid black;
        }
    <#--  Fine aggiunta classe tabella extra  -->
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
            font-size: 20pt;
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
    <#-- Tabella con i destinatari -->
    <table style="width: 100%; border: 1px solid black;">
        <tr>
            <td class="addressheader" colspan="6"><b>${record.billaddress@label}</b></td>
            <td class="addressheader" colspan="5"><b>${record.shipaddress@label}</b></td>
        </tr>
        <tr>
            <td class="address" colspan="6" rowspan="2">${record.billaddress}<br /></td>
            <td class="address" colspan="5">${record.shipaddress}<br /></td>
        </tr>
    </table>
    <#------------------------------------------------->
    <#--  <table style="width: 100%;">
        <tr>
            <td class="addressheader" colspan="6"><b>${record.billaddress@label}</b></td>
            <td class="totalboxtop" colspan="5"><b>${record.total@label?upper_case}</b></td>
        </tr>
        <tr>
            <td class="address" colspan="6" rowspan="2">${record.billaddress}</td>
            <td class="totalboxmid" align="right" colspan="5">${record.total}</td>
        </tr>
        <tr>
            <td class="totalboxbot" align="right" colspan="5"><b>${record.duedate@label}:</b> ${record.duedate}</td>
        </tr>
    </table>  -->
    
    
<br style="line-height: 1mm;" />
    <table class="body" style="width: 100%;">
        <tr>
            <th>${record.terms@label}</th>
            <th>${record.duedate@label}</th>
            <th>Intercom</th>
            <th>${record.currency@label}</th>
            <th>${record.custbody_alf_mop@label}</th>
        </tr>
        <tr>
            <td>${record.terms}</td>
            <td>${record.duedate}</td>
            <td>${record.incoterm}</td>
            <td>${record.currency}</td>
            <td>${record.custbody_alf_mop}</td>
        </tr>
    </table>
    <#if record.item?has_content>
    <#assign totQuantity=0>
    <table class="itemtable" style="width: 100%;">
        <!-- start items -->
        <#list record.item as item>
            <#if item_index==0>
                <thead>
                <tr>
                    <th colspan="8">${item.item@label}</th>
                    <th colspan="12">${item.description@label}</th>
                    <th colspan="3">${item.units@label}</th>
                    <#--  <th colspan="3">${item.custcol_xxns_cigname@label}</th>  -->
                    <th colspan="4" align="center">${item.quantity@label}</th>
                    <th colspan="4" align="right">${item.rate@label}</th>
                    <th colspan="4" align="left">${item.taxcode@label}</th>
                    <th colspan="4" align="right">${item.amount@label}</th>
                </tr>
                </thead>
            </#if>
            <tr>
                <td colspan="8"><span class="itemname">${item.item}</span></td>
                <#if item.quantity?string == "">
                    <td colspan="31">${item.description}</td>
                <#else>
                    <td colspan="12">${item.description}</td>
                    <td colspan="3">${item.units}</td>
                    <#--  <td colspan="3">${item.custcol_xxns_cigname}</td>  -->
                    <td colspan="4" line-height="150%" align="center">${item.quantity}</td>  
                    <td colspan="4" align="right">${item.rate?string?replace("€", "")?replace("$", "")?replace("£", "")?trim}</td>
                    <td colspan="4" align="left">${item.taxcode}</td>
                    <td colspan="4" align="right">${item.amount?string?replace("€", "")?replace("$", "")?replace("£", "")?trim}</td>
                </#if>
                <#assign totQuantity+=item.quantity>
            </tr>
        </#list>
        <!-- end items -->
    </table>
    </#if>
    <#if record.expense?has_content>
    <table class="itemtable" style="width: 100%;">
        <!-- start expenses -->
        <#list record.expense as expense >
            <#if expense_index==0>
                <thead>
                <tr>
                    <th colspan="12">${expense.category@label}</th>
                    <th colspan="10">${expense.account@label}</th>
                    <th align="right" colspan="4">${expense.amount@label}</th>
                </tr>
                </thead>
            </#if>
            <tr>
                <td colspan="12">${expense.category}</td>
                <td colspan="10"><span class="itemname">${expense.account}</span></td>
                <td align="right" colspan="4">${expense.amount?string?replace("€", "")?replace("$", "")?replace("£", "")?trim}</td>
            </tr>
        </#list>
        <!-- end expenses -->
    </table>
    </#if>
    <hr />
    <#setting number_format=",##0.00">
    <table class="total" style="width: 100%;">
        <tr>
            <td background-color="#ffffff" colspan="4"></td>
            <td align="right">${record.subtotal@label}</td>
            <td align="right">${record.subtotal}</td>
        </tr>
        <tr>
            <td background-color="#ffffff" colspan="4"></td>
            <td align="right">${record.taxtotal@label}</td>
            <td align="right">${record.taxtotal}</td>
        </tr>
        <tr class="totalrow" style="font-size: 14pt;">
            <td background-color="#ffffff" colspan="4"></td>
            <td align="right"><b>${record.total@label}</b></td>
            <td align="right"><b>${record.total}</b></td>
        </tr>
    </table>
    <br />
    <#--  Tabella con campi aggiuntivi  -->
    <table style="width: 100%;" class="campiextra" columns = "9">
        <tr>
            <td colspan="3">${record.custbody_xxns_aspettoesterioredeibeni@label}<br />
                ${record.custbody_xxns_aspettoesterioredeibeni}
            </td>
            <td colspan="3">${record.custbody_xxns_causaleditrasporto@label}<br />
                ${record.custbody_xxns_causaleditrasporto}</td>
            <td colspan="3">Pezzi Totali<br />
                <#setting number_format=",##0">${totQuantity}</td>
        </tr>
        <tr>
            <td colspan="3">Trasporto a cura di</td>
            <td colspan="3">Vettori</td>
            <td colspan="3">Firma del vettore</td>
        </tr>
        <tr>
           <td colspan="3">${record.custbody_xxns_portovalue_@label}<br />
                ${record.custbody_xxns_portovalue_}</td>
            <td>${record.custbody_xxns_speseditrasporto@label}<br />
                ${record.custbody_xxns_speseditrasporto}</td>
            <td>${record.custbody_xxns_spesediincasso@label}<br />
                ${record.custbody_xxns_spesediincasso}</td>
            <td>${record.custbody_xxns_spesevariex__@label}<br />
                ${record.custbody_xxns_spesevariex__}</td>
            <td colspan="3">Firma del conducente</td>
        </tr>
        <tr>
            <td colspan="3">Data e ora inizio trasporto</td>
            <td>Acconto</td>
            <td>Abbuoni</td>
            <#setting number_format=",##0">
            <td>${record.custbody_xxns_numerocolli@label}<br />
                ${record.custbody_xxns_numerocolli}</td>
            <td colspan="3">Firma del destinatario</td>
        </tr>
    </table>
    <br />
    <table class="body" style="width: 100%; border: 1px solid black;">
        <tr>
            <th>${record.memo@label}</th>
        </tr>
        <tr>
            <td>${record.memo}</td>
        </tr>
    </table>
</body>
</pdf>