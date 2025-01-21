<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<#-- Setting Customer's preferred language-->
<#if record.custbody_alf_tx_print_details.custrecord_alf_cust_locale?has_content>
	<#setting locale = record.custbody_alf_tx_print_details.custrecord_alf_cust_locale>
</#if>
<#-- Implementation for Single Instance accounts -->
<#if !subsidiary??>
	<#assign subsidiary = companyinformation + {
	"logo@url": companyinformation.logoUrl,
	"federalidnumber": companyinformation.employerid,
	"country": {
	"internalid": companyinformation.country
	},
	"mainaddress": {
	"addrphone": companyinformation.phone
	},
	"id": 0
	}>
	<#if record.custbody_alf_cfg?has_content>
		<#assign subsidiary = subsidiary + {
		"custrecord_alf_sub_logo_width": record.custbody_alf_cfg.custrecord_alf_cfg_si_logo_w,
		"custrecord_alf_sub_logo_height": record.custbody_alf_cfg.custrecord_alf_cfg_si_logo_h
		}>
	</#if>
</#if>
<#-- Computation of footer height -->
<#assign footerHeight = 78>
<#if subsidiary.custrecord_alf_share_capital?length != 0 || subsidiary.custrecord_alf_sic_code?length != 0>
	<#assign footerHeight = footerHeight + 13>
</#if>
<#if subsidiary.custrecord_alf_managing_director?length != 0>
	<#assign footerHeight = footerHeight + 13>
</#if>
<#if subsidiary.custrecord_alf_other_legal_info?length != 0>
	<#assign footerHeight = footerHeight + 13>
</#if>
<#assign footerHeight = footerHeight?string + "pt">
<#-- Configuration assignments -->
<#assign primaryBackground = '#E9E9E9'>
<#assign primaryText = '#000000'>
<#assign footerBackground = '#E9E9E9'>
<#assign footerText = '#000000'>
<#assign secondaryBackground = '#FBFBFB'>
<#assign printDiscountAsColumn = false>
<#if record.custbody_alf_cfg?has_content>
	<#if record.custbody_alf_cfg.custrecord_alf_cfg_primary_color?has_content>
		<#assign primaryBackground = record.custbody_alf_cfg.custrecord_alf_cfg_primary_color>
	</#if>
	<#assign primaryText = record.custbody_alf_cfg.custrecord_alf_cfg_primary_text>
	<#if record.custbody_alf_cfg.custrecord_alf_cfg_footer_color?has_content>
		<#assign footerBackground = record.custbody_alf_cfg.custrecord_alf_cfg_footer_color>
	</#if>
	<#assign footerText = record.custbody_alf_cfg.custrecord_alf_cfg_footer_text>
	<#if record.custbody_alf_cfg.custrecord_alf_cfg_secondary_color?has_content>
		<#assign secondaryBackground = record.custbody_alf_cfg.custrecord_alf_cfg_secondary_color>
	</#if>
	<#assign printDiscountAsColumn = isTrue(record.custbody_alf_cfg.custrecord_alf_cfg_discount_in_column)>
</#if>

<#-- Updating the locale for Hebrew and Indonesian languages to support the latest language codes -->
<#if .locale == "iw_IL">
    <#assign currentLocale = "he_IL">
<#elseif .locale == "in_ID">
    <#assign currentLocale = "id_ID">
<#else>
    <#assign currentLocale = .locale>
</#if>

<#-- Translation Collection -->
<#assign tc = nstranslation.load({
	"collections":[{
		"alias": "default",
		"collection": (Translation_collection?has_content)?then(Translation_collection.collection,"custcollection_alf_transaction_template"),
		"keys": ["PAGING","TITLE","HEADER_TOTAL","HEADER_SHIPTO","HEADER_BILLTO",
		        "HEADER_DATE","HEADER_CUST_INF","HEADER_METHOD_OF_PAYMENT","HEADER_ISSUER","HEADER_ISSUER_INF","HEADER_CUST_NUMBER",
				"HEADER_VAT_REG_NUMBER","HEADER_TAX_REG_NUMBER","HEADER_GST_REG_NUMBER",
				"HEADER_REG_NUMBER","HEADER_REG_NUMBER_DE","HEADER_REG_NUMBER_FR","HEADER_LATE_PAYMENT",
				"HEADER_REG_NUMBER_NL","HEADER_PURCHASE_ORDER","HEADER_PAYMENT_REFERENCE",
				"HEADER_PAYMENT_INFORMATION","HEADER_PAYMENT_TERMS","HEADER_SALES_ORDER",
				"HEADER_CURRENCY","HEADER_PROJECT","HEADER_DUE_DATE","LINEHEADER_LINE",
				"LINEHEADER_ITEM", "LINEHEADER_DESCRIPTION", "LINEHEADER_QTY", "LINEHEADER_UNIT",
		 		"LINEHEADER_RATE", "LINEHEADER_NETAMT",
		  		"LINEHEADER_VAT","LINEHEADER_TAX","LINEHEADER_GST",
		  		"LINEHEADER_VATAMT","LINEHEADER_TAXAMT","LINEHEADER_GSTAMT",
		   		"LINEHEADER_DISCOUNT", "LINEHEADER_TOTALAMT","LINEHEADER_TOTALAMT_TAX",
				"LINEHEADER_TOTALAMT_GST","LOT_NUMBER","EXPIRYDATE_OF_LOT_NO","SERIAL_NUMBER","SUBTOTAL_SHIPPING", "SUBTOTAL_INVOICEDISCOUNT", "SUBTOTAL_PAYMENTDISCOUNTAMOUNT", "SUBTOTAL_PAYMENTDISCOUNTDATE",
				"SUBTOTAL_TOTALEXCLVAT","SUBTOTAL_TOTALEXCLTAX","SUBTOTAL_TOTALEXCLGST",
				"SUBTOTAL_GST_HST", "SUBTOTAL_PST" ,"SUBTOTAL_VATTOTALINBASE","SUBTOTAL_TAXTOTALINBASE","SUBTOTAL_GSTTOTALINBASE",
				"SUBTOTAL_VATTOTAL","SUBTOTAL_TAXTOTAL","SUBTOTAL_GSTTOTAL", "SUBTOTAL_TOTAL",
				"SUBTOTAL_HAVEPREPAID", "SUBTOTAL_AMOUNTDUE",
				"VATSUMMARY_TITLE","TAXSUMMARY_TITLE","GSTSUMMARY_TITLE",
				"VATSUMMARY_PERCENT","TAXSUMMARY_PERCENT","GSTSUMMARY_PERCENT",
				"VATSUMMARY_NETAMOUNT","VATSUMMARY_VATAMOUNT","TAXSUMMARY_TAXAMOUNT","GSTSUMMARY_GSTAMOUNT",
				"VATSUMMARY_AMOUNTINCLVAT","TAXSUMMARY_AMOUNTINCLTAX","GSTSUMMARY_AMOUNTINCLGST",
				"FOOTER_MANAGING_DIRECTOR","FOOTER_SIC_CODE","FOOTER_SHARE_CAPITAL","FOOTER_PHONE",
				"FOOTER_FAX", "TRANSACTION_SUBTITLE_DUPLICATE", "TRANSACTION_SUBTITLE_DRAFT",
				"TRANSACTION_SUBTITLE_COPY", "NO_PAYMENT_DISCOUNT_APPLIES",
				"PAYMENT_TERMS_INSTALLMENTNO","PAYMENT_TERMS_DUEDATE",
				"PAYMENT_TERMS_AMOUNT","PAYMENT_TERMS_DUEAMOUNT","PAYMENT_TERMS_STATUS","MEMO"
				],
		"locale": currentLocale
	}]
})>

<#assign localizedTC = nstranslation.selectLocale({
	"handle": tc,
	"locale": currentLocale
})>

<#-- This function fetches default or custom texts provided on the Customize Documentation Template Page-->
<#function translate x>
	<#assign keyLength = (x?length > 25)?then(25, x?length)>
	<#assign customLabel = record.custbody_alf_cust_inv_translations['custrecord_alf_' + x?substring(0, keyLength) + '@label']>

	<#if customLabel?length != 0 && !customLabel?contains("%EMPTY%")>
		<#return customLabel?contains("%DUPL%")?then(customLabel[0..customLabel?index_of("%DUPL%")-1],customLabel)>
	</#if>

	<#return localizedTC.default[x]>
</#function>

<#-- This function returns label keys for the position(y) mentioned(eg. position can be 01 = Header , 02 = Body , 03 = Footer-->
<#function getExternalLabels y>
<#local yPosKeys = []>
<#if record.custbody_alf_tx_print_details?has_content && record.custbody_alf_cfg.custrecord_alf_extenal_labels?has_content>
    <#assign externalLabelFld = record.custbody_alf_cfg.custrecord_alf_extenal_labels?eval_json>
    <#assign externalLabelFldKeys = externalLabelFld.Keys>
    <#if externalLabelFldKeys?has_content>
        <#list externalLabelFldKeys as key>
            <#if key?ends_with(y+'_x')>
                <#local yPosKeys = yPosKeys + [key] >
            </#if>
        </#list>
    </#if>
</#if>
<#return yPosKeys>
</#function>

<#-- This function returns labels for the respective keys-->
<#function getFieldsLabel label key>
	<#assign returnLabel = label>
	<#assign currentLocale=.locale>
	<#if label?contains("%EMPTY%")>
			<!-- toggling to english to get label -->
			<#setting locale = 'en_US'>
			<#assign returnLabel = record.custbody_alf_cust_inv_translations[key+'@label']>
			<#setting locale = currentLocale>
	</#if>

	<#if returnLabel?contains("%DUPL%")>
		<#return returnLabel?contains("%DUPL%")?then(returnLabel[0..returnLabel?index_of("%DUPL%")-1],returnLabel)>
	</#if>
	<#if returnLabel?contains("%EMPTY%")>
	    <#return returnLabel?substring(7,returnLabel?length)>
	</#if>
	<#return returnLabel>
</#function>

