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
                                            <img src="https://7992172-sb1.app.netsuite.com/core/media/media.nl?id=14856&c=7992172_SB1&h=UYbeokdcQ0m4nqybjdPdzUyHummHFW24-LY39wZWUVVNXiTw" style="height: 15%; width: 15%;"></img>
                                        </td>
                                        <td align="right">
                                            <span class="nameandaddress">
                                                <b>OTL Italia, SRL</b>
                                            </span>
                                            <br />
                                            <span class="nameandaddress">VIA DELLE INDUSTRIE, 8 Vacil TV 31030 Italy
                                                <br />
                                            P.iva: 04238210266 - Codice Fiscale: 4238210266
                                            E-mail: AMM@CERT.OTL.IT
                                                <br />
                                            Sito:
                                                <br />
                                            Capitale Sociale:
                                                <br />
                                            </span>
                                        </td>
                                    </tr>
                                </table>
                                <table style="width: 100%;">
                                    <tr>
                                        <td>
                                            <table class="addresstable" style="width: 100%; border: 2px solid #d3d3d3; padding: 5px;">
                                                <tr>
                                                    <td class="addressheader" colspan="5">
                                                        <b>
                                            ${record.shipaddress@label?upper_case}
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
                                        <td>
                                            <table class="addresstable" style="width: 100%; border: 2px solid #d3d3d3; padding: 5px;">
                                                <tr>
                                                    <td class="addressheader" colspan="5">
                                                        <b>
                                            ${record.custbody_xxns_fromlocation@label}
                                        </b>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="address" colspan="5">
                                        ${record.custbody_xxns_fromlocation}
                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="addressheader" colspan="5">
                                                        <b>
                                            ${record.custbody_xxns_tolocation@label}
                                        </b>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td class="address" colspan="5">
                                        ${record.custbody_xxns_tolocation}
                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                </table>
                            </macro>
                            <macro id="nlfooter">
                                <table style="width: 100%;">
                                    <tr>
                                        <td></td>
                                        <td align= "right" style="width: 100px; text-align: right;">
                                            <pagenumber/> of
                                            <totalpages/>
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
                                        <body header="nlheader" header-height="20%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
                                            <table style="width: 100%; margin-top: 10px; text-align: center;">
                                                <tr>
                                                    <td class="addressheader" style="vertical-align: middle;">TIPO DOCUMENTO</td>
                                                    <td class="addressheader" style="vertical-align: middle;">${record.trandate@label}</td>
                                                    <td class="addressheader" style="vertical-align: middle;">${record.tranid@label}</td>
                                                    <td class="addressheader" style="vertical-align: middle;">${record.custbody_xxns_otl_odv_ref@label}</td>
                                                    <#--
                                                        <td class="addressheader" style="vertical-align: middle;">${record.custbody_xxns_otl_odv_doc_ref@label}</td>  -->
                                                            <#--
                                                                <td class="addressheader" style="vertical-align: middle;"></td>  -->
                                                                </tr>
                                                                <tr>
                                                                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">Documento di Trasporto</td>
                                                                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.trandate}</td>
                                                                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.tranid}</td>
                                                                    <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.custbody_xxns_otl_odv_ref}</td>
                                                                    <#--
                                                                        <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">${record.custbody_xxns_otl_odv_doc_ref}</td>  -->
                                                                            <#--
                                                                                <td class="address" style="border: 1px solid black; border-spacing: 1px; margin: 1px; text-align: center; vertical-align: middle;">
                                                                                    <pagenumber/> of
                                                                                    <totalpages/></td>  -->
                                                                                </tr>
                                                                            </table>
                                                                            <div style="height: 1mm;"></div>
                                                                            <table>
                                                                                <tr>
                                                                                    <td class="addressheader" style="vertical-align: middle;">${record.custbody_xxns_otl_odv_doc_ref@label}</td>
                                                                                    <td class="address" style="border: 1px solid black; padding: 0.5px; margin: 1px; text-align: center; vertical-align: middle;">${record.custbody_xxns_otl_odv_doc_ref}</td>
                                                                                </tr>
                                                                            </table>
                                                                            <#--
                                                                                <table class="body" style="width: 100%; margin-top: 10px;">
                                                                                    <tr>
                                                                                        <th>${record.trandate@label}</th>
                                                                                        <th>${salesorder.linkedtrackingnumbers@label}</th>
                                                                                        <th>${record.shipmethod@label}</th>
                                                                                        <th>${record.shipphone@label}</th>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td>${record.trandate}</td>
                                                                                        <td>${salesorder.linkedtrackingnumbers}</td>
                                                                                        <td>${record.shipmethod}</td>
                                                                                        <td>${record.shipphone}</td>
                                                                                    </tr>
    </table>  -->
                                                                                    <#--
                                                                                        <#if salesorder.item?has_content>
                                                                                            <table class="itemtable" style="width: 100%; margin-top: 10px;">
                                                                                                <thead>
                                                                                                    <tr>
                                                                                                        <th colspan="12">${salesorder.item[0].item@label}</th>
                                                                                                        <th colspan="3">${salesorder.item[0].options@label}</th>
                                                                                                        <th align="right" colspan="4">${salesorder.item[0].quantityordered@label}</th>
                                                                                                        <th align="right" colspan="4">${salesorder.item[0].quantityremaining@label}</th>
                                                                                                        <th align="right" colspan="4">${salesorder.item[0].quantity@label}</th>
                                                                                                    </tr>
                                                                                                </thead>
                                                                                                <#list salesorder.item as tranline>
                                                                                                    <tr>
                                                                                                        <td colspan="12">
                                                                                                            <span class="itemname">${tranline.item}</span>
                                                                                                            <br />${tranline.description}
                                                                                                        </td>
                                                                                                        <td colspan="3">${tranline.options}</td>
                                                                                                        <td align="right" colspan="4">${tranline.quantityordered}</td>
                                                                                                        <td align="right" colspan="4">${tranline.quantityremaining}</td>
                                                                                                        <td align="right" colspan="4">${tranline.quantity}</td>
                                                                                                    </tr>
                                                                                                </#list>
                                                                                            </table>
    </#if>  -->
                                                                                            <#if record.item?has_content>
                                                                                                <table class="itemtable" style="width: 100%; margin-top: 10px;">
                                                                                                    <#list record.item as item>
                                                                                                        <#if item_index==0>
                                                                                                            <thead>
                                                                                                                <tr>
                                                                                                                    <th colspan="4">${item.itemname@label}</th>
                                                                                                                    <th colspan="12">${item.description@label}</th>
                                                                                                                    <th align="right" colspan="4">${item.unitsdisplay@label}</th>
                                                                                                                    <th align="right" colspan="4">Qta</th>
                                                                                                                </tr>
                                                                                                            </thead>
                                                                                                        </#if>
                                                                                                        <tr>
                                                                                                            <td colspan="4">
                                                                                                                <span class="itemname">${item.itemname}</span>
                                                                                                                <br />
                                                                                                            </td>
                                                                                                            <td colspan="12">${item.description}</td>
                                                                                                            <td align="right" colspan="4">${item.unitsdisplay}</td>
                                                                                                            <td align="right" colspan="4">${item.quantity}</td>
                                                                                                        </tr>
                                                                                                    </#list>
                                                                                                </table>
                                                                                            </#if>
                                                                                            <#assign totalWeight = 0>
                                                                                                <#list record.package as pkg>
                                                                                                    <#assign totalWeight = totalWeight + pkg.packageweight>
                                                                                                    </#list>
                                                                                                    <table style="width: 100%; border-top: 1px solid black; border-bottom: 1px solid black; margin-top: 10px;">
                                                                                                        <tr>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>CAUSALE TRASP. :</b> ${record.custbody_xxns_shippingreason}
                                                                                                            </td>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>MODALITÀ:</b> ${record.shipmethod}
                                                                                                            </td>
                                                                                                            <td style="width: 25%"></td>
                                                                                                            <td style="width: 25%"></td>
                                                                                                        </tr>
                                                                                                        <tr>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>TRASPORTATORE:</b> ${record.shipcarrier}
                                                                                                            </td>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>SPED. IL:</b> ${record.shippeddate}
                                                                                                            </td>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>Colli:</b> ${record.custbody_xxns_packages}
                                                                                                            </td>
                                                                                                            <td style="width: 25%">
                                                                                                                <b>Peso:</b> ${totalWeight}
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </table>
                                                                                                    <b>Note:</b> ${record.custbody_xxns_otl_odv_note}
                                                                                                    <br />
                                                                                                    <table style="width: 100%; margin-top: 10px; text-align: center;">
                                                                                                        <tr>
                                                                                                            <td style="width: 33%; padding-right: 10px;">
                                                                                                                <table style="width: 100%; border: 1px solid black; text-align: center;">
                                                                                                                    <tr>
                                                                                                                        <td align= 'center' style="border-bottom: 1px solid black; text-align: center;">
                                                                                                                            <b>FIRMA VETTORE</b>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td style="text-align: center;">&nbsp;</td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                            <td style="width: 33%; padding-right: 10px;">
                                                                                                                <table style="width: 100%; border: 1px solid black; text-align: center;">
                                                                                                                    <tr>
                                                                                                                        <td align= 'center' style="border-bottom: 1px solid black; text-align: center;">
                                                                                                                            <b>FIRMA CONDUCENTE</b>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td style="text-align: center;">&nbsp;</td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                            <td style="width: 33%;">
                                                                                                                <table style="width: 100%; border: 1px solid black; text-align: center;">
                                                                                                                    <tr>
                                                                                                                        <td align= 'center' style="border-bottom: 1px solid black; text-align: center;">
                                                                                                                            <b>FIRMA PER ACCETTAZIONE</b>
                                                                                                                        </td>
                                                                                                                    </tr>
                                                                                                                    <tr>
                                                                                                                        <td style="text-align: center;">&nbsp;</td>
                                                                                                                    </tr>
                                                                                                                </table>
                                                                                                            </td>
                                                                                                        </tr>
                                                                                                    </table>
                                                                                                    <span style="font-size:10px;">Valido come Documento di Trasporto ai sensi del D.P.R. n.472 del 14/08/1196 - D.P.R. n.696 del 21/12/1996</span>
                                                                                                    <#--
                                                                                                        <#if preferences.RETURNFORM && returnForm??>
                                                                                                            <hr />
                                                                                                            <div class="returnform">
                                                                                                                <table style="width: 100%; margin-top: 10px;">
                                                                                                                    <tr>
                                                                                                                        <td>
                                                                                                                            <span class="nameandaddress">${companyInformation.companyName}</span>
                                                                                                                        </td>
                                                                                                                        <td align="right">
                                                                                                                            <span class="number">${returnForm@title}</span>
                                                                                                                        </td>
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
                                                                                                        </body>
                                                                                                    </pdf>