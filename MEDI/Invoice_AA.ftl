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
                <table class="header" style="width: 100%; background-color:#A3D9B0; padding-top: 10px; padding-bottom: 10px;">
                    <tr>
                        <td rowspan="3">
                            <#if subsidiary.logo?length !=0>
                                <@filecabinet nstype="image" style="float: left; margin: 7px" src="${subsidiary.logo}" />
                            </#if>
                        </td>
                        <td>
                            <span class="nameandaddress">
                                <b>
                                    ${subsidiary.name}
                                </b>
                            </span><br />
                            <span class="nameandaddress">
                                <!-- Spezzo l'indirizzo in modo da escludere il nome che viene già inserito nella variabile precedente -->
                                <#assign lines=subsidiary.mainaddress_text?split("<br />")>
                                <#list lines as line>
                                    <#if line?length !=0 && line_index !=0>
                                        ${line}
                                        <#if line_has_next>,</#if><br />
                                    </#if>
                                </#list>
                                <#-- ${subsidiary.mainaddress_text} -->
                            </span>
                        </td>
                        <#-- <td align="right"><span class="title">
                                ${record@title}
                            </span></td> -->
                    </tr>
                    <#-- <tr>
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
        </style>
    </head>

    <body header="nlheader" header-height="10%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
        <#-- <img src="https://9109216-sb1.app.netsuite.com/core/media/media.nl?id=9015&c=9109216_SB1&h=5v9Rt0EbQkCm8V5pQ_xfLl-gO0N264s-ujfiftdoTCnwV-S6&fcts=20250404015212&whence=" style="height: 10px; width: 10px;"></img>
            <img src="https://9109216-sb1.app.netsuite.com/core/media/media.nl?id=9014&c=9109216_SB1&h=h7k2u0ppiWejCkt9r-1U6WYepBC_Ejz3gXiTFPwNtvgY-PmQ&fcts=20250404015202&whence=" style="height: 10px; width: 10px;"></img>
            <img src="${record.custitem_atlas_item_image@url}" style="height: 20px; width: 30px;"></img> -->
            <#-- <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" /> -->
            <table class="invoice-table" corner-radius="15px" style="float: left; width: 400px; height: 215px; margin-right: 5px;">
                <!-- Prima riga: una sola colonna -->
                <tr>
                    <td style="border-right: none; text-align: center;" colspan="4" align="center">
                        <b>Invoice</b>
                    </td>
                </tr>
                <!-- Seconda riga: 4 colonne della stessa dimensione -->
                <tr>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Numero Documento<#else>Invoice No.</#if>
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
                            <#if .locale=="it_IT">Tipo Fattura<#else>Invoice Type</#if>
                        </p>
                        ${record.custbody_nexil_numb_flowref}
                    </td>
                    <td colspan="2" style="border-right: none">
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Partita I.V.A.<#else>VAT Number</#if>
                        </p>
                        ${record.custbody_nexil_vat_reg_number}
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
                        ${record.createdfrom.custbody_nexil_yourref}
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
                            ${record.custbody_nexil_payment_method}
                            <#else>
                                <#if record.custbody_nexil_payment_method=="Bonifico Anticipato">Advanced Transfer<#else>
                                        ${record.custbody_nexil_payment_method}
                                </#if>
                        </#if>
                    </td>
                    <td>
                        <p style="font-size:6pt; padding-bottom:-8px">
                            <#if .locale=="it_IT">Vettore<#else>Shipping Carrier</#if>
                        </p>
                        <#if record.finchrg=="F">
                            <#if record.carrier !='ups'>
                                ${record.custbodyxxns_shippingcarrierseveralups}
                                <#else>UPS
                            </#if>
                        </#if>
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
                            Swift Code: ${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_swift}&nbsp;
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
            <#-- <table style="width: 100%; margin-top: 10px;">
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
                <div style="clear: both;">&nbsp;</div>
                <br /><br />

                <#--  <table class="body" style="width: 100%; margin-top: 10px;">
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
                </table>  -->

                <#if record.item?has_content>
  <#if record.finchrg == "F">
    <table class="itemtable" style="width: 100%; margin-top: 10px;">
        <thead>
        <tr>
            <th colspan="3"><#if .locale == "it_IT">Articolo<#else>Item</#if></th>
            <th colspan="3"><#if .locale == "it_IT">Descrizione<#else>Description</#if></th>
            <th colspan="3"><#if .locale == "it_IT">EAN<#else>EAN</#if></th>
            <#if record.billcountry != "IT"><th colspan="3"><#if .locale == "it_IT">HS Code<#else>HS Code</#if></th></#if>
            <th colspan="2"><#if .locale == "it_IT">Mt<#else>Mt</#if></th>
            <#if record.billcountry != "IT"><th><#if .locale == "it_IT">Tit.<#else>Tit.</#if></th></#if>
            <th><#if .locale == "it_IT">Pz<#else>Pcs</#if></th>
            <th colspan="2"><#if .locale == "it_IT">Peso Tot.<#else>Weight</#if></th>
            <#if record.billcountry == "IT"><th colspan="2"><#if .locale == "it_IT">RRP<#else>RRP</#if></th></#if>
            <#if record.billcountry == "IT"><th colspan="3"><#if .locale == "it_IT">Sconto<#else>Discount</#if></th></#if>
            <th colspan="2"><#if .locale == "it_IT">Prezzo<#else>Price</#if></th>
            <th colspan="2"><#if .locale == "it_IT">Totale<#else>Total</#if></th>
        </tr>
        </thead>
        <#assign pieces = 0>
        <#assign total = 0>
        <#list record.item as item>
            <#if item.itemtype != "Group" && item.itemtype != "EndGroup">
              <#assign pieces = pieces + item.quantity>
              <#assign total = total + item.amount>
              <#--  <#assign weight = item.quantity*item.custcolxxns__grossweight>  -->
            <tr>
                <td colspan="3">
                      ${item.item}
                      <#if item.custcol_scm_customerpartnumber?length != 0><br/><span style="font-size: 7pt">(${item.custcol_scm_customerpartnumber})</span></#if>
                </td>
                <td colspan="3"><#if .locale == "it_IT">${item.description}<#else>${item.custcolxxns__displayitemnameeng}</#if></td>
                <td colspan="3">${item.custcolxxns_upc_code}</td>
                <#if record.billcountry != "IT"><td colspan="3">${item.custcolxxns_codicedoganale}</td></#if>
                <td colspan="2">${item.custcolxxns__metal}</td>
                <#if record.billcountry != "IT"><td>${item.custcolxxns__title}</td></#if>
                <td>${item.quantity}</td>
                <#--  <td colspan="2">${weight?string('0.##')}</td>  -->
                <#if record.billcountry == "IT"><td colspan="2"><#if .locale == "it_IT">${item.custcol_item_base_price}<#else>${item.custcol_item_base_price}</#if></td></#if>
                <#if record.billcountry == "IT"><td colspan="3"><#if item.price != "Base Price">${item.price}</#if></td></#if>
                <td colspan="2"><#if item.rate gt 0>${item.rate}<#else>${record.custbody_alf_currency_symbol} 0.00</#if></td>
                <td colspan="2"><#if item.amount gt 0>${item.amount}<#else>${record.custbody_alf_currency_symbol} 0.00</#if></td>
            </tr>
           </#if>
        </#list>
             <#--  <#if record.shippingcost gt 0>
             <#assign total = total + record.shippingcost>
             <tr>
                <td colspan="3">
                      <#if .locale == "it_IT">Spese di Spedizione<#else>Shipping Cost</#if>
                </td>
                <td colspan="3"><#if record.carrier == "ups">${record.shipmethod}<#else>${record.custbodyxxns_shippingmethod_no_ups}</#if></td>
                <td colspan="3">&nbsp;</td>
                <#if record.billcountry != "IT"><td colspan="3">&nbsp;</td></#if>
                <td colspan="2">&nbsp;</td>
                <#if record.billcountry != "IT"><td>&nbsp;</td></#if>
                <td>&nbsp;</td>
                <#if record.billcountry == "IT"><td colspan="2">&nbsp;</td></#if>
                <#if record.billcountry == "IT"><td colspan="3">&nbsp;</td></#if>
                <td colspan="2">${record.shippingcost}</td>
                <td colspan="2">${record.shippingcost}</td>
            </tr>
            </#if>  -->
        <tr style="border-top: 1px solid black; border-bottom: 1px solid black; font-size: 10pt;">
            <td align="right" <#if record.billcountry == "IT">colspan="11"<#else>colspan="15"</#if>><b><#if .locale == "it_IT">Totale Imponibile<#else>Subtotal</#if>:</b></td>
            <td>${pieces}</td>
            <td <#if record.billcountry == "IT">colspan="8"<#else>colspan="3"</#if>>&nbsp;</td>
            <td align="right" colspan="3">${record.custbody_alf_currency_symbol} ${total?string('0.00')}</td>
         </tr>
    </table>
  <#else>
  <table class="itemtable" style="width: 100%; margin-top: 10px;">
        <thead>
        <tr>
            <th colspan="2"><#if .locale == "it_IT">Articolo<#else>Item</#if></th>
            <th colspan="3"><#if .locale == "it_IT">Descrizione<#else>Description</#if></th>
            <th colspan="7"><#if .locale == "it_IT">Dettagli<#else>Details</#if></th>
            <th colspan="2"><#if .locale == "it_IT">Totale<#else>Total</#if></th>
        </tr>
        </thead>
        <#assign pieces = 0>
        <#assign total = 0>
        <#list record.item as item>
            <#if item.itemtype != "Group" && item.itemtype != "EndGroup">
              <#assign pieces = pieces + item.quantity>
              <#assign total = total + item.amount>
              <#--  <#assign weight = item.quantity*item.custcolxxns__grossweight>  -->
            <tr>
                <td colspan="2">
                      ${item.item}
                      <#if item.custcol_scm_customerpartnumber?length != 0><br/><span style="font-size: 7pt">(${item.custcol_scm_customerpartnumber})</span></#if>
                </td>
                <td colspan="3">
					<#if record.finchrg == "T">
					<#if .locale == "it_IT">Interessi Legali Moratori<#else>Finance Charge</#if>
				  <#else>
				  </#if>
				</td>
                <td colspan="7">
					  ${item.description}
				</td>
                <td align="right" colspan="2"><#if item.amount gt 0>${item.amount}<#else>${record.custbody_alf_currency_symbol} 0.00</#if></td>
            </tr>
           </#if>
        </#list>
        <tr style="border-top: 1px solid black; border-bottom: 1px solid black; font-size: 10pt;">
            <td align="right" colspan="12"><b><#if .locale == "it_IT">Totale Imponibile<#else>Subtotal</#if>:</b></td>
            <td align="right" colspan="2">${record.custbody_alf_currency_symbol} ${total?string('0.00')}</td>
         </tr>
    </table>
    </#if>
