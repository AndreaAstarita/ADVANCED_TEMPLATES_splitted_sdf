<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>

  <head>
    <#if .locale=="it_IT">
      <#assign l_piva="IVA">
        <#assign l_piva_testata="PARTITA IVA">
          <#assign l_piva_LINEA="IVA">
            <#assign l_fis="C.F.">
              <#assign l_scap="Capitale sociale">
                <#assign l_paym="Metodo di Pagamento">
                  <#assign l_acch="Intestario conto">
                    <#assign l_bank="Banca">
                      <#assign l_ordernote="Note Ordine">
                        <#assign l_scadenza="Scadenza">
                          <#assign l_corriere="Corriere">
                            <#assign l_metodospediz="Metodo di spedizione">
                              <#assign l_branch="Filiale">
                                <#assign l_c_vatnum="N.TVA">
                                  <#assign l_vat0="Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
                                    <#assign l_rate="Aliquota">
                                      <#assign l_qty="Quantità">
                                        <#assign l_amount="Importo">
                                          <#assign l_tot="Totale">
                                            <#assign l_subtot="Totale Parziale">
                                              <#assign l_unit="Unità">
                                                <#assign l_item="Articoli">
                                                  <#assign l_price="Prezzo Unitario">
                                                    <#assign l_taxtot="Totale Tasse">
                                                      <#assign l_sp="N">
                                                        <#else>
                                                          <#assign l_piva="VAT NUMBER">
                                                            <#assign l_piva_testata="VAT">
                                                              <#assign l_piva_LINEA="VAT NUMBER">
                                                                <#assign l_fis="Fiscal Code">
                                                                  <#assign l_scap="Share Capital">
                                                                    <#assign l_paym="Payment Method">
                                                                      <#assign l_acch="Account Holder">
                                                                        <#assign l_scadenza="Due Date">
                                                                          <#assign l_corriere="Courier">
                                                                            <#assign l_metodospediz="Shipping Method">
                                                                              <#assign l_ordernote="Order Note">
                                                                                <#assign l_bank="Bank">
                                                                                  <#assign l_branch="Branch">
                                                                                    <#assign l_vat0="For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
                                                                                      <#assign l_rate="Tax rate">
                                                                                        <#assign l_c_vatnum="VAT NUMBER">
                                                                                          <#assign l_qty="Qty">
                                                                                            <#assign l_amount="Amount">
                                                                                              <#assign l_tot="Total">
                                                                                                <#assign l_subtot="Subtotal">
                                                                                                  <#assign l_unit="Units">
                                                                                                    <#assign l_item="Item">
                                                                                                      <#assign l_price="Unit Price">
                                                                                                        <#assign l_taxtot="Tax Total">
                                                                                                          <#assign l_sp="N">
    </#if>
    <!-- Condizione sul cliente italiano o straniero -->
    <#if record.entity.language=='Italiano'>
      <#assign l_amountDue="Importo">
        <#assign l_amountPaid="Importo Pagato">
          <#assign l_dataSpedizione="Data Spedizione">
            <#assign l_piva="IVA">
              <#assign l_item="Articolo">
                <#assign l_piva_testata="PARTITA IVA">
                  <#assign l_piva_LINEA="IVA">
                    <#assign l_fis="C.F.">
                      <#assign l_scap="Capitale sociale">
                        <#assign l_paym="Metodo di Pagamento">
                          <#assign l_acch="Intestario conto">
                            <#assign l_bank="Banca">
                              <#assign l_ordernote="Note Ordine">
                                <#assign l_scadenza="Scadenza">
                                  <#assign l_corriere="Corriere">
                                    <#assign l_metodospediz="Metodo di spedizione">
                                      <#assign l_branch="Filiale">
                                        <#assign l_c_vatnum="N.TVA">
                                          <#assign l_vat0="Per le esportazioni verso Paesi non appartenenti all'Unione Europea: « esenzione IVA, articolo 262 I del Codice Generale delle Imposte » Per gli scambi intracomunitari tra soggetti passivi: per le cessioni di beni: « esenzione IVA, articolo 262 ter I del Codice Generale delle Imposte », per le prestazioni di servizi immateriali: « esenzione IVA, articolo 259 B del Codice Generale delle Imposte» ">
                                            <#assign l_rate="Aliquota">
                                              <!-- Campi aggiuntivi -->
                                              <#assign l_qty="Quantità">
                                                <#assign l_amount="Importo">
                                                  <#assign l_tot="Totale">
                                                    <#assign l_subtot="Totale Parziale">
                                                      <#assign l_unit="Unità">
                                                        <#assign l_item="Articoli">
                                                          <#assign l_price="Prezzo">
                                                            <#assign l_taxtot="Totale Tasse">
                                                              <#assign l_rifSO="Rif. Ordine">
                                                                <#else>
                                                                  <!-- Campi aggiuntivi -->
                                                                  <#assign l_amountDue="Amount Due">
                                                                    <#assign l_amountPaid="Amount">
                                                                      <#assign l_dataSpedizione="Due Date">
                                                                        <#assign l_qty="Qty">
                                                                          <#assign l_item="Item">
                                                                            <#assign l_amount="Amount">
                                                                              <#assign l_tot="Total">
                                                                                <#assign l_subtot="Subtotal">
                                                                                  <#assign l_unit="Units">
                                                                                    <#assign l_item="Item">
                                                                                      <#assign l_price="Rate">
                                                                                        <#assign l_taxtot="Tax Total">
                                                                                          <#assign l_piva="VAT NUMBER">
                                                                                            <#assign l_piva_testata="VAT">
                                                                                              <#assign l_piva_LINEA="VAT NUMBER">
                                                                                                <#assign l_fis="Fiscal Code">
                                                                                                  <#assign l_scap="Share Capital">
                                                                                                    <#assign l_paym="Payment Method">
                                                                                                      <#assign l_acch="Account Holder">
                                                                                                        <#assign l_scadenza="Due Date">
                                                                                                          <#assign l_corriere="Courier">
                                                                                                            <#assign l_metodospediz="Shipping Method">
                                                                                                              <#assign l_ordernote="Order Note">
                                                                                                                <#assign l_bank="Bank">
                                                                                                                  <#assign l_branch="Branch">
                                                                                                                    <#assign l_vat0="For exports to non-EU countries: « VAT exemption, Article 262 I of the General Tax Code » For intra-EU trade between taxable persons: for supplies of goods: « VAT exemption, Article 262b I of the General Tax Code » , for supplies of intangible services: « VAT exemption, Article 259 B of the General Tax Code »">
                                                                                                                      <#assign l_rate="Tax rate">
                                                                                                                        <#assign l_rifSO="Rif. SO">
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
        <macro id="nlheader">
          <table class="header" style="width: 100%;  margin-bottom: 10px;">
            <tr>
              <td rowspan="3">
                <#if subsidiary.logo?length !=0>
                  ${subsidiary.logo}
                </#if>
                <!-- <span style="font-size:10px;"><br />