<#-- this function is for translatable subsidiary fields which do not have entries in the translation collection -->
<#function translateSubsidiaryFields x>
	<#assign notesFld = subsidiary['custrecord_alf_custom_'+x]>
	<#if notesFld?has_content>
		<#assign notesObj = notesFld?eval_json>
		<#if notesObj[currentLocale]?has_content>
			<#return notesObj[currentLocale]>
		</#if>
	</#if>

	<#assign y = x + '_' + subsidiary.id>
	<#assign keyLength = (y?length > 25)?then(25, y?length)>
	<#assign customLabel = record.custbody_alf_cust_inv_translations['custrecord_alf_' + y?substring(0, keyLength) + '@label']>

	<#if customLabel?length != 0 && !customLabel?contains("%EMPTY%")>
		<#return customLabel?contains("%DUPL%")?then(customLabel[0..customLabel?index_of("%DUPL%")-1],customLabel)>
	</#if>

	<#return subsidiary['custrecord_alf_'+x]>
</#function>

<#-- Support Right to Left Rendering for Arabic and Hebrew languages-->
<#assign left_align = "left">
<#function isRTL>
	<!-- RTL support for both the old and new language codes for Hebrew -->
	<#if .locale == "ar" || .locale == "iw_IL" || currentLocale == "he_IL">
		<#assign left_align = "right">
		<#return true>
	<#else>
		<#return false>
	</#if>
</#function>

<#assign tax_type = 'VAT'>
<#if subsidiary.custrecord_alf_tax_type == 'Tax' || subsidiary.custrecord_alf_tax_type == '2'>
	<#assign tax_type = 'TAX'>
<#elseif subsidiary.custrecord_alf_tax_type == 'GST' || subsidiary.custrecord_alf_tax_type == '3'>
	<#assign tax_type = 'GST'>
</#if>

<pdf>
<head>
	<link type="font" name="NotoSansFont" subtype="TrueType" src="${record.custbody_alf_cfg.custrecord_alf_font_file_url?html}" src-bold="${record.custbody_alf_cfg.custrecord_alf_bold_font_file_url?html}" bytes="2" />
	<#if .locale == "zh_CN">
		<link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
	<#elseif .locale == "zh_TW">
		<link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
	<#elseif .locale == "ja_JP">
		<link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
	<#elseif .locale == "ko_KR">
		<link name="NotoSansCJKkr" type="font" subtype="opentype" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
	</#if>
    <macrolist>
		<#-- HEADER Section	-->
        <macro id="nlheader">
			<table class="header" style="width: 100%;">
				<tr>
					<td width="33.3%"></td>
					<td width="33.3%"></td>
					<td width="33.3%"></td>
				</tr>
				<tr>
					<#-- Computation of Logo Size-->
					<#assign maxLogoWidth = 217>
					<#assign maxLogoHeight = 100>
					<#assign logoWidth = maxLogoWidth>
					<#assign logoHeight = maxLogoHeight>
					<#if subsidiary.custrecord_alf_sub_logo_width?has_content && subsidiary.custrecord_alf_sub_logo_height?has_content>
						<#assign logoWidth = subsidiary.custrecord_alf_sub_logo_width>
						<#assign logoHeight = subsidiary.custrecord_alf_sub_logo_height>
						<#assign ratio = min([maxLogoWidth / logoWidth, maxLogoHeight / logoHeight])>
							<#if ratio lt 1>
								<#assign logoWidth = logoWidth * ratio>
								<#assign logoHeight = logoHeight * ratio>
							</#if>
					</#if>
					<#if isRTL()>
						<td class="logo" rowspan="3">
							<#assign logoUrl = subsidiary.logo@url?has_content?then(subsidiary.logo@url, companyinformation.logoUrl)>
							<#--  <#if logoUrl?length != 0><img src="${logoUrl}" width="${logoWidth}px" height="${logoHeight}px"/></#if>  -->
							<#if logoUrl?length != 0><img src="${logoUrl}"/></#if>
						</td>
					</#if>
					<td colspan="2">
						<#assign title = 'TITLE'>
						<#if !isRTL()>
							<span class="title">${translate(title)}</span>
							<span class="titleSmall">#${record.tranid}</span>
						<#else>
							<span class="titleSmall">${record.tranid}#</span>
							<span class="title">${translate(title)}</span>
						</#if>
					</td>
					<#if !isRTL()>
						<td class="logo" rowspan="3">
							<#assign logoUrl = subsidiary.logo@url?has_content?then(subsidiary.logo@url, companyinformation.logoUrl)>
							<#--  <#if logoUrl?length != 0><img src="${logoUrl}" width="${logoWidth}px" height="${logoHeight}px"/></#if>  -->
							<#if logoUrl?length != 0><img src="${logoUrl}"/></#if>
						</td>
					</#if>
				</tr>
				<tr>
					<td colspan="2">
						<#assign header_date = 'HEADER_DATE'>
						<#if !isRTL()>
							<span class="label">${translate(header_date)}</span>
						</#if>
						<span class="body">${record.trandate}</span>
						<#if isRTL()>
							<span class="label">${translate(header_date)}</span>
						</#if>
					</td>
				</tr>
				<#-- This function displays External labels and it's field values at Header Position i.e. 01 -->
				<#list getExternalLabels('01') as key>
					<#if key?has_content>
						<#assign recBodyFld = key?substring(0,(key?length)-5)?replace('custrecord','custbody')>
						<#if record[recBodyFld]?has_content>
						<tr>
						 	<td>
								<#assign fieldLabel = getFieldsLabel(record.custbody_alf_cust_inv_translations['custrecord' + recBodyFld?substring(8)+'_01_x'+ '@label'],'custrecord' + recBodyFld?substring(8)+'_01_x')+':'>
								<span class="label">${fieldLabel}</span>
								<span class="body">${record[recBodyFld]}</span>
							</td>
						</tr>
						</#if>
					</#if>
				</#list>
				<tr>
					<#if !isRTL()><td></td></#if>

					<#assign TRANSACTION_SUBTITLE_DUPLICATE = 'TRANSACTION_SUBTITLE_DUPLICATE'>
					<#assign TRANSACTION_SUBTITLE_DRAFT = 'TRANSACTION_SUBTITLE_DRAFT'>
					<#assign TRANSACTION_SUBTITLE_COPY = 'TRANSACTION_SUBTITLE_COPY'>

					<td class="duplicate titleSmall">
						<#--  <#if record.custbody_alf_tx_print_details.custrecord_alf_print_mark?has_content>
							<#if record.custbody_alf_tx_print_details.custrecord_alf_print_mark == "Duplicate">
								${translate(TRANSACTION_SUBTITLE_DUPLICATE)}
							<#elseif record.custbody_alf_tx_print_details.custrecord_alf_print_mark == "Draft">
								${translate(TRANSACTION_SUBTITLE_DRAFT)}
							<#elseif record.custbody_alf_tx_print_details.custrecord_alf_print_mark == "Copy">
								${translate(TRANSACTION_SUBTITLE_COPY)}
							</#if>
						</#if>  -->
					</td>
					<#if isRTL()><td></td></#if>
				</tr>
			</table>
        </macro>
		<#-- FOOTER SECTION-->
        <macro id="nlfooter">
            <table class="footer" style="width: 100%; margin: 0 -0.5in 0 -0.5in; padding: 20px 0.5in 0.4in 0.5in">
				<#assign bankDetailsRowSpan = 1>
				<#if subsidiary.custrecord_alf_share_capital?length != 0 || subsidiary.custrecord_alf_sic_code?length != 0>
					<#assign bankDetailsRowSpan = bankDetailsRowSpan + 1>
				</#if>
				<#if subsidiary.custrecord_alf_managing_director?length != 0>
					<#assign bankDetailsRowSpan = bankDetailsRowSpan + 1>
				</#if>
				<tr style="padding-bottom: 3px">
					<td width="33.3%">${record.custbody_alf_subsidiary_address}</td>
					<td width="33.3%">
						<#assign footer_phone = 'FOOTER_PHONE'>
						<#if subsidiary.mainaddress.addrphone?has_content>${translate(footer_phone)} ${subsidiary.mainaddress.addrphone}<br /></#if>
						<#assign footer_fax = 'FOOTER_FAX'>
						<#if subsidiary.fax?has_content>${translate(footer_fax)} ${subsidiary.fax}<br /></#if>
						${subsidiary.email}<br />${record.subsidiary.url}</td>
					<td width="33.3%" rowspan="${bankDetailsRowSpan}">
						<#-- hardcoded per alf_mop_types list -->
						<#if record.custbody_alf_mop_print_on_invoice.custrecord_alf_mop_print_on_invoice.internalid == "1">
							${record.custbody_alf_trans_bank_details.custrecord_alf_bank_det_to_print}
						<#elseif record.custbody_alf_mop_print_on_invoice.custrecord_alf_mop_print_on_invoice.internalid == "2">
							${record.custbody_alf_trans_bank_details.custrecord_alf_bank_det_dd_details}
						</#if>
					</td>
				</tr>
				<#if subsidiary.custrecord_alf_share_capital?length != 0 || subsidiary.custrecord_alf_sic_code?length != 0>
				<tr>
					<td>
						<#if subsidiary.custrecord_alf_share_capital?length != 0>
						<#assign FOOTER_SHARE_CAPITAL = 'FOOTER_SHARE_CAPITAL'>
						${translate(FOOTER_SHARE_CAPITAL)} ${subsidiary.custrecord_alf_share_capital}
						</#if>
					</td>
					<td>
						<#if subsidiary.custrecord_alf_sic_code?length != 0>
							<#assign FOOTER_SIC_CODE = 'FOOTER_SIC_CODE'>
							${translate(FOOTER_SIC_CODE)} ${subsidiary.custrecord_alf_sic_code}
						</#if>
					</td>
				</tr>
				</#if>
				<#if subsidiary.custrecord_alf_managing_director?length != 0>
					<tr>
						<#assign FOOTER_MANAGING_DIRECTOR = 'FOOTER_MANAGING_DIRECTOR'>
						<td colspan="2">${translate(FOOTER_MANAGING_DIRECTOR)} ${subsidiary.custrecord_alf_managing_director}</td>
					</tr>
				</#if>
				<#if subsidiary.custrecord_alf_other_legal_info?length != 0>
					<tr>
						<#assign other_legal_info = 'other_legal_info'>
						<td style="font-style: italic" colspan="3">${translateSubsidiaryFields(other_legal_info)}</td>
					</tr>
				</#if>
				<#-- This function displays External labels and it's field values at Footer Position i.e. 03 -->
				<#list getExternalLabels('03') as key>
					<#if key?has_content>
					<#assign recBodyFld = key?substring(0,(key?length)-5)?replace('custrecord','custbody')>
					<#if record[recBodyFld]?has_content>
						<tr>
							<td>
								<#assign fieldLabel = getFieldsLabel(record.custbody_alf_cust_inv_translations['custrecord' + recBodyFld?substring(8)+'_03_x'+ '@label'],'custrecord' + recBodyFld?substring(8)+'_03_x')+':'>
								<span class="label">${fieldLabel}</span>
								<span class="body">${record[recBodyFld]}</span>
							</td>
						</tr>
					</#if>
				</#if>
				</#list>
				<tr style="margin-top: 20px">
					<#assign TITLE = 'TITLE'>
					<td colspan="2"><p class="label">${translate(TITLE)} #${record.tranid}</p></td>
					<#assign pg1 = "$" + "{pageNumber}">
					<#assign pg2 = "<pagenumber/>">
					<#assign pg3 = "$" + "{totalPages}">
					<#assign pg4 = "<totalpages/>">
					<#assign pg0 = "PAGING">
					<td style="padding: 0; vertical-align: middle"><p class="body" align="right" text-align="right">${translate(pg0)?replace(pg1, pg2)?replace(pg3, pg4)}</p></td>
				</tr>
			</table>
        </macro>
    </macrolist>
    <style type="text/css">
		* {
			<#if .locale == "zh_CN">
				font-family:  NotoSansCJKsc, NotoSans, sans-serif;
			<#elseif .locale == "zh_TW">
				font-family: NotoSansCJKtc, NotoSans, sans-serif;
			<#elseif .locale == "ja_JP">
				font-family: NotoSansCJKjp, NotoSans, sans-serif;
			<#elseif .locale == "ko_KR">
				font-family: NotoSansCJKkr, NotoSans, sans-serif;
			<#else>
				font-family: NotoSansFont, sans-serif;
			</#if>
			<#if isRTL()>
				direction: rtl;
				align: right;
			</#if>
		}
		table {
			table-layout: fixed;
		}
		table.itemtable {
			table-layout: auto;
		}
        th, td {
			/*border: 1px solid black; /* for layout debugging */
        }
        table.header td {
            padding: 0px;
        }
		table.addresstable td {
			padding: 0px;
		}
        table.footer td {
            padding: 1px 5px 2px 0;
        }
        table.itemtable th, table.itemtable td {
            padding: 8px 3px;
        }
        table.infobox th {
            padding: 4px 0 4px 5px;
			margin-bottom: 3px;
        }
		table.infobox td {
			padding: 1px 0 3px 5px;
		}
		table.paymentinfo th {
			padding: 4px 0 4px 5px;
			margin-bottom: 3px;
		}
		table.paymentinfo td {
			padding: 1px 0 3px 5px;
		}
		table.paymentinfo, table.subtotal, table.vatsummary, table.lotorserialnumber {
			page-break-inside: avoid;
		}
		table.subpaymentinfo {
			page-break-inside: avoid;
		}
		table.subtotal th {
			vertical-align: middle;
		}
		table.subtotal th, table.subtotal td {
			padding: 1px 5px 3px 0;
		}
		table.vatsummary th, table.vatsummary td {
			padding: 4px 3px;
		}
		table.subpaymentinfo th, table.subpaymentinfo td {
			padding: 4px 3px;
		}
		table.lotorserialnumber th, table.lotorserialnumber td {
			padding-top: 2px;
			padding-bottom: 2px
		}
		td.logo img {
			padding-right: 1px;
		}
		td.duplicate {
			align: center;
			vertical-align: middle;
			color: #AEAEAE;
			text-transform: uppercase;
		}
        tr.totalrow {
			padding: 7px 3px 7px 0;
        }
        td.addressheader {
            padding-right: 10px;
        }
        td.address {
			padding-top: 2px;
			padding-right: 10px;
        }
		td.totalboxheader {
			padding: 3px 3px 0 3px;
			font-size: 12pt;
		}
		td.totalbox {
			padding: 8px 3px 3px 3px;
			align: right;
		}
		table.itemtable td, table.vatsummary td {
			border-bottom: 1px solid ${primaryBackground};
		}
        .title {
            font-size: 21pt;
			line-height: 38px;
        }
		.titleSmall, td.totalbox {
			font-size: 17pt;
			line-height: 38px;
		}
		.body, td.address, table.infobox td, table.subtotal td {
			font-size: 8pt;
			line-height: 14px;
		}
		.bodySmall, table.itemtable td, table.vatsummary td, table.footer td {
			font-size: 7pt;
			line-height: 13px;
		}
		table.subpaymentinfo td {
			font-size: 7pt;
			line-height: 13px;
		}
		table.lotorserialnumber td {
			font-size: 7pt;
			line-height: 10px;
		}
		.label, td.addressheader, td.totalboxheader, table.subtotal th {
			font-size: 8pt;
			line-height: 14px;
			font-weight: bold;
		}
		.labelSmall, table.infobox th, table.itemtable th, table.vatsummary th, table.paymentinfo th {
			font-size: 7pt;
			line-height: 9px;
			font-weight: bold;
		}
		table.subpaymentinfo th {
			font-size: 7pt;
			line-height: 9px;
			font-weight: bold;
		}
		table.lotorserialnumber th {
			font-size: 7pt;
			line-height: 9px;
			font-weight: 500;
		}
		.labelBig, tr.totalrow th, tr.totalrow td {
			font-size: 9pt;
			line-height: 14px;
			font-weight: bold;
		}
		.zebra {
			background-color: ${secondaryBackground};
		}
		td.totalboxheader, td.totalbox, table.infobox th, table.itemtable th, table.vatsummary th, tr.totalrow, table.paymentinfo th {
			background-color: ${primaryBackground};
			color: ${primaryText};
		}
		table.subpaymentinfo th {
			background-color: ${primaryBackground};
			color: ${primaryText};
		}
		table.lotorserialnumber th {
			color: ${primaryText};
			border-bottom: 1px solid ${primaryBackground};
		}
		table.footer {
			background-color: ${footerBackground};
		}
		table.footer td {
			color: ${footerText};
		}
        hr {
            width: 100%;
            color: ${primaryBackground};
            background-color: ${primaryBackground};
            height: 1px;
			margin: 0;
        }
		#tdShipTo {
			padding-left: 10px;
		}
		.uppercase {
			text-transform: uppercase;
		}