</#if>

                <#if record.item?has_content>
                    <table class="itemtable" style="width: 100%; margin-top: 10px;">
                        <!-- start items -->
                        <#list record.item as item>
                            <#if item_index==0>
                                <thead>
                                    <tr>
                                        <th colspan="3" align="center">
                                            ${item.quantity@label}
                                        </th>
                                        <th colspan="12">
                                            ${item.item@label}
                                        </th>
                                        <th colspan="3">
                                            ${item.options@label}
                                        </th>
                                        <th colspan="4" align="right">
                                            ${item.rate@label}
                                        </th>
                                        <th colspan="4" align="right">
                                            ${item.amount@label}
                                        </th>
                                    </tr>
                                </thead>
                            </#if>
                            <tr>
                                <td colspan="3" line-height="150%" align="center">
                                    ${item.quantity}
                                </td>
                                <td colspan="12"><span class="itemname">
                                        ${item.item}
                                    </span><br />
                                    ${item.description}
                                </td>
                                <td colspan="3">
                                    ${item.options}
                                </td>
                                <td colspan="4" align="right">
                                    ${item.rate}
                                </td>
                                <td colspan="4" align="right">
                                    ${item.amount}
                                </td>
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
     <p>${record.memo@label}</p>
     <p>${record.memo}</p>
    </body>
</pdf>