${subsidiary.mainaddress_text}
<br/>
${l_piva_testata}:&nbsp;${subsidiary.federalidnumber}    <br/>
${l_fis}:&nbsp;${subsidiary.custrecord_emea_company_reg_num}
<br/>Sales Rep: ${record.salesrep}
<br/></span> -->
              </td>
              <td align="right"><span class="title">
                  ${record@title}
                </span><br /><br /><span class="number">#${record.tranid}
                </span><br /><br />
                ${record.trandate}
                <br />
                <span style="font-size:6px;"></span>
              </td>
            </tr>
            <!--
	<tr>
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
      </macro>
      <macro id="nlfooter">
        <table class="footer" style="width: 100%;">
          <tr>
            <td colspan="2" style="font-size:7px;">I prezzi potrebbero subire variazioni successivamente alla
              sottoscrizione del contratto, sulla base dell’andamento prezzi
              mercato materie prime. In caso di aumenti il cliente avrà sempre
              facoltà di non accettare gli stessi e di annullare l’ordine senza
              alcun addebito. Le date di consegna potrebbero variare anche senza
              preavviso in funzione delle diminuite disponibilità ovvero ritardi
              di consegna causati dal produttore. Riserva di Proprietà: è inteso che le merci rimarranno di proprietà del venditore fino a che non saranno interamente pagate. In caso di mancato o parziale
              pagamento anche di una sola scadenza la Vostra Ditta si intenderà decaduta dal beneficio del termine sulla dilazione di pagamento che Vi è stata accordata.
              Coenergia Srl a Socio Unico: Sede Operativa Strada Pavesa, 13 Bondeno di Gonzaga (MN) Italy | Sede Legale Foro Bonaparte, 55 Milano (MI) Italy
              Tel. +39 0376 598512 | Fax. +39 0376 19. 999.91 |
              www.coenergia.com
              | info@coenergia.com | P.Iva 02199360203 | R.E.A. : MI - 2640157
              Iscrizione registro AEE: IT14040000008371 | Iscrizione Registro Pile e Accumulatori: IT17030P00004387 || Eco-Contributo CONAI, RAEE e RiPA assolto ove dovuto.
            </td>
          </tr>
          <tr>&nbsp;</tr>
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

  <body header="nlheader" header-height="12%" footer="nlfooter" footer-height="110pt" padding="0.3in 0.5in 0.3in 0.3in" size="Letter">
    <#setting number_format=",##0.00 €">
      <#setting locale="it_IT">
        <table style="width: 100%; margin-top: 10px;">
          <tr>
            <td class="addressheader" colspan="3"><b>
                ${record.billaddress@label}
              </b></td>
            <td class="addressheader" colspan="3"><b>
                ${record.shipaddress@label}
              </b></td>
            <!-- <td class="totalboxtop" colspan="5"><b>