</style>
</head>
<#--BODY Section-->
<body header="nlheader" header-height="110px" footer="nlfooter" footer-height="${footerHeight}" padding="0.5in 0.5in 0.4in 0.5in" size="A4">
<#function formattedStringToNumber s>
	<#local tmpstr = s?replace('[^\\.,٬0-9]','','r')?replace('[,٬]','.','r')>
	<#if tmpstr?has_content>
		<#if tmpstr?index_of(".") == -1>
			<#return tmpstr?number>
		<#else>
			<#return (tmpstr?keep_before_last(".")?replace('[.]', '', 'r') + "." + tmpstr?keep_after_last("."))?number>
		</#if>
	<#else>
		<#return 0>
	</#if>
</#function>
<#-- Function to check if atleast one line item has Tax applied-->
<#function taxesOnLines rec>
	<#list rec.item as itm>
		<#if itm.taxamount?has_content || itm.tax1amt?has_content || itm.taxrate1?has_content || isTrue(itm.istaxable)>
			<#return true>
		</#if>
	</#list>
	<#return false>
</#function>
<#function isTrue x>
	<#return (x?is_boolean && x) || (x?is_string && x == "T")>
</#function>
<#function notZero x>
	<#return x?has_content && x != 0>
</#function>
<#function min coll>
	<#local minimum = coll[0]>
	<#list coll as c>
		<#if c lt minimum>
			<#local minimum = c>
		</#if>
	</#list>
	<#return minimum>
</#function>
<#function roundNum num decimalPlaces>
	<#if num?is_number>
		<#if (decimalPlaces > 0 )>
			<#assign num2 = num />
			<#assign decPlaces = 1 />
			<#assign decPlacesDivide = 1 />
			<#list 1..decimalPlaces as count>
				<#assign decPlaces = decPlaces * 10/>
				<#assign decPlacesDivide = decPlacesDivide * 0.1/>
			</#list>
		</#if>
		<#assign roundedNum = (((num2*decPlaces)?round) * decPlacesDivide ) />
		<#return roundedNum>
	<#else>
		<#return num >
	</#if>
</#function>
<#function num x>
	<#if x == 0>
		<#return ''>
	</#if>
	<#local result = nsformat_rate(x)?replace("^.*?((\\d.*\\d)|(\\d)).*$","$1","r")>
	<#local result = result?remove_ending('.00')?remove_ending(',00')>
	<#return result>
</#function>
<#function amt x options={}>
	<#if x?string == "">
		<#return x>
	<#elseif x?string?contains("%")>
		<#return nsformat_currency(x * 100)?string?replace(record.custbody_alf_currency_symbol,"")?replace('[^\\.,٬٫0-9\\-\\(\\)\\u00A0]','','r') + "%">
	</#if>
	<#if options.round!true>
		<#local x = roundNum(x, 2)>
	</#if>
	<#return nsformat_currency(x)?string?replace(record.custbody_alf_currency_symbol,"")?replace('[^\\.,٬٫0-9\\-\\(\\)\\u00A0]','','r')>
