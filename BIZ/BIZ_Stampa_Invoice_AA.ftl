<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>

    <head>
        <#--  <#if .locale=="it_IT">
                <#assign l_piva="P.IVA">
                <#assign l_fis="C.F.">
                <#assign l_item = "Elementi">
                <#assign l_amount="Imponibile">
                <#assign l_taxcode = "Codice Imposta">
                <#assign l_amount_iva = "Importo IVA">
                <#assign l_gross_amount="Totale">
        <#else>
                <#assign l_piva="VAT REG">
                <#assign l_fis="F.C.">
                <#assign l_item = "Items">
                <#assign l_amount="Taxable income">
                <#assign l_taxcode = "Tax code">
                <#assign l_amount_iva = "VAT Amount">
                <#assign l_gross_amount="Total">
        </#if>  -->

<!-- Spezzo l'indirizzo per ottenere la variabile Country dalla quale poter effettuare le condizioni sulle etichette -->
        <#assign lines = record.billaddress?split("<br />")>
        <#list lines as line>      
            <#assign country = line>
        </#list>
        <#--  COUNTRY == >> ${country}  -->

        <#if country=="Italy">
                <#assign l_piva="P.IVA">
                <#assign l_fis="C.F.">
                <#assign l_item = "Elementi">
                <#assign l_amount="Imponibile">
                <#assign l_taxcode = "Codice Imposta">
                <#assign l_amount_iva = "Importo IVA">
                <#assign l_gross_amount="Totale">
                <#assign l_bank_details="COORDINATE BANCARIE">
                <#assign l_benefit="Beneficiario">
                <#assign l_bank="Banca">
                <#assign l_help="BISOGNO DI AIUTO?">
                <#assign l_help_descr="Se hai bisogno di aiuto o di qualsiasi chiarimento, non esitare a contattarci tramite administration@bizaway.com">
                <#assign l_imposta="Imposta">
                <#assign l_n_fattura="NUMERO FATTURA">
                <#assign l_d_emissione="DATA DI EMISSIONE">
                <#assign l_d_scadenza="DATA DI SCADENZA">
                <#assign l_profilo_fatt="PROFILO DI FATTURAZIONE">
                <#assign l_dest="DESTINATARIO">
                <#assign l_tot="TOTALE FATTURA">
                <#assign l_SUBtot="TOTALE IMPONIBILE">
                <#assign l_taxTot="TOTALE IMPOSTA">
                <#assign l_title="FATTURA">

        <#else>
                <#assign l_piva="VAT REG">
                <#assign l_fis="F.C.">
                <#assign l_item = "Items">
                <#assign l_amount="Taxable income">
                <#assign l_taxcode = "Tax code">
                <#assign l_amount_iva = "VAT Amount">
                <#assign l_gross_amount="Total">
                <#assign l_bank_details="BANK DETAILS">
                <#assign l_benefit="Beneficiary">
                <#assign l_bank="Bank">
                <#assign l_help="NEED HELP?">
                <#assign l_help_descr="If you need any help don't hesitate to contact us at administration@bizaway.com">
                <#assign l_n_fattura="INVOICE NUMBER">
                <#assign l_d_emissione="ISSUE DATE">
                <#assign l_d_scadenza="DUE DATE">
                <#assign l_profilo_fatt="INVOICE PROFILE">
                <#assign l_dest="RECIPIENT">
                <#assign l_tot="TOTAL INVOICE">
                <#assign l_SUBtot="SUB TOTAL">
                <#assign l_taxTot="TAX TOTAL">
                <#assign l_title="INVOICE">
                <#assign l_imposta="Tax">
        </#if>
        

        <!-- campo country nel customer nella sublist: country_initialvalue-->
        <link name="OpenSans" type="font" subtype="truetype" src="${nsfont.OpenSans_Regular}" src-bold="${nsfont.OpenSans_Bold}" src-italic="${nsfont.OpenSans_Italic}" src-bolditalic="${nsfont.OpenSans_BoldItalic}" bytes="2" />
        <#if .locale=="zh_CN">
            <link name="OpenSansCJKsc" type="font" subtype="opentype" src="${nsfont.OpenSansCJKsc_Regular}" src-bold="${nsfont.OpenSansCJKsc_Bold}" bytes="2" />
            <#elseif .locale=="zh_TW">
                <link name="OpenSansCJKtc" type="font" subtype="opentype" src="${nsfont.OpenSansCJKtc_Regular}" src-bold="${nsfont.OpenSansCJKtc_Bold}" bytes="2" />
                <#elseif .locale=="ja_JP">
                    <link name="OpenSansCJKjp" type="font" subtype="opentype" src="${nsfont.OpenSansCJKjp_Regular}" src-bold="${nsfont.OpenSansCJKjp_Bold}" bytes="2" />
                    <#elseif .locale=="ko_KR">
                        <link name="OpenSansCJKkr" type="font" subtype="opentype" src="${nsfont.OpenSansCJKkr_Regular}" src-bold="${nsfont.OpenSansCJKkr_Bold}" bytes="2" />
                        <#elseif .locale=="th_TH">
                            <link name="OpenSansThai" type="font" subtype="opentype" src="${nsfont.OpenSansThai_Regular}" src-bold="${nsfont.OpenSansThai_Bold}" bytes="2" />
        </#if>
        <macrolist>
            <macro id="nlheader">
                <table class="header" style="width: 100%;  margin-bottom: 20px; line-height: 1.5;">
                    <tr>
                        <td rowspan="3" style="line-height: 10;">
                            <#if subsidiary.logo?length !=0>
                                ${subsidiary.logo}
                            </#if> <span style="font-size:9px;"><br />
                            <#assign main_address_arr = subsidiary.mainaddress_text?split("<br>")>
                                <#--  ${subsidiary.mainaddress_text}  -->
                                <b>${subsidiary.addressee}</b>
                                <br />
                                ${subsidiary.addr1} 
                                ${subsidiary.city}
                                ${subsidiary.state}
                                ${subsidiary.zip} 
                                ${subsidiary.country}
                                <br />
                                <b>
                                    VAT Number:</b>&nbsp;${subsidiary.federalidnumber}
                                <br />
                                <#--  <b>
                                    ${l_fis}:</b>&nbsp;${subsidiary.custrecord_emea_company_reg_num}
                                <br />  -->
                            </span>
                        </td>
                        <td align="right"><span class="title">
                                ${l_title}
                            </span></td>
                    </tr>
                    <tr>
                        <td align="right"><span class="number">
                        <#if record.entity.custentity_xxns_customer_currency?? && record.entity.custentity_xxns_customer_currency !='' >
                            N° ${record.externalid}
                        <#else>
                            #${record.tranid}
                        </#if>
                        </span></td>
                    </tr>
                    <#-- <tr>
                        <td align="right">
                            ${record.trandate}
                        </td>
                        </tr> -->
                </table>
            </macro>
            <macro id="nlfooter">
                <table class="footer" style="width: 100%;">
                    <tr>
                    <#if country=="Italy">
                        <td colspan="6">
                            <p style="color: #808080; opacity: 0.7;">Copia di cortesia. Fattura/nota di credito elettronica emessa ai sensi dell'art. 1 D.Lgs 127/2015. Il documento originale sarà a disposizione alternativamente: presso il codice destinatario o indirizzo PEC comunicatoci ovvero nell'area riservata del sito web dell'Agenzia delle Entrate.</p>                            <#--  <barcode codetype="code128" showtext="true" value="${record.tranid}" />  -->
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
        <style type="text/css">
        * {
            <#if .locale=="zh_CN">font-family: OpenSans, OpenSansCJKsc, sans-serif;
            <#elseif .locale=="zh_TW">font-family: OpenSans, OpenSansCJKtc, sans-serif;
            <#elseif .locale=="ja_JP">font-family: OpenSans, OpenSansCJKjp, sans-serif;
            <#elseif .locale=="ko_KR">font-family: OpenSans, OpenSansCJKkr, sans-serif;
            <#elseif .locale=="th_TH">font-family: OpenSans, OpenSansThai, sans-serif;
            <#else>font-family: OpenSans, sans-serif;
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
            <#--  background-color: #e3e3e3;  -->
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
        </style>
    </head>

    <body header="nlheader" header-height="10%" footer="nlfooter" footer-height="20pt" padding="0.5in 0.5in 0.5in 0.5in" size="Letter">
    <#if record.entity.custentity_xxns_cust_exch_rate?? && record.entity.custentity_xxns_cust_exch_rate != 0>
        <#assign tasso_cambio = record.entity.custentity_xxns_cust_exch_rate>
    <#else>
        <#assign tasso_cambio = record.custbody_tasso_cambio>
    </#if>
    <#--  <p>Currency :---- ${currencyrate.transactioncurrency} ----</p>  -->
        <table style="width: 100%; padding-top: 40;">
            <tr>
                <td class="addressheader" colspan="3"><b>
                        <b>
                            ${l_n_fattura}:</b>
                            <#if record.entity.custentity_xxns_customer_currency?? && record.entity.custentity_xxns_customer_currency !='' >
                            ${record.externalid}
                        <#else>
                            #${record.tranid}
                        </#if>
                        <#--  ${record.tranid}  -->
                    </b>
                </td>
                <td class="addressheader" colspan="3" style="padding-left: 25px;">
                    <b>
                        ${l_profilo_fatt}
                    </b>: ${record.entity.companyname}
                </td>
                <#-- <td class="totalboxtop" colspan="5"><b>
                        ${record.total@label?upper_case}
                    </b></td> -->
            </tr>
            <tr>
                <td class="addressheader" colspan="3">
                    <b>
                        ${l_d_emissione}:</b>
                    ${record.trandate}
                </td>
                <td class="addressheader" colspan="3" style="padding-left: 25px;">
                    <b>
                        ${l_dest}
                    </b>
                </td>
                <#-- <td align="right" class="totalboxmid" colspan="5">
                    ${record.total}
                    </td> -->
            </tr>
            <tr>
                <td class="addressheader" colspan="3" rowspan="2"><b>
                        ${l_d_scadenza}:</b>
                    ${record.duedate}
                </td>
                <td class="addressheader" colspan="3" rowspan="2" style="padding-left: 25px;">
                    ${record.billaddress}
                    <br />
                    <#if (record.custbody_nexil_vat_reg_number)?? && record.custbody_nexil_vat_reg_number!=''>
                        VAT Number: ${record.custbody_nexil_vat_reg_number}
                        <br />
                        <#else> FC: ${record.custbody_nexil_fiscal_code}
                            <br />
                    </#if>
                </td>
            </tr>
        </table>

<#--  <#assign addressLines = ("Abi Global Health Limited\n1ST FLOOR 9 EXCHANGE PLACE I.F.S.C.\nDublin Dublin 1 D01N4X6\nIreland")?split("\n")>
 ADDRESS ==>> ${addressLines[0]}  -->

        <#-- <table class="body" style="width: 100%; margin-top: 10px;">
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
                    <p style="text-align: left;">
                        ${record.salesrep@label}
                    </p>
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
                    ${record.partner}
                </td>
            </tr>
            </table> -->
            <#if record.item?has_content>
                 <#if record.entity.custentity_xxns_iso_code?? && record.entity.custentity_xxns_iso_code != "">
                                    <#setting number_format=",##0.00 ${record.entity.custentity_xxns_iso_code}">
                                <#else>
                                    <#setting number_format=",##0.0 0€">
                                </#if><#setting locale="it_IT">
                <#if tasso_cambio != 1 && tasso_cambio != 0>
                    <#assign subtotal_calc = 0>
                    <#assign total_calc = 0>
                    <#assign taxtotal_calc = 0>
                </#if>
                <table class="itemtable" style="width: 100%; margin-top: 10px;">
                    <!-- start items -->
                    <#assign sorted_items = record.item?sort_by("taxcode")?reverse>
                    <#list sorted_items as item>
                        <#if item_index==0>
                            <thead>
                                <tr style="border-bottom: 1px solid black;">
                                    <#-- <th align="center" colspan="3" style="width: 79px; height: 1px;">
                                        ${item.quantity@label}
                                        </th> -->
                                        <#--  <#assign l_item = "Items">
                                                <#assign l_amount="Taxable income">
                                                <#assign l_taxcode = "Tax code">
                                                <#assign l_amount_iva = "VAT Amount">
                                                <#assign l_gross_amount="Total">  -->
                                        <th colspan="9" style="width: 224px; height: 1px;">
                                            <#--  ${item.description@label}  --> ${l_item}
                                        </th>
                                        <th align="right" colspan="4" style="width: 109px; height: 1px;">
                                            <#--  ${item.amount@label}  --> ${l_amount}
                                        </th>
                                        <th style="width: 100px; height: 1px; text-align: center;" colspan="2">
                                            <p style="text-align: left;">
                                                <#--  ${item.taxcode@label}  --> ${l_taxcode}
                                            </p>
                                        </th>
                                        <th style="width: 82px; height: 1px; text-align: center;">
                                                <#--  ${item.tax1amt@label}  --> ${l_amount_iva}
                                        </th>
                                        <th align="right" colspan="4" style="width: 63px; height: 1px;">
                                            <#--  ${item.grossamt@label}  --> ${l_gross_amount}
                                        </th>
                                </tr>
                            </thead>
                        </#if>
                        <tr style="border-bottom: 1px solid black;">
                            <#if tasso_cambio != 1 && tasso_cambio != 0>
                                <#assign subtotal_calc += (item.amount*tasso_cambio)>
                                <#assign total_calc += (item.grossamt*tasso_cambio)>
                                <#assign taxtotal_calc += (item.tax1amt*tasso_cambio)>
                            </#if>
                                <td colspan="9" style="width: 224px;"><span style="font-size:10px;">
                                        ${item.description}
                                    </span></td>
                                <td align="right" colspan="4" style="width: 109px;"><span style="font-size:10px;">
                                         <#if tasso_cambio != 0>${item.amount*tasso_cambio}
                                         <#else>${item.amount}
                                         </#if>
                                    </span></td>
                                <td  style="width: 100px; text-align: center;" colspan="2">
                                    <span style="font-size:10px;">
                                        <#if item.custcol_xxns_descrizione_iva != ''>
                                            ${item.custcol_xxns_descrizione_iva}
                                        <#else>
                                            ${item.taxcode}
                                        </#if>
                                    </span>
                                </td>
                                <td  style="width: 82px; text-align: center;"><span style="font-size:10px;">
                                         <#if tasso_cambio != 0>${item.tax1amt*tasso_cambio}
                                         <#else>${item.tax1amt}
                                         </#if>
                                    </span></td>
                                <td align="right" colspan="4" style="width: 63px;"><span style="font-size:10px;">
                                        <#if tasso_cambio != 0>${item.grossamt*tasso_cambio}
                                        <#else>${item.grossamt}
                                         </#if>
                                    </span></td>
                        </tr>
                    </#list><!-- end items -->
                </table>
                <#macro m_somma_per_tax_code items groupField>
                    <#local sum=0>
                    <#local amount_sum=0>
                    <#local q_sum=0>
                    <#local tax_sum=0>
                    <table align="right" style="width: 100%; text-align: right;">
                    <#local sortedItems=items?sort_by(groupField)>
                    <#local groupStart=0>
                    <#list sortedItems as item>
                        <#-- Get the field value dynamically using groupField -->
                        <#local fieldValue = item[groupField]>
                        <#if fieldValue!=''>
                        <!-- Se ha un solo elemento -->
                        <#if item?is_first && item?is_last>
                            <#if tasso_cambio != 0>
                                <#local sum +=(item.amount*tasso_cambio)>
                                <#local amount_sum=q_sum*(item.rate*tasso_cambio)>
                                <#local tax_sum+=(item.tax1amt*tasso_cambio)>
                            <#else>
                                <#local sum +=(item.amount)>
                                <#local amount_sum=q_sum*(item.rate)>
                                <#local tax_sum+=(item.tax1amt)>
                            </#if>
                            <#local q_sum +=item.quantity>
                            <tr style="line-height: 100%; font-size: 9px;">
                            <td  colspan="18" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
                                <p style="text-align: right; align: right;"><br /></p><p style="text-align: right; align: right;"> <#if item.custcol_xxns_descrizione_iva!= ''>    ${item.custcol_xxns_descrizione_iva}
                                        <#else>
                                             ${fieldValue}
                                        </#if> <#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if></p>
                            </td>
                            <td align="right" colspan="6" style="text-align: right;"><p style="text-align: right; align: right;">${l_amount}<br /></p><p style="text-align: right; align: right;">${l_imposta}</p></td>
                            <td align="right" colspan="4" style="text-align: right;">
                                 <#if record.entity.custentity_xxns_iso_code?? && record.entity.custentity_xxns_iso_code != "">
                                    <#setting number_format=",##0.00 ${record.entity.custentity_xxns_iso_code}">
                                <#else>
                                    <#setting number_format=",##0.0 0€">
                                </#if><#setting locale="it_IT">
                                <p style="text-align: right; align: right;">${sum}</p><p style="text-align: right; align: right;">${tax_sum}</p>
                            </td>
                            </tr><tr><td colspan="28"><hr style="margin: 0; border-top: 1px solid black;"></hr></td></tr>
                        <!-- Se cambio gruppo e non è l'ultimo -->
                        <#elseif !item?is_last && sortedItems[item_index+1][groupField] !=fieldValue>
                            <#if tasso_cambio != 0>
                                <#local sum +=(item.amount*tasso_cambio)>
                                <#local amount_sum=q_sum*(item.rate*tasso_cambio)>
                                <#local tax_sum+=(item.tax1amt*tasso_cambio)>
                            <#else>
                                <#local sum +=(item.amount)>
                                <#local amount_sum=q_sum*(item.rate)>
                                <#local tax_sum+=(item.tax1amt)>
                            </#if>
                            <#local q_sum +=item.quantity>
                            <tr style="line-height: 100%; font-size: 9px;">
                            <td  colspan="18" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
                                <p style="text-align: right; align: right;"><br /></p><p style="text-align: right; align: right;"> <#if item.custcol_xxns_descrizione_iva!= ''>    ${item.custcol_xxns_descrizione_iva}
                                        <#else>
                                             ${fieldValue}
                                        </#if><#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if></p>
                            </td>
                            <td align="right" colspan="6" style="text-align: right;"><p style="text-align: right; align: right;">${l_amount}<br /></p><p style="text-align: right; align: right;">${l_imposta}</p></td>
                            <td align="right" colspan="4" style="text-align: right;">
                                <#if record.entity.custentity_xxns_iso_code?? && record.entity.custentity_xxns_iso_code != "">
                                
                                    <#setting number_format=",##0.00 ${record.entity.custentity_xxns_iso_code}">
                                <#else>
                                
                                    <#setting number_format=",##0.0 0€">
                                </#if>
                                <#setting locale="it_IT">
                                <p style="text-align: right; align: right;">${sum}</p><p style="text-align: right; align: right;">${tax_sum}</p>
                            </td>
                            </tr><tr><td colspan="28"><hr style="margin: 0; border-top: 1px solid black;"></hr></td></tr>
                            <#local sum=0>
                            <#local q_sum=0>
                            <#local amount_sum=0>
                            <#local tax_sum=0>
                        <!-- Se non cambio gruppo e non è l'ultimo -->
                        <#elseif !item?is_last && sortedItems[item_index+1][groupField]==fieldValue>
                            <#if tasso_cambio != 0>
                                <#local sum +=(item.amount*tasso_cambio)>
                                <#local tax_sum+=(item.tax1amt*tasso_cambio)>
                                <#local amount_sum=q_sum*(item.rate*tasso_cambio)>
                            <#else>
                                <#local sum +=(item.amount)>
                                <#local tax_sum+=(item.tax1amt)>
                                <#local amount_sum=q_sum*(item.rate)>
                            </#if>
                            
                            <#if q_sum??><#local q_sum +=item.quantity></#if>
                        <!-- Se non cambio gruppo ed è l'ultimo -->
                        <#elseif item?is_last && sortedItems[item_index-1][groupField]==fieldValue>
                            <#if tasso_cambio != 0>
                                <#local sum +=(item.amount*tasso_cambio)>
                                <#local tax_sum+=(item.tax1amt*tasso_cambio)>
                                <#local amount_sum=q_sum*(item.rate*tasso_cambio)>
                            <#else>
                                <#local sum +=(item.amount)>
                                <#local tax_sum+=(item.tax1amt)>
                                <#local amount_sum=q_sum*(item.rate)>
                            </#if>
                            <#local q_sum +=item.quantity>
                            
                            <tr style="line-height: 100%; font-size: 9px;">
                            <td  colspan="18" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
                                <p style="text-align: right; align: right;"><br /></p><p style="text-align: right; align: right;"> <#if item.custcol_xxns_descrizione_iva!= ''>    ${item.custcol_xxns_descrizione_iva}
                                        <#else>
                                             ${fieldValue}
                                        </#if> <#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if></p>
                            </td>
                            <td align="right" colspan="6" style="text-align: right;"><p style="text-align: right; align: right;">${l_amount}<br /></p><p style="text-align: right; align: right;">${l_imposta}</p></td>
                            <td align="right" colspan="4" style="text-align: right;">
                                 <#if record.entity.custentity_xxns_iso_code?? && record.entity.custentity_xxns_iso_code != "">
                                    <#setting number_format=",##0.00 ${record.entity.custentity_xxns_iso_code}">
                                <#else>
                                    <#setting number_format=",##0.0 0€">
                                </#if><#setting locale="it_IT">
                                <p style="text-align: right; align: right;">${sum}</p><p style="text-align: right; align: right;">${tax_sum}</p>
                            </td>
                            </tr><tr><td colspan="28"><hr style="margin: 0; border-top: 1px solid black;"></hr></td></tr>
                        <!-- Se cambio gruppo ed è l'ultimo -->
                        <#elseif item?is_last && sortedItems[item_index-1][groupField] !=fieldValue>
                            <#if tasso_cambio != 0>
                                <#local sum +=(item.amount*tasso_cambio)>
                                <#local tax_sum+=(item.tax1amt*tasso_cambio)>
                                <#local amount_sum=q_sum*(item.rate*tasso_cambio)>
                            <#else>
                                <#local sum +=(item.amount)>
                                <#local tax_sum+=(item.tax1amt)>
                                <#local amount_sum=q_sum*(item.rate)>
                            </#if>
                            <#local q_sum=item.quantity>
                            <tr style="line-height: 100%; font-size: 9px;">
                            <td  colspan="18" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
                                <p style="text-align: right; align: right;"><br /></p><p style="text-align: right; align: right;"> <#if item.custcol_xxns_descrizione_iva!= ''>    ${item.custcol_xxns_descrizione_iva}
                                        <#else>
                                             ${fieldValue}
                                        </#if><#if sum != 0> <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)</#if></p>
                            </td>
                            <td align="right" colspan="6" style="text-align: right;"><p style="text-align: right; align: right;">${l_amount}<br /></p><p style="text-align: right; align: right;">${l_imposta}</p></td>
                            <td align="right" colspan="4" style="text-align: right;">
                                 <#if record.entity.custentity_xxns_iso_code?? && record.entity.custentity_xxns_iso_code != "">
                                    <#setting number_format=",##0.00 ${record.entity.custentity_xxns_iso_code}">
                                <#else>
                                    <#setting number_format=",##0.0 0€">
                                </#if><#setting locale="it_IT">
                                <p style="text-align: right; align: right;">${sum}</p><p style="text-align: right; align: right;">${tax_sum}</p>
                            </td>
                            </tr><tr><td colspan="28"><hr style="margin: 0; border-top: 1px solid black;"></hr></td></tr>
                        </#if>
                        </#if>
                    </#list>
                    </table>
                </#macro>


                <br />
                <!-- Come lanciarla -->
                <@m_somma_per_tax_code record.item 'taxcode';/>
                <span style="font-size:10px;">
                    <#if record.custbody_nexil_numb_ftxref?contains(" PA ")> 
                        <strong> Questa fattura applica lo &quot;Split Payment&quot;, pertanto l&#39;IVA deve essere versata dall&#39;Ente pubblico ai sensi dell&#39;art. 17-ter, DPR n. 633/72.</strong> 
                    </#if>
                    <#--  <#if record.billcountry == 'IT'> 
                        Documento privo di valenza fiscale ai sensi dell&#39;art. 21 Dpr 633/72. L&#39;originale &egrave; disponibile all&#39;indirizzo telematico da Lei fornito oppure nella Sua area riservata dell&#39;Agenzia delle Entrate.
                    </#if>  -->
                    </span>
                        <#--  <table border=" 0" cellpadding="1" cellspacing="1" style="width:100%;">
                            <tr>
                                <td style="width: 398px;">
                                    <table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
                                        <tr>
                                            <td><span style="font-size:11px;">Modalit&agrave; di Pagamento / Payment Method</span></td>
                                            <td><span style="font-size:11px;">
                                                    ${record.custbody_nexil_payment_method}
                                                </span></td>
                                        </tr>
                                        <tr>
                                            <td><span style="font-size:11px;">IBAN</span></td>
                                            <td><span style="font-size:11px;">
                                                    ${record.custbody3}
                                                </span></td>
                                        </tr>
                                        <tr>
                                            <td><span style="font-size:11px;">Intestatario / Account Holder</span></td>
                                            <td><span style="font-size:11px;">
                                                    ${record.subsidiary}
                                                </span></td>
                                        </tr>
                                        <tr>
                                            <td><span style="font-size:11px;">Banca / Bank</span></td>
                                            <td><span style="font-size:11px;">
                                                    ${record.custbody_nexil_ep_sale_companybank}
                                                </span></td>
                                        </tr>
                                        <tr>
                                            <td><span style="font-size:11px;">FILIALE/BRANCH</span></td>
                                            <td><span style="font-size:11px;">
                                                    ${record.custbody4}
                                                </span></td>
                                        </tr>
                                    </table>
                                </td>
                            </tr>
                        </table>  -->
                    </#if>
                    <table class="total" style="width: 100%;">
                        <tr>
                            <td colspan="2"></td>
                            <td style="text-align: right; align: right; "><b>${l_SUBtot}</b></td>
                            <td style="text-align: right; align: right; ">
                            <#if tasso_cambio != 1 && tasso_cambio != 0>
                                ${subtotal_calc}
                            <#else>
                                ${record.subtotal}
                            </#if>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2"></td>
                            <td style="text-align: right; align: right; "><b>${l_taxTot}</b></td>
                            <td style="text-align: right; align: right; ">
                            <#if tasso_cambio != 1 && tasso_cambio != 0>
                                ${taxtotal_calc}
                            <#else>
                                ${record.taxtotal}
                            </#if>
                            </td>
                        </tr>
                        <tr>
                            <td background-color="#ffffff" colspan="2"></td>
                            <td style="text-align: right; align: right; "><b>${l_tot}</b></td>
                            <td style="text-align: right; align: right; ">
                            <#if tasso_cambio != 1 && tasso_cambio != 0>
                                ${total_calc}
                            <#else>
                                ${record.total}
                            </#if>
                            </td>
                        </tr>
                        <#if record.custbody_nexil_numb_ftxref?contains(" PA ")>
	                        <tr class=" totalrow">
                                <td background-color="#ffffff" colspan="2"></td>
                                <td style="text-align: right; align: right; "><b>Tot pay amount</b></td>
                                <td style="text-align: right; align: right; ">
                                <#if tasso_cambio != 1 && tasso_cambio != 0>
                                    ${subtotal_calc}
                                <#else>
                                    ${record.subtotal}
                                </#if>
                                </td>
                            </tr>
                        </#if>
                    </table>
                    <table style=" width: 100%; padding-top: 40;">
                        <tr>
                            <td class="addressheader" colspan="3">
                                    <b>${l_bank_details}</b><br />
                                    <span style="font-size:11px;">${l_benefit}: ${record.subsidiary}</span><br />
                                    <span style="font-size:11px;">IBAN: ${record.custbody3}</span><br />
                                    <span style="font-size:11px;">${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_swift@label}: ${record.custbody_nexil_ep_sale_companybank.custrecord_nexil_ep_cb_swift}</span><br />
                                    <span style="font-size:11px;">${l_bank}: ${record.custbody_nexil_ep_sale_companybank}</span>
                            </td>
                            <td class="addressheader" colspan="2" align="right">
                                <b>${l_help}</b><br />
                                 ${l_help_descr}
                            </td>
                        </tr>
                        </table>
    </body>
</pdf>