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
        <macrolist>
            <macro id="nlheader">
                <table class="header" style="width: 100%; padding-top: 10px; padding-bottom: 10px;">
                    <tr>
                        <td rowspan="3">
                            <#if subsidiary.logo?length !=0>
                                <@filecabinet nstype="image" style="float: left; margin: 7px" src="${subsidiary.logo}" />
                            </#if>
                        </td>
                        <td align= "right">
                            <span class="nameandaddress">
                                <b>
                                    ${subsidiary.name}
                                </b>
                            </span><br />
                            <span class="nameandaddress">
                                <!-- Spezzo l'indirizzo in modo da escludere il nome che viene già inserito nella variabile precedente -->
                                <!--  <#assign lines=subsidiary.mainaddress_text?split("<br />")>
                                <#list lines as line>
                                    <#if line?length !=0 && line_index !=0>
                                        ${line}
                                        <#if line_has_next>,</#if><br />
                                    </#if>
                                </#list>  -->
                                ${record.custbody_xxns_indirzzzosedelegale}
                                <!-- ${subsidiary.mainaddress_text} -->
                            </span>
                        </td>
                        <!-- <td align="right"><span class="title">
                                ${record@title}
                            </span></td> -->
                    </tr>
                    <!-- <tr>
                        <td align="right"><span class="number">#${record.tranid}
                            </span></td>
                        </tr>
                        <tr>
                            <td align="right">
                                ${record.trandate}
                            </td>
                        </tr> -->
                </table>
            </macro>
            <macro id="nlfooter">
                <table class="footer" style="width: 100%;">
                    <tr>
                        <td>
                            <barcode codetype="code128" showtext="true" value="${record.tranid}" />
                        </td>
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

        * {
            font-family: Arial, sans-serif;
            /* Usa un font che supporta i simboli Unicode */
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
            font-weight: bold;
            font-size: 20px;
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
        span.nameandaddress {
            font-size: 10px;
        }
        

        hr {
            width: 100%;
            color: #d3d3d3;
            background-color: #d3d3d3;
            height: 1px;
        }

        .invoice-table {
            border-collapse: separate !important;
            border: solid black 1px !important;
            border-radius: 25px !important;
        }

        .invoice-table td,
        .invoice-table th {
            border-right: solid black 1px;
            border-bottom: solid black 1px;
        }
    <!--  Aggiungo classe tabella extra  -->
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
    <!--  Fine aggiunta classe tabella extra  -->
        </style>
    </head>

    <body header="nlheader" header-height="13%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
        <!-- <img src="https://9109216-sb1.app.netsuite.com/core/media/media.nl?id=9015&amp;c=9109216_SB1&amp;h=5v9Rt0EbQkCm8V5pQ_xfLl-gO0N264s-ujfiftdoTCnwV-S6&amp;fcts=20250404015212&amp;whence=" style="height: 10px; width: 10px;"></img>
            <img src="https://9109216-sb1.app.netsuite.com/core/media/media.nl?id=9014&amp;c=9109216_SB1&amp;h=h7k2u0ppiWejCkt9r-1U6WYepBC_Ejz3gXiTFPwNtvgY-PmQ&amp;fcts=20250404015202&amp;whence=" style="height: 10px; width: 10px;"></img>
            <img src="${record.custitem_atlas_item_image@url}" style="height: 20px; width: 30px;"></img> -->
            <!-- <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" /> -->
            <table class="invoice-table" corner-radius="15px" style="float: left; width: 400px; height: 215px; margin-right: 5px;">
                <!-- Prima riga: una sola colonna -->
                <tr>
                    <td style="border-right: none; text-align: center;" colspan="4" align="center">
                        <b>Credit Memo</b>
                    </td>
                </tr>
                <!-- Seconda riga: 4 colonne della stessa dimensione -->
                <tr>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Numero Documento<#else>Credit Memo No.</#if>
                        </p>
                        ${record.tranid}
                    </td>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Data Documento<#else>Date</#if>
                        </p>
                        ${record.trandate}
                    </td>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Data Scadenza<#else>Due Date</#if>
                        </p>
                        ${record.duedate}
                    </td>
                    <td style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Codice Cliente<#else>Customer Code</#if>
                        </p>
                        ${record.entity.entityid}
                    </td>
                </tr>
                <!-- Terza riga: 2 colonne della stessa dimensione -->
                <tr style="height: 30px;">
                    <td colspan="2">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Tipo Fattura<#else>Credit Memo Type</#if>
                        </p>
                        ${record.custbody_nexil_numb_flowref}
                    </td>
                    <td colspan="1">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Partita I.V.A.<#else>VAT Number</#if>
                        </p>
                        ${record.custbody_nexil_vat_reg_number}
                    </td>
                    <td colspan="1" style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            ${record.createdfrom@label}
                        </p>
                        ${record.createdfrom}
                    </td>
                </tr>
                <tr style="height: 30px;">
                    <td colspan="2">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Nostro RIf.<#else>Our Ref.</#if>
                        </p>
                        ${record.createdfrom.tranid}
                    </td>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Vostro Rif.<#else>Your Ref.</#if>
                        </p>
                        ${record.custbody_nexil_yourref}
                    </td>
                    <td style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Termini<#else>Terms</#if>
                        </p>
                        ${record.terms}
                    </td>
                </tr>
                <tr style="height: 30px;">
                    <td colspan="2">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Condizioni di Pagamento<#else>Payment Mode</#if>
                        </p>
                        <#if .locale=="it_IT">
                            ${record.custbody_nexil_payment_method} custbody_nexil_payment_method
                            <#else>
                                <#if record.custbody_nexil_payment_method=="Bonifico Anticipato">Advanced Transfer<#else>
                                        ${record.custbody_nexil_payment_method}
                                </#if>
                        </#if>
                    </td>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Vettore<#else>Shipping Carrier</#if><br />
                            ${record.custbody_xxns_3plcarrier}
                        </p>
                        <#--  <#if record.finchrg=="F">
                            <#if record.carrier !='ups'>
                                ${record.custbodyxxns_shippingcarrierseveralups}
                                <#else>UPS
                            </#if>
                        </#if>  -->
                    </td>
                    <td style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">N. Colli<#else>No. of Packages</#if>
                        </p>
                        ${record.custbody_nexil_no_of_packages}
                    </td>
                </tr>
                <tr style="height: 50px;">
                    <td colspan="4" style="border-right: none; border-bottom: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Dati Bancari<#else>Bank Details</#if>
                        </p>
                        <#if record.custbody_nexil_ep_sale_companybank?length !=0>
                            ${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_bankname}&nbsp;<br />
                            IBAN: ${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_iban}&nbsp;<br />
                            Swift Code: ${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_swift}&nbsp;<br />
                            <#--  Swift Details: ${record.custbody_xxns_bicbankdetail}  -->
                        </#if>
                    </td>
                </tr>
            </table>
            <table class="invoice-table" corner-radius="15px" style="float: left; width: 275px; height: 215px; margin-left:5px">
                <tr>
                    <td colspan="3" style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px"><b>
                                <#if .locale=="it_IT">Destinatario<#else>Bill To</#if>
                            </b></p>
                        ${record.billaddress}
                    </td>
                </tr>
                <tr>
                    <td colspan="3" style="border-right: none; border-bottom: none">
                        <p style="font-size:6pt; padding-bottom:-8px"><b>
                                <#if .locale=="it_IT">Destinazione<#else>Ship To</#if>
                            </b></p>
                        ${record.shipaddress}
                    </td>
                </tr>
            </table>
            <!-- <table style="width: 100%; margin-top: 10px;">
                <tr>
                    <td class="addressheader" colspan="3"><b>
                            ${record.billaddress@label}
                        </b></td>
                    <td class="addressheader" colspan="3"><b>
                            ${record.shipaddress@label}
                        </b></td>
                    <td class="totalboxtop" colspan="5"><b>
                            ${record.total@label?upper_case}
                        </b></td>
                </tr>
                <tr>
                    <td class="address" colspan="3" rowspan="2">
                        ${record.billaddress}
                    </td>
                    <td class="address" colspan="3" rowspan="2">
                        ${record.shipaddress}
                    </td>
                    <td class="totalboxmid" align="right" colspan="5">
                        ${record.total}
                    </td>
                </tr>
                <tr>
                    <td class="totalboxbot" align="right" colspan="5"><b>
                            ${record.duedate@label}:</b>
                        ${record.duedate}
                    </td>
                </tr>
                </table> -->
                <div style="clear: both;"></div>
                
                <!-- <table class="body" style="width: 100%; margin-top: 10px;">
                    <tr>
                        <th>
                            ${record.terms@label}
                        </th>
                        <th>
                            ${record.duedate@label}
                        </th>
                        <th>
                            ${record.otherrefnum@label}
                        </th>
                        <th>
                            ${record.salesrep@label}
                        </th>
                        <th>
                            ${record.shipmethod@label}
                        </th>
                        <th>
                            ${record.partner@label}
                        </th>
                    </tr>
                    <tr>
                        <td>
                            ${record.terms}
                        </td>
                        <td>
                            ${record.duedate}
                        </td>
                        <td>
                            ${record.otherrefnum}
                        </td>
                        <td>
                            ${record.salesrep}
                        </td>
                        <td>
                            ${record.shipmethod}
                        </td>
                        <td>
                            ${record.partner}
                        </td>
                    </tr>
                    </table> -->
                    <table style="width: 100%; border: 0.5mm solid black; border-collapse: collapse;">
                        <tr>
                            <td>
                            Da DDT: ${record.custbody_xxns_numberddt}
                            <br /><br />
                            Data DDT: ${record.custbody_xxns_dataddt}
                            </td>
                        </tr>
                    </table>
                    <#if record.item?has_content>
                        <table class="itemtable" style="width: 100%; margin-top: 10px;">
                            <!-- start items -->
                            <#list record.item as item>
                                <#if item_index==0>
                                    <thead>
                                        <tr>
                                            <th colspan="5">
                                                ${item.item@label}
                                            </th>
                                            <th colspan="12">
                                                ${item.description@label}
                                            </th>
                                            <th colspan="3" align="center">
                                                ${item.quantity@label}
                                            </th>
                                            <th colspan="3" align="center">
                                                ${item.units@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.rate@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.amount@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.price@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.taxcode@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.taxrate1@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.grossamt@label}
                                            </th>
                                            <th colspan="4" align="right">
                                                ${item.custcol_xxns_cigname@label}
                                            </th>
                                        </tr>
                                    </thead>
                                </#if>
                                <tr>
                                    <td colspan="5"><span class="itemname">
                                            ${item.item}
                                        </span>
                                    </td>
                                    <#if item.quantity?string == "">
                                        <td colspan="46">${item.description}</td>
                                    <#else>
                                    <td colspan="12">
                                        ${item.description}
                                    </td>
                                    <td colspan="3" line-height="150%" align="center">
                                        ${item.quantity}
                                    </td>
                                    <td colspan="3" line-height="150%" align="center">
                                        ${item.units}
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.rate}
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.amount}
                                    </td>
                                    <td colspan="4" align="right">
                                        <#if item.price != ''>${item.price}
                                        <#else>Custom
                                        </#if>
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.taxcode}
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.taxrate1}
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.grossamt}
                                    </td>
                                    <td colspan="4" align="right">
                                        ${item.custcol_xxns_cigname}
                                    </td>
                                    </#if>
                                </tr>
                            </#list>
                            <!-- end items -->
                        </table>
                        <hr />
                    </#if>
                    <table class="total" style="width: 100%; margin-top: 10px;">
                        <tr>
                            <td colspan="4"></td>
                            <td align="right"><b>
                                    ${record.subtotal@label}
                                </b></td>
                            <td align="right">
                                ${record.subtotal}
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4"></td>
                            <td align="right"><b>
                                    ${record.discounttotal@label}
                                </b></td>
                            <td align="right">
                                ${record.discounttotal}
                            </td>
                        </tr>
                        
                        <tr>
                            <td colspan="4"></td>
                            <td align="right"><b>
                                    ${record.taxtotal@label} (${record.taxrate}%)</b></td>
                            <td align="right">
                                ${record.taxtotal}
                            </td>
                        </tr>
                        <tr class="totalrow">
                            <td background-color="#ffffff" colspan="4"></td>
                            <td align="right"><b>
                                    ${record.total@label}
                                </b></td>
                            <td align="right">
                                ${record.total}
                            </td>
                        </tr>
                    </table>

       <br /><br /><br /><br />             
                   <!--  Tabella con campi aggiuntivi  -->
    <table style="width: 100%;" class="campiextra" columns = "9">
        <tr>
            <td colspan="3">${record.custbody_xxns_aspettoesterioredeibeni@label}<br />
                ${record.custbody_xxns_aspettoesterioredeibeni}
            </td>
            <td colspan="3">${record.custbody_xxns_causaleditrasporto@label}<br />
                ${record.custbody_xxns_causaleditrasporto}</td>
            <td colspan="3">Pezzi Totali<br />
                <#setting number_format=",##0">
                </td>
        </tr>
        <tr>
            <td colspan="3">Trasporto a cura di</td>
            <td colspan="3">Vettori</td>
            <td colspan="3">Firma del vettore</td>
        </tr>
        <tr>
        <#setting number_format=",##0.00 €">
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