</#function>
<#function removeTrailingZeroes x >
	<#local x = amt(x)>
	<#if x?string?contains("%")>
		<#local x = x?remove_ending("%")>
	</#if>
	<#if x?string?index_of(".") gt 0 >
		<#local index = x?string?index_of(".")>
	<#elseif x?string?index_of(",") gt 0>
		<#local index = x?string?index_of(",")>
	<#elseif x?string?index_of("٬") gt 0>
		<#local index = x?string?index_of("٬")>
	<#else>
		<#local index = x?string?index_of("٫")>
	</#if>
	<#if index gt 0>
		<#list (index..(x?string?length-1))as i>
			<#local x = x?remove_ending("0")>
		</#list>
	</#if>
	<#local x = x?remove_ending(".")>
	<#local x = x?remove_ending(",")>
	<#local x = x?remove_ending("٬")>
	<#local x = x?remove_ending("٫")>
	<#return x>
</#function>
<#function keepAfterHash str>
	<#return str?keep_after("#")>
</#function>
<#function getItemTaxRate item rec>
	<#if item.taxrate?has_content>
		<#return item.taxrate>
	<#elseif item.taxrate2?has_content>
		<#return (item.taxrate1 + item.taxrate2) * 100>
	<#elseif item.taxrate1?has_content>
		<#return item.taxrate1>
	<#elseif isTrue(item.istaxable)>
		<#return rec.taxrate>
	<#else>
		<#return 0>
	</#if>
</#function>
<#function calculateVATsums list taxrate>
	<#local amount = 0>
	<#local taxamount = 0>
	<#assign exchrate = 1>
	<#if isTrue(subsidiary.custrecord_alf_vat_summary_in_base_curr)>
		<#assign exchrate = record.exchangerate>
	</#if>
	<#list list as item>
		<#local itemtaxamount = item.taxamount>
		<#if !itemtaxamount?has_content>
			<#if item.tax1amt?has_content>
				<#local itemtaxamount = item.tax1amt>
			<#elseif item.taxrate2?has_content>
				<#local itemtaxamount = (item.taxrate1 + item.taxrate2) * item.amount>
			<#elseif item.taxrate1?has_content>
				<#local itemtaxamount = item.taxrate1 * item.amount>
			<#elseif isTrue(item.istaxable)>
				<#local itemtaxamount = (record.taxrate * item.amount)/100>
			<#else>
				<#local itemtaxamount = 0>
			</#if>
		</#if>
		<#local amount1 = item.amount>
		<#if !amount1?has_content><#local amount1 = item.taxbasis></#if>
		<#local amount = amount + roundNum((exchrate * amount1),2)>
		<#local taxamount = taxamount + itemtaxamount>
	</#list>
	<#return {
		"taxrate": taxrate?string,
		"taxbasis": amount,
		"taxamount": taxamount
	}>
</#function>
<#function calculateVATsumsForUniqueTaxTypes list taxtype>
	<#local amount = 0>
	<#local taxamount = 0>
	<#assign exchrate = 1>
	<#if isTrue(subsidiary.custrecord_alf_vat_summary_in_base_curr)>
		<#assign exchrate = record.exchangerate>
	</#if>
	<#list list as item>
		<#local itemtaxamount = item.taxamount>
		<#if !itemtaxamount?has_content>
			<#if item.tax1amt?has_content>
				<#local itemtaxamount = item.tax1amt>
			<#elseif item.taxrate2?has_content>
				<#local itemtaxamount = (item.taxrate1 + item.taxrate2) * item.amount>
			<#elseif item.taxrate1?has_content>
				<#local itemtaxamount = item.taxrate1 * item.amount>
			<#elseif isTrue(item.istaxable)>
				<#local itemtaxamount = (record.taxrate * item.amount)/100>
			<#else>
				<#local itemtaxamount = 0>
			</#if>
		</#if>
		<#local amount1 = item.amount>
		<#if !amount1?has_content><#local amount1 = item.taxbasis></#if>
		<#local amount = amount + roundNum((exchrate * amount1),2)>
		<#local taxamount = taxamount + itemtaxamount>
	</#list>
	<#return {
		"taxtype": taxtype?string,
		"taxbasis": amount,
		"taxamount": taxamount
	}>
</#function>
<#function computeTaxTypes list >
	<#local result = []>
	<#local processed_tax_types=[]>

	<#list list as item>
		<#local itemtaxtype = item.taxtype>
		<#if itemtaxtype?has_content && !processed_tax_types?seq_contains(itemtaxtype)>
			<#local items = []>
			<#list list as item2>
				<#local item2taxtype = item2.taxtype>
				<#if item2taxtype == itemtaxtype><#local items = items + [item2]></#if>
			</#list>
			<#local result = result + [calculateVATsumsForUniqueTaxTypes(items, itemtaxtype)]>
			<#local processed_tax_types = processed_tax_types + [itemtaxtype]>
		</#if>
	</#list>
	<#return result>
</#function>
<#--Function that computes VAT Summary table for both legacy and SuiteTax-->
<#function computeVATsummary list rec>
	<#local result=[]>
	<#local processed_tax_rates=[]>
	<#-- condition to check if its legacy account-->
	<#if !record.taxsummary?has_content>
		<#--Invoice discount-->
		<#if notZero(record.discounttotal)>
			<#list list as item>
				<#local itemtaxrate = getItemTaxRate(item, rec)>
				<#if itemtaxrate gte 1>
					<#local itemtaxratenmr = itemtaxrate / 100>
				<#else>
					<#local itemtaxratenmr = itemtaxrate>
				</#if>

				<#if itemtaxrate?has_content>
					<#local discount_ratio = item.amount / record.subtotal>
					<#local discount_for_item = {
						"taxrate": itemtaxrate?string,
						"amount": discount_ratio * record.discounttotal,
						"taxamount": discount_ratio * itemtaxratenmr * record.discounttotal
					}>
					<#local list = list + [discount_for_item]>
				</#if>
			</#list>
		</#if>
		<#--Shipping-->
		<#local shippingcost = record.shippingcost>
		<#if notZero(record.handlingcost)><#local shippingcost = shippingcost - record.handlingcost></#if>
		<#if notZero(shippingcost)>
			<#if record.shippingtax2rate?has_content>
				<#local shippingrate = record.shippingtax1rate?number + record.shippingtax2rate?number>
			<#elseif record.shippingtax1rate?has_content>
				<#local shippingrate = record.shippingtax1rate>
			<#elseif record.taxrate?has_content && isTrue(record.shipping_btaxable)>
				<#local shippingrate = record.taxrate>
			<#else>
				<#local shippingrate = 0>
			</#if>
			<#local shipping = {
				"taxrate": shippingrate?string,
				"amount": shippingcost,
				"taxamount": (formattedStringToNumber(shippingrate) / 100) * shippingcost
			}>
			<#local list = list + [shipping]>
		</#if>
		<#--Handling-->
		<#if notZero(record.handlingcost) && ((record.handlingtax1rate?has_content && record.handlingtax1rate != 'A') || notZero(record.handlingcost))>
			<#if record.handlingtax2rate?has_content>
				<#local handlingrate = record.handlingtax1rate?number + record.handlingtax2rate?number>
			<#elseif record.handlingtax1rate?has_content>
				<#local handlingrate = record.handlingtax1rate>
			<#elseif record.taxrate?has_content && isTrue(record.handling_btaxable)>
				<#local handlingrate = record.taxrate>
			<#else>
				<#local handlingrate = 0>
			</#if>
			<#local handling = {
				"taxrate": handlingrate?string,
				"amount": record.handlingcost,
				"taxamount": (formattedStringToNumber(handlingrate) / 100) * record.handlingcost
			}>
			<#local list = list + [handling]>
		</#if>
	</#if>
	<#list list as item>
		<#local itemtaxrate = getItemTaxRate(item, rec)>
		<#if itemtaxrate?has_content && !processed_tax_rates?seq_contains(itemtaxrate?string?replace('[^\\.,٬0-9]', '', 'r'))>
			<#local items = []>
			<#list list as item2>
				<#local item2taxrate = getItemTaxRate(item2, rec)>
				<#if item2taxrate?string?replace('[^\\.,٬0-9]','','r') == itemtaxrate?string?replace('[^\\.,٬0-9]','','r')><#local items = items + [item2]></#if>
			</#list>
			<#local result = result + [calculateVATsums(items, itemtaxrate)]>
			<#local processed_tax_rates = processed_tax_rates + [itemtaxrate?string?replace('[^\\.,٬0-9]', '', 'r')]>
		</#if>
	</#list>
	<#return result>
</#function>
<#function isLeastOneItemHasEnablePrintItemName items>
	<#list items as item>
		<#if isTrue(item.custcol_alf_print_item_name)><#return true></#if>
	</#list>
	<#return false>
</#function>
<#function isLeastOneItemDiscount items>
	<#list items as item>
		<#if item.itemtype == "Discount"><#return true></#if>
	</#list>
	<#return false>
</#function>
<#function getAddressList>
	<#assign addresses = [{"headerClass" : "addressheader", "headerText" : translate('HEADER_BILLTO'), "bodyClass" : "address", "bodyText" : record.billaddress},
	{"headerClass" : "addressheader", "headerText" : translate('HEADER_SHIPTO'), "bodyClass" : "address", "bodyText" : record.shipaddress},
	{"headerClass" : "totalboxheader", "headerText" : translate('HEADER_TOTAL'), "bodyClass" : "totalbox", "bodyText" : record.total}]>
	<#if isTrue(subsidiary.custrecord_alf_sub_print_bill_to_right)>
		<#return addresses?reverse>
	</#if>
	<#return addresses>
</#function>

<#assign addressesList = getAddressList()>