${record.total@label?upper_case}
</b></td> -->
          </tr>
          <tr>
            <td class="address" colspan="3" rowspan="2">
              ${record.billaddress}
            </td>
            <td class="address" colspan="3" rowspan="2">
              ${record.shipaddress}
            </td>
            <!-- <td align="right" class="totalboxmid" colspan="5">
${record.total}
</td> -->
          </tr>
          <tr>
            <td align="right" class="totalboxbot" colspan="5"><b>
                ${record.duedate@label}:</b>
              ${record.duedate}
            </td>
          </tr>
        </table>
        <table class="body" style="width: 100%; margin-top: 10px;">
          <tr>
            <!--<th>
${record.terms@label}
</th>
        <th>VAT Number</th>
        <th>Fiscal Code</th> -->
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
            <#if record.custbodyxxns_fattura_assicurata>
              <th>Categoria Stat.</th>
            </#if>
          </tr>
          <tr>
            <!--	<td>
${record.terms}
</td>
      	<td>
${record.custbody_nexil_vat_reg_number}
</td>
      	<td>
${record.custbody_nexil_fiscal_code}
</td> -->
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
            <#if record.custbodyxxns_fattura_assicurata>
              <td>11</td>
            </#if>
          </tr>
        </table>
        <table style="width: 100%; margin-top: 8px;">
          <tr>
            <th>
              ${record.custbodystampa@label}
            </th>
            <th>
              ${record.custbodynote_stampa@label}
            </th>
            <th>
              ${l_rifSO}
            </th>
            <th>
              Rif. Order Note
            </th>
            <th>
              ${record.custbody_10184_customer_entity_bank@label}
            </th>
          </tr>
          <tr>
            <td>
              ${record.custbodystampa}
            </td>
            <td style="padding-top: 2px;">
              ${record.custbodynote_stampa}
            </td>
            <td>
              <#if record.createdfrom?split("#")[1]??>
                ${record.createdfrom?split("#")[1]}
              </#if>
            </td>
            <td style="padding-top: 2px;">
              <!-- RIMUOVO TUTTI I TAG HTML DA UNA STRINGA: il terzo argomento 'r' indica che si tratta di una espressione regolare. -->
              <#assign testoSenzaTagHTML=record.createdfrom.memo?trim?replace("(<[^>]
                +>)", "", "r")>
                <!-- ${testoSenzaTagHTML} -->
                <!-- PER SUDDIVIDERE UN CAMPO IN BASE AL NUMERO DI CARATTERI: al posto della SUBSTRING.
 						Splitto per un carattere vuoto che equivale a dividere i singoli caratteri della stringa. Poi raggruppo i caratteri che mi servono 
					-->
                <#assign extId=record.createdfrom.externalid?split("")>
                  <#assign i=0>
                    <#assign subExternalId=''>
                      <!-- Creo la substring -->
                      <#list extId as carattere>
                        <#if i gt 4>
                          <#assign subExternalId=subExternalId + carattere>
                        </#if>
                        <#assign i +=1>
                      </#list>
                      <#if testoSenzaTagHTML?trim?split("/")[0]=='OC1'>
                        ${subExternalId}
                      </#if>
            </td>
            <td style="padding-top: 2px;">
              ${record.custbody_10184_customer_entity_bank}
            </td>
          </tr>
        </table>
        <#if record.item?has_content>
          <#assign amtAcconto=0>
            <table class="itemtable" style="width: 100%; margin-top: 10px; font-size: 10px">
              <!-- start items -->
              <#list record.item as item>
                <#if item_index==0>
                  <thead>
                    <tr>
                      <th align="center" colspan="5">
                        ${item.quantity@label}
                      </th>
                      <th colspan="12">
                        ${item.item@label}
                      </th>
                      <!-- <th colspan="3">
