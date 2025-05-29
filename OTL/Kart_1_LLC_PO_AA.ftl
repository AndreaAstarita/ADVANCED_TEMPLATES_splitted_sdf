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
								<table class="header" style="width: 100%;">
									<tr>
										<td align="left" colspan="2">
											<#if subsidiary.logo?length !=0>
												<img src="${subsidiary.logo@url}" style="margin: 7px; float: left; height: 15%; width: 15%;" />
												<#elseif companyInformation.logoUrl?length !=0>
													<img src="${companyInformation.logoUrl}" style="margin: 7px; float: left; height: 15%; width: 15%;" />
												</#if>
											</td>
											<td align="center" style="width: 60%; line-height: 125%;">
												<span class="nameandaddress">
													<#if subsidiary.mainaddress_text?length !=0>
									${subsidiary.mainaddress_text}
														<br />
									${subsidiary.email}
														<#elseif companyInformation.addressText?length !=0>
										${companyInformation.addressText}
															<br />
										${companyInformation.adminemail}
														</#if>
													</span>
												</td>
											</tr>
										</table>
										<table class="addresstable" style="width: 100%; border: 1px solid #d3d3d3; padding: 5px;">
											<tr>
												<td class="addressheader" colspan="5">
													<b>
														<#if record.custbody_xxns_stampaininglese==true>
									BILL TO
															<#else>
									FATTURARE A
															</#if>
														</b>
													</td>
													<td class="addressheader" colspan="5">
														<b>
															<#if record.custbody_xxns_stampaininglese==true>
									SHIP TO
																<#else>
									SPEDIRE A
																</#if>
															</b>
														</td>
													</tr>
													<tr>
														<td class="address" colspan="5">
							${record.billaddress}
						</td>
														<td class="address" colspan="5">
							${record.shipaddress}
						</td>
													</tr>
												</table>
												<div style="height: 2mm;"></div>
												<table class="body" style="width: 100%;">
													<tr>
														<th>
															<#if record.custbody_xxns_stampaininglese==true>
								Document Type
																<#else>
								Tipo Documento
																</#if>
															</th>
															<th>
																<#if record.custbody_xxns_stampaininglese==true>
								DATE
																	<#else>
								DATA
																	</#if>
																</th>
																<th>
																	<#if record.custbody_xxns_stampaininglese==true>
								NUMBER
																		<#else>
								NUMERO
																		</#if>
																	</th>
																	<th>
																		<#if record.custbody_xxns_stampaininglese==true>
								CURRENCY
																			<#else>
								VALUTA
																			</#if>
																		</th>
																	</tr>
																	<tr>
																		<td>
							${record@title?upper_case}
						</td>
																		<td>
							${record.trandate}
						</td>
																		<td>
							${record.tranid}
						</td>
																		<td>
							${record.currency}
						</td>
																	</tr>
																</table>
																<div style="height: 1mm;"></div>
																<table style="width: 100%;">
																	<tr>
																		<th>
																			<#if record.custbody_xxns_stampaininglese==true>
								ORDER REFERENCE
																				<#else>
								RIFERIMENTO ORDINE
																				</#if>
																			</th>
																			<td style="font-size: 9pt;
									padding: 5px;
									align: center;
									vertical-align: middle;
									border: .5px;
									border-color: #657796;
									border-collapse: collapse;" colspan="3">
							${record.custbody_xxns_otl_odv_ref}
						</td>
																		</tr>
																		<tr>
																			<th>
																				<#if record.custbody_xxns_stampaininglese==true>
								DOCUMENT REFERENCE
																					<#else>
								RIFERIMENTO DOCUMENTO
																					</#if>
																				</th>
																				<td style="font-size: 9pt;
									padding: 5px;
									align: center;
									vertical-align: middle;
									border: .5px;
									border-color: #657796;
									border-collapse: collapse;" colspan="3">
							${record.custbody_xxns_otl_odv_doc_ref}
						</td>
																			</tr>
																		</table>
																	</macro>
																	<macro id="nlfooter">
																		<table class="footer" style="width: 100%;">
																			<tr>
																				<td align="right">
																					<pagenumber />
																					<#if record.custbody_xxns_stampaininglese==true>
								of
																						<#else>
								di
																						</#if>
																						<totalpages />
																					</td>
																				</tr>
																			</table>
																		</macro>
																	</macrolist>
																	<style type="text/css">* {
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
			font-family: Arial, NotoSans, sans-serif;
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
      	table.addresstable {
            border: 0px;
          	padding-top: 0px;
            padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
        }
        table.total {
            page-break-inside: avoid;
            border-collapse: collapse;
        }
        tr.totalrow {
            background-color: #ffffff;
            line-height: 100%;
        }
        table.total td {
            border: 0.2mm solid #657796;
            text-align: right;
            padding: 4px;
        }
        td.totalboxtop {
            font-size: 12pt;
            background-color: #e3e3e3;
        }
        td.addressheader {
            font-size: 10pt;
            padding-top: 0px;
            padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
          	vertical-align: bottom;
        }
        td.address {
            font-size: 9pt;
          	padding-top: 0px;
          	padding-bottom: 0px;
          	margin-top: 0px;
          	margin-bottom: 0px;
          	line-height: 150%;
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
        table.remarks {
            font-size: 9pt;
            border-collapse: collapse;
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
        hr {
            width: 100%;
            color: #d3d3d3;
            background-color: #d3d3d3;
            height: 1px;
        }
																						</style>
																					</head>
																					<body header="nlheader" header-height="32%" footer="nlfooter" footer-height="20pt" padding="0.8in" size="Letter">
																						<br />
																						<!-- check if record has tax amount/rate first -->
																						<#assign tax_amt=false>
																							<#assign tax_rate=false>
																								<!-- "_st" fields added for SuiteTax compatibility / different field ids are checked-->
																								<#assign tax_amt_st=false>
																									<#assign tax_rate_st=false>
																										<#if record.item?has_content>
																											<#list record.item as item>
																												<#if (item.tax1amt?length !=0)>
																													<#assign tax_amt=true>
																													</#if>
																													<#if (item.taxamount?length !=0)>
																														<#assign tax_amt_st=true>
																														</#if>
																														<#if (item.taxrate1?length !=0)>
																															<#assign tax_rate=true>
																															</#if>
																															<#if (item.taxrate?length !=0)>
																																<#assign tax_rate_st=true>
																																</#if>
																															</#list>
																															<#assign arr_taxcode = []>
																																<table class="itemtable" style="width: 100%;">
																																	<!-- start items -->
																																	<#list record.item as item>
																																		<#if item_index==0>
																																			<thead>
																																				<tr>
																																					<th colspan="5">
																																						<#if record.custbody_xxns_stampaininglese==true>
															ITEM
																																							<#else>
															ARTICOLO
																																							</#if>
																																						</th>
																																						<th colspan="7">
																																							<#if record.custbody_xxns_stampaininglese==true>
															DESCRIPTION
																																								<#else>
															DESCRIZIONE
																																								</#if>
																																							</th>
																																							<th colspan="2">
																																								<#if record.custbody_xxns_stampaininglese==true>
															UNITS
																																									<#else>
															UNITÀ
																																									</#if>
																																								</th>
																																								<th align="center" colspan="2" line-height="150%">
																																									<#if record.custbody_xxns_stampaininglese==true>
															QTY
																																										<#else>
															QTITÀ
																																										</#if>
																																									</th>
																																									<th colspan="3" align="center">
																																										<#if record.custbody_xxns_stampaininglese==true>
															RATE
																																											<#else>
															PREZZO
																																											</#if>
																																										</th>
																																										<th align="center" colspan="5">
																																											<#if record.custbody_xxns_stampaininglese==true>
															AMOUNT
																																												<#else>
															IMPORTO
																																												</#if>
																																											</th>
																																											<#if record.custbody_xxns_showvat==true>
																																												<th colspan="4">
																																													<#if record.custbody_xxns_stampaininglese==true>
																TAX RATE
																																														<#else>
																ALIQUOTA IVA
																																														</#if>
																																													</th>
																																												</#if>
																																											</tr>
																																										</thead>
																																									</#if>
																																									<tr style="background-color:
																																										<#if (item_index % 2) == 0>#ffffff
																																											<#else>#e1e6ee
																																											</#if>">
																																											<#if record.custbody_xxns_showvendorname==true>
																																												<td colspan="5">
													${item.vendorname}
												</td>
																																												<#else>
																																													<td colspan="5">
														${item.item}
													</td>
																																												</#if>
																																												<#if record.custbody_xxns_showvendorname==true>
																																													<td colspan="7">
													${item.custcol_xxns_vendordescriptionline}
												</td>
																																													<#else>
																																														<td colspan="7">
																																															<#if record.custbody_xxns_stampaininglese==true>
													${item.custcol_xxns_engdescription}
																																																<#else>
														${item.description}
																																																</#if>
																																															</td>
																																														</#if>
																																														<td colspan="2">
												${item.units}
											</td>
																																														<td align="center" colspan="2" line-height="150%">
												${item.quantity}
											</td>
																																														<td colspan="3" align="center">
												${item.rate}
											</td>
																																														<td colspan="5" align="center">
												${item.amount}
											</td>
																																														<#if record.custbody_xxns_showvat==true>
																																															<td colspan="4">
													${item.taxrate1}
												</td>
																																														</#if>
																																													</tr>
																																													<#if item.taxcode == 'VAT:312 - Non imp. art.8, co. 1 lett. c. (ITA) DPR 633/72' || item.taxcode == 'VAT:320 - Non imp. art.8,co.2 DPR 633/72'>
																																														<#if !(arr_taxcode?seq_contains(item.taxcode))>
																																															<#assign arr_taxcode = arr_taxcode + [item.taxcode]>
																																															</#if>
																																														</#if>
																																													</#list>
																																													<!-- end items -->
																																												</table>
																																											</#if>
																																											<#if record.expense?has_content>
																																												<!-- start expense -->
																																												<#list record.expense as expense>
																																													<#if (expense.tax1amt?length !=0)>
																																														<#assign tax_amt=true>
																																														</#if>
																																														<#if (expense.taxamount?length !=0)>
																																															<#assign tax_amt_st=true>
																																															</#if>
																																															<#if (expense.taxrate1?length !=0)>
																																																<#assign tax_rate=true>
																																																</#if>
																																																<#if (expense.taxrate?length !=0)>
																																																	<#assign tax_rate_st=true>
																																																	</#if>
																																																</#list>
																																																<table class="itemtable" style="width: 100%; margin-top: 20px;">
																																																	<#list record.expense as expense>
																																																		<#if expense_index==0>
																																																			<thead>
																																																				<tr>
																																																					<th colspan="4" align="left" style="text-transform: uppercase;">
																																																						<#if record.custbody_xxns_stampaininglese==true>
															ACCOUNT
																																																							<#else>
															CONTO
																																																							</#if>
																																																						</th>
																																																						<th colspan="2" style="text-transform: uppercase;">
																																																							<#if record.custbody_xxns_stampaininglese==true>
															AMOUNT
																																																								<#else>
															IMPORTO
																																																								</#if>
																																																							</th>
																																																							<#if tax_rate>
																																																								<th colspan="2" align="right" style="text-transform: uppercase;">
																																																									<#if record.custbody_xxns_stampaininglese==true>
																TAX RATE
																																																										<#else>
																ALIQUOTA IVA
																																																										</#if>
																																																									</th>
																																																									<#elseif tax_rate_st>
																																																										<th colspan="2" align="right" style="text-transform: uppercase;">
																																																											<#if record.custbody_xxns_stampaininglese==true>
																	TAX RATE
																																																												<#else>
																	ALIQUOTA IVA
																																																												</#if>
																																																											</th>
																																																										</#if>
																																																										<#if tax_amt>
																																																											<th colspan="2" align="right" style="text-transform: uppercase;">
																																																												<#if record.custbody_xxns_stampaininglese==true>
																TAX AMOUNT
																																																													<#else>
																IMPORTO IVA
																																																													</#if>
																																																												</th>
																																																												<#elseif tax_amt_st>
																																																													<th colspan="2" align="right" style="text-transform: uppercase;">
																																																														<#if record.custbody_xxns_stampaininglese==true>
																	TAX AMOUNT
																																																															<#else>
																	IMPORTO IVA
																																																															</#if>
																																																														</th>
																																																													</#if>
																																																													<th colspan="2" align="right" style="text-transform: uppercase;">
																																																														<#if record.custbody_xxns_stampaininglese==true>
															GROSS AMOUNT
																																																															<#else>
															IMPORTO LORDO
																																																															</#if>
																																																														</th>
																																																													</tr>
																																																												</thead>
																																																											</#if>
																																																											<tr style="background-color:
																																																												<#if (expense_index % 2) == 0>#ffffff
																																																													<#else>#e1e6ee
																																																													</#if>">
																																																													<td colspan="4" align="left">
												${expense.account}
											</td>
																																																													<td colspan="2">
												${expense.amount}
											</td>
																																																													<#if tax_rate>
																																																														<td colspan="2" align="right">
													${expense.taxrate1}
												</td>
																																																														<#elseif tax_rate_st>
																																																															<td colspan="2" align="right">
														${expense.taxrate}
													</td>
																																																														</#if>
																																																														<#if tax_amt>
																																																															<td colspan="2" align="right">
													${expense.tax1amt}
												</td>
																																																															<#elseif tax_amt_st>
																																																																<td colspan="2" align="right">
														${expense.taxamount}
													</td>
																																																															</#if>
																																																															<td colspan="2" align="right">
												${expense.grossamt}
											</td>
																																																														</tr>
																																																													</#list>
																																																												</table>
																																																												<!-- end expense -->
																																																											</#if>
																																																											<#if arr_taxcode?has_content>
																																																												<span style="font-size: 8px;">${arr_taxcode?join(", ")}</span>
																																																											</#if>
																																																											<hr style="border: 2px solid; color: #657796;" />
																																																											<!-- Dynamic language variables -->
																																																											<#if record.custbody_xxns_stampaininglese==true>
																																																												<#assign l_piva="VAT REG">
																																																													<#assign l_fis="TAX CODE">
																																																														<#assign l_tot="Total">
																																																															<#assign l_taxcode="Tax Code">
																																																																<#assign l_amount="Amount">
																																																																	<#assign l_taxamount="Tax Amount">
																																																																		<#else>
																																																																			<#assign l_piva="P.IVA">
																																																																				<#assign l_fis="C.F.">
																																																																					<#assign l_tot="Totale">
																																																																						<#assign l_taxcode="Codice IVA">
																																																																							<#assign l_amount="Importo">
																																																																								<#assign l_taxamount="Importo IVA">
																																																																								</#if>
																																																																								<#macro m_somma_per_tax_code items groupField>
																																																																									<#local sum=0>
																																																																										<#local amount_sum=0>
																																																																											<#local q_sum=0>
																																																																												<#local tax_sum=0>
																																																																													<table class="body" align="right" style="width: 100%; text-align: right;">
																																																																														<thead>
																																																																															<tr style="line-height: 100%; font-size: 9px;">
																																																																																<th style="text-align: right;">${l_taxcode}</th>
																																																																																<th style="text-align: right;">%</th>
																																																																																<th style="text-align: right;">${l_amount}</th>
																																																																																<th style="text-align: right;">${l_taxamount}</th>
																																																																															</tr>
																																																																														</thead>
																																																																														<tbody>
																																																																															<#local sortedItems=items?sort_by(groupField)>
																																																																																<#local groupStart=0>
																																																																																	<#list sortedItems as item>
																																																																																		<#local fieldValue=item[groupField]>
																																																																																			<#if fieldValue!=''>
																																																																																				<#if item?is_first && item?is_last>
																																																																																					<#local sum +=item.amount>
																																																																																						<#local q_sum +=item.quantity>
																																																																																							<#local amount_sum=q_sum*item.rate>
																																																																																								<#local tax_sum+=item.tax1amt>
																																																																																									<tr style="line-height: 100%; font-size: 9px;">
																																																																																										<td style="text-align: right;">${fieldValue}</td>
																																																																																										<td style="text-align: right;">
																																																																																											<#if sum !=0>
																																																																																												<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																																																																												</#if>
																																																																																											</td>
																																																																																											<td style="text-align: right;">
																																																																																												<#setting number_format=",##0.00 €">
																																																																																													<#setting locale="it_IT">
																												${sum}
																																																																																													</td>
																																																																																													<td style="text-align: right;">
																																																																																														<#setting number_format=",##0.00 €">
																																																																																															<#setting locale="it_IT">
																												${tax_sum}
																																																																																															</td>
																																																																																														</tr>
																																																																																														<#elseif !item?is_last && sortedItems[item_index+1][groupField]!=fieldValue>
																																																																																															<#local sum +=item.amount>
																																																																																																<#local q_sum +=item.quantity>
																																																																																																	<#local amount_sum=q_sum*item.rate>
																																																																																																		<#local tax_sum+=item.tax1amt>
																																																																																																			<tr style="line-height: 100%; font-size: 9px;">
																																																																																																				<td style="text-align: right;">${fieldValue}</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#if sum !=0>
																																																																																																				<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																${sum}
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																${tax_sum}
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				<#local sum=0>
																																																																																																				<#local q_sum=0>
																																																																																																				<#local amount_sum=0>
																																																																																																				<#local tax_sum=0>
																																																																																																				<#elseif !item?is_last && sortedItems[item_index+1][groupField]==fieldValue>
																																																																																																				<#local sum +=item.amount>
																																																																																																				<#local tax_sum+=item.tax1amt>
																																																																																																				<#if q_sum??>
																																																																																																				<#local q_sum +=item.quantity>
																																																																																																				</#if>
																																																																																																				<#local amount_sum=q_sum*item.rate>
																																																																																																				<#elseif item?is_last && sortedItems[item_index-1][groupField]==fieldValue>
																																																																																																				<#local sum +=item.amount>
																																																																																																				<#local q_sum +=item.quantity>
																																																																																																				<#local amount_sum=q_sum*item.rate>
																																																																																																				<#local tax_sum+=item.tax1amt>
																																																																																																				<tr style="line-height: 100%; font-size: 9px;">
																																																																																																				<td style="text-align: right;">${fieldValue}</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#if sum !=0>
																																																																																																				<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																											${sum}
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																											${tax_sum}
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				<#elseif item?is_last && sortedItems[item_index-1][groupField]!=fieldValue>
																																																																																																				<#local sum=item.amount>
																																																																																																				<#local q_sum=item.quantity>
																																																																																																				<#local amount_sum=q_sum*item.rate>
																																																																																																				<#local tax_sum=item.tax1amt>
																																																																																																				<tr style="line-height: 100%; font-size: 9px;">
																																																																																																				<td style="text-align: right;">${fieldValue}</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#if sum !=0>
																																																																																																				<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																															${sum}
																																																																																																				</td>
																																																																																																				<td style="text-align: right;">
																																																																																																				<#setting number_format=",##0.00 €">
																																																																																																				<#setting locale="it_IT">
																																															${tax_sum}
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				</#if>
																																																																																																				</#if>
																																																																																																				</#list>
																																																																																																				</tbody>
																																																																																																				</table>
																																																																																																				</#macro>
																																																																																																				<table class="remarks" style="width: 100%;">
																																																																																																				<tr>
																																																																																																				<td align="left" colspan="2">
																																																																																																				<#if record.custbody_xxns_showvat==true>
																																																																																																				<@m_somma_per_tax_code record.item 'taxcode' ; />
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				<td align="right" colspan="2">
																																																																																																				<table class="total" style="width: 100%;">
																																																																																																				<#if record.shippingcost?length !=0>
																																																																																																				<tr class="totalrow">
																																																																																																				<td align="right">
																																																																																																				<b>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																	SHIPPING COST
																																																																																																				<#else>
																	COSTO SPEDIZIONE
																																																																																																				</#if>
																																																																																																				</b>
																																																																																																				</td>
																																																																																																				<td align="right">
															${record.shippingcost}
														</td>
																																																																																																				</tr>
																																																																																																				</#if>
																																																																																																				<tr class="totalrow">
																																																																																																				<td align="right">
																																																																																																				<b>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																SUBTOTAL
																																																																																																				<#else>
																SUBTOTALE
																																																																																																				</#if>
																																																																																																				</b>
																																																																																																				</td>
																																																																																																				<td align="right">
														${record.subtotal}
													</td>
																																																																																																				</tr>
																																																																																																				<#if record.custbody_xxns_showvat==true>
																																																																																																				<tr>
																																																																																																				<td align="right">
																																																																																																				<b>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																	TAX TOTAL
																																																																																																				<#else>
																	TOTALE IVA
																																																																																																				</#if>
																																																																																																				</b>
																																																																																																				</td>
																																																																																																				<td align="right">
															${record.taxtotal}
														</td>
																																																																																																				</tr>
																																																																																																				</#if>
																																																																																																				<tr>
																																																																																																				<td align="right">
																																																																																																				<b>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																TOTAL
																																																																																																				<#else>
																TOTALE
																																																																																																				</#if>
																																																																																																				</b>
																																																																																																				</td>
																																																																																																				<td align="right">
															${record.total}
														</td>
																																																																																																				</tr>
																																																																																																				</table>
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				</table>
																																																																																																				<div style="height: 5mm;"></div>
																																																																																																				<table class="body" style="width: 100%;">
																																																																																																				<tr>
																																																																																																				<th>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																VENDOR BANK
																																																																																																				<#else>
																BANCA FORNITORE
																																																																																																				</#if>
																																																																																																				</th>
																																																																																																				<th>
										SWIFT
									</th>
																																																																																																				<th>
										IBAN
									</th>
																																																																																																				<th>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																TERMS
																																																																																																				<#else>
																TERMINI PAGAMENTO
																																																																																																				</#if>
																																																																																																				</th>
																																																																																																				<th>
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																PAYMENT METHOD
																																																																																																				<#else>
																METODI PAGAMENTO
																																																																																																				</#if>
																																																																																																				</th>
																																																																																																				</tr>
																																																																																																				<tr>
																																																																																																				<td>
										${record.custbody_nexil_ep_vendor_bank}
									</td>
																																																																																																				<td>
										${record.custbody_otl_company_swift_code}
									</td>
																																																																																																				<td>
										${record.custbodyotl_iban_number}
									</td>
																																																																																																				<td>
										${record.terms}
									</td>
																																																																																																				<td>
										${record.custbody_nexil_payment_method}
									</td>
																																																																																																				</tr>
																																																																																																				</table>
																																																																																																				<br />
																																																																																																				<table class="remarks" style="width: 100%;">
																																																																																																				<tr>
																																																																																																				<td align="left" colspan="2">
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																NOTES
																																																																																																				<#else>
																NOTE
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				<tr>
																																																																																																				<td align="left" colspan="2">
										${record.custbody_xxns_otl_odv_note}
									</td>
																																																																																																				</tr>
																																																																																																				<tr>
																																																																																																				<td align="left" colspan="2">
																																																																																																				<#if record.custbody_xxns_stampaininglese==true>
																DELIVERY REFERENCE
																																																																																																				<#else>
																RIFERIMENTO CONSEGNA
																																																																																																				</#if>
																																																																																																				</td>
																																																																																																				</tr>
																																																																																																				<tr>
																																																																																																				<td align="left" colspan="2">
										${record.custbody_xxns_riferimentoconsegna}
									</td>
																																																																																																				</tr>
																																																																																																				</table>
																																																																																																				</body>
																																																																																																				</pdf>