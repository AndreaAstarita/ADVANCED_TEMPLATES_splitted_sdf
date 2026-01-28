<pdf>

    <head>
        <style>
        * {
            font-family: sans-serif;
        }

        .labelTitolo {
            color: white;
            padding: 5px;
            background-color: rgb(54, 122, 190);
            text-transform: uppercase;
            font-size: 13px;
        }

        #labelIntestazioneInfoRight td {
            padding: 5px;
            text-align: right;
            color: white;
            background-color: rgb(190, 190, 190);
            vertical-align: middle;
            font-size: 12px;
        }

        #labelIntestazioneInfoRight p {
            font-size: 11px;
        }

        .labelContentInfo {
            padding: 5px;
            text-align: right;
            background-color: rgb(239, 239, 239);
            vertical-align: middle;
        }

        .labelContentInfo p {
            font-size: 12px;
        }

        .labelIntestazioneInfoLeft td {
            padding: 5px;
            text-align: left;
            color: white;
            background-color: rgb(190, 190, 190);
            vertical-align: middle;
        }

        .labelIntestazioneInfoLeft p {
            font-size: 12px;
        }

        .labelIntestazioneDocumenti {
            padding: 5px;
            text-align: left;
            color: white;
            background-color: rgb(190, 190, 190);
        }

        .labelIntestazioneDocumenti p {
            font-size: 10px;
        }

        .labelContentDocumenti {
            padding: 5px;
            background-color: rgb(220, 220, 220);
            vertical-align: middle;
        }

        .labelContentDocumentiOdd {
            padding: 5px;
            background-color: rgb(239, 239, 239);
            vertical-align: middle;
        }

        .labelContentDocumenti p {
            font-size: 10px;
        }

        .labelContentDocumentiOdd p {
            font-size: 10px;
        }
        </style>
        <#assign lang=record.language />
        <#if lang=="Italiano" || lang=="Italian">
            <#assign lang="it_IT" />
        </#if>
        <#setting locale="it_IT">
            <macrolist>
                <macro id="nlheader">
                    <#-- <table class="header" width="100%">
                        <tr>
                            <td>
                                <#if record.custpage_subsidiary_logourl?? && record.custpage_subsidiary_logourl!="">
                                    <img src="https://system.na1.netsuite.com${record.custpage_subsidiary_logourl}" style="float: left; margin: 11px; width: 250px; height: 80px;" width="250px" height="80px" />
                                    <#else>
                                        <img src="https://system.na1.netsuite.com${record.custpage_companyinformation_logourl}" style="float: left; margin: 11px; width: 250px; height: 80px;" width="250px" height="80px" />
                                </#if>
                            </td>
                            <td style="vertical-align: top;" align="right" valign="middle">
                                <#if subsidiaryrecord??>
                                    <span style="font-size:8px; font-weight: bold;">
                                        ${subsidiaryrecord.name}
                                        <br />
                                        ${subsidiaryrecord.addr1}
                                        <br />
                                        ${subsidiaryrecord.zip} ${subsidiaryrecord.city} - ${subsidiaryrecord.state}
                                        <br />
                                        ${subsidiaryrecord.country} <br />
                                        <#if subsidiaryrecord.federalidnumber??>
                                            <#if lang=="it_IT">P.IVA<#else>Vat ID</#if>: ${subsidiaryrecord.federalidnumber}
                                        </#if>
                                        <#if subsidiaryrecord.custrecord_nexil_fiscalcode??> CF: ${subsidiaryrecord.custrecord_nexil_fiscalcode}
                                        </#if>
                                    </span>
                                    <#else>
                                        <span style="font-size:8px; font-weight: bold;">
                                            ${record.custpage_companyinformation_companyname}
                                            <br />
                                            ${record.custpage_companyinformation_address1}
                                            <br />
                                            ${record.custpage_companyinformation_zip} ${record.custpage_companyinformation_city} - ${record.custpage_companyinformation_state}
                                            <br />
                                            ${record.custpage_companyinformation_country} <br />
                                            ${record.custpage_companyinformation_taxid}
                                            <br />
                                            <#if record.custpage_companyinformation_employerid??>
                                                <#if lang=="it_IT">P.IVA<#else>Vat ID</#if>: ${record.custpage_companyinformation_employerid}
                                            </#if>
                                            <#if record.custpage_companyinformation_fiscalcode??>
                                                <#if lang=="it_IT">CF<#else>FC</#if>: ${record.custpage_companyinformation_fiscalcode}
                                            </#if>
                                        </span>
                                </#if>
                            </td>
                        </tr>
                        </table> -->
                        <table class="header" style="width: 100%;">
                            <tr>
                                <td rowspan="3">
                                    <#if companyInformation.logoUrl?length !=0><img src="${companyInformation.logoUrl}" style="vertical-align:bottom" /></#if>
                                </td>
                                <td rowspan="3"><br /><span class="nameandaddress"><b>
                                            ${companyInformation.companyName}
                                        </b></span><br /><span class="nameandaddress">
                                        ${companyInformation.addressText}
                                    </span></td>
                                <td align="right" style="width: 244px;"><span class="title">
                                        ${record@title}
                                    </span></td>
                            </tr>
                            <tr>
                                <td align="right">
                                    ${statement.trandate}
                                </td>
                            </tr>
                        </table>
                        <table style="width: 100%; margin-top: 10px;">
                            <tr>
                                <td class="pagenumber" align="right" style="font-size: 11px">
                                    <#if lang=="it_IT">Pagina<#else>Page</#if>
                                    <pagenumber />/
                                    <totalpages />
                                </td>
                            </tr>
                            <tr>
                                <td class="addressheader">
                                    <#if lang=="it_IT">Estratto Conto relativo a:<#else>Account Balance for:</#if>
                                    <#if record??><b>
                                            ${record.entityid}
                                        </b><br /></#if>
                                </td>
                            </tr>
                        </table>
                </macro>
                <macro id="nlfooter">
                    <hr width="100%" />
                </macro>
            </macrolist>
            <#macro print_esp5_risch currencyRisch listRisch>
                <#-- macro for freemarker -->
                    <#assign printedRisch=0 />
                    <#if listRisch??>
                        <#assign listRischEvalued=(listRisch)?eval?sort_by("Currency_value") />
                        <#assign classUsedForColor='labelContentDocumenti' />
                        <#assign totScaduto=0 />
                        <#assign totTot=0 />
                        <#assign totInScadenza=0 />
                        <#assign dataNow=.now?iso("Europe/Rome")?date("yyyy-MM-dd") />
                        <#list listRischEvalued as itemRisch>
                            <#-- Ci vuole una tabella che si stampa solo se la currency della lista è uguale a currencyRisch -->
                                <#if itemRisch.Currency_text==currencyRisch>
                                    <#if printedRisch==0>
                                        <table class="itemtable" style="width: 100%; margin-top: 11px; margin-bottom: 11px;">
                                            <thead>
                                                <tr>
                                                    <td colspan="14" class="labelTitolo" align="center"><b>
                                                            <#if lang=="it_IT">Effetti in Maturazione<#else>Due Date already expired</#if>
                                                            ${currencyRisch}
                                                        </b></td>
                                                </tr>
                                                <tr>
                                                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                                                        <p align="center"><b># Doc</b></p>
                                                    </td>
                                                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="2">
                                                        <p align="center"><b>
                                                                <#if lang=="it_IT">Tipo<#else>Type</#if>
                                                            </b></p>
                                                    </td>
                                                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                                                        <p align="left"><b>
                                                                <#if lang=="it_IT">Data Documento<#else>Document Date</#if>
                                                            </b></p>
                                                    </td>
                                                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                                                        <p align="left"><b>
                                                                <#if lang=="it_IT">Importo Originale<#else>Original Amount</#if>
                                                            </b></p>
                                                    </td>
                                                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                                                        <p align="left"><b>
                                                                <#if lang=="it_IT">Importo Dovuto<#else>Due Amount</#if>
                                                            </b></p>
                                                    </td>
                                                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                                                        <p align="left"><b>
                                                                <#if lang=="it_IT">Data Scadenza<#else>Due Date</#if>
                                                            </b></p>
                                                    </td>
                                                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                                                        <p align="center"><b>
                                                                <#if lang=="it_IT">Pagamento<#else>Payment Method</#if>
                                                            </b></p>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <#assign printedRisch=1 />
                                    </#if>
                                    <tr>
                                        <#if dataNow lt itemRisch['Due_Date_value']?date("d/M/yyyy")>
                                            <#if itemRisch['Due_Amount_Orig_value']?? && itemRisch['Due_Amount_Orig_value']!="">
                                                <#assign totInScadenza=totInScadenza+(itemRisch['Due_Amount_Orig_value']?number) />
                                            </#if>
                                            <#else>
                                                <#if itemRisch['Due_Amount_Orig_value']?? && itemRisch['Due_Amount_Orig_value']!="">
                                                    <#assign totScaduto=totScaduto+(itemRisch['Due_Amount_Orig_value']?number) />
                                                </#if>
                                        </#if>
                                        <td valign="middle" colspan="3" class="${classUsedForColor}" style="text-align: center; ">
                                            <p align="center">
                                                ${itemRisch['Document_Number_value']}
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: center;">
                                            <p align="center">
                                                ${itemRisch['Type_text']}
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="1" class="${classUsedForColor}" style="text-align: left;">
                                            <p align="left">
                                                ${itemRisch['Date_value']}
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: right;">
                                            <p align="right">
                                                ${itemRisch['Currency_Symbol_text']}
                                                <#if !itemRisch['Amount_Orig_value']?? || itemRisch['Amount_Orig_value']=="">0,00<#else>
                                                        ${itemRisch['Amount_Orig_value']?number?string(",##0.00")}
                                                </#if>
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: right;">
                                            <p align="right">
                                                ${itemRisch['Currency_Symbol_text']} <#if !itemRisch['Due_Amount_Orig_value']?? || itemRisch['Due_Amount_Orig_value']=="">0,00<#else>
                                                        ${itemRisch['Due_Amount_Orig_value']?number?string(",##0.00")}
                                                </#if>
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="1" class="${classUsedForColor}" style="text-align: left;">
                                            <p align="left">
                                                ${itemRisch['Due_Date_value']}
                                            </p>
                                        </td>
                                        <td valign="middle" colspan="3" class="${classUsedForColor}" style="text-align: center;">
                                            <p align="center">
                                                ${itemRisch['Payment_Method_text']}
                                                <#if itemRisch['Terms_text']?? && itemRisch['Terms_text']?length gt 0> - ${itemRisch['Terms_text']}
                                                </#if>
                                            </p>
                                        </td>
                                    </tr>
                                    <#assign totTot=totTot+(itemRisch['Due_Amount_Orig_value']?number) />
                                    <#assign classUsedForColor=(classUsedForColor=='labelContentDocumenti' )?string('labelContentDocumentiOdd', 'labelContentDocumenti' ) />
                                </#if>
                        </#list>
                        <#if printedRisch==1>
                            <#--
                                <tr style="border-top: 1px solid black;">
                                <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            <#if lang=="it_IT">Scaduto<#else>Expired</#if>
                                        </b></p>
                                </td>
                                <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            ${lista[index-1]
['Currency_Symbol_text']} ${totScaduto?string(",##0.00")}
                                        </b></p>
                                </td>
                                <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p><b></b></p>
                                </td>
                                </tr>
                                <tr>
                                    <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                        <p align="right"><b>
                                                <#if lang=="it_IT">In Scadenza<#else>Expiring</#if>
                                            </b></p>
                                    </td>
                                    <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                        <p align="right"><b>
                                                ${lista[index-1]
['Currency_Symbol_text']} ${totInScadenza?string(",##0.00")}
                                            </b></p>
                                    </td>
                                    <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                        <p><b></b></p>
                                    </td>
                                </tr>
                                -->
                                <tr>
                                    <td colspan="7" valign="middle" style="text-align: right; color: black; background-color: rgb(239, 239, 239);  padding: 5px;">
                                        <p align="right"><b>
                                                <#if lang=="it_IT">Totale<#else>Total</#if>
                                            </b></p>
                                    </td>
                                    <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                        <p align="right"><b>
                                                ${lista[index-1]
['Currency_Symbol_text']} ${totTot?string(",##0.00")}
                                            </b></p>
                                    </td>
                                    <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                        <p><b></b></p>
                                    </td>
                                </tr>
                                </tbody>
                                </table>
                                <br />
                        </#if>
                    </#if>
            </#macro>
    </head>

    <body header="nlheader" header-height="170px" footer="nlfooter" footer-height="10px" padding="0.5in 0.5in 0.5in 0.5in" size="A4">
        <#assign listCurrencyPrinted=[] />
        <table class="itemtable" style="width: 100%; margin-top: 11px; ">
            <#assign lista=(record.custpage_nexil_json_ris_account_balance)?eval?sort_by("Currency_value") />
            <#-- ordino per currency. così posso fare dierse tabelle -->
                <#assign dataNow=.now?iso("Europe/Rome")?date("yyyy-MM-dd") />
                <#assign totScaduto=0 />
                <#assign totTot=0 />
                <#assign totInScadenza=0 />
                <#assign index=0 />
                <#assign classUsedForColor='labelContentDocumenti' />
                <thead>
                    <tr>
                        <td colspan="14" class="labelTitolo" align="center"><b>
                                <#if lang=="it_IT">Estratto Conto<#else>Account Balance</#if>
                                ${lista[0]
['Currency_text']}
                            </b></td>
                    </tr>
                    <tr>
                        <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                            <p align="center"><b># Doc</b></p>
                        </td>
                        <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="2">
                            <p align="center"><b>
                                    <#if lang=="it_IT">Tipo<#else>Type</#if>
                                </b></p>
                        </td>
                        <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                            <p align="left"><b>
                                    <#if lang=="it_IT">Data Documento<#else>Document Date</#if>
                                </b></p>
                        </td>
                        <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                            <p align="left"><b>
                                    <#if lang=="it_IT">Importo Originale<#else>Original Amount</#if>
                                </b></p>
                        </td>
                        <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                            <p align="left"><b>
                                    <#if lang=="it_IT">Importo Dovuto<#else>Due Amount</#if>
                                </b></p>
                        </td>
                        <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                            <p align="left"><b>
                                    <#if lang=="it_IT">Data Scadenza<#else>Due Date</#if>
                                </b></p>
                        </td>
                        <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                            <p align="center"><b>
                                    <#if lang=="it_IT">Pagamento<#else>Payment Method</#if>
                                </b></p>
                        </td>
                        <#-- <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="2">
                            <p align="center"><b>Rif. Presentazione</b></p>
                            </td> -->
                    </tr>
                </thead>
                <tbody>
                    <#list lista as item>
                        <#if (index gt 0 && item['Currency_value']
                            !=lista[index-1]
                            ['Currency_value']
                            )>
                            <tr style="border-top: 1px solid black;">
                                <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            <#if lang=="it_IT">Scaduto<#else>Expired</#if>
                                        </b></p>
                                </td>
                                <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            ${lista[index-1]
['Currency_Symbol_text']} ${totScaduto?string(",##0.00")}
                                        </b></p>
                                </td>
                                <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p><b></b></p>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            <#if lang=="it_IT">In Scadenza<#else>Expiring</#if>
                                        </b></p>
                                </td>
                                <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            ${lista[index-1]
['Currency_Symbol_text']} ${totInScadenza?string(",##0.00")}
                                        </b></p>
                                </td>
                                <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p><b></b></p>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="7" valign="middle" style="text-align: right; color: black; background-color: rgb(239, 239, 239);  padding: 5px;">
                                    <p align="right"><b>
                                            <#if lang=="it_IT">Totale<#else>Total</#if>
                                        </b></p>
                                </td>
                                <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p align="right"><b>
                                            ${lista[index-1]
['Currency_Symbol_text']} ${totTot?string(",##0.00")}
                                        </b></p>
                                </td>
                                <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                                    <p><b></b></p>
                                </td>
                            </tr>
                </tbody>
        </table>
        <#assign listCurrencyPrinted=listCurrencyPrinted + [lista[index-1]
            ['Currency_text']
            ] />
        <@print_esp5_risch currencyRisch=lista[index-1]
            ['Currency_text']
            listRisch=record.custpage_nexil_json_ris_acc_bal_esp5_risch />
        <table class="itemtable" style="width: 100%; margin-top: 11px; ">
            <thead>
                <tr>
                    <td colspan="14" class="labelTitolo" align="center"><b>
                            <#if lang=="it_IT">Estratto Conto<#else>Account Balance</#if>
                            ${item['Currency_text']}
                        </b></td>
                </tr>
                <tr>
                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                        <p align="center"><b># Doc</b></p>
                    </td>
                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="2">
                        <p align="center"><b>
                                <#if lang=="it_IT">Tipo<#else>Type</#if>
                            </b></p>
                    </td>
                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                        <p align="left"><b>
                                <#if lang=="it_IT">Data Documento<#else>Document Date</#if>
                            </b></p>
                    </td>
                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                        <p align="left"><b>
                                <#if lang=="it_IT">Importo Originale<#else>Original Amount</#if>
                            </b></p>
                    </td>
                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="2">
                        <p align="left"><b>
                                <#if lang=="it_IT">Importo Dovuto<#else>Due Amount</#if>
                            </b></p>
                    </td>
                    <td align="left" valign="middle" class="labelIntestazioneDocumenti" style="text-align: left;" colspan="1">
                        <p align="left"><b>
                                <#if lang=="it_IT">Data Scadenza<#else>Due Date</#if>
                            </b></p>
                    </td>
                    <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="3">
                        <p align="center"><b>
                                <#if lang=="it_IT">Pagamento<#else>Payment Method</#if>
                            </b></p>
                    </td>
                    <#-- <td align="center" valign="middle" class="labelIntestazioneDocumenti" style="text-align: center;" colspan="2">
                        <p align="center"><b>Rif. Presentazione</b></p>
                        </td> -->
                </tr>
            </thead>
            <tbody>
                <#assign totScaduto=0 />
                <#assign totTot=0 />
                <#assign totInScadenza=0 />
                </#if>
                <tr style="border-bottom: 0.5px solid white;">
                    <#if dataNow lt item['Due_Date_value']?date("d/M/yyyy")>
                        <#if item['Due_Amount_(ORIG)_value']?? && item['Due_Amount_(ORIG)_value']!="">
                            <#assign totInScadenza=totInScadenza+(item['Due_Amount_(ORIG)_value']?number) />
                        </#if>
                        <#else>
                            <#if item['Due_Amount_(ORIG)_value']?? && item['Due_Amount_(ORIG)_value']!="">
                                <#assign totScaduto=totScaduto+(item['Due_Amount_(ORIG)_value']?number) />
                            </#if>
                    </#if>
                    <td valign="middle" colspan="3" class="${classUsedForColor}" style="text-align: center; 
																						<#if dataNow gte item['Due_Date_value']?date('d/M/yyyy')>
																							background-color: rgb(255, 0, 0);  color:white;
																						<#elseif item['Type_value']