<#assign printItemColumn = isLeastOneItemHasEnablePrintItemName(record.item)>
<#assign printDiscountAsColumn = printDiscountAsColumn && isLeastOneItemDiscount(record.item)>
<#assign hideTotalVAT = record.custbody_alf_tx_hide_total_vat>
<#assign printPaymentInstallments = record.custbody_alf_print_payment_installment>
<#assign hideServicePeriods = record.entity.custentity_alf_cust_hide_service_periods>
<#assign taxIsOnLines = taxesOnLines(record)>
<#--This section displays billing address, shipping address and Header Total-->
<table class="addresstable" style="width: 100%;">
	<tr>
		<td width="33.3%"></td>
		<td width="33.3%"></td>
		<td width="33.3%"></td>
	</tr>
	<tr>
		<td class="${addressesList[0].headerClass}"><b>${addressesList[0].headerText}</b></td>
		<td id="<#if isTrue(subsidiary.custrecord_alf_sub_print_bill_to_right)>tdShipTo</#if>"
			class="${addressesList[1].headerClass}"><#if (record.shipaddress?length != 0 && record.shipaddress != record.billaddress)><b>${addressesList[1].headerText}</b></#if></td>
		<td class="${addressesList[2].headerClass}"><b>${addressesList[2].headerText}</b></td>
	</tr>
	<tr>
		<td class="${addressesList[0].bodyClass}">${addressesList[0].bodyText}</td>
		<td id="<#if isTrue(subsidiary.custrecord_alf_sub_print_bill_to_right)>tdShipTo</#if>"
			class="${addressesList[1].bodyClass}"><#if (record.shipaddress?length != 0 && record.shipaddress != record.billaddress)>${addressesList[1].bodyText}</#if></td>
	  	<td class="${addressesList[2].bodyClass}">${addressesList[2].bodyText}</td>
	</tr>
</table>

<!-- Controllo della transaction collection -->
<#--  <#if Translation_collection??>
    Using custom collection: ${Translation_collection}
<#else>
    Using default collection: custcollection_alf_transaction_template
</#if>  -->

<table style="width: 100%; margin-top: 20px;">
	<tr>
		<#-- Entity Details -->
		<td style="padding: 0;">
			<table class="infobox" style="width: 100%;">
				<thead>
				<tr>
					<#assign HEADER_CUST_INF = "HEADER_CUST_INF">
					<th scope="col" width="50%">${translate(HEADER_CUST_INF)}</th>
				</tr>
				</thead>
				<tr>
					<td>
						<#assign HEADER_CUST_NUMBER = "HEADER_CUST_NUMBER">
						<#if !isRTL()>
							<span class="label">${translate(HEADER_CUST_NUMBER)}</span>
						</#if>
						<span class="body">${record.entity.entityid}</span>
						<#if isRTL()>
							<span class="label">${translate(HEADER_CUST_NUMBER)}</span>
						</#if>
					</td>
				</tr>
				<tr>
					<td>
					<#if !isRTL()>
						<span class="label">
							<#assign HEADER_VAT_REG_NUMBER = "HEADER_" + tax_type + "_REG_NUMBER">
							${translate(HEADER_VAT_REG_NUMBER)}
						</span>
					</#if>
					<span class="body">${record.vatregnum}${record.entitytaxregnum}</span>
					<#if isRTL()>
						<span class="label">
							<#assign HEADER_VAT_REG_NUMBER = "HEADER_" + tax_type + "_REG_NUMBER">
							${translate(HEADER_VAT_REG_NUMBER)}
						</span>
					</#if>
					</td>
				</tr>
				<#if record.entity.custentity_alf_company_reg_num?length != 0>
					<tr>
						<td>
						<#if !isRTL()>
							<span class="label">
							<#if record.custbody_alf_customers_country.internalid == "166">
								<#assign HEADER_REG_NUMBER_NL = "HEADER_REG_NUMBER_NL">
								${translate(HEADER_REG_NUMBER_NL)}
							<#elseif record.custbody_alf_customers_country.internalid == "57">
								<#assign HEADER_REG_NUMBER_DE = "HEADER_REG_NUMBER_DE">
								${translate(HEADER_REG_NUMBER_DE)}
							<#elseif record.custbody_alf_customers_country.internalid == "75">
								<#assign HEADER_REG_NUMBER_FR = "HEADER_REG_NUMBER_FR">
								${translate(HEADER_REG_NUMBER_FR)}
							<#else>
								<#assign HEADER_REG_NUMBER = "HEADER_REG_NUMBER">
								${translate(HEADER_REG_NUMBER)}
							</#if>
							</span>
						</#if>
						<span class="body">${record.entity.custentity_alf_company_reg_num}</span>
						<#if isRTL()>
							<span class="label">
							<#if record.custbody_alf_customers_country.internalid == "166">
								<#assign HEADER_REG_NUMBER_NL = "HEADER_REG_NUMBER_NL">
								${translate(HEADER_REG_NUMBER_NL)}
							<#elseif record.custbody_alf_customers_country.internalid == "57">
								<#assign HEADER_REG_NUMBER_DE = "HEADER_REG_NUMBER_DE">
								${translate(HEADER_REG_NUMBER_DE)}
							<#elseif record.custbody_alf_customers_country.internalid == "75">
								<#assign HEADER_REG_NUMBER_FR = "HEADER_REG_NUMBER_FR">
								${translate(HEADER_REG_NUMBER_FR)}
							<#else>
								<#assign HEADER_REG_NUMBER = "HEADER_REG_NUMBER">
								${translate(HEADER_REG_NUMBER)}
							</#if>
							</span>
						</#if>
						</td>
					</tr>
				</#if>
				<#if record.otherrefnum?length != 0>
					<tr>
						<td><hr/></td>
					</tr>
					<tr>
						<td>
							<#assign HEADER_PURCHASE_ORDER = "HEADER_PURCHASE_ORDER">
							<#if !isRTL()>
								<span class="label">${translate(HEADER_PURCHASE_ORDER)}</span>
							</#if>
							<span class="body">${record.otherrefnum}</span>
							<#if isRTL()>
								<span class="label">${translate(HEADER_PURCHASE_ORDER)}</span>
							</#if>
						</td>
					</tr>
				</#if>
			</table>
		</td>
		<td style="width: 10px;">
		</td>
		<#-- Subsidiary Details-->
		<td style="padding: 0;">
			<table class="infobox" style="width: 100%;">
				<thead>
				<tr>
					<#assign HEADER_ISSUER_INF = "HEADER_ISSUER_INF">
					<th scope="col" width="50%">${translate(HEADER_ISSUER_INF)}</th>
				</tr>
				</thead>
				<tr>
					<td>
						<#assign HEADER_ISSUER = "HEADER_ISSUER">
						<#if !isRTL()><span class="label">${translate(HEADER_ISSUER)}</span></#if>
						<span class="body">
							<#if subsidiary.legalname?length != 0>
								${subsidiary.legalname}
							<#else>
								${subsidiary.name}
							</#if>
						</span>
						<#if isRTL()><span class="label">${translate(HEADER_ISSUER)}</span></#if>
					</td>
				</tr>
				<tr>
					<td>
					<#if !isRTL()>
						<span class="label">
							<#assign HEADER_VAT_REG_NUMBER = "HEADER_" + tax_type + "_REG_NUMBER">
							${translate(HEADER_VAT_REG_NUMBER)}
						</span>
					</#if>
						<span class="body">${subsidiary.federalidnumber}${record.subsidiarytaxregnum}</span>
					<#if isRTL()>
						<span class="label">
							<#assign HEADER_VAT_REG_NUMBER = "HEADER_" + tax_type + "_REG_NUMBER">
							${translate(HEADER_VAT_REG_NUMBER)}
						</span>
					</#if>
					</td>
				</tr>
				<#if subsidiary.custrecord_alf_company_reg_num?length != 0>
					<tr>
						<td>
						<#if !isRTL()>
							<span class="label">
							<#if subsidiary.country.internalid == "NL">
								<#assign HEADER_REG_NUMBER_NL = "HEADER_REG_NUMBER_NL">
								${translate(HEADER_REG_NUMBER_NL)}
							<#elseif subsidiary.country.internalid == "DE">
								<#assign HEADER_REG_NUMBER_DE = "HEADER_REG_NUMBER_DE">
								${translate(HEADER_REG_NUMBER_DE)}
							<#elseif subsidiary.country.internalid == "FR">
								<#assign HEADER_REG_NUMBER_FR = "HEADER_REG_NUMBER_FR">
								${translate(HEADER_REG_NUMBER_FR)}
							<#else>
								<#assign HEADER_REG_NUMBER = "HEADER_REG_NUMBER">
								${translate(HEADER_REG_NUMBER)}
							</#if>
							</span>
						</#if>
							<span class="body">${subsidiary.custrecord_alf_company_reg_num}</span>
						<#if isRTL()>
							<span class="label">
							<#if subsidiary.country.internalid == "NL">
								<#assign HEADER_REG_NUMBER_NL = "HEADER_REG_NUMBER_NL">
								${translate(HEADER_REG_NUMBER_NL)}
							<#elseif subsidiary.country.internalid == "DE">
								<#assign HEADER_REG_NUMBER_DE = "HEADER_REG_NUMBER_DE">
								${translate(HEADER_REG_NUMBER_DE)}
							<#elseif subsidiary.country.internalid == "FR">
								<#assign HEADER_REG_NUMBER_FR = "HEADER_REG_NUMBER_FR">
								${translate(HEADER_REG_NUMBER_FR)}
							<#else>
								<#assign HEADER_REG_NUMBER = "HEADER_REG_NUMBER">
								${translate(HEADER_REG_NUMBER)}
							</#if>
							</span>
						</#if>
						</td>
					</tr>
				</#if>
				<#if record.createdfrom?length != 0>
					<tr>
						<td><hr/></td>
					</tr>
					<tr>
						<td>
							<#assign HEADER_SALES_ORDER = "HEADER_SALES_ORDER">
							<#if !isRTL()><span class="label">${translate(HEADER_SALES_ORDER)}</span></#if>
							<span class="body">${keepAfterHash(record.createdfrom)}</span>
							<#if isRTL()><span class="label">${translate(HEADER_SALES_ORDER)}</span></#if>
						</td>
					</tr>
				</#if>
			</table>
		</td>
	</tr>
