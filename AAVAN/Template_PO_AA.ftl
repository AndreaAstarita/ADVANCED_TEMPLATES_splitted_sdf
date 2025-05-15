<?xml version="1.0"?>
<!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
<pdf>
<head>
	<link name="NotoSans" type="font" subtype="truetype" src="${nsfont.NotoSans_Regular}" src-bold="${nsfont.NotoSans_Bold}" src-italic="${nsfont.NotoSans_Italic}" src-bolditalic="${nsfont.NotoSans_BoldItalic}" bytes="2" />
	<#if .locale == "zh_CN">
		<link name="NotoSansCJKsc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKsc_Regular}" src-bold="${nsfont.NotoSansCJKsc_Bold}" bytes="2" />
	<#elseif .locale == "zh_TW">
		<link name="NotoSansCJKtc" type="font" subtype="opentype" src="${nsfont.NotoSansCJKtc_Regular}" src-bold="${nsfont.NotoSansCJKtc_Bold}" bytes="2" />
	<#elseif .locale == "ja_JP">
		<link name="NotoSansCJKjp" type="font" subtype="opentype" src="${nsfont.NotoSansCJKjp_Regular}" src-bold="${nsfont.NotoSansCJKjp_Bold}" bytes="2" />
	<#elseif .locale == "ko_KR">
		<link name="NotoSansCJKkr" type="font" subtype="opentype" src="${nsfont.NotoSansCJKkr_Regular}" src-bold="${nsfont.NotoSansCJKkr_Bold}" bytes="2" />
	<#elseif .locale == "th_TH">
		<link name="NotoSansThai" type="font" subtype="opentype" src="${nsfont.NotoSansThai_Regular}" src-bold="${nsfont.NotoSansThai_Bold}" bytes="2" />
	</#if>
    <macrolist>
        <macro id="nlheader">
            <table class="header" style="width: 100%;">
                <tr>
                    <td rowspan="3" style="font-size: 10px;">
                    <#if companyInformation.logoUrl?length != 0>
                        <@filecabinet nstype="image" style="float: left; margin: 7px" src="${companyInformation.logoUrl}" />
                    </#if>
                        <#--  <span class="nameandaddress">${companyInformation.companyName}</span><br />
                        <span class="nameandaddress">${companyInformation.addressText}</span>  -->
                    </td>
                    <#--  <td align="right"><span class="title">${record@title}</span></td>  -->
                </tr>
                <tr>
                    <td align="right">${record.trandate}</td>
                </tr>
                <tr>
                    <td align="right"><span class="number">#${record.tranid}</span></td>
                </tr>
            </table>
        </macro>
        <macro id="nlfooter">
            <table class="footer" style="width: 100%;">
                <tr>
                    <td>
                        <barcode codetype="code128" showtext="true" value="${record.tranid}"/>
                    </td>
                    <td align="right">
                        <pagenumber/> of <totalpages/>
                    </td>
                </tr>
            </table>
        </macro>
    </macrolist>
    <style>
		* {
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
			font-family: NotoSans, sans-serif;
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
            font-size: 8pt;
            background-color: #e3e3e3;
        }
        td.addressheader {
            font-size: 8pt;
            padding-top: 6px;
            padding-bottom: 2px;
        }
        td.address {
            padding-top: 0;
        }
        td.totalboxmid {
            font-size: 20pt;
            padding-top: 20px;
            background-color: #e3e3e3;
        }
        td.totalboxbot {
            background-color: #e3e3e3;
            font-weight: bold;
        }
        span.title {
            font-size: 20pt;
        }
        span.number {
            font-size: 10pt;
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
    <table style="width: 100%;">
        <tr>
            <td class="addressheader" colspan="6"><b>${record.billaddress@label}</b></td>
            <#--  <td class="totalboxtop" colspan="5"><b>${record.total@label?upper_case}</b></td>  -->
        </tr>
        <tr>
            <td class="address" colspan="6" rowspan="2">${record.billaddress}</td>
            <#--  <td class="totalboxmid" align="right" colspan="5">${record.total}</td>  -->
        </tr>
        <#--  <tr>
            <td class="totalboxbot" align="right" colspan="5"><b>${record.duedate@label}:</b> ${record.duedate}</td>
        </tr>  -->
    </table>
    <#--  <table class="body" style="width: 100%;">
        <tr>
            <th>${record.duedate@label}</th>
            <th>${record.otherrefnum@label}</th>
            <th>${record.billphone@label}</th>
        </tr>
        <tr>
            <td>${record.duedate}</td>
            <td>${record.otherrefnum}</td>
            <td>${record.billphone}</td>
        </tr>
    </table>  -->
    <span style="font-size: 10px;">Quote: ${record.memo}</span>
    <#if record.item?has_content>
    <table class="itemtable" style="width: 100%;">
        <!-- start items -->
        <#list record.item as item>
            <#if item_index==0>
                <thead>
                <tr>
                    <th colspan="12">${item.description@label}</th>
                    <th colspan="3" align="center">${item.quantity@label}</th>
                    
                    <#--  <th colspan="3">${item.options@label}</th>  -->
                    <th colspan="4" align="right">${item.rate@label}</th>
                    <th colspan="4" align="right">${item.amount@label}</th>
                </tr>
                </thead>
            </#if>
            <tr>
                <td colspan="12">${item.description}</td>
                <td colspan="3" line-height="150%" align="center">${item.quantity}</td> 
                <#--  <td colspan="3">${item.options}</td>  -->
                <td colspan="4" align="right">${item.rate}</td>
                <td colspan="4" align="right">${item.amount}</td>
            </tr>
        </#list>
        <!-- end items -->
    </table>
    </#if>
    <#if record.expense?has_content>
    <table class="itemtable" style="width: 100%;">
        <!-- start expenses -->
        <#list record.expense as expense >
            <#if expense_index==0>
                <thead>
                <tr>
                    <th colspan="12">${expense.category@label}</th>
                    <th colspan="10">${expense.account@label}</th>
                    <th align="right" colspan="4">${expense.amount@label}</th>
                </tr>
                </thead>
            </#if>
            <tr>
                <td colspan="12">${expense.category}</td>
                <td colspan="10"><span class="itemname">${expense.account}</span></td>
                <td align="right" colspan="4">${expense.amount}</td>
            </tr>
        </#list>
        <!-- end expenses -->
    </table>
    </#if>
    <hr />
    <table class="total" style="width: 100%;">
        <tr class="totalrow">
            <td background-color="#ffffff" colspan="4"></td>
            <td align="right"><b>${record.total@label}</b></td>
            <td align="right">${record.total}</td>
        </tr>
    </table>

    <div style="height:10mm;"></div>
    <table class="body" style="width: 100%;">
        <tr>
            <td colspan="2" align="left"><b>Invoices to be addressed to:</b><br />
                <#if record.subsidiary == "AAVANTGARDE Bio SRL">
                    financeITA@aavantgarde.com
                <#elseif record.subsidiary == "AAVANTGARDE Bio UK Ltd">
                    financeUK@aavantgarde.com
                <#elseif record.subsidiary == "AAVANTGARDE BIO Corp US">
                    financeUS@aavantgarde.com
                </#if>
            </td>
            <td colspan="2" align="left">
                ${record.subsidiary}<br />
                
                <#--  <#if record.custbody_xxns_approvatore1 == "Nicola Tuckwell">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10837&c=9274250_SB1&h=qYJskoDfoKelljemtKncjwjrgR_MAkaHEh_rLJRwYdsJdz6Q&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore1 == "Sarah Cook">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10839&c=9274250_SB1&h=nWjMWpAK1bBrqAEQq0rNn_1TUsVFYqEgiuIPuUE1Kmf7ZzNK&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore1 == "Franz Schnetzinger">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10836&c=9274250_SB1&h=1ZuPWkJ_sHy_zK_yKd_OxIQLt8Y6ZmY7iHs1BT7Akc6K7Vfz&fcts=20250514081144&whence=" ></img>  -->
                <#if record.custbody_xxns_approvatore1 == 455>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10842&c=9274250_SB1&h=DSy4Vt9AVJhsJTmGURLwAcxj-KKggBNhIVYXElcx-iQjo9-0&fcts=20250514081145&whence=" ></img>
                <#--  <#elseif record.custbody_xxns_approvatore1 == "Fabrizio Comper">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10840&c=9274250_SB1&h=JE8N-TAIb99Iu7kfj89RrVd9yBoEU8Iprsvp01icrkk7OJKB&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore1 == "Jayashree Sahni">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10843&c=9274250_SB1&h=GWd4iE6y0e99eL_319JyjBCgAOU-Dhmc5H-ugNtrHu8LnG6Q&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore1 == "Nina Kotsopoulou">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10841&c=9274250_SB1&h=tGZb8rzRI_dVVKcFvJDHvjc7x7LtGihwjxqS81v0uMF5w6BJ&fcts=20250514081145&whence=" ></img>  -->
                <#elseif record.custbody_xxns_approvatore1 == -5>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10838&c=9274250_SB1&h=cbkOX7Ybrnbxr6lgM5Aov7U1oaao_QIcmqCvlbYm_As2000E&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore1 == 456>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10844&c=9274250_SB1&h=AyIhiVQwO75nhuwqbNEgX3J8515gTI5TFvnWzUZi1uvwI_jZ&fcts=20250514081145&whence=" ></img>
                </#if>
                <br />
                <#--  <#if record.custbody_xxns_approvatore2 == "Nicola Tuckwell">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10837&c=9274250_SB1&h=qYJskoDfoKelljemtKncjwjrgR_MAkaHEh_rLJRwYdsJdz6Q&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore2 == "Sarah Cook">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10839&c=9274250_SB1&h=nWjMWpAK1bBrqAEQq0rNn_1TUsVFYqEgiuIPuUE1Kmf7ZzNK&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore2 == "Franz Schnetzinger">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10836&c=9274250_SB1&h=1ZuPWkJ_sHy_zK_yKd_OxIQLt8Y6ZmY7iHs1BT7Akc6K7Vfz&fcts=20250514081144&whence=" ></img>  -->
                <#if record.custbody_xxns_approvatore2 == 455>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10842&c=9274250_SB1&h=DSy4Vt9AVJhsJTmGURLwAcxj-KKggBNhIVYXElcx-iQjo9-0&fcts=20250514081145&whence=" ></img>
                <#--  <#elseif record.custbody_xxns_approvatore2 == "Fabrizio Comper">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10840&c=9274250_SB1&h=JE8N-TAIb99Iu7kfj89RrVd9yBoEU8Iprsvp01icrkk7OJKB&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore2 == "Jayashree Sahni">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10843&c=9274250_SB1&h=GWd4iE6y0e99eL_319JyjBCgAOU-Dhmc5H-ugNtrHu8LnG6Q&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore2 == "Nina Kotsopoulou">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10841&c=9274250_SB1&h=tGZb8rzRI_dVVKcFvJDHvjc7x7LtGihwjxqS81v0uMF5w6BJ&fcts=20250514081145&whence=" ></img>  -->
                <#elseif record.custbody_xxns_approvatore2 == -5>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10838&c=9274250_SB1&h=cbkOX7Ybrnbxr6lgM5Aov7U1oaao_QIcmqCvlbYm_As2000E&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore2 == 456>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10844&c=9274250_SB1&h=AyIhiVQwO75nhuwqbNEgX3J8515gTI5TFvnWzUZi1uvwI_jZ&fcts=20250514081145&whence=" ></img>
                </#if>
                <br />
                <#--  ---${record.custbody_xxns_approvatore3}---<br />  -->
                <#--  <#if record.custbody_xxns_approvatore3 == "Nicola Tuckwell">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10837&c=9274250_SB1&h=qYJskoDfoKelljemtKncjwjrgR_MAkaHEh_rLJRwYdsJdz6Q&fcts=20250514081144&whence=" ></img>  -->
                <#if record.custbody_xxns_approvatore3 == 456>
                     <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10844&c=9274250_SB1&h=AyIhiVQwO75nhuwqbNEgX3J8515gTI5TFvnWzUZi1uvwI_jZ" ></img>

<#--                  
                <#elseif record.custbody_xxns_approvatore3 == "Sarah Cook">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10839&c=9274250_SB1&h=nWjMWpAK1bBrqAEQq0rNn_1TUsVFYqEgiuIPuUE1Kmf7ZzNK&fcts=20250514081144&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore3 == "Franz Schnetzinger">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10836&c=9274250_SB1&h=1ZuPWkJ_sHy_zK_yKd_OxIQLt8Y6ZmY7iHs1BT7Akc6K7Vfz&fcts=20250514081144&whence=" ></img>  -->
                <#elseif record.custbody_xxns_approvatore3 == 455>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10842&c=9274250_SB1&h=DSy4Vt9AVJhsJTmGURLwAcxj-KKggBNhIVYXElcx-iQjo9-0&fcts=20250514081145&whence=" ></img>
                <#--  <#elseif record.custbody_xxns_approvatore3 == "Fabrizio Comper">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10840&c=9274250_SB1&h=JE8N-TAIb99Iu7kfj89RrVd9yBoEU8Iprsvp01icrkk7OJKB&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore3 == "Jayashree Sahni">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10843&c=9274250_SB1&h=GWd4iE6y0e99eL_319JyjBCgAOU-Dhmc5H-ugNtrHu8LnG6Q&fcts=20250514081145&whence=" ></img>
                <#elseif record.custbody_xxns_approvatore3 == "Nina Kotsopoulou">
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10841&c=9274250_SB1&h=tGZb8rzRI_dVVKcFvJDHvjc7x7LtGihwjxqS81v0uMF5w6BJ&fcts=20250514081145&whence=" ></img>  -->
                <#elseif record.custbody_xxns_approvatore3 == -5>
                    <img src="https://9274250-sb1.app.netsuite.com/core/media/media.nl?id=10838&c=9274250_SB1&h=cbkOX7Ybrnbxr6lgM5Aov7U1oaao_QIcmqCvlbYm_As2000E&fcts=20250514081144&whence=" ></img>
                </#if>
            </td>
        </tr>
        
    </table>
</body>
</pdf>