${item.options@label}
</th> -->
                      <th colspan="3">
                        ${item.units@label}
                      </th>
                      <th align="right" colspan="6">
                        ${item.rate@label}
                      </th>
                      <th align="right" colspan="6" style="padding: 10px 6px;">Extra Sconti</th>
                      <th align="right" colspan="6" style="padding: 10px 6px;">Sconti</th>
                      <th align="right" colspan="6">
                        ${item.amount@label}
                      </th>
                      <th align="right" colspan="5" style="padding: 10px 6px;">
                        ${item.taxcode@label}
                      </th>
                      <th align="right" colspan="4" style="padding: 10px 6px;">DDT</th>
                    </tr>
                  </thead>
                </#if>
                <#if (record.custbody_xxns_ordine_markup==false) ||
                  (!(item.item?lower_case?contains("markup")) && !(item.item?lower_case?contains("subtotal")))>
                  <tr>
                    <#if record.custbody_xxns_ordine_markup==true>
                      <#assign cust_account=item.custcolxxns_markup_effective_amount>
                      <#assign cust_rate=item.custcolxxns_markup_effective_rate>
                    <#else>
                      <#assign cust_account=item.amount>
                      <#assign cust_rate=item.rate>
                    </#if>
                    <td align="center" colspan="4" line-height="150%">
                      <#setting number_format="0">
                        ${item.quantity}
                    </td>
                    <td colspan="12"><span class="itemname">
                        <#if item.description?? && item.description !="">
                          ${item.custcolxxns_dispalynamecodcoe} - ${item.description}
                          <#else>
                            ${item.item}
                        </#if>
                      </span></td>
                    <!-- <td colspan="3">
${item.options}
</td> -->
                    <td colspan="3">
                      ${item.units}
                    </td>
                    <td align="right" colspan="6">
                      <#setting locale="it_IT">
                        <#setting number_format=",##0.00 €">
                          <#if item.custcolprint_no_prince==false>
                            ${cust_rate}
                          </#if>
                    </td>
                    <#assign percentuale1=item.custcolxxns_so_discount_1 * 100>
                      <#assign percentuale2=item.custcolxxns_so_discount_2 * 100>
                        <td align="right" colspan="6">
                          ${percentuale1?string("0.##")}%</td>
                        <td align="right" colspan="6">
                          ${percentuale2?string("0.##")}%</td>
                        <td align="right" colspan="6">
                          <#setting number_format=",##0.00 €">
                            <#setting locale="it_IT">
                              <#if item.custcolprint_no_prince==false>
                                <#if item.custcolxxns_dispalynamecodcoe=='ACCONTO' || item.custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                                  ${item.custcolacconto}
                                  <#else>
                                    ${cust_account}
                                </#if>
                              </#if>
                        </td>
                        <!--
	<td align="right" colspan="4"><#setting number_format="##0.00 €">
${item.rate}
</td>
	<td align="right" colspan="4"><#setting number_format="##0.00 €">