</table>
<#-- Transaction details like transaction currency , due date etc..-->
<table class="infobox" style="width: 100%; margin-top: 20px;">
	<tr>
		<#assign HEADER_CURRENCY = "HEADER_CURRENCY">
	<th width="30%">${translate(HEADER_CURRENCY)}</th>
	<#if record.job?length != 0>
		<#assign HEADER_PROJECT = "HEADER_PROJECT">
	<th width="40%">${translate(HEADER_PROJECT)}</th>
	</#if>
	<#assign HEADER_DUE_DATE = "HEADER_DUE_DATE">
	<th width="30%">${translate(HEADER_DUE_DATE)}</th>
	</tr>
	<tr>
		<td>
			<#if record.currency.symbol?length != 0>
				${record.currency.symbol}
			<#else>
				${companyinformation.displaysymbol}
			</#if>
		</td>
		<#if record.job?length != 0>
		<td>${record.job}</td>
		</#if>
		<td>${record.duedate}</td>
	</tr>
</table>

<!-- Memo -->
<table class="infobox" style="width: 100%; margin-top: 20px;">
	<tr>
	<th width="30%">${record.memo@label}</th>
	</tr>
	<tr>
		<td>
			${record.memo}
		</td>
	</tr>
</table>
<#-- This Section displays payment terms , payment installments, Method Of Payment , Payment Reference , Late Payment note-->
<table class="paymentinfo" style="width: 100%; margin-top: 5px; margin-bottom: 20px;">
<#if (record.terms?length != 0 || record.discountamount != 0 || record.custbody_alf_mop?length != 0 || record.custbody_alf_payment_reference?length != 0 || subsidiary.custrecord_alf_notes_late_pay?length != 0) >
	<tr>
		<th>
			<#assign HEADER_PAYMENT_INFORMATION = "HEADER_PAYMENT_INFORMATION">
			${translate(HEADER_PAYMENT_INFORMATION)}
		</th>
		<td>

		</td>
	</tr>
</#if>

	<tr>
		<td>
			<table class="subpaymentinfo" style="width: 100%; margin-top: 5px; margin-bottom:20px;">

				<#if record.terms?length != 0>
					<tr>
							<td>
								<#assign HEADER_PAYMENT_TERMS = "HEADER_PAYMENT_TERMS">
								<#if !isRTL()>
									<span class="label">${translate(HEADER_PAYMENT_TERMS)}</span>
									<span class="body">${record.terms}</span>
								<#else>
									<span class="body">${record.terms}</span>
									<span class="label">${translate(HEADER_PAYMENT_TERMS)}</span>
								</#if>
							</td>
					</tr>
				</#if>
				<#if printPaymentInstallments && record.installment?size != 0>
					<tr>
						<td>
							<#-- Payment Installments table -->
							<table class="vatsummary" style="width: 90%; margin-bottom: 10px;">
								<thead>
									<tr>
										<th width="20%">
											<p align="right" text-align="right">
												<#assign PAYMENT_TERMS_INSTALLMENTNO = "PAYMENT_TERMS_INSTALLMENTNO">
												${translate(PAYMENT_TERMS_INSTALLMENTNO)}
											</p>
										</th>
										<th>
											<p align="right" text-align="right">
												<#assign PAYMENT_TERMS_DUEDATE = "PAYMENT_TERMS_DUEDATE">
												${translate(PAYMENT_TERMS_DUEDATE)}
											</p>
										</th>
										<th>
											<p align="right" text-align="right">
												<#assign PAYMENT_TERMS_AMOUNT = "PAYMENT_TERMS_AMOUNT">
												${translate(PAYMENT_TERMS_AMOUNT)}
											</p>
										</th>
										<th>
											<p align="right" text-align="right">
												<#assign PAYMENT_TERMS_DUEAMOUNT = "PAYMENT_TERMS_DUEAMOUNT">
												${translate(PAYMENT_TERMS_DUEAMOUNT)}
											</p>
										</th>
										<th>
											<p align="right" text-align="right">
												<#assign PAYMENT_TERMS_STATUS = "PAYMENT_TERMS_STATUS">
												${translate(PAYMENT_TERMS_STATUS)}
											</p>
										</th>
									</tr>
								</thead>
								<#assign iterator = 1 >
								<#list record.installment as installment>
									<tr>
										<td>
											<p align="right" text-align="right">
												${iterator}
											</p>
										</td>
										<td>
											<p align="right" text-align="right">
												${installment.duedate}
											</p>
										</td>
										<td>
											<p align="right" text-align="right">
												${installment.amount}
											</p>
										</td>
										<td>
											<p align="right" text-align="right">
												${installment.amountdue}
											</p>
										</td>
										<td>
											<p align="right" text-align="right">
												${installment.status}
											</p>
										</td>
									</tr>
									<#assign iterator= iterator + 1 >
								</#list>
							</table>
						</td>
					</tr>
				</#if>
				<#if record.discountamount != 0>
					<tr>
						<td>
							<#assign SUBTOTAL_PAYMENTDISCOUNTAMOUNT = "SUBTOTAL_PAYMENTDISCOUNTAMOUNT">
							<#assign SUBTOTAL_PAYMENTDISCOUNTDATE = "SUBTOTAL_PAYMENTDISCOUNTDATE">
							<#if !isRTL()>
								<span class="label">${translate(SUBTOTAL_PAYMENTDISCOUNTAMOUNT)}</span>
								<span class="body">${record.discountamount}</span>
								<span class="label" style="padding-left: 20px">${translate(SUBTOTAL_PAYMENTDISCOUNTDATE)}</span>
								<span class="body">${record.discountdate}</span>
							<#else>
								<span class="body">${record.discountdate}</span>
								<span class="label" style="padding-left: 20px">${translate(SUBTOTAL_PAYMENTDISCOUNTDATE)}</span>
								<span class="body">${record.discountamount}</span>
								<span class="label">${translate(SUBTOTAL_PAYMENTDISCOUNTAMOUNT)}</span>
							</#if>
						</td>
					</tr>
				</#if>
				<#if record.custbody_alf_mop?length != 0>
					<tr>
						<td>
							<#assign HEADER_METHOD_OF_PAYMENT = "HEADER_METHOD_OF_PAYMENT">
							<#if !isRTL()>
								<span class="label">${translate(HEADER_METHOD_OF_PAYMENT)}</span>
								<span class="body">${record.custbody_alf_mop}</span>
							<#else>
								<span class="body">${record.custbody_alf_mop}</span>
								<span class="label">${translate(HEADER_METHOD_OF_PAYMENT)}</span>
							</#if>
						</td>
					</tr>
				</#if>
				<#if record.custbody_alf_payment_reference?length != 0>
					<tr>
						<td>
							<#assign HEADER_PAYMENT_REFERENCE = "HEADER_PAYMENT_REFERENCE">
							<#if !isRTL()>
								<span class="label">${translate(HEADER_PAYMENT_REFERENCE)}</span>
								<span class="body">${record.custbody_alf_payment_reference}</span>
							<#else>
								<span class="body">${record.custbody_alf_payment_reference}</span>
								<span class="label">${translate(HEADER_PAYMENT_REFERENCE)}</span>
							</#if>
						</td>
					</tr>
				</#if>
				<#if subsidiary.custrecord_alf_notes_late_pay?length != 0>
					<tr>
						<td>
							<#assign HEADER_LATE_PAYMENT = "HEADER_LATE_PAYMENT">
							<#assign notes_late_pay = 'notes_late_pay'>
							<#if !isRTL()>
								<span class="label">${translate(HEADER_LATE_PAYMENT)}</span>
								<span class="body">${translateSubsidiaryFields(notes_late_pay)}</span>
							<#else>
								<span class="body">${translateSubsidiaryFields(notes_late_pay)}</span>
								<span class="label">${translate(HEADER_LATE_PAYMENT)}</span>
							</#if>
						</td>
					</tr>
				</#if>
				<#if isTrue(subsidiary.custrecord_alf_sub_note_no_pay_dis) && record.discountamount == 0 && record.discountdate?length == 0>
					<tr>
						<td>
							<#assign NOTE_NO_PAYMENT_DISCOUNT = "NO_PAYMENT_DISCOUNT_APPLIES">
							<span class="body">${translate(NOTE_NO_PAYMENT_DISCOUNT)}</span>
						</td>
					</tr>
				</#if>

			</table>
		</td>
		<#-- QR Code -->
		<td>
			<#if record.custbody_alf_qr_code?has_content>
				<p align="center">
					<barcode codetype="qrcode" showtext="true" height="100" width="100" value="${record.custbody_alf_qr_code}"/>
				</p>
			</#if>
		</td>
	</tr>
</table>
<#-- Transaction Line Items-->
<#if record.item?has_content>
<#assign line_number = 1>
<table class="itemtable" style="width: 100%; margin-top: 20px;">


<!-- start items -->
	<#list record.item as item><#if item_index==0>
<thead>
	<tr>
		<#assign LINEHEADER_LINE = "LINEHEADER_LINE">
	<th width="4%" align="right"><p text-align="right">${translate(LINEHEADER_LINE)}</p></th>
		<#assign LINEHEADER_ITEM = "LINEHEADER_ITEM">
	<#if printItemColumn><th width="6%" align="${left_align}"><p text-align="${left_align}">${translate(LINEHEADER_ITEM)}</p></th></#if>
		<#assign LINEHEADER_DESCRIPTION = "LINEHEADER_DESCRIPTION">
    <#assign descriptionColumnWidth = 20>
    <#if !printItemColumn><#assign descriptionColumnWidth += 6></#if>
    <#if !printDiscountAsColumn><#assign descriptionColumnWidth += 9></#if>
	<#if !taxIsOnLines><#assign descriptionColumnWidth += 16.5></#if>
	<#if hideTotalVAT><#assign descriptionColumnWidth += 11></#if>
	<th width="${descriptionColumnWidth}%" align="${left_align}"><p text-align="${left_align}">${translate(LINEHEADER_DESCRIPTION)}</p></th>
		<#assign LINEHEADER_QTY = "LINEHEADER_QTY">
	<th width="8.5%" align="right"><p text-align="right">${translate(LINEHEADER_QTY)}</p></th>
		<#assign LINEHEADER_UNIT = "LINEHEADER_UNIT">
	<th width="6%" align="${left_align}"><p text-align="${left_align}">${translate(LINEHEADER_UNIT)}</p></th>
		<#assign LINEHEADER_RATE = "LINEHEADER_RATE">
	<th width="8%" align="right"><p text-align="right">${translate(LINEHEADER_RATE)}</p></th>

	<th width="11%" align="right"><p text-align="right">
		<#assign LINEHEADER_NETAMT = "LINEHEADER_NETAMT">
		${translate(LINEHEADER_NETAMT)}
	</p></th>

	<#if taxIsOnLines>
		<th width="6%" align="right"><p text-align="right">
			<#assign LINEHEADER_VAT = "LINEHEADER_" + tax_type>
			${translate(LINEHEADER_VAT)}
		</p></th>

		<th width="10.5%" align="right"><p text-align="right">
			<#assign LINEHEADER_VATAMT = "LINEHEADER_" + tax_type + "AMT">
			${translate(LINEHEADER_VATAMT)}
		</p></th>
	</#if>

	<#assign LINEHEADER_DISCOUNT = "LINEHEADER_DISCOUNT">
	<#if printDiscountAsColumn><th width="9%" align="right"><p text-align="right">${translate(LINEHEADER_DISCOUNT)}</p></th></#if>

	<#if taxIsOnLines>

		<#if !hideTotalVAT>
		<th width="11%" align="right">
		<p text-align="right">
			<#if tax_type == 'VAT'>
				<#assign LINEHEADER_TOTALAMT = "LINEHEADER_TOTALAMT">
			<#else>
				<#assign LINEHEADER_TOTALAMT = "LINEHEADER_TOTALAMT_" + tax_type>
			</#if>
			${translate(LINEHEADER_TOTALAMT)}
		</p>
		</th>
		</#if>
	</#if>
	</tr>
