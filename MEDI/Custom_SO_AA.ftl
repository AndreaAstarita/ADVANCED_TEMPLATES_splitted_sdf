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
            <#--  <table style="width: 100%; font-size: 10pt;">
                <tr>
                    <td rowspan="3" style="padding: 0;">
                    <#if companyInformation.logoUrl?length != 0>
                        <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" />
                    </#if>
                        ${companyInformation.companyName}<br />
                        ${companyInformation.addressText}
                    </td>
                    <td align="right" style="padding: 0;"><span style="font-size: 28pt;">${record@title}</span></td>
                </tr>
                <tr>
                    <td align="right" style="padding: 0;"><span style="font-size: 16pt;">#${record.tranid}</span></td>
                </tr>
                <tr>
                    <td align="right" style="padding: 0;">${record.trandate}</td>
                </tr>
            </table>  -->
            <table class="header" style="width: 100%;">
                <tr>
                    <td rowspan="10">
                    <#if companyInformation.logoUrl?length != 0>
                        <@filecabinet nstype="image" style="float: left; margin: 3px" src="${companyInformation.logoUrl}" />
                    </#if>
                    </td>
                    <#--  <td colspan="3" align="center">
                        <span class="nameandaddress"><b>${companyInformation.companyName}</b></span><br />
                        <span class="nameandaddress" style = "font-size:10px;">${record.custbody_xxns_magazzinomeditalia}</span>
                        
                    </td>  -->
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
            <table style="width: 100%; font-size: 8pt;">
                <tr>
                    <td style="padding: 0;">
                        <barcode codetype="code128" showtext="true" value="${record.tranid}"/>
                    </td>
                    <td align="right" style="padding: 0;">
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
    </style>
</head>
<body header="nlheader" header-height="10%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="A4-LANDSCAPE">
    <table style="width: 100%; border: 1px solid black;" padding="0.1in 0.1in 0.1in 0.1in">
        <tr>
            <td style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;" colspan="3">${companyInformation.companyName}</td>
            <td style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;" colspan="3">${record.billaddress@label}</td>
            <td style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333;" colspan="3">${record.shipaddress@label}</td>
            <#--  <td style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold;" colspan="5">${record.total@label?upper_case}</td>  -->
        </tr>
        <tr>
            <td style="padding: 0;" colspan="3">${record.custbody_xxns_magazzinomeditalia}</td>
            <td style="padding: 0;" colspan="3">${record.billaddress}</td>
            <td style="padding: 0;" colspan="3">${record.shipaddress}</td>
            <#--  <td style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;" align="right" colspan="5">${record.total}</td>  -->
        </tr>
    </table>
    <table style="width: 100%; margin-top: 10px;">
        <tr>
            <th>${record.terms@label}</th>
            <th>${record.paymentmethod@label}</th>
            <th>${record.currency@label}</th>
            <#--  <th>${record.otherrefnum@label}</th>
            <th>${record.shipmethod@label}</th>
            <th>${record.shipdate@label}</th>  
            <th>Intercom</th>-->
        </tr>
        <tr>
            <td style="padding-top: 2px;">${record.terms}</td>
            <td style="padding-top: 2px;">${record.paymentmethod}</td>
            <td style="padding-top: 2px;">${record.currency}</td>

            <#--  <td style="padding-top: 2px;">${record.shipmethod}</td>
            <td style="padding-top: 2px;">${record.shipdate}</td>
            <td style="padding-top: 2px;">${record.custpage_delivery_terms}</td>  -->
        </tr>
    </table>
    <#if record.item?has_content>
    <table style="width: 100%; margin-top: 10px;">
        <!-- start items -->
        <#list record.item as item>
            <#if item_index==0>
                <thead>
                <tr>
                    
                    <th colspan="4" style="padding: 10px 6px;">${item.item@label}</th>
                    <th colspan="12" style="padding: 10px 6px;">${item.description@label}</th>
                    <th colspan="3" align="center" style="padding: 10px 6px;">${item.quantity@label}</th>
                    <th colspan="3" align="center" style="padding: 10px 6px;">${item.units@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.rate@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.amount@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.price@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.custcol_xxns_cigname@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.taxcode@label}</th>
                    <th colspan="4" align="right" style="padding: 10px 6px;">${item.grossamt@label}</th>
                </tr>
                </thead>
            </#if>
            <tr>
                <td colspan="4"><span style="font-weight: bold; line-height: 150%; color: #333333;">${item.item}</span></td>   
                <#if item.quantity?string == "">
                    <td colspan="23">${item.description}</td>
                <#else>
                    <td colspan="12">${item.description}</td>
                    <td colspan="3" line-height="150%" align="center">${item.quantity}</td>
                    <td colspan="3" line-height="150%" align="center">${item.units}</td>
                    <td colspan="4" align="right">${item.rate?replace("€", "")}</td>
                    <td colspan="4" align="right">${item.amount?replace("€", "")}</td>
                    <td colspan="4" align="right">${item.price}</td>
                    <td colspan="4" align="right">${item.custcol_xxns_cigname}</td>
                    <td colspan="4" align="right">${item.taxcode}</td>
                    <td colspan="4" align="right">${item.grossamt?replace("€", "")}</td>
                </#if>
            </tr>
        </#list>
        <!-- end items -->
    </table>
    <hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" />
    </#if>
    <#setting number_format=",##0.00 €">
    <table style="page-break-inside: avoid; width: 100%; margin-top: 10px;">
        <tr>
            <td colspan="4"></td>
            <td align="right" style="font-weight: bold; color: #333333;">${record.subtotal@label}</td>
            <td align="right">${record.subtotal}</td>
        </tr>
        <tr>
            <td colspan="4"></td>
            <td align="right" style="font-weight: bold; color: #333333;">${record.taxtotal@label} (${record.taxrate}%)</td>
            <td align="right">${record.taxtotal}</td>
        </tr>
        <tr style="background-color: #e3e3e3; line-height: 200%;">
            <td background-color="#ffffff" colspan="4"></td>
            <td align="right" style="font-weight: bold; color: #333333; font-size: 20px;">${record.total@label}</td>
            <td align="right" style = "font-size: 20px;">${record.total}</td>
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