${item.amount}
</td>
      -->
                        <td align="right" colspan="5">
                          <#if item.taxcode!=''>
                            ${item.taxcode?split(":")[1]}
                            <!-- (${item.taxrate1}) -->
                          </#if>
                        </td>
                        <td align="right" colspan="4">
                          <#if item.taxcode!=''>
                            ${item.custcol_nexil_if_connected}
                          </#if>
                        </td>
                  </tr>
                </#if>
                <#if item.item?starts_with("ACCONTO -")>
                  <#assign amtAcconto=amtAcconto + item.amount>
                </#if>
              </#list><!-- end items -->
            </table>
            <hr />
        </#if>
        <table border="0" cellpadding="1" cellspacing="1" style="width:100%;">
          <tr>
            <td style="width: 398px;">
              <table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
                <#if record.custpage_delivery_terms?? && record.custpage_delivery_terms?has_content>
                  <tr>
                    <td><span style="font-size:11px;">Delivery Terms:</span></td>
                    <td><span style="font-size:11px;">
                        ${record.custpage_delivery_terms}
                      </span></td>
                  </tr>
                </#if>
                <#if record.custbody5?? && record.custbody5?has_content>
                  <tr>
                    <td><span style="font-size:11px;">Rif:</span></td>
                    <td><span style="font-size:11px;">
                        ${record.custbody5}
                      </span></td>
                  </tr>
                </#if>
              </table>
            </td>
          </tr>
        </table>
        <#macro m_somma_per_tax_code items groupField>
          <#local sum=0>
            <#local amount_sum=0>
              <#local q_sum=0>
                <#local tax_sum=0>
                  <table style="page-break-inside: avoid; width: 100%;">
                    <#local sortedItems=items?sort_by(groupField)>
                      <#local groupStart=0>
                        <#list sortedItems as item>
                          <#if item.taxcode!=''>
                            <!-- Se ha un solo elemento -->
                            <#if item?is_first && item?is_last>
                              <#local sum +=item.amount>
                                <#local q_sum +=item.quantity>
                                  <#local amount_sum=q_sum*item.rate>
                                    <#local tax_sum+=item.tax1amt>
                                      <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                        <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                          <!-- ATTENZIONE: per motivi che ignoro la funzione round non va. Bisogna settare per forza il formato custom del numero che vale solo per la variabile successiva (spero) -->
                                          ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                          <#if sum !=0>
                                            <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                          </#if>
                                        </td>
                                        <td align="right" colspan="8">
                                          <#setting number_format=",##0.00 €">
                                            <#setting locale="it_IT">
                                              IMPORTO: ${sum}
                                              <br />IVA: ${tax_sum}
                                        </td>
                                      </tr>
                                      <!-- Se cambio gruppo e non è l'ultimo -->
                                      <#elseif !item?is_last && sortedItems[item_index+1].custcoldescrizione_tax_code_line !=item.custcoldescrizione_tax_code_line>
                                        <#local sum +=item.amount>
                                          <#local q_sum +=item.quantity>
                                            <#local amount_sum=q_sum*item.rate>
                                              <#local tax_sum+=item.tax1amt>
                                                <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                                  <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                    ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                    <#if sum !=0>
                                                      <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                    </#if>
                                                  </td>
                                                  <td align="right" colspan="8">
                                                    <#setting number_format=",##0.00 €">
                                                      <#setting locale="it_IT">
                                                        IMPORTO: ${sum}
                                                        <br />IVA: ${tax_sum}
                                                  </td>
                                                </tr>
                                                <#local sum=0>
                                                  <#local q_sum=0>
                                                    <#local amount_sum=0>
                                                      <#local tax_sum=0>
                                                        <!-- Se non cambio gruppo e non è l'ultimo -->
                                                        <#elseif !item?is_last && sortedItems[item_index+1].custcoldescrizione_tax_code_line==item.custcoldescrizione_tax_code_line>
                                                          <#local sum +=item.amount>
                                                            <#local tax_sum+=item.tax1amt>
                                                              <#if q_sum??>
                                                                <#local q_sum +=item.quantity>
                                                              </#if>
                                                              <#local amount_sum=q_sum*item.rate>
                                                                <!--Se non cambio gruppo ed è l'ultimo -->
                                                                <#elseif item?is_last && sortedItems[item_index-1].custcoldescrizione_tax_code_line==item.custcoldescrizione_tax_code_line>
                                                                  <#local sum +=item.amount>
                                                                    <#local q_sum +=item.quantity>
                                                                      <#local amount_sum=q_sum*item.rate>
                                                                        <#local tax_sum+=item.tax1amt>
                                                                          <tr style="background-color: #e3e3e3; line-height: 100%; font-size: 9px;">
                                                                            <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                                              ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                                              <#if sum !=0>
                                                                                <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                                              </#if>
                                                                            </td>
                                                                            <td align="right" colspan="8">
                                                                              <#setting number_format=",##0.00 €">
                                                                                <#setting locale="it_IT">
                                                                                  IMPORTO: ${sum}
                                                                                  <br />IVA: ${tax_sum}
                                                                            </td>
                                                                          </tr>
                                                                          <!-- Se cambio gruppo ed è l'ultimo -->
                                                                          <#elseif item?is_last && sortedItems[item_index-1].custcoldescrizione_tax_code_line !=item.custcoldescrizione_tax_code_line>
                                                                            <#local sum=item.amount>
                                                                              <#local q_sum=item.quantity>
                                                                                <#local amount_sum=q_sum*item.rate>
                                                                                  <#local tax_sum=item.tax1amt>
                                                                                    <tr style="background-color: #e3e3e3; line-height: 100%;  font-size: 9px;">
                                                                                      <td align="left" colspan="12" style="font-weight: bold; color: #333333;">
                                                                                        <!--  taxam1 = ${item.tax1amt} - amount = ${item.amount}