=='CustInvc'>
																							background-color: rgb(38, 159, 25);  color:white;
																						<#elseif item['Type_value']
=='CustCred'>
																							background-color: rgb(255, 255, 25);  color:black;
																						</#if>">
                        <p align="center">
                            ${item['Document_Number_value']}
                        </p>
                    </td>
                    <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: center;">
                        <p align="center">
                            ${item['Type_text']}
                        </p>
                    </td>
                    <td valign="middle" colspan="1" class="${classUsedForColor}" style="text-align: left;">
                        <p align="left">
                            ${item['Date_value']}
                        </p>
                    </td>
                    <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: right;">
                        <p align="right">
                            ${item['Currency_Symbol_text']}
                            <#if !item['Amount_Original_value']?? || item['Amount_Original_value']=="">0,00<#else>
                                    ${item['Amount_Original_value']?number?string(",##0.00")}
                            </#if>
                        </p>
                    </td>
                    <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: right;">
                        <p align="right">
                            ${item['Currency_Symbol_text']} <#if !item['Due_Amount_(ORIG)_value']?? || item['Due_Amount_(ORIG)_value']=="">0,00<#else>
                                    ${item['Due_Amount_(ORIG)_value']?number?string(",##0.00")}
                            </#if>
                        </p>
                    </td>
                    <td valign="middle" colspan="1" class="${classUsedForColor}" style="text-align: left;">
                        <p align="left">
                            ${item['Due_Date_value']}
                        </p>
                    </td>
                    <td valign="middle" colspan="3" class="${classUsedForColor}" style="text-align: center;">
                        <p align="center">
                            ${item['Payment_Method_text']}
                            <#if item['Terms_text']?? && item['Terms_text']?length gt 0> - ${item['Terms_text']}
                            </#if>
                        </p>
                    </td>
                    <#-- <td valign="middle" colspan="2" class="${classUsedForColor}" style="text-align: center;">
                        <p align="center">
                            ${item['Riferimento_Presentazione_value']}
                        </p>
                        </td> -->
                        <#assign totTot=totTot+(item['Due_Amount_(ORIG)_value']?number) />
                        <#assign classUsedForColor=(classUsedForColor=='labelContentDocumenti' )?string('labelContentDocumentiOdd', 'labelContentDocumenti' ) />
                </tr>
                <#assign index=index+1 />
                </#list>
                <tr style="border-top: 1px solid black;">
                    <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p align="right"><b>
                                <#if lang=="it_IT">Scaduto<#else>Expired</#if>
                            </b></p>
                    </td>
                    <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p align="right"><b>
                                ${lista[(lista?size)-1]
['Currency_Symbol_text']} ${totScaduto?string(",##0.00")}
                            </b></p>
                    </td>
                    <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p><b></b></p>
                    </td>
                </tr>
                <tr>
                    <td colspan="7" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p align="right"><b>
                                <#if lang=="it_IT">In Scadenza<#else>Expiring</#if>
                            </b></p>
                    </td>
                    <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p align="right"><b>
                                ${lista[(lista?size)-1]
['Currency_Symbol_text']} ${totInScadenza?string(",##0.00")}
                            </b></p>
                    </td>
                    <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p><b></b></p>
                    </td>
                </tr>
                <tr>
                    <td colspan="7" valign="middle" style="text-align: right; color: black; background-color: rgb(239, 239, 239);  padding: 5px;">
                        <p align="right"><b>
                                <#if lang=="it_IT">Totale<#else>Total</#if>
                            </b></p>
                    </td>
                    <td colspan="3" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p align="right"><b>
                                ${lista[(lista?size)-1]
['Currency_Symbol_text']} ${totTot?string(",##0.00")}
                            </b></p>
                    </td>
                    <td colspan="4" valign="middle" class="labelIntestazioneDocumenti" style="text-align: right; color: black; background-color: rgb(239, 239, 239)">
                        <p><b></b></p>
                    </td>
                </tr>
            </tbody>
        </table>
        <#if lista?size gt 0>
            <#assign listCurrencyPrinted=listCurrencyPrinted + [lista[lista?size-1]
                ['Currency_text']
                ] />
            <@print_esp5_risch currencyRisch=lista[lista?size-1]
                ['Currency_text']
                listRisch=record.custpage_nexil_json_ris_acc_bal_esp5_risch />
        </#if>
        <#-- devo stampare la tabellina ESP 5 nel caso in cui non ci sia nemmeno una linea. -->
            <#assign tempListRisch=(record.custpage_nexil_json_ris_acc_bal_esp5_risch)?eval?sort_by("Currency_value") />
            <#list tempListRisch as item>
                <#if !listCurrencyPrinted?seq_contains(item['Currency_text']
                    )>
                    <@print_esp5_risch currencyRisch=item['Currency_text']
                        listRisch=record.custpage_nexil_json_ris_acc_bal_esp5_risch />
                    <#assign listCurrencyPrinted=listCurrencyPrinted + [item['Currency_text']
                        ] />
                </#if>
            </#list>
    </body>
</pdf>