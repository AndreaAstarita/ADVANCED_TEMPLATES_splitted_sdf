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
            <#--  <table class="header" style="width: 100%; font-size: 10pt;">
                <tr>
                    <td rowspan="3">
                    <#if companyInformation.logoUrl?length != 0 && record.custbody_xxns_flagvaluesubsidiaries == true>
                    <@filecabinet nstype="image" style="float: left; margin: 7px" src="http://9109216-sb1.shop.netsuite.com/core/media/media.nl?id=9121&c=9109216_SB1&h=1nTkstF-VnT6vHicbLb152sNIaa8eVpcg06epvh3W28xP2f3" />
                    <#elseif companyInformation.logoUrl?length != 0>
                    <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" />
                    </#if>
                        <span class="nameandaddress">${companyInformation.companyName}</span><br />
                        <span class="nameandaddress">${companyInformation.addressText}</span>
                    </td>
                    <td align="right"><span class="title">DDT</span></td>
                </tr>
                <tr>
                    <td align="right"><span class="number">#${record.tranid}</span></td>
                </tr>
                <tr>
                    <td align="right">${record.trandate}</td>
                </tr>
            </table>  -->
            <table class="header" style="width: 100%;">
                <tr>
                    <td rowspan="10" colspan="2">
                    <#if companyInformation.logoUrl?length != 0 && record.custbody_xxns_flagvaluesubsidiaries == true>
                    <@filecabinet nstype="image" style="float: left; margin: 7px" src="http://9109216-sb1.shop.netsuite.com/core/media/media.nl?id=9121&c=9109216_SB1&h=1nTkstF-VnT6vHicbLb152sNIaa8eVpcg06epvh3W28xP2f3" />
                    <#elseif companyInformation.logoUrl?length != 0>
                    <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" />
                    </#if><br /><br /><br /><br /><br />
                        <#--  <span class="nameandaddress" style = "font-size:8px;">${record.custbody_xxns_magazzinomeditalia}</span>  -->
                    </td>
                    <td colspan="3" align="center">
                        <span class="nameandaddress"><b>${companyInformation.companyName}</b></span><br />
                        <span class="nameandaddress" style = "font-size:10px;">${record.custbody_xxns_indirzzzosedelegale}</span>
                    </td>
                    <td align="right"><span class="title" align="right">DDT</span>
                    <br /><span class="number">#${record.tranid}</span>
                    <br />${record.trandate}</td>
                </tr>
            </table>
        </macro>
        <macro id="nlfooter">
            <table class="footer">
                <tr>
                <#if preferences.PRINT_BARCODES>
                    <td>
                        <barcode codetype="code128" showtext="true" value="${record.tranid}"/>
                    </td>
                </#if>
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
        td.addressheader {
            font-size: 8pt;
            font-weight: bold;
            padding-top: 6px;
            padding-bottom: 2px;
        }
        td.address {
            padding-top: 0;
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
        div.returnform {
            width: 100%;
            /* To ensure minimal height of return form */
            height: 200pt;
            page-break-inside: avoid;
            page-break-after: avoid;
        }
        hr {
            border-top: 1px dashed #d3d3d3;
            width: 100%;
            color: #ffffff;
            background-color: #ffffff;
            height: 1px;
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
     
    </style>
</head>
<body header="nlheader" header-height="15%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
    <table style="width: 100%; margin-top: 10px; border: 1px solid black">
        <tr>
            <td class="addressheader">${record.custbody_xxns_magazzinomeditalia@label}</td>
            <td class="addressheader">${record.custbody_xxns_billtosalesorderimplemen@label}</td>
            <td class="addressheader">${record.shipaddress@label}</td>
        </tr>
        <tr>
            <td class="address">${salesorder.custbody_xxns_magazzinomeditalia}</td>
            <td class="address">${record.custbody_xxns_billtosalesorderimplemen}</td>
            <td class="address">${record.shipaddress}</td>
        </tr>
    </table>
    <table class="body" style="width: 100%; margin-top: 10px;">
        <tr>
            <th>${record.trandate@label}</th>
            <th>${record.custbody_str_incoterm@label}</th>
            <th>${record.custbody_nexil_payment_method@label}</th>
            <th>${record.custbody_alf_mop@label}</th>
        </tr>
        <tr>
            <td>${record.trandate}</td>
            <td>${record.custbody_str_incoterm}</td>
            <td>${record.custbody_nexil_payment_method}</td>
            <td>${record.custbody_alf_mop}</td>
        </tr>
    </table>
    <#if salesorder.item?has_content>
    <#assign totQuantity=0>
    <table class="itemtable" style="width: 100%; margin-top: 10px;">
        <thead>
        <tr>
            <th colspan="6">${salesorder.item[0].item@label}</th>
            <th colspan="12">${salesorder.item[0].description@label}</th>
            <#--  <th colspan="3">${salesorder.item[0].options@label}</th>  -->
            <th colspan="3">${salesorder.item[0].units@label}</th>
            <#--  <th align="right" colspan="4">${salesorder.item[0].quantityordered@label}</th>
            <th align="right" colspan="4">${salesorder.item[0].quantityremaining@label}</th>  -->
            <th align="right" colspan="4">${salesorder.item[0].quantity@label}</th>
            <th align="right" colspan="4">Batch Num</th> <!--${salesorder.item[0].inventorydetail@label}-->
            <th align="right" colspan="4">${salesorder.item[0].custcol_xxns_expiration_date@label}</th>
            <th align="right" colspan="4">${salesorder.item[0].custcol_xxns_cigname@label}</th>
        </tr>
        </thead>
        <#list salesorder.item as tranline>
            <tr>
                <td colspan="6"><span class="itemname">${tranline.item}</span></td>
                <td colspan="12">${tranline.description}</td>
                <#--  <td colspan="3">${tranline.options}</td>  -->
                <td colspan="3">${tranline.units@label}</td>
                <#--  <td align="right" colspan="4">${tranline.quantityordered}</td>
                <td align="right" colspan="4">${tranline.quantityremaining}</td>  -->
                <td align="right" colspan="4">${tranline.quantity}</td>
                <td align="right" colspan="4">${tranline.inventorydetail}</td>
                <td align="right" colspan="4">${tranline.custcol_xxns_expiration_date}</td>
                <td align="right" colspan="4">${tranline.custcol_xxns_cigname}</td>
            </tr>
            <#assign totQuantity+=tranline.quantity>
        </#list>
    </table>
    </#if>
    <#--  <#if preferences.RETURNFORM && returnForm??>
    <hr />
    <div class="returnform">
        <table style="width: 100%; margin-top: 10px;">
            <tr>
                <td><span class="nameandaddress">${companyInformation.companyName}</span></td>
                <td align="right"><span class="number">${returnForm@title}</span></td>
            </tr>
        </table>
        <table style="width: 100%; margin-top: 10px;">
            <tr>
                <td class="addressheader" colspan="4">${returnForm.returnAddress}</td>
                <th>${returnForm.rmaNum}</th>
                <th colspan="2">${returnForm.customerName}</th>
                <th>${salesorder.tranid@label}</th>
            </tr>
            <tr>
                <td class="address" colspan="4" rowspan="2">&nbsp;</td>
                <td>&nbsp;</td>
                <td colspan="2">${salesorder.entity}</td>
                <td>${salesorder.tranid}</td>
            </tr>
            <tr>
                <td colspan="4">&nbsp;</td>
            </tr>
        </table>
        <table class="itemtable" style="width: 100%; margin-top: 10px;">
            <thead>
            <tr>
                <th colspan="2">${returnForm.item}</th>
                <th colspan="1">${returnForm.quantity}</th>
                <th colspan="5">${returnForm.reason}</th>
            </tr>
            </thead>
            <tr>
                <td colspan="8">&nbsp;</td>
            </tr>
        </table>
    </div></#if>  -->


    
    ${record.custbodyxxns_avvertenzaperclienti__}


    <br />
    <#--  Tabella con campi aggiuntivi  -->
    <table style="width: 100%;" class="campiextra" columns="9">
        <tr>
            <td colspan="3"><b>${record.custbody_xxns_aspettoesterioredeibeni@label}</b><br />
                ${record.custbody_xxns_aspettoesterioredeibeni}
            </td>
            <td colspan="3"><b>${record.custbody_xxns_causaleditrasporto@label}</b><br />
                ${record.custbody_xxns_causaleditrasporto}</td>
            <td colspan="3"><b>Pezzi Totali</b><br />
                <#setting number_format=",##0">${totQuantity}</td>
        </tr>
        <tr>
            <td colspan="3"><b>Trasporto a cura di</b><br />
                ${record.custbody_xxns_3plcarrier}
            </td>
            <td colspan="3"><b>Vettori</b> <br /> ${record.custbody_xxns_3plcarrier}</td>
            <td colspan="3"><b>Firma del vettore</b></td>
        </tr>
        <tr>
            <#setting number_format=",##0.00 €">
            <td colspan="3"><b>${record.custbody_xxns_portovalue_@label}</b><br />
                ${record.custbody_xxns_portovalue_}</td>
            <td><b>${record.custbody_xxns_speseditrasporto@label}</b><br />
                ${record.custbody_xxns_speseditrasporto}</td>
            <td><b>${record.custbody_xxns_spesediincasso@label}</b><br />
                ${record.custbody_xxns_spesediincasso}</td>
            <td><b>${record.custbody_xxns_spesevariex__@label}</b><br />
                ${record.custbody_xxns_spesevariex__}</td>
            <td colspan="3"><b>Firma del conducente</b></td>
        </tr>
        <tr>
            <td colspan="3"><b>Data e ora inizio trasporto</b></td>
            <td><b>Acconto</b> <br />${record.custbody_xxns_acconto}</td>
            <td><b>Abbuoni</b> <br />${record.custbody_xxns_abbuono}</td>
            <#setting number_format=",##0">
            <td><b>${record.custbody_xxns_numerocolli@label}</b><br />
                ${record.custbody_xxns_numerocolli}</td>
            <td colspan="3"><b>Firma del destinatario</b></td>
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