</thead>
</#if>
	<#if !printDiscountAsColumn || item.itemtype!="Discount">
		<tr class="<#if line_number % 2 == 0>zebra</#if>">
			<td align="right"><p text-align="right">${line_number}</p></td>
			<#assign itemCode = item.item?keep_before(item.displayName)>
			<#if printItemColumn><td align="${left_align}"><p text-align="${left_align}"><#if item.itemtype!="Description" && item.itemtype!="Discount" && isTrue(item.custcol_alf_print_item_name)><#if item.displayName == "">${item.item}<#else>${itemCode}</#if></#if></p></td></#if>
			<td align="${left_align}"><p text-align="${left_align}"><#if item.description == "">${item.item}<#else>${item.description}</#if><#if !hideServicePeriods><br/>${item.custcol_alf_item_service_periods}</#if>
			</p>
			<#if item.itemtype = 'InvtPart' && (isTrue(item.isserialorlotitem) || isTrue(item.inventorydetailavail)) && item.custcol_alf_lot_serial_number != ''>
				<#-- Lot / Serial Number Table for lot / Serial Numbered Inventory type of items -->
				<table class="lotorserialnumber" style="width: 70%;">
					<#assign lotOrSerialDetails = item.custcol_alf_lot_serial_number?replace('"','')?split(',')>
					<#if isTrue(item.islotitem) || (isTrue(item.inventorydetailavail) && !isTrue(item.isserial))>
						<thead>
							<tr>
								<th width="40%"><p align="center" text-align="center">
									<#assign LOT_NUMBER = "LOT_NUMBER">
									${translate(LOT_NUMBER)}
								</p></th>
								<th><p align="center" text-align="center">
									<#assign EXPIRYDATE_OF_LOT_NO = "EXPIRYDATE_OF_LOT_NO">
									${translate(EXPIRYDATE_OF_LOT_NO)}
								</p></th>
							</tr>
						</thead>

						<#assign data = []>
						<#assign lotNumber = ''>
						<#assign expirationDate = ''>
						<#list lotOrSerialDetails as details>
							<#if details?index lt (lotOrSerialDetails?size)>
								<#if (details?index % 2) == 0>
									<#assign lotNumber = details>
								<#else>
									<#assign expirationDate = details>
								</#if>
								<#if lotNumber != '' && expirationDate != ''>
									<#assign data = data + [{"lotNumber": lotNumber , "expirationDate": expirationDate}]>
									<#assign lotNumber = ''>
									<#assign expirationDate = ''>
								</#if>
							</#if>
						</#list>
						<#list data?sort_by("expirationDate")?reverse as lotData>
						<tr>
							<td align="center"><p text-align="${left_align}">${lotData.lotNumber}</p></td>
							<td align="center"><p text-align="right">${lotData.expirationDate}</p></td>
						</tr>
						</#list>
					<#else>
						<thead>
						<tr>
							<th width="40%"><p align="center" text-align="right">
								<#assign SERIAL_NUMBER = "SERIAL_NUMBER">
								${translate(SERIAL_NUMBER)}
							</p></th>
						</tr>
						</thead>
						<#list lotOrSerialDetails as serialData>
						<tr>
							<td align="center"><p text-align="${left_align}">${serialData}</p></td>
						</tr>
						</#list>
					</#if>
				</table>
			</#if></td>
			<td align="right"><p text-align="right">${num(item.quantity)}</p></td>
			<td align="${left_align}"><p text-align="${left_align}">${item.units}</p></td>
			<td align="right"><p text-align="right">${amt(item.rate)}</p></td>
			<td align="right"><p text-align="right">${amt(item.amount)}</p></td>
			<#if taxIsOnLines>
				<#if item.itemtype != 'Description'>
					<#assign taxrate = getItemTaxRate(item, record)>
					<#assign taxratedisplay = removeTrailingZeroes(taxrate) + "%">
					<#if taxrate gte 1>
						<#assign taxrate = taxrate / 100>
					</#if>
					<#assign taxamountdisplay = (taxrate * item.amount)>
				<#else>
					<#assign taxratedisplay = "">
					<#assign taxamountdisplay = "">
				</#if>
				<td align="right"><p text-align="right">${taxratedisplay}</p></td>
				<td align="right"><p text-align="right">${amt(taxamountdisplay)}</p></td>
			</#if>
		<#if printDiscountAsColumn>
			<#assign itemHasDiscount = item_has_next && record.item[item_index + 1].itemtype == "Discount">
			<td align="right">
				<#if itemHasDiscount>
					<#assign itemDiscountAmount = 0>
					<#list record.item[(item_index + 1)..] as x>
						<#if x.itemtype != "Discount">
							<#break>
						</#if>
						<#if hideTotalVAT>
							<#assign itemDiscountAmount = itemDiscountAmount + x.amount>
						<#elseif x.grossamt?has_content>
							<#assign itemDiscountAmount = itemDiscountAmount + x.grossamt>
						<#else>
							<#assign discounttaxrate = getItemTaxRate(x, record)>
							<#if discounttaxrate gte 1>
								<#assign discounttaxrate = discounttaxrate / 100>
							</#if>
							<#assign itemDiscountAmount = itemDiscountAmount + (x.amount * ( 1 + discounttaxrate ))>
						</#if>
					</#list>
					<p text-align="right">${amt(itemDiscountAmount)}</p>
				</#if>
			</td>
		</#if>
		<#if !hideTotalVAT && taxIsOnLines>
		<td align="right">
			<p text-align="right">
			<#if item.grossamt?has_content>
				<#if printDiscountAsColumn && itemHasDiscount>
					${amt(item.grossamt + itemDiscountAmount)}
				<#else>
					${amt(item.grossamt)}
				</#if>
			<#else>
				<#if printDiscountAsColumn && itemHasDiscount>
					${amt(item.amount + taxamountdisplay + itemDiscountAmount)}
				<#else>
					${amt(item.amount + taxamountdisplay)}
				</#if>
			</#if>
			</p>
		</td>
		</#if>
	</tr>
	<#assign line_number++>
	</#if>
	</#list><!-- end items --></table>
