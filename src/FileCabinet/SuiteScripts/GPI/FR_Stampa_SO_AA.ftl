<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>

    <head>
        <#if .locale=="it_IT">
            <#assign l_piva="P.IVA">
                <#assign l_fis="C.F.">
                    <#assign l_scap="Capitale sociale">
                        <#assign l_paym="Metodo di Pagamento">
                            <#assign l_acch="Intestario conto">
                                <#assign l_bank="Banca">
                                    <#assign l_branch="Filiale">
                                        <#assign l_cust_vatnum="N.TVA">
                                            <#assign l_vat0="Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
                                                <#assign l_rate="Aliquota">
                                                    <#elseif .locale=="fr_FR">
                                                        <#assign l_piva="N.TVA">
                                                            <#assign l_fis="Siret">
                                                                <#assign l_scap="SAS au capital de">
                                                                    <#assign l_paym="Mode de paiement">
                                                                        <#assign l_acch="Titulaire du compte">
                                                                            <#assign l_bank="Banque">
                                                                                <#assign l_branch="Branche">
                                                                                    <#assign l_vat0="Pour les exportations à destination des pays hors Union Européenne : « exonération de TVA, art 262 I du Code Général des Impôts » Pour les échanges intracommunautaires entre assujettis : pour les livraisons de biens : 									«exonération TVA, article 262 ter I du CGI», pour les prestations de services immatériels : «exonération TVA, article 259B du CGI»">
                                                                                        <#assign l_rate="Taux<br/> d'imposition">
                                                                                            <#else>
                                                                                                <#assign l_piva="VAT REG">
                                                                                                    <#assign l_fis="REG.NUM.">
                                                                                                        <#assign l_scap="Share Capital">
                                                                                                            <#assign l_paym=" Payment Method">
                                                                                                                <#assign l_acch="Account Holder">
                                                                                                                    <#assign l_bank="Bank">
                                                                                                                        <#assign l_branch="Branch">
                                                                                                                            <#assign l_vat0="For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
                                                                                                                                <#assign l_rate="Tax rate">
        </#if>
        <link name="NotoSans" type="font" subtype="truetype" src="${nsfont.NotoSans_Regular}" src-bold="${nsfont.NotoSans_Bold}" src-italic="${nsfont.NotoSans_Italic}" src-bolditalic="${nsfont.NotoSans_BoldItalic}" bytes="2" />
        <#if .locale=="zh_CN">
            <link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
            <#elseif .locale=="zh_TW">
                <link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
                <#elseif .locale=="ja_JP">
                    <link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
                    <#elseif .locale=="ko_KR">
                        <link name="NotoSansCJKkr" type="font" subtype="opentype" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
                        <#elseif .locale=="th_TH">
                            <link name="NotoSansThai" type="font" subtype="opentype" src="${nsfont.NotoSansThai_Regular}" src-bold="${nsfont.NotoSansThai_Bold}" bytes="2" />
        </#if>
        <macrolist>
            <macro id="nlheader">
                <table class="header" style="width: 100%;  margin-bottom: 20px;">
                    <tr>
                        <td>
                            <#if subsidiary.logo?length !=0>
                                ${subsidiary.logo}
                            </#if>
                        </td>
                        <#-- <td align="right"><span class="title">
                                ${record@title}
                            </span></td> -->
                    </tr>
                    <tr>
                        <td align="center" style="text-align: center;" colspan="2"><b>ALBARÁN</b></td>
                    </tr>
                    <tr>
                        <td rowspan="3">
                            <span style="font-size:9px;"><br />
                                ${subsidiary.mainaddress_text}
                                <br />
                                ${l_piva}:&nbsp;${subsidiary.federalidnumber}
                                <br />
                                ${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num}
                                <br />
                                ${l_scap}:&nbsp;${subsidiary.custrecord_nexil_info_sharecapital}
                            </span>
                        </td>
                        <td align="right"><b>Fecha:</b>
                            ${record.trandate}
                            <br />
                            <b>Nº albarán:</b><span class="number"> #${record.tranid}
                            </span>
                        </td>
                    </tr>
                </table>
                <br />&nbsp;
            </macro>
            <macro id="nlfooter">
                <table style="width: 100%; font-size: 8pt;">
                    <tr>
                        <td style="padding: 0;">
                            <barcode codetype="code128" showtext="true" value="${record.tranid}" />
                        </td>
                        <td align="right" style="padding: 0;">
                            <pagenumber /> of
                            <totalpages />
                        </td>
                    </tr>
                </table>
            </macro>
        </macrolist>
        <style type="text/css">
        * {
            <#if .locale=="zh_CN">font-family: NotoSans, NotoSansCJKsc, sans-serif;
            <#elseif .locale=="zh_TW">font-family: NotoSans, NotoSansCJKtc, sans-serif;
            <#elseif .locale=="ja_JP">font-family: NotoSans, NotoSansCJKjp, sans-serif;
            <#elseif .locale=="ko_KR">font-family: NotoSans, NotoSansCJKkr, sans-serif;
            <#elseif .locale=="th_TH">font-family: NotoSans, NotoSansThai, sans-serif;
            <#else>font-family: NotoSans, sans-serif;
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
        </style>
    </head>

    <body header="nlheader" header-height="15%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
        <table style="width: 100%; padding-top: 40;">
            <tr>
                <td colspan="3" align= "center" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333; text-align: center;">ALMACÉN DE SALIDA</td>
                <td colspan="3" align= "center" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333; text-align: center;">ALMACÉN DE ENTRADA</td>
                <#-- <td colspan="5" style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold; text-align: center;">
                    ${record.total@label?upper_case}
                    </td> -->
            </tr>
            <tr>
                <td colspan="3" style="padding: 0;">
                    ${record.billaddress}
                </td>
                <td colspan="3" style="padding: 0;">
                    ${record.shipaddress}
                </td>
                <#-- <td align="right" colspan="5" style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;">
                    ${record.total}
                    </td> -->
            </tr>
        </table>
        <table style="width: 100%; margin-top: 10px;">
            <tr>
                <th>
                    ${record.paymentmethod@label}
                </th>
                <th>
                    ${record.otherrefnum@label}
                </th>
                <th>
                    ${record.shipmethod@label}
                </th>
                <th>
                    ${record.shipdate@label}
                </th>
            </tr>
            <tr>
                <td style="padding-top: 2px;">
                    ${record.custbody_nexil_payment_method}
                </td>
                <td style="padding-top: 2px;">
                    ${record.otherrefnum}
                </td>
                <td style="padding-top: 2px;">
                    ${record.shipmethod}
                </td>
                <td style="padding-top: 2px;">
                    ${record.shipdate}
                </td>
            </tr>
        </table>
        <#if record.item?has_content>
            <table style="width: 100%; margin-top: 10px;">
                <!-- start items -->
                <#list record.item as item>
                    <#if item_index==0>
                        <thead>
                            <tr>
                                <th align="center" colspan="3" style="padding: 10px 6px;">
                                    ${item.quantity@label}
                                </th>
                                <th colspan="12" style="padding: 10px 6px;">
                                    ${item.item@label}
                                </th>
                                <th align="right" colspan="4" style="padding: 10px 6px;">
                                    ${item.rate@label}
                                </th>
                                <th align="right" colspan="4" style="padding: 10px 6px;">
                                    ${item.amount@label}
                                </th>
                            </tr>
                        </thead>
                    </#if>
                    <tr>
                        <td align="center" colspan="3" line-height="150%">
                            ${item.quantity}
                        </td>
                        <td colspan="12"><span style="font-weight: bold; line-height: 150%; color: #333333;">
                                ${item.item}
                            </span><br />
                            ${item.description}
                        </td>
                        <td align="right" colspan="4">
                            ${item.rate}
                        </td>
                        <td align="right" colspan="4">
                            ${item.amount}
                        </td>
                    </tr>
                </#list><!-- end items -->
            </table>
            <hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" />
        </#if>
        <table style="page-break-inside: avoid; width: 100%; margin-top: 10px;">
            <tr>
                <td colspan="4">&nbsp;</td>
                <td align="right" style="font-weight: bold; color: #333333;">
                    ${record.subtotal@label}
                </td>
                <td align="right">
                    ${record.subtotal}
                </td>
            </tr>
            <tr>
                <td colspan="4">&nbsp;</td>
                <td align="right" style="font-weight: bold; color: #333333;">
                    ${record.taxtotal@label} (${record.taxrate}%)</td>
                <td align="right">
                    ${record.taxtotal}
                </td>
            </tr>
            <tr style="background-color: #e3e3e3; line-height: 200%;">
                <td background-color="#ffffff" colspan="4">&nbsp;</td>
                <td align="right" style="font-weight: bold; color: #333333;">
                    ${record.total@label}
                </td>
                <td align="right">
                    ${record.total}
                </td>
            </tr>
        </table>
        <#if record.taxtotal==0>
            <span style="font-size:10px;">
                ${l_vat0}&nbsp;</span>
        </#if>
    </body>
</pdf>