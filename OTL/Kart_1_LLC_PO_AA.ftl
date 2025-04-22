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
							<span class="nameandaddress"><strong>ATTN:</strong><br />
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
						<#-- <td align="right">
							<span class="title">
								${record@title?upper_case}
							</span>
							</td> -->
					</tr>
				</table>
				<table class="addresstable" style="width: 100%; border: 1px solid #d3d3d3; padding: 5px;">
					<tr>
						<td class="addressheader" colspan="5"><b>
								${record.billaddress@label?upper_case}
							</b></td>
						<td class="addressheader" colspan="5"><b>
								${record.shipaddress@label?upper_case}
							</b></td>
					</tr>
					<#-- <tr style="border: 0px currentColor; border-image: none;">
						<td class="addressheader" colspan="5">
							<hr style="padding-top: 0px; padding-bottom: 0px; margin-top: 0px; margin-bottom: 0px; vertical-align: middle;" />
						</td>
						<td class="addressheader" colspan="5">
							<hr style="padding-top: 0px; padding-bottom: 0px; margin-top: 0px; margin-bottom: 0px; vertical-align: top;" />
						</td>
						</tr> -->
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
							Document Type
						</th>
						<th>
							${record.trandate@label?upper_case}
						</th>
						<th>
							${record.tranid@label?upper_case}
						</th>
						<#-- <th>
							${record.custbody_xxns_otl_odv_ref@label?upper_case}
							</th>
							<th>
								${record.custbody_xxns_otl_odv_doc_ref@label?upper_case}
							</th> -->
							<th>
								${record.currency@label?upper_case}
							</th>
							<#-- <th>
								${record.duedate@label?upper_case}
								</th>
								<th>
									${record.terms@label?upper_case}
								</th> -->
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
						<#-- <td>
							${record.custbody_xxns_otl_odv_ref}
							</td>
							<td>
								${record.custbody_xxns_otl_odv_doc_ref}
							</td> -->
							<td>
								${record.currency}
							</td>
							<#-- <td>
								${record.duedate}
								</td>
								<td>
									${record.terms}
								</td> -->
					</tr>
				</table>
				<table style="width: 100%;">
					<tr>
						<th>
							${record.custbody_xxns_otl_odv_ref@label?upper_case}
						</th>
						<td style="font-size: 9pt;
									padding: 5px;
									align: center;
									vertical-align: middle;
									border: .5px;
									border-color: #657796;
									border-collapse: collapse;" colspan="4">
							${record.custbody_xxns_otl_odv_ref}
						</td>
					</tr>
					<tr>
						<th>
							${record.custbody_xxns_otl_odv_doc_ref@label?upper_case}
						</th>
						<td style="font-size: 9pt;
									padding: 5px;
									align: center;
									vertical-align: middle;
									border: .5px;
									border-color: #657796;
									border-collapse: collapse;" colspan="4">
							${record.custbody_xxns_otl_odv_doc_ref}
						</td>
					</tr>
				</table>
			</macro>
			<macro id="nlfooter">
				<table class="footer" style="width: 100%;">
					<tr>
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
			<#else>font-family: Arial, NotoSans, sans-serif;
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
			background-color: #657796;
			color: #ffffff;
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
			padding: 4px 6px;
			font-size: 10pt;
		}

		table.header td.label {
			padding: 4px 6px;
			font-size: 10pt;
			font-weight: bold;
		}

		table.header td.value {
			padding: 4px 6px;
			font-size: 9pt;
		}

		table.footer td {
			padding: 0;
			font-size: 8pt;
		}

		table.itemtable th {
			font-size: 9pt;
			padding-bottom: 10px;
			padding-top: 10px;
		}

		table.itemtable td {
			font-size: 9pt;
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

		table.body {
			padding-top: 0px;
			padding-bottom: 0px;
			margin-top: 0px;
			margin-bottom: 0px;
		}

		table.body tr {
			border: 0px;
			border-collapse: collapse;
		}

		table.body th {
			font-size: 9pt;
			padding: 8px;
			align: center;
		}

		table.body td {
			font-size: 9pt;
			padding: 5px;
			align: center;
			vertical-align: middle;
			border: .5px;
			border-color: #657796;
			border-collapse: collapse;
		}

		table.total {
			page-break-inside: avoid;
		}

		tr.totalrow {
			background-color: #ffffff;
			line-height: 150%;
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
		}

		span.title {
			font-size: 18pt;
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

	<body header="nlheader" header-height="30%" footer="nlfooter" footer-height="20pt" padding="0.8in" size="Letter">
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
							<#-- check box: ${record.custbody_xxns_showvendorname} -->
								<!-- end check -->
								<table class="itemtable" style="width: 100%;">
									<!-- start items -->
									<#list record.item as item>
										<#if item_index==0>
											<thead>
												<tr>
													<#-- <th colspan="3">LINE</th> -->
														<th colspan="5">
															${item.item@label?upper_case}
														</th>
														<th colspan="7">
															${item.description@label?upper_case}
														</th>
														<th colspan="2">
															${item.units@label?upper_case}
														</th>
														<th align="center" colspan="2" line-height="150%">QTY</th>
														<th colspan="3" align="center">
															${item.rate@label?upper_case}
														</th>
														<th align="center" colspan="5">
															${item.amount@label?upper_case}
														</th>
														<#if record.custbody_xxns_showvat==true>
															<#if tax_amt>
																<th colspan="4">
																	${item.tax1amt@label?upper_case}
																</th>
																<#elseif tax_amt_st>
																	<th colspan="4">
																		${item.taxamount@label?upper_case}
																	</th>
															</#if>
														</#if>
														<!-- <th align="center" colspan="3">
${item.quantity@label?upper_case}
</th> -->
														<th align="center" colspan="5">
															${item.taxcode@label?upper_case}
														</th>
														<#-- <th align="center" colspan="5">
															${item.rate@label?upper_case}
															</th>
															<th align="center" colspan="5">
																${item.amount@label?upper_case}
															</th> -->
												</tr>
											</thead>
										</#if>
										<tr style="background-color: <#if (item_index % 2) == 0>#ffffff<#else>#e1e6ee</#if>">
											<#-- <td colspan="3">
												${item.line}
												</td> -->
												<#if record.custbody_xxns_showvendorname==true>
													<td colspan="5">
														${item.vendorname}
													</td>
													<#else>
														<td colspan="5">
															${item.item}
														</td>
												</#if>
												<#-- <td colspan="5">
													${item.item}
													</td> -->
													<#if record.custbody_xxns_showvendorname==true>
														<td colspan="7">
															${item.custcol_xxns_vendordescriptionline}
														</td>
														<#else>
															<td colspan="7">
																${item.description}
															</td>
													</#if>
													<#-- <td colspan="7">
														${item.description}
														</td> -->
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
															<#if tax_amt>
																<td colspan="4">
																	${item.tax1amt}
																</td>
																<#elseif tax_amt_st>
																	<td colspan="4">
																		${item.taxamount}
																	</td>
															</#if>
														</#if>
														<td colspan="5" align="center">
															${item.taxcode}
														</td>
														<#-- <#if item.rate?length !=0>
															<#assign localcurrency=item.rate?string[0] />
															<#elseif item.amount?length !=0>
																<#assign localcurrency=item.amount?string[0] />
																<#else>
																	<#assign localcurrency="$" />
						</#if>
						<#assign rateval=item.rate?string(",##0.00") />
						<#assign amtval=item.amount?string(",##0.00") />
						<td align="right" colspan="5">
							${localcurrency}${rateval}
						</td>
						<td align="right" colspan="5">
							${localcurrency}${amtval}
						</td> -->
						</tr>
						</#list><!-- end items -->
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
													${expense.account@label}
												</th>
												<th colspan="2" style="text-transform: uppercase;">
													${expense.amount@label}
												</th>
												<#if tax_rate>
													<th colspan="2" align="right" style="text-transform: uppercase;">
														${expense.taxrate1@label}
													</th>
													<#elseif tax_rate_st>
														<th colspan="2" align="right" style="text-transform: uppercase;">
															${expense.taxrate@label}
														</th>
												</#if>
												<#if tax_amt>
													<th colspan="2" align="right" style="text-transform: uppercase;">
														${expense.tax1amt@label}
													</th>
													<#elseif tax_amt_st>
														<th colspan="2" align="right" style="text-transform: uppercase;">
															${expense.taxamount@label}
														</th>
												</#if>
												<th colspan="2" align="right" style="text-transform: uppercase;">
													${expense.grossamt@label}
												</th>
											</tr>
										</thead>
									</#if>
									<tr style="background-color: <#if (expense_index % 2) == 0>#ffffff<#else>#e1e6ee</#if>">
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
						<#-- <span style="font-size: 8px;">*${record.custbody_xxns_diciturastandardpo}
							</span> -->
							<hr style="border: 2px solid; color: #657796;" />
							<!-- Variabili globali in base alla lingua -->
							<#if .locale=="it_IT">
								<#assign l_piva="P.IVA">
									<#assign l_fis="C.F.">
										<#assign l_tot="Totale">
											<#else>
												<#assign l_piva="VAT REG">
													<#assign l_fis="F.C.">
														<#assign l_tot="Total">
							</#if>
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
																	<#local fieldValue=item[groupField]>
																		<#if fieldValue!=''>
																			<!-- Se ha un solo elemento -->
																			<#if item?is_first && item?is_last>
																				<#local sum +=item.amount>
																					<#local q_sum +=item.quantity>
																						<#local amount_sum=q_sum*item.rate>
																							<#local tax_sum+=item.tax1amt>
																								<tr style="line-height: 100%; font-size: 9px;">
																									<td colspan="2" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
																										<p style="text-align: right; align: right;">
																											${item.amount@label}:</p>
																										<p style="text-align: right; align: right;">
																											${fieldValue}
																											<#if sum !=0>
																												<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																											</#if>
																										</p>
																									</td>
																									<td align="right" colspan="4" style="text-align: right;">
																										<#setting number_format=",##0.00 €">
																											<#setting locale="it_IT">
																												<p style="text-align: right; align: right;">
																													${sum}
																												</p>
																												<p style="text-align: right; align: right;">
																													${tax_sum}
																												</p>
																									</td>
																								</tr>
																								<!-- Se cambio gruppo e non è l'ultimo -->
																								<#elseif !item?is_last && sortedItems[item_index+1]
																									[groupField]
																									!=fieldValue>
																									<#local sum +=item.amount>
																										<#local q_sum +=item.quantity>
																											<#local amount_sum=q_sum*item.rate>
																												<#local tax_sum+=item.tax1amt>
																													<tr style="line-height: 100%; font-size: 9px;">
																														<td colspan="2" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
																															<p style="text-align: right; align: right;">
																																${item.amount@label}:</p>
																															<p style="text-align: right; align: right;">
																																${fieldValue}
																																<#if sum !=0>
																																	<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																</#if>
																															</p>
																														</td>
																														<td align="right" colspan="4" style="text-align: right;">
																															<#setting number_format=",##0.00 €">
																																<#setting locale="it_IT">
																																	<p style="text-align: right; align: right;">
																																		${sum}
																																	</p>
																																	<p style="text-align: right; align: right;">
																																		${tax_sum}
																																	</p>
																														</td>
																													</tr>
																													<#local sum=0>
																														<#local q_sum=0>
																															<#local amount_sum=0>
																																<#local tax_sum=0>
																																	<!-- Se non cambio gruppo e non è l'ultimo -->
																																	<#elseif !item?is_last && sortedItems[item_index+1]
																																		[groupField]==fieldValue>
																																		<#local sum +=item.amount>
																																			<#local tax_sum+=item.tax1amt>
																																				<#if q_sum??>
																																					<#local q_sum +=item.quantity>
																																				</#if>
																																				<#local amount_sum=q_sum*item.rate>
																																					<!-- Se non cambio gruppo ed è l'ultimo -->
																																					<#elseif item?is_last && sortedItems[item_index-1]
																																						[groupField]==fieldValue>
																																						<#local sum +=item.amount>
																																							<#local q_sum +=item.quantity>
																																								<#local amount_sum=q_sum*item.rate>
																																									<#local tax_sum+=item.tax1amt>
																																										<tr style="line-height: 100%; font-size: 9px;">
																																											<td colspan="2" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
																																												<p style="text-align: right; align: right;">
																																													${item.amount@label}:</p>
																																												<p style="text-align: right; align: right;">
																																													${fieldValue}
																																													<#if sum !=0>
																																														<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																													</#if>
																																												</p>
																																											</td>
																																											<td align="right" colspan="4" style="text-align: right;">
																																												<#setting number_format=",##0.00 €">
																																													<#setting locale="it_IT">
																																														<p style="text-align: right; align: right;">
																																															${sum}
																																														</p>
																																														<p style="text-align: right; align: right;">
																																															${tax_sum}
																																														</p>
																																											</td>
																																										</tr>
																																										<!-- Se cambio gruppo ed è l'ultimo -->
																																										<#elseif item?is_last && sortedItems[item_index-1]
																																											[groupField]
																																											!=fieldValue>
																																											<#local sum=item.amount>
																																												<#local q_sum=item.quantity>
																																													<#local amount_sum=q_sum*item.rate>
																																														<#local tax_sum=item.tax1amt>
																																															<tr style="line-height: 100%; font-size: 9px;">
																																																<td colspan="2" style="align: right;  font-weight: bold; color: #333333; text-align: right;">
																																																	<p style="text-align: right; align: right;">
																																																		${item.amount@label}:</p>
																																																	<p style="text-align: right; align: right;">
																																																		${fieldValue}
																																																		<#if sum !=0>
																																																			<#setting number_format="0"> (${(tax_sum*100/sum)?round} %)
																																																		</#if>
																																																	</p>
																																																</td>
																																																<td align="right" colspan="4" style="text-align: right;">
																																																	<#setting number_format=",##0.00 €">
																																																		<#setting locale="it_IT">
																																																			<p style="text-align: right; align: right;">
																																																				${sum}
																																																			</p>
																																																			<p style="text-align: right; align: right;">
																																																				${tax_sum}
																																																			</p>
																																																</td>
																																															</tr>
																			</#if>
																		</#if>
															</#list>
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
													<!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
													<td align="right"><b>
															${record.shippingcost@label?upper_case}
														</b></td>
													<td align="right">
														${record.shippingcost}
													</td>
												</tr>
											</#if>
											<tr class="totalrow">
												<!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
												<td align="right"><b>
														${record.subtotal@label?upper_case}
													</b></td>
												<td align="right">
													${record.subtotal}
												</td>
											</tr>
											<#-- <#if record.custbody_xxns_showvat==true> -->
												<tr>
													<!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
													<td align="right"><b>
															${record.taxtotal@label?upper_case}
														</b></td>
													<td align="right">
														${record.taxtotal}
													</td>
												</tr>
												<#-- </#if> -->
													<tr>
														<!-- <td background-color="#ffffff" colspan="4">&nbsp;</td> -->
														<td align="right"><b>
																${record.total@label?upper_case}
															</b></td>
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
										${record.custbody_nexil_ep_vendor_bank@label?upper_case}
									</th>
									<th>
										${record.custbody_otl_company_swift_code@label?upper_case}
									</th>
									<th>
										${record.custbodyotl_iban_number@label?upper_case}
									</th>
									<th>
										${record.terms@label?upper_case}
									</th>
									<th>
										${record.custbody_nexil_payment_method@label?upper_case}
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
										${record.custbody_xxns_otl_odv_note@label?upper_case}
									</td>
								</tr>
								<tr>
									<td align="left" colspan="2">
										${record.custbody_xxns_otl_odv_note}
									</td>
								</tr>
								<tr>
									<td align="left" colspan="2">
										${record.custbody_xxns_riferimentoconsegna@label?upper_case}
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