</#if>
<table style="width: 100%; margin-top: 10px; margin-bottom: 20px">
	<tr>
		<td style="padding: 0">
			<#assign exchrate = 1>
			<#if record.currency.symbol?length != 0>
				<#assign vatcurrencysymbol = record.currency.symbol>
			<#else>
				<#assign vatcurrencysymbol = companyinformation.displaysymbol>
			</#if>
			<#if isTrue(subsidiary.custrecord_alf_vat_summary_in_base_curr)>
				<#assign exchrate = record.exchangerate>
				<#assign vatcurrencysymbol = record.custbody_alf_invoice_subsidcurrency.symbol>
			</#if>
			<p class="label" style="margin-bottom: 5px;">
				<#assign VATSUMMARY_TITLE = tax_type + "SUMMARY_TITLE">
				${translate(VATSUMMARY_TITLE)} (${vatcurrencysymbol})
			</p>
			<#--Vat/Tax/GST Summary Table-->
			<table class="vatsummary" style="width: 100%; margin-bottom: 10px;">
				<#if record.taxsummary?has_content>
					<#assign taxdatalist = computeVATsummary(record.taxdetails, record)>
				<#else>
					<#assign taxdatalist = computeVATsummary(record.item, record)>
				</#if>
				<#assign line_number = 1>
				<#assign taxdatalist_numbered = []>
				<#list taxdatalist as tax>
					<#assign taxdatalist_numbered += [tax + {"taxratenumber" : formattedStringToNumber(tax.taxrate)}]>
				</#list>
				<#assign tax_total =0>
				<#list taxdatalist_numbered?sort_by("taxratenumber")?reverse as tax>
					<#if tax_index==0>
						<tr>
							<th width="15%"><p align="right" text-align="right">
								<#assign VATSUMMARY_PERCENT = tax_type + "SUMMARY_PERCENT">
								${translate(VATSUMMARY_PERCENT)}
							</p></th>
							<th><p align="right" text-align="right">
								<#assign VATSUMMARY_NETAMOUNT = "VATSUMMARY_NETAMOUNT">
								${translate(VATSUMMARY_NETAMOUNT)}
							</p></th>
							<th><p align="right" text-align="right">
								<#assign VATSUMMARY_VATAMOUNT = tax_type + "SUMMARY_" + tax_type + "AMOUNT">
								${translate(VATSUMMARY_VATAMOUNT)}
							</p></th>
							<th><p align="right" text-align="right">
								<#assign VATSUMMARY_AMOUNTINCLVAT = tax_type + "SUMMARY_AMOUNTINCL" + tax_type>
								${translate(VATSUMMARY_AMOUNTINCLVAT)}
							</p></th>
						</tr>
					</#if>
					<#if tax.taxbasis != 0>
						<tr class="<#if line_number % 2 == 0>zebra</#if>">
							<td><p align="right" text-align="right">${removeTrailingZeroes(tax.taxratenumber)}%</p></td>
							<td><p align="right" text-align="right">${amt(tax.taxbasis)}</p></td>
							<#if taxIsOnLines>
								<td><p align="right" text-align="right">${amt(exchrate * tax.taxamount)}</p></td>
								<td><p align="right" text-align="right">${amt(tax.taxbasis + (exchrate * tax.taxamount))}</p></td>
							<#else>
								<td><p align="right" text-align="right">${amt(tax.taxratenumber * 0.01 * tax.taxbasis)}</p></td>
								<td><p align="right" text-align="right">${amt(tax.taxbasis + tax.taxratenumber * 0.01 * tax.taxbasis)}</p></td>
							</#if>
						</tr>
					</#if>
					<#assign tax_total = tax_total + roundNum((record.exchangerate * tax.taxamount),2)>
					<#assign line_number++>
				</#list>
			</table>
			<p class="body">${record.custbody_alf_tax_compliance_text}</p>
		</td>
		<td style="width: 10px;">
		</td>
		<td style="padding: 0">
		<#-- Subtotal Section displays header total  , total tax , shipping / handling costs , discountamount , amount due -->
			<table class="subtotal" style="width: 100%;">
				<tr>
					<th scope="row" width="70%" style="padding: 0"></th>
					<td width="30%" style="padding: 0"></td>
				</tr>
				<#if record.tax2total?has_content>
					<#assign totaltax = record.taxtotal + record.tax2total>
				<#else>
					<#assign totaltax = record.taxtotal>
				</#if>

				<#assign total_excl_vat = record.total - totaltax>
				<#if notZero(record.discounttotal) || notZero(record.shippingcost)>
					<tr>
						<#assign SUBTOTAL_TOTAL = "SUBTOTAL_TOTAL">
						<th scope="row" align="right">${translate(SUBTOTAL_TOTAL)}</th>
						<td align="right">${amt(record.subtotal)}</td>
					</tr>
				</#if>
				<#if notZero(record.discounttotal)>
					<tr style="padding-bottom: 3px">
						<#assign SUBTOTAL_INVOICEDISCOUNT = "SUBTOTAL_INVOICEDISCOUNT">
						<th scope="row" align="right">${translate(SUBTOTAL_INVOICEDISCOUNT)}</th>
						<td align="right">${amt(record.discounttotal)}</td>
					</tr>
				</#if>
				<#if notZero(record.shippingcost)>
					<tr style="padding-bottom: 3px">
					<#assign SUBTOTAL_SHIPPING = "SUBTOTAL_SHIPPING">
						<th scope="row" align="right">${translate(SUBTOTAL_SHIPPING)}</th>
						<td align="right">${amt(record.shippingcost)}</td>
					</tr>
				</#if>
				<tr>
					<th scope="row" align="right">
						<#assign SUBTOTAL_TOTALEXCLVAT = "SUBTOTAL_TOTALEXCL" + tax_type>
						${translate(SUBTOTAL_TOTALEXCLVAT)}
					</th>

					<td class="label" align="right">${amt(total_excl_vat)}</td>
				</tr>
				<#assign showExchangeRate = !isTrue(record.isbasecurrency) && totaltax != 0>
				<#-- Condition to check if Country is Canada and account is Legacy -->
				<#if record.nexus_country == "CA"  && !record.taxsummary?has_content>
					<tr>
						<th scope="row" align="right">
							<p text-align="right">
								<#if showExchangeRate>
									<#assign SUBTOTAL_GST_HST = "SUBTOTAL_GST_HST">
									<#assign SUBTOTAL_PST = "SUBTOTAL_PST">
									${translate(SUBTOTAL_GST_HST)}<br/>
									${translate(SUBTOTAL_PST)}
									<br/>(1 ${record.currency.symbol} = ${roundNum(record.exchangerate, 5)} ${record.custbody_alf_invoice_subsidcurrency.symbol})
								<#else>
									<#assign SUBTOTAL_GST_HST = "SUBTOTAL_GST_HST">
									<#assign SUBTOTAL_PST = "SUBTOTAL_PST">
									${translate(SUBTOTAL_GST_HST)}<br/>
									${translate(SUBTOTAL_PST)}
								</#if>
							</p>
						</th>
						<td align="right">
							<p text-align="right">
								<#if showExchangeRate>
									<#assign gst = record.taxtotal * roundNum(record.exchangerate, 5) >
									<#assign pst = record.tax2total * roundNum(record.exchangerate, 5) >
									${amt(gst)} ${record.custbody_alf_invoice_subsidcurrency.symbol} <br />
									${amt(pst)} ${record.custbody_alf_invoice_subsidcurrency.symbol} <br />
								<#else>
									${amt(record.taxtotal)}<br />
									${amt(record.tax2total)}
								</#if>
							</p>
						</td>
					</tr>
				<#elseif record.custbody_alf_nexus_country_in_ste == "CA"  && record.taxsummary?has_content>
					<#assign taxdatalist = computeTaxTypes(record.taxdetails)>
					<#assign line_number = 1>
					<#assign taxdatalist_numbered = []>
					<#list taxdatalist as tax>
						<#assign taxdatalist_numbered += [tax]>
					</#list>
					<#list taxdatalist_numbered as tax>
						<tr>
							<th scope="row" align="right">
								<p text-align = "right">
									${tax.taxtype}
								</p>
							</th>
							<td align="right">
								<p text-align="right">
									<#if showExchangeRate>
										<#assign taxamount = tax.taxamount * roundNum(record.exchangerate,5) >
										 ${amt(taxamount)} ${record.custbody_alf_invoice_subsidcurrency.symbol}
									<#else>
										${amt(tax.taxamount)}
									</#if>
								</p>
							</td>
						</tr>
						<#assign line_number++>
					</#list>
					<#if showExchangeRate>
						<tr>
							<th scope="row" align="right">
								<p text-align="right">
									(1 ${record.currency.symbol} = ${roundNum(record.exchangerate, 5)} ${record.custbody_alf_invoice_subsidcurrency.symbol})
								</p>
							</th>
						</tr>
					</#if>
				<#else>
					<tr>
					<th scope="row" align="right">
						<p text-align="right">
							<#if showExchangeRate>
								<#assign SUBTOTAL_VATTOTALINBASE = "SUBTOTAL_" + tax_type + "TOTALINBASE">
								<#assign curr = "$" + "{curr}">
								${translate(SUBTOTAL_VATTOTALINBASE)?replace(curr, record.custbody_alf_invoice_subsidcurrency.symbol)} <br/>(1 ${record.currency.symbol} = ${roundNum(record.exchangerate, 5)} ${record.custbody_alf_invoice_subsidcurrency.symbol})
							<#else>
								<#assign SUBTOTAL_VATTOTAL = "SUBTOTAL_" + tax_type + "TOTAL">
								${translate(SUBTOTAL_VATTOTAL)}
							</#if>
						</p>
					</th>
						<td align="right">
							<p text-align="right">
								<#if showExchangeRate>
									${amt(tax_total)} ${record.custbody_alf_invoice_subsidcurrency.symbol}
								<#else>
									${amt(totaltax)}
								</#if>
							</p>
						</td>
					</tr>
			 	</#if>
				<#assign havePrepayed = record.amountremaining?string != "" && record.total?string != record.amountremaining?string>
				<#if havePrepayed>
				<tr>
					<#assign HEADER_TOTAL = "HEADER_TOTAL">
					<th scope="row" align="right">
						<span class="uppercase">${translate(HEADER_TOTAL)}</span>
					</th>
					<td align="right">${amt(record.total)}</td>
				</tr>
				<tr>
					<#assign SUBTOTAL_HAVEPREPAID = "SUBTOTAL_HAVEPREPAID">
					<th scope="row" align="right">${translate(SUBTOTAL_HAVEPREPAID)}</th>
					<td align="right">${amt(-record.amountpaid)}</td>
				</tr>
				</#if>
				<tr class="totalrow" style="margin-top: 3px">
					<#assign SUBTOTAL_AMOUNTDUE = "SUBTOTAL_AMOUNTDUE">
					<#assign HEADER_TOTAL = "HEADER_TOTAL">
					<th scope="row" align="right">
						<#if havePrepayed><span class="uppercase">${translate(SUBTOTAL_AMOUNTDUE)}</span>
						<#else><span class="uppercase">${translate(HEADER_TOTAL)}</span></#if>
					</th>
					<td align="right"><#if havePrepayed>${record.amountremaining}<#else>${record.total}</#if></td>
				</tr>
			</table>
		</td>
	</tr>
</table>
<#if subsidiary.custrecord_alf_custom_notes?length != 0>
	<#assign custom_notes = 'custom_notes'>
	<p class="body">${translateSubsidiaryFields(custom_notes)}</p>
</#if>

<#-- This function displays External labels and it's field values in the Body i.e. 02 -->
<#list getExternalLabels('02') as key>
	<#if key?has_content>
		<#assign recBodyFld = key?substring(0,(key?length)-5)?replace('custrecord','custbody')>
		<#if record[recBodyFld]?has_content>
			<#assign fieldLabel = getFieldsLabel(record.custbody_alf_cust_inv_translations['custrecord' + recBodyFld?substring(8)+'_02_x'+ '@label'],'custrecord' + recBodyFld?substring(8)+'_02_x')+':'>
			<p>
			<span class="label">${fieldLabel}</span>
			<span class="body">${record[recBodyFld]}</span>
			</p>
		</#if>
	</#if>
</#list>


	<table border="1" cellpadding="1" cellspacing="1" style="width:100%;">
		<tr>
			<td><span style="font-size:11px;">${record.custbody_xxns_payment_references}</span></td>
		</tr>
	</table>
            
</body>
</pdf>
