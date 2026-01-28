<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>

    <head>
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
        <macrolist>
            <macro id="nlheader">
                <table class="header" style="width: 100%;  margin-bottom: 20px;">
                    <tr>
                        <td>
                            <#if companyInformation.logoUrl?length !=0>
                                <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" />
                            </#if>
                        </td>
                        <#-- <td align="right"><span class="title">
                                ${record@title}
                            </span></td> -->
                    </tr>
                    <tr>
                        <td align="center" style="text-align: center; font-size:16px;" colspan="2"><b>ALBARÁN</b></td>
                    </tr>
                    <tr>
                        <td rowspan="3">
                            <span style="font-size:11px;"><br />
                                GPI IBERIA HEALTH SOLUTIONS, S.L.
                                <br />
                                ${l_piva}:&nbsp;C/ Antonio López 249, 4º - 28041 Madrid
                                <br />
                                ${l_fis}:&nbsp;NIF: B82874173
                                <br />
                                ${l_scap}:&nbsp;Telf. 915001087 - info@gpi-iberia.com
                            </span>
                        </td>
                        <td align="right">
                        <br /><br />
                            <b>Fecha:</b>
                            ${record.trandate}
                            <br />
                            <b>Nº albarán:</b>#${record.tranid}
                        </td>
                    </tr>
                </table>
            </macro>
            <macro id="nlfooter">
                <table class="footer">
                    <tr>
                        <#if preferences.PRINT_BARCODES>
                            <td>
                                <barcode codetype="code128" showtext="true" value="${record.tranid}" />
                            </td>
                        </#if>
                        <td align="right">
                            <pagenumber /> of
                            <totalpages />
                        </td>
                    </tr>
                </table>
            </macro>
        </macrolist>
        <style>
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
        <table style="width: 100%; padding-top: 40;">
            <tr>
                <td colspan="3" align="center" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333; text-align: center;">ALMACÉN DE SALIDA</td>
                <td colspan="3" align="center" style="font-size: 8pt; padding: 6px 0 2px; font-weight: bold; color: #333333; text-align: center;">ALMACÉN DE ENTRADA</td>
                <#-- <td colspan="5" style="font-size: 12pt; background-color: #e3e3e3; font-weight: bold; text-align: center;">
                    ${record.total@label?upper_case}
                    </td> -->
            </tr>
            <tr style="border: 0.5px solid #000000;">
                <td colspan="3" align="center" style="border: 0.5px solid #000000;">
                    ${record.custbodyxxns_adress_location}
                </td>
                <td colspan="3" align="center" style="border: 0.5px solid #000000;">
                    ${record.shipaddress}
                </td>
                <#-- <td align="right" colspan="5" style="font-size: 28pt; padding-top: 20px; background-color: #e3e3e3;">
                    ${record.total}
                    </td> -->
            </tr>
        </table>
        <br />
        <table style="width: 100%;">
            <tr>
                <td>ID Cliente: </td>
                <td align="right">Facturable: ${record.custbodyxxns_facturable}
                </td>
            </tr>
            <tr>
                <td>Nombre Cliente: ${record.custbodyxxns_tras_customer}
                </td>
                <td align="right"></td>
            </tr>
            <tr>
                <td>Contacto Almacén Entrada: ${record.custbodyxxns_contacto}
                </td>
                <td align="right"></td>
            </tr>
        </table>
        <#-- <table class="body" style="width: 100%; margin-top: 10px;">
            <tr>
                <th>
                    ${record.trandate@label}
                </th>
                <th>
                    ${salesorder.linkedtrackingnumbers@label}
                </th>
                <th>
                    ${record.shipmethod@label}
                </th>
                <th>
                    ${record.shipphone@label}
                </th>
            </tr>
            <tr>
                <td>
                    ${record.trandate}
                </td>
                <td>
                    ${salesorder.linkedtrackingnumbers}
                </td>
                <td>
                    ${record.shipmethod}
                </td>
                <td>
                    ${record.shipphone}
                </td>
            </tr>
            </table> -->
            <br /><br />
            <#if salesorder.item?has_content>
                <table style="width: 100%; margin-top: 10px; border: 0.5px solid #000000; border-collapse: collapse;">
                    <thead>
                        <tr>
                            <th colspan="4" style="border: 0.5px solid #000000;">
                                CÓD.
                            </th>
                            <th colspan="12" style="border: 0.5px solid #000000;">
                                DESCRIPCIÓN
                            </th>
                            <th align="right" colspan="2" style="border: 0.5px solid #000000;">
                                UDS.
                            </th>
                        </tr>
                    </thead>
                    <#list salesorder.item as tranline>
                        <tr>
                            <td colspan="4" style="border: 0.5px solid #000000;">
                                    ${tranline.item}
                                
                            </td>
                            <td colspan="12" style="border: 0.5px solid #000000;">
                                ${tranline.description}
                            </td>
                            <td align="right" colspan="2" style="border: 0.5px solid #000000;">
                                ${tranline.quantity}
                            </td>
                        </tr>
                    </#list>
                </table>
            </#if>
            <br /><br />
            <table style="width: 100%;">
                <tr style="height: 20px;">
                    <td><b>Recibido:</b> </td>
                    <#--  <td align="right"><b>RICEVUTO</b></td>  -->
                </tr>
                <tr style="height: 20px;">
                    <td><b>Fecha, firma y sello:</b></td>
                    <#--  <td align="right" style="font-size: 14px;"><b>FIRMA</b></td>  -->
                </tr>                
            </table>

            <#--  <#if preferences.RETURNFORM && returnForm??>
                <hr />
                <div class="returnform">
                    <table style="width: 100%; margin-top: 10px;">
                        <tr>
                            <td><span class="nameandaddress">
                                    ${companyInformation.companyName}
                                </span></td>
                            <td align="right"><span class="number">
                                    ${returnForm@title}
                                </span></td>
                        </tr>
                    </table>
                    <table style="width: 100%; margin-top: 10px;">
                        <tr>
                            <td class="addressheader" colspan="4">
                                ${returnForm.returnAddress}
                            </td>
                            <th>
                                ${returnForm.rmaNum}
                            </th>
                            <th colspan="2">
                                ${returnForm.customerName}
                            </th>
                            <th>
                                ${salesorder.tranid@label}
                            </th>
                        </tr>
                        <tr>
                            <td class="address" colspan="4" rowspan="2">&nbsp;</td>
                            <td>&nbsp;</td>
                            <td colspan="2">
                                ${salesorder.entity}
                            </td>
                            <td>
                                ${salesorder.tranid}
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">&nbsp;</td>
                        </tr>
                    </table>
                    <table class="itemtable" style="width: 100%; margin-top: 10px;">
                        <thead>
                            <tr>
                                <th colspan="2">
                                    ${returnForm.item}
                                </th>
                                <th colspan="1">
                                    ${returnForm.quantity}
                                </th>
                                <th colspan="5">
                                    ${returnForm.reason}
                                </th>
                            </tr>
                        </thead>
                        <tr>
                            <td colspan="8">&nbsp;</td>
                        </tr>
                    </table>
                </div>
            </#if>  -->
    </body>
</pdf>