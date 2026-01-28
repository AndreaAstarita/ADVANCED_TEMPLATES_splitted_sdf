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
            <table class="header" style="width: 100%; font-size: 10pt;">
                <tr>
                    <td rowspan="3">
                    <#if subsidiary?? && subsidiary.logo?length != 0>${subsidiary.logo}</#if>
                        <span class="nameandaddress">${companyInformation.companyName}</span><br />
                        <span class="nameandaddress">${companyInformation.addressText}</span>
                    </td>
                    <td align="right"><span class="title">DDT</span></td>
                </tr>
                <tr>
                    <td align="right"><span class="number">#${record.tranid}</span></td>
                </tr>
                <tr>
                    <td align="right">Data ${record.trandate}</td>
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
            font-size: 28pt;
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
    </style>
</head>
<body header="nlheader" header-height="15%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
    <table style="width: 100%; margin-top: 10px;">
        <tr>
            <td class="addressheader">Cliente</td>
            <td class="addressheader">Destinazione Merce</td>  
        </tr>
        <tr>
            <td class="address">${record.createdfrom.billaddress}</td>
            <td class="address">${salesorder.shipaddress}</td>   
        </tr>
    </table>
    <table class="body" style="width: 100%; margin-top: 10px;">
        <tr>
            <th>Ordine Coenergia</th>
            <th>Ordine Acq. Cliente</th>
            <th>Riferimento WMS</th>
            <th>Pagina</th>
        </tr>
        <tr>
            <td>${record.createdfrom}</td>
            <td>${salesorder.otherrefnum}</td>
            <td>${record.externalid}</td>
            <td><pagenumber/> of <totalpages/></td>
        </tr>
    </table>
    <#if record.item?has_content>
    <table class="itemtable" style="width: 100%; margin-top: 10px;">
        <thead>
        <tr>
            <th colspan="12">Codice Coenergia - Descrizione Articolo</th>
            <#-- <th colspan="16">Descrizione</th> -->
            <th colspan="5">Codice Produttore</th>
            <#-- <th colspan="3">${salesorder.item[0].options@label}</th> -->
            <th align="right" colspan="4">Quantity</th>
            <#-- <th align="right" colspan="4">${salesorder.item[0].quantityremaining@label}</th>
            <th align="right" colspan="4">${salesorder.item[0].quantity@label}</th> -->
        </tr>
        </thead>
        <#list record.item as tranline>
            <tr>
                <td colspan="12"><span class="itemname">${tranline.item}</span></td>
                <#-- <td colspan="16"><span class="itemname">${tranline.item.salesdescription}</span></td>-->
                <td colspan="5"><span class="itemname">${tranline.item.vendorname}</span></td>
                <#-- <td colspan="3">${tranline.options}</td> -->
                <td align="right" colspan="4">${tranline.quantity}</td>
                <#-- <td align="right" colspan="4">${tranline.quantityremaining}</td>
                <td align="right" colspan="4">${tranline.quantity}</td> -->
            </tr>
        </#list>
    </table>
    </#if>
    <#-- <#if preferences.RETURNFORM && returnForm??>
    <hr />
    <div class="returnform">
        <table style="width: 100%; margin-top: 10px;">
            <tr>
                <td><span class="nameandaddress">${companyInformation.companyName}</span></td>
                
            </tr>
        </table>
        <table style="width: 100%; margin-top: 10px;">
            <tr>
                
                <th>${returnForm.rmaNum}</th>
                <th colspan="2">${returnForm.customerName}</th>
                <th>${salesorder.tranid@label}</th>
            </tr>
            <tr>
                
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
                <th colspan="2">PO# Ordine Acq Cliente</th>
                <th colspan="1">${record.custbodyxxns_ddt_wms@label}</th>
            </tr>
            </thead>
            <tr>
                <td colspan="2">${salesorder.otherrefnum}</td>
                <td colspan="1">${record.custbodyxxns_ddt_wms}</td>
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
    </div></#if> -->
    <br/>
    <table border="2" cellpadding="1" cellspacing="1" style="width:100%;">
        <thead>
        <tr colspan="2" style="background-color: #e3e3e3; color: #333333;">
            <td colspan="2" align="center" style="font-weight: bold; font-size: 12pt;">
                Dettagli Spedizione
            </td>
        </tr>
        </thead>
        <tbody>
        <#-- Tabella 3x3 -->
        <tr>
            <td>
               <b>Metodo di Spedizione</b> <br/>
               ${record.custbodycustbody1}
            </td>
            <td>
                <b>Sponda idraulica</b><br/>
                ${record.custbodyxxns_coe_bf_sponda_idraulica}
            </td>
        </tr>
        <tr>
            <td>
                <b>Shipping Carrier</b><br/>
                ${record.custbodyxxns_schipping_carrier}
            </td>
            <td>
                <b>Transpallet</b><br/>
                ${record.custbodyxxns_coe_bf_trnsplt}
            </td>
        </tr>
        <tr>
            <td>
                <b>Altre note</b><br/>
                ${record.custbodyxxns_coe_bf_othernotes}
            </td>
            <td>
                <b>Preavviso telefonico</b><br/>
                ${record.custbodyxxns_coe_bf_preav_tel}
            </td>
        </tr>
         <tr>
            <td>
            </td>
            <td>
                <b>Informazioni per la consegna</b><br/>
                ${record.custbodyxxns_coe_bf_info_cons}
            </td>
        </tr>
        </tbody>
    </table>
    <br/>
    <table border="2" cellpadding="1" cellspacing="1" style="width:100%;">
        <tbody>
        <#-- Tabella 3x3 -->
        <tr>
            <td>
               <b>Data Ora Inizio Trasporto</b><br/><br/><br/>
            </td>
            <td>
                <b>Firma Destinatario</b><br/><br/><br/>
            </td>
            <td>
               <b>Firma Vettore</b><br/><br/><br/>
            </td>
            <td>
                <b>Firma Conducente</b><br/><br/><br/>
            </td>
        </tr>
        </tbody>
    </table>
</body>
</pdf>