<br />
                                             tax_sum = ${tax_sum} - sum = ${sum}
<br /> -->
                                                                                        ${l_tot}: ${item.custcoldescrizione_tax_code_line}
                                                                                        <#if sum !=0>
                                                                                          <#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
                                                                                        </#if>
                                                                                      </td>
                                                                                      <td align="right" colspan="8">
                                                                                        <#setting number_format=",##0.00 €">
                                                                                          <#setting locale="it_IT">
                                                                                            IMPORTO: ${sum}
                                                                                            <br />IVA: ${tax_sum}
                                                                                      </td>
                                                                                    </tr>
                            </#if>
                          </#if>
                        </#list>
                  </table>
        </#macro>
        <table class="total" style="width: 100%; margin-top: 10px;">
          <tr>
            <td colspan="2">
              <@m_somma_per_tax_code record.item 'custcoldescrizione_tax_code_line' ; />
            </td>
            <td colspan="2">
              <table align="right" style="page-break-inside: avoid; width: 70%; margin-top: 10px;">
                <tr>
                  <!-- <td colspan="4">&nbsp;</td> -->
                  <td align="right" style="font-weight: bold; color: #333333;">
                    ${record.subtotal@label}
                  </td>
                  <td align="right">
                    ${record.subtotal}
                  </td>
                </tr>
                <tr>
                  <!-- <td colspan="4">&nbsp;</td> -->
                  <td align="right" style="font-weight: bold; color: #333333;">
                    <p style="text-align: right;">
                      ${record.taxtotal@label}
                    </p>
                  </td>
                  <td align="right">
                    ${record.taxtotal}
                  </td>
                </tr>
                <tr>
                  <td align="right"><b>Acconto</b></td>
                  <td align="right">
                    ${amtAcconto?string}
                  </td> <!-- TRasformandolo in stringa prende direttamente il formato standard del template: PERFETTO!! -->
                </tr>
                <tr style="background-color: #e3e3e3; line-height: 200%;">
                  <!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
                  <td align="right" style="font-weight: bold; color: #333333;">
                    ${record.total@label}
                  </td>
                  <td align="right">
                    ${record.total}
                  </td>
                </tr>
              </table>
            </td>
            <!--
        <td align="right"><b>
${record.subtotal@label}
</b></td>
        <td align="right">
${record.subtotal}
</td>
	</tr>
  	<tr>
        <td colspan="4">&nbsp;</td>
        <td align="right"><b>Acconto</b></td>
        <td align="right">
${amtAcconto?string}
</td> 
	</tr>
	<tr>
	<td colspan="4" style="font-size:9px;">I prezzi potrebbero subire variazioni successivamente alla
sottoscrizione del contratto, sulla base dell’andamento prezzi
mercato materie prime. In caso di aumenti il cliente avrà sempre
facoltà di non accettare gli stessi e di annullare l’ordine senza
alcun addebito. Le date di consegna potrebbero variare anche senza
preavviso in funzione delle diminuite disponibilità ovvero ritardi
di consegna causati dal produttore.</td>
	<td align="right"><b>
${record.taxtotal@label} (${record.taxrate}%)</b></td>
	<td align="right">
${record.taxtotal}
</td>
	</tr>
	<tr class="totalrow">
	<td background-color="#ffffff" colspan="4">&nbsp;</td>
	<td align="right"><b>
${record.total@label}
</b></td>
	<td align="right">
${record.total}
</td> -->
          </tr>
          <tr>
            <td colspan="2">
              <!-- INSTALLMENT-->
              <#if record.installment?has_content>
                <table class="itemtable" style="width: 100%; margin-top: 10px;">
                  <!-- start items -->
                  <#list record.installment as installment>
                    <#if installment_index==0>
                      <thead>
                        <tr>
                          <th align="center" colspan="6">
                            ${l_dataSpedizione}
                          </th>
                          <th align="center" colspan="8">
                            ${l_amountPaid}
                          </th>
                          <th align="center" colspan="8">
                            ${l_amountDue}
                          </th>
                        </tr>
                      </thead>
                    </#if>
                    <tr>
                      <td align="center" colspan="6" line-height="150%">
                        <#setting number_format="0">
                          <#setting number_format="##0.00 €">
                            ${installment.duedate}
                      </td>
                      <td align="center" colspan="8" line-height="150%">
                        <#setting number_format="0">
                          <#setting number_format="##0.00 €">
                            ${installment.amount}
                      </td>
                      <td align="center" colspan="8" line-height="150%">
                        <#setting number_format="0">
                          <#setting number_format="##0.00 €">
                            ${installment.amountdue}
                      </td>
                    </tr>
                  </#list>
                </table>
              </#if>
              <!-- FINE INSTALLMENT -->
            </td>
          </tr>
        </table>
        &nbsp;&nbsp;
        <table style="width: 100%; margin-top: 10px; font-size: 6px;">
          <thead>
            <tr>
              <th align="center" colspan="6">
                ${record.custbodyxxns_ddt_di_riferimento@label}
              </th>
              <th align="center" colspan="8">Seriali</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td align="center" colspan="6">
                ${record.custbodyxxns_ddt_di_riferimento}
              </td>
              <td align="center" colspan="8">
                ${record.custbodyxxns_seriali_wms?trim}
              </td>
            </tr>
          </tbody>
        </table>
        &nbsp;
        <table border="0" cellpadding="1" cellspacing="1" style="width:100%;">
          <tr>
            <td style="width: 398px;">
              <table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
                <tr>
                  <td><span style="font-size:11px;">
                      ${l_piva_testata}:</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_nexil_vat_reg_number}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">
                      ${l_fis}:</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_nexil_fiscal_code}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Modalit&agrave; di Pagamento / Payment Method</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_nexil_payment_method}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Terms / Termini di pagamento</span></td>
                  <td><span style="font-size:11px;">
                      ${record.terms}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">IBAN</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodyxxns_iban}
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
                  <td><span style="font-size:11px;">
                      ${record.custbody4@label}
                    </span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody4}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Filiale / Branch</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbodyxxns_filiale}
                    </span></td>
                </tr>
                <tr>
                  <td><span style="font-size:11px;">Appoggio Bancario Cliente</span></td>
                  <td><span style="font-size:11px;">
                      ${record.custbody_10184_customer_entity_bank}
                    </span></td>
                </tr>
              </table>
            </td>
          </tr>
        </table>
        <!--  <p style="font-size:8px;">
    Riserva di Proprietà: è inteso che le merci rimarranno di proprietà del venditore fino a che non saranno interamente pagate. In caso di mancato o parziale
pagamento anche di una sola scadenza la Vostra Ditta si intenderà decaduta dal beneficio del termine sulla dilazione di pagamento che Vi è stata accordata.
Coenergia Srl a Socio Unico: Sede Operativa Strada Pavesa, 13 Bondeno di Gonzaga (MN) Italy | Sede Legale Foro Bonaparte, 55 Milano (MI) Italy
Tel. +39 0376 598512 | Fax. +39 0376 19. 999.91 |
www.coenergia.com
| info@coenergia.com | P.Iva 02199360203 | R.E.A. : MI - 2640157
Iscrizione registro AEE: IT14040000008371 | Iscrizione Registro Pile e Accumulatori: IT17030P00004387 || Eco-Contributo CONAI, RAEE e RiPA assolto ove dovuto.      
  </p> -->
  </body>
</pdf>