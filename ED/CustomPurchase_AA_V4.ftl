<?xml version="1.0"?><!DOCTYPE pdf PUBLIC "-//big.faceless.org//report" "report-1.1.dtd">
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
         <p align='center' style="padding-top: -55px; height: 50%;">
           <!--<img src="https://7255407-sb1.app.netsuite.com/core/media/media.nl?id=9545&amp;c=7255407_SB1&amp;h=uaWfDMPvthVUVqYLIBtEfqOFsTimVk5f6mUHJwcduwO5EFYI" ></img>
          </p>-->
          <#if subsidiary.logo?length != 0>
            <#assign logoUrl = subsidiary.logo@url>
            <img src="${logoUrl}" width="50%" height="50%"/>
            
    <!-- <img src= "https://7255407.app.netsuite.com/core/media/media.nl?id=5550&amp;c=7255407&amp;h=37fMhWhSjDxgUaiof-97FUl1xVbvH6XAxMuF-5DMihSPgUt_" style="margin: 0; width:210px; height:90px;" /> -->
    </#if> </p>
        </macro>
      	<macro id="nlfooter">
         	<div align='center'>
               <table style="padding-top: 5px;">
                  <tr>
                    <td>
                      <span style="color: #002060; font-weight: bold;">${subsidiary.name}</span><br /> www.energydome.com <!-- #002060 -->
                    </td>
                    <td style="border-left: 2px solid #000000; padding-left: 10px">
                      Headquarters: ${subsidiary.custrecord_ed_head_quarter} <br />
                      Legal Office: ${subsidiary.custrecord_ed_legal_office} <br />
                      E: <span style="color: #002060;">${subsidiary.email}</span> Certified mail: <span style="color: #002060;">${subsidiary.custrecord_nexil_eleinv_pec}</span><br />
                      Fiscal Code &amp; VAT ${subsidiary.federalidnumber} – REA ${subsidiary.custrecord_alf_company_reg_num}<br />
                      Share Capital: ${subsidiary.custrecord_ed_share_capital_footer}  
                    </td>
                    <td style="padding-left: 100px; padding-right: -70px; ">
                      <pagenumber/> of <totalpages/>
                    </td>
                  </tr>
                </table>
            </div>
                        <hr style="border: none; border-top: 20px solid #2A9591; width: 100%;"></hr>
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
			font-family: NotoSans, sans-serif;
		</#if>
		}
      
        .transparent {
          opacity: 0.5;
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
            font-size: 12pt;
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


  table.minimalistBlack {
  border: 1px solid #000000;
  width: 100%;
  text-align: left;
  border-collapse: collapse;
}
table.minimalistBlack td, table.minimalistBlack th {
  border: 1px solid #000000;
  padding: 5px 4px;
}
table.minimalistBlack tbody td {
  font-size: 13px;
}
table.minimalistBlack thead {
  background: #CFCFCF;
  background: -moz-linear-gradient(top, #dbdbdb 0%, #d3d3d3 66%, #CFCFCF 100%);
  background: -webkit-linear-gradient(top, #dbdbdb 0%, #d3d3d3 66%, #CFCFCF 100%);
  background: linear-gradient(to bottom, #dbdbdb 0%, #d3d3d3 66%, #CFCFCF 100%);
  border-bottom: 1px solid #000000;
}
table.minimalistBlack thead th {
  font-size: 15px;
  font-weight: bold;
  color: #000000;
  text-align: left;
}
table.minimalistBlack tfoot {
  font-size: 14px;
  font-weight: bold;
  color: #000000;
  border-top: 3px solid #000000;
}
table.minimalistBlack tfoot td {
  font-size: 14px;
}
</style>
</head>
<body header="nlheader" header-height="10%" footer="nlfooter" footer-height="10%" padding="0.5in 0.5in 0.5in 0.5in" size="Letter"> 
   <p align='center' style="padding-top: -40px; color: red; font-size: 8px;">
                   Please return a copy of this purchase order signed and stamped for acceptance. Payment will be contingent upon your acceptance
          </p>
  <#if record.approvalstatus != "Approved"><p align='center' style="color: red; font-size: 36px;">DRAFT</p>
    <p align='left' style="color: red; font-size: 15px;width: 100%">
      This is a preliminary and not binding document between the parties.<br />
      Any binding effects for the parties will arise only after internal approval by Energy Dome and the subsequent signing by the latter of the final order,
      which may be subject to further negotiation in compliance with the company's policies available on the website www.energydome.com and applicable regulations
    </p>
  </#if>
  <br /><br />
  <table style="width: 100%;">
	<tr> 
        <td class="addressheader" colspan="10"></td>
	       <td align='right' class="address" colspan="3"><b>Spett.le/KA</b></td>
	       <td align="right"  colspan="4">${record.billaddress}<br /><br />${record.entity.custentityxxns_ed_contatto_vendor}<br />${record.entity.email}<br />${record.entity.phone}<br /><br /></td>
	</tr>
    <!--<tr> 
           <td class="addressheader" colspan="10"></td>
	       <td align='left' class="address" colspan="3"><b>${record.entity.custentityxxns_ed_vendor_contact_person@label}</b></td>
	       <td align="left"  colspan="4">${record.entity.custentityxxns_ed_vendor_contact_person}<br />${record.entity.email}<br />${record.entity.phone}<br /><br /></td>
	</tr>-->
	</table>
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
  <p  style="font-size: 10px;">
     ${record.subsidiary} (hereinafter referred to as the 'Contractor'), with reference to its Project: <b>${record.item[0].customer}</b><br />${record.custbody1_ed_intestazione}
  </p>
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
<table style="border: 2px solid #1C6EA4;  width: 100%; border-collapse: collapse;">
    <tr>
        <td>
            Buyer Name:     
        </td>
        <td>
            ${record.employee}
        </td>
    </tr>
    <tr>
        <td>
            Purchase Order:     
        </td>
        <td>
            ${record.tranid}
        </td>
    </tr>
    <tr>
        <td>
            Order date:     
        </td>
        <td>
            ${record.trandate}
        </td>
    </tr>
 
   <tr>
        <td>
           ${record.custbody_xxns_ed_n_revision@label}:     
        </td>
        <td>
          ${record.custbody_xxns_ed_n_revision}
        </td>
    </tr>
  <tr>
        <td>
           ${record.custbody_xxns_ed_rev_date_po@label}:     
        </td>
        <td>
          ${record.custbody_xxns_ed_rev_date_po}
        </td>
    </tr>
  <tr>
        <td>
           ${record.custbody_xxns_ed_rev_desc_po@label}:     
        </td>
        <td>
          ${record.custbody_xxns_ed_rev_desc_po}
        </td>
    </tr>
  <tr>
        <td>
            Project:     
        </td>
        <td>
           ${record.item[0].customer}
        </td>
    </tr>
  <tr>
        <td>
            Payment conditions:     
        </td>
        <td>
           ${record.custbody_nexil_payment_method}
        </td>
        <td>
           ${record.terms}
        </td>
    </tr>
  <tr>
        <td>
            ${record.custbody_ed_invoice_payment@label}:     
        </td>
        <td>
           ${record.custbody_ed_invoice_payment}
        </td>
    </tr>
  <tr>
        <td>
            Supplier ref:     
        </td>
        <td>
           ${record.memo}
        </td>
    </tr>
  <tr>
        <td>
            Delivery Terms (Incoterms 2020):     
        </td>
        <td>
           ${record.custpage_delivery_terms}
        </td>
    <td>${record.custbody_xxns_ed_notes_del_terms_po}</td>
    </tr>
  <tr>
        <td>
            Delivery Address:     
        </td>
        <td>
          ${record.shipaddress}
        </td>
    </tr>
 
</table>
  

      <!-- Se voglio usare un elenco puntato dinamico -->
  <!--  
      <#list 1..3 as i>
    <#if i lt 10>
      <li value="${'0' + i}.0"> <b>Elemento ${i}</b><br />
      The Effective Date will be the receipt date by the Supplier of the signed copy of this Purchase Order, by Contractor’s e-mail.
      </li>
    <#else>
      <li value="${i}.0">Elemento ${i}</li>
    </#if>
    </#list>
      -->
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
 <p  style="font-size: 10px;">
    ${record.custbody2_ed_effdate}
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
  
  <!--     <li value="01.0"> <b>EFFECTIVE DATE</b><br />
        The Effective Date will be the receipt date by the Supplier of the signed copy of this Purchase Order, by Contractor’s e-mail.
        </li>
      <li value="02.0"> <b>SCOPE OF SUPPLY AND CONTRACT PRICE</b><br />
        The scope of supply comprises the goods and services described below, including all engineering and design, manufacturing, assembly, testing and delivery to the agreed 
place of delivery (including the rendering of related services), as well as all responsibilities and obligations specified in or implied by the Agreement. Furthermore, the scope 
of the Agreement shall include providing Purchaser, with all relevant information of the materials of the Goods, including manuals, drawings, technical documents, licenses, 
permits, certificates, notifications, pack list, marking of Goods, declarations of use of restricted chemicals in packaging material or production and any other activity specified 
in this Purchase Order. </li> -->
       <#if record.item?has_content>

<!-- start items --><#list record.item as item><#if item_index==0>
<table class="itemtable" style="width: 100%;">
<thead>
	<tr>
	  <th colspan="3">Line N. </th>
	  <th colspan="12">${item.item@label}</th>
    <th colspan="12">${item.projecttask@label}</th>
    <th align="center" colspan="6">${item.quantity@label}</th>
    <th align="center" colspan="4">${item.units@label}</th>
	  <th align="right" colspan="6">${item.rate@label}</th>
	  <th align="right" colspan="6">${item.amount@label}</th>
    <th align="right" colspan="7">${item.expectedreceiptdate@label}</th>
	</tr>
</thead>
</table>
</#if>
  <#if item.isclosed == false>
  <#assign ind = item_index+1>
  <table class="itemtable" style="width: 100%;">
  <tr>
    <td colspan="3">${ind}</td>
	  <td colspan="12"><span class="itemname">${item.item}</span><br />${item.description}</td>
    <td colspan="12">${item.projecttask}</td>
    <td align="center" colspan="6" line-height="150%">${item.quantity}</td>
    <td align="center" colspan="4" line-height="150%">${item.units}</td>
	  <td align="right" colspan="6">${item.rate}</td>
	  <td align="right" colspan="6">${item.amount}</td>
    <td align="right" colspan="7">${item.expectedreceiptdate}</td>
	</tr>
  </table>
  </#if>
  
	</#list><!-- end items -->
</#if>
    
    <#if record.expense?has_content>

<table class="itemtable" style="width: 100%;"><!-- start expenses --><#list record.expense as expense ><#if expense_index==0>
<thead>
	<tr>
	<th colspan="12">${expense.category@label}</th>
	<th colspan="10">${expense.account@label}</th>
	<th align="right" colspan="4">${expense.amount@label}</th>
	</tr>
</thead>
</#if><tr>
	<td colspan="12">${expense.category}</td>
	<td colspan="10"><span class="itemname">${expense.account}</span></td>
	<td align="right" colspan="4">${expense.amount}</td>
	</tr>
	</#list><!-- end expenses --></table>
</#if>

<hr />
  <p>${record.custbody_xxns_ed_item_notes@label}:  ${record.custbody_xxns_ed_item_notes} </p>
<table class="total" style="width: 100%;" ><tr class="totalrow">
	<td background-color="#ffffff" colspan="3">&nbsp;</td>
	<td align="right"><b>${record.total@label} (excluding VAT)</b></td>
	<td align="right">${record.subtotal}</td>
	</tr></table>
        </p>
<!--      <li value="03.0"> <b>CONTRACTUAL DOCUMENTS</b><br />
        The Contract consists of the following attached documents, which shall be considered as integral and essential part of the Contract and superseding any previous written or 
verbal offer, and/or agreement and/or understanding:<br />
        <ol style="list-style-type: none; font-size: 10px;">
          <li value="(A)">this Purchase Order and its attachments;</li>
          <li value="(B)">Deliverable list ED007-E-MEC-LST-1201_00</li>
          <li value="(C1)">Not applicable</li>
          <li value="(C2)">Not applicable</li>
          <li value="(D1)">Deviation list to our GTC</li>
          <li value="(D2)">Contractor’s General Terms and Conditions (GTC);</li>
          <li value="(E)">Not applicable</li>
          <li value="(F)">Not applicable</li>
          <li value="(G)">Not applicable</li>
          <li value="(H)">Job Specific Data ED007-E-GEN-PDB-0011_02</li>
          <li value="(H1)">050-IDL 532 - collaudo ventilatori</li>
          <li value="(H2)">Calcolo Del Rumore NFLA 1000</li>
          <li value="(H3)">Procedura Performance Test</li>
          <li value="(H4)">Skid new Acovent.PDF</li>
          <li value="(H5)">T00871</li>
          <li value="(H6)">Skid new Acovent.dwg</li>
          <li value="(I)">Not applicable</li>
          <li value="(L)">Requirement for Vendor Documentation and its attachment;</li>
          <li value="(M)">Contractor’s forms for Vendor Monthly Progress Package;</li>
          <li value="(N)">Not applicable</li>
          <li value="(O)">Not applicable</li>
          <li value="(P)">Not applicable</li>
          <li value="(Q)">Not applicable</li>
          <li value="(R)">Not applicable</li>
          <li value="(S)">Supplier technical and commercial proposal 811.141.2023 - ENERGY DOME</li>
           </ol>
        If there is a conflict or discrepancy among the here below listed Contractual Documents, the document that precedes the other in the above list shall prevail.
Furthermore, it is understood that all the conditions indicated in Supplier's Commercial Proposal and/or in its General Sales Conditions, in contractidition with the present 
purchase order and its attachments, are not applicable.
        </li>
   <li value="04.0"> <b>INCLUSIONS AND DETAILS</b><br />
       In accordance with the Art. 02.0 “Scope of Supply &amp; contract price”, it is understood that the Supply includes also the following services, deliverables, and materials that shall 
be supplied in strict compliance with the terms and conditions of the Contract. The Supplier shall comply with all applicable laws, rules and regulations, codes and 
requirements, relating but not limited to substance restrictions applicable to the supply of the Goods (in packaging material or production thereof), such as the Regulation 
(EC) 1907/2006 (As amended) on the Registration, Evaluation, Authorisation and Restriction of Chemicals (REACH)
        </li>
  <li value="04.1"> <b>Engineering and Documents</b><br />
       The engineering shall include, but not be limited to, the activities required to issue all documents, drawings and certificates to satisfy the requirement of the Technical 
Package, and in particular the requirements included in the Deliverables list.
In accordance with the Art. 02.0 “Scope of Supply &amp; contract price”, it is understood that the Supply includes also the following services, deliverables, and materials that shall 
be supplied in strict compliance with the terms and conditions of the Contract. The Supplier shall comply with all applicable laws, rules and regulations, codes and 
requirements, relating but not limited to substance restrictions applicable to the supply of the Goods (in packaging material or production thereof), such as the Regulation 
(EC) 1907/2006 (As amended) on the Registration, Evaluation, Authorisation and Restriction of Chemicals (REACH)
Contractor’s forms for Vendor Monthly Progress Package;
The Supplier shall issue the Documents List, as per Art. 4.2 “Vendor Monthly Progress Report”, using Contractor's excel formats, to list, as minimum, all the documents, 
drawings and certificates that shall be issued to comply with the provision of the Deliverables Table, with the delivery date of each document resulting by applying the 
delivery time set out in the Deliverables Table to the Effective Date of the Contract.
The Contractor to check and approve the Vendor Document List. The Supplier shall keep updated the Vendor Document List, including forecast and actual issue dates, and 
submit it monthly to the Contractor as per Art. 04.2 “Vendor Monthly Progress Report”.
The Supplier shall use for its drawings and documents, Contractor's numbering system, document forms, title blocks and whatever else required, in accordance with the 
Contractor’s procedure “Requirements for Vendor Documentation”, Attachment (L). The Category Supplier Code as per “Requirements for Vendor Documentation” Art. 3.1, 
shall be:<br />
    <b>ACO</b><br />
    Drawings and documents submitted for approval or comments, and not rejected by Contractor due to lack of information or low quality, shall be reviewed by Contractor and 
returned to Supplier within twelve (12) working days (Turnaround Period). It is hereby clarified that the Turnaround Period, needed for the approval procedure, has been 
already considered by the Supplier as part of the Delivery Dates.
    In case the Contractor returns the documents with comments, the Supplier shall include the same and re-submit the document within five (5) working days, proceeding with 
the execution of Work in accordance with the comments received.
In case the Supplier cannot, for whatever reason, implement or take in charge the comments of the Contractor, the Supplier must inform immediately the Contractor.
In case the Contractor fails to return to Supplier within the Turnaround Period the drawings and documents submitted by Supplier for approval or comments, the Supplier 
shall notify in writing the expiration of the Turnaround Period. In case the Contractor does not reply within five (5) working days from the date of notification, the Supplier 
shall proceed with the execution of Work. In this case, the Contractor reserves the right to return the documents with comments in a later stage; if this occurs, the Supplier is 
entitled to request an extension of time for the delivery of the Supply, if there is a specific proven impact on the delivery.
    The Supplier aknowledges that, whether the Contractor approves, revises or even does not approve in return all the documentation submitted by the Supplier, the Supplier 
itself is not released from its obligation to fully complete the scope of supply or to perform any of its obligations under any circumstances as defined in the Contract.
    The Contractor is entitled to send a revised version of its documents during the job execution and the Supplier must evaluate and consider it for the job execution. 
Any claim or comment for additional time/payment/works related to these revisions must be sent in writing to Contractor within 15 (fifteen) days after the receipt of this 
documents. In case additional time for evaluation is requested, the supplier shall ask it in writing to the contractor within 15 (fifteen days) with the motivation.
Changes in price or lead time shall be approved in writing by the Contractor at a fixed lump sum price, before the subject work starts, unless the Parties reach a different 
agreement in writing.
    The Supplier shall provide, on the completion of the Work and under the terms of the Contract, one (1) set of all documents, both in soft (native format) and in hard copy, in 
the as-built condition to reflect any changes that have been agreed between the Contractor and the Supplier during the Contract execution.
        </li>
  <li value="04.2"> <b>Vendor Monthly Progress Package</b><br />
    The Supplier shall submit the Vendor Monthly Progress Package to the Contractor, Attachment (M), that includes the following documentation within ten (10) working days 
from the date of Kick-off-meeting, if any, or from the date of this Purchase Order (in case the Kick-off-meeting should not be necessary):<br />
 - Vendor Monthly Progress Report (Contractor's form to be used);<br />
 - Vendor Document List (Contractor's form to be used);<br />
 - Sub-Orders List (Contractor's form to be used);<br />
 - Manufacturing Progress (Contractor's form to be used);<br />
 - Bar-Chart Progress Plan (Supplier’s form can be used);<br />
 The Bar-Chart Progress Plan on Supplier’s form must report at least:<br />
- Engineering, approval steps;<br />
- Sub-order issuing;<br />
- Availability of the raw material at Supplier premises;<br />
- Manufacturing, assembly (major sub-supplier included);<br />
- Dates of intermediate and final testing;<br />
- Expected delivery date;<br />
- Site activities (erection, commissioning, and site tests), if any.<br />
All these documents shall be updated on monthly basis within the tenth (10th) day of each month, advising the Supply status and its progression up to the end of the previous 
month. 
Together with the Vendor Monthly Progress Package, an un-priced copy of each sub-orders shall be sent, as well as photos of the raw materials received in the month of 
reference.
Above documents shall be sent by Supplier to Contractor as electronic files via e-mail. Failure to comply with these provisions shall entitle the Contractor to withhold 
payments.
  </li>
  <li value="04.3"> <b>Vendor Monthly Progress Package</b><br />
    Not applicable
   </li>
  <li value="04.4"> <b>Site Services </b><br />
    Upon the request of the Contractor, if any, the Supplier shall provide its qualified technicians for the Supervisory Services at Site to be carried-out during the erection, 
installation, pre-commissioning, training,or after start-up and operation of the Supply. Such personnel shall be English-speaking.
The commencement and the expected duration of the Services, including the commissioning and startup included in the PO scope, will be notified to the Supplier by 
Contractor’s appropriate department.
The advance notice wherewith the Contractor shall notify the commencement date of the services shall be the following:<br />
- Five (5) calendar days for emergency situations (repairs, shut downs, etc.). In this case the Supplier will do the maximum to reduce the timing.<br />
- Ten (10) calendar days in all other cases of Services (erection, test, pre-commissioning, commissioning assistance, etc.)<br />
All personnel sent by any Supplier to the site for any length of time and for any circumstance shall fully comply with the field regulations and working plan set-forth by its 
Field Management.
The Supplier shall submit daily Timesheet with worked man-hours for all workers on site, including office personnel, on a weekly basis. This also applies to all sub-suppliers. 
The Timesheet shall be submitted and signed for approval by Contractor's Site Manager.
Signed time sheet shall be attached at the relevant invoices in order to be considered valid for payment.
The Supplier shall always comply to the SUPPLIER TRAVEL &amp; EXPENSE POLICY (R)
   </li>
   <li value="04.5"> <b>Training</b><br />
   If requested by the Contractor, the Supplier shall provide its qualified technicians for Training of the Supply by remote assistance.
   </li>
  <li value="04.6"> <b>Certificates and Manuals</b><br />
   The Supplier shall submit to the Contractor, prior or with the shipment of the goods, the following certificates:<br />
   - Any Certificates required to comply with applicable rules and laws for the Supply's shipping and export<br />
   - Conformity Declaration of compliance with the Contract and with any applicable standards and codes required by the Contract (eg. ATEX, API, EN, ISO, PED, CE, machine 
directive etc.). The declaration of conformity released by the supplier shall include all the details as specified in the attachment 'Declaration of Conformity'."<br />
 - Operation &amp; Maintenance Manual and Training Manual.<br />
 - Sactisfatory Performance Test<br />
   </li>
  <li value="04.7"> <b>Language</b><br />
   The language to be used for all the documents and technical correspondence except the Operation &amp; Maintenance Manual and Training Manual shall be English. The 
languages for the Operation &amp; Maintenance Manual, Training Manual shall be both in English and in the Local Language. All markings on equipment, labels, sign-boards, 
instruments dials, machine and component name plates, shall be both in English and in the Local Language.
All the documents that have to be submitted to Local Authorities shall be both in English and in the Local Language
   </li>
  <li value="05.0"> <b>POSSIBLE SCOPE CHANGES</b><br />
   All possible changes to the Scope of Supply shall be notified in advance in writing, before the variation work starts.
Any claim for additional payment/works related to scope changes must be sent in writing to Contractor within 10 (ten) days after the event "giving rise to the claim" has first 
occured.
Changes shall be agreed at a fixed lump sum price, before the subject work starts, unless the Parties reach a different agreement in writing. In case of urgency, the Contractor 
reserves the right to request the commencement of the work needed for the scope of change by postponing to a later stage the definition of the agreement
   </li>
  <li value="06.0"> <b>OPTIONS</b><br /></li>
  <li value="06.1"> <b>Maintenance, Owner, Capital Spare Parts</b><br />
  The Spare Parts for Maintenance (Two Years Operation) and capital Spare Parts, if any, suggested by Supplier, with unit prices and total price, are listed in the Attachment (Q).
    The Supplier shall supply the list of all applicable Spare Parts according to the applicable excel Contractor SPIR form, Attachment (O).
Supplier is also required to provide instruction for the proper storage and maintenance of such Spare Parts
    For the aforesaid Spare Parts, the Contractor and/or the Owner have the right to purchase all Spare Parts, some of them or no part at all and this does not constitute grounds 
for the Supplier to claim any additional cost or price variation for whatsoever reason, other than what already covered here above.
Contractor, or Owner, has the right to purchase the spare parts through a Variation Order (sometimes hereinafter called Change Order) or through a new Purchase Order.
   </li>
  <li value="06.2"> <b>Others Option</b><br />
 (a) Not applicable
   </li>
  <li value="07.0"> <b>ADDITIONAL PRICE DEFINITIONS</b><br />
   </li>
  <li value="07.1"> <b>Price for Site Services</b><br />
    If Contractor will request, in accordance with the provision of Art. 04.4 “Site Services”, the Supervisory Services at Site, the following rates shall apply. The following rates are 
applicable also after the delivery of the machine for 12 months.
    Supervisor and Engineer (electrical/mechanical/others):<br />
    -Daily rate: €/Day<br />
    - Overtime rate in excess to ten (10) hours per day: XX,00 €/hour<br />
Normal working hours are ten (10) hours, excluding one (1) hour for lunch time, six (6) days a week. Overtime rates apply for work in excess of sixty (60) hours per week. 
Time spent for commuting between site and place of accommodation is not considered working hours. All travel days and hours shall be counted as normal working days and 
hours without application of overtime or public days premium.
Daily rate includes all charges for daily compensation / living expenses, excluding accommodation.
    Travelling shall be arranged by Supplier; travelling expenses to and from job-site will be paid by Contractor at net cost against invoice and documentation.
   </li>
  <li value="07.2"> <b>Price for Other Options</b><br />
   (a) Not applicable
   </li>
  <li value="08.0"> <b>TERMINATION FOR CONVENIENCE
</b><br />
  The PURCHASER shall have the right to terminate further performance of all or any separate part of the Contract at any time by giving written notice to the Vendor. On the 
date of termination stated in said notice, the Vendor shall:<br />
        <ol style="list-style-type: none; font-size: 10px;">
                    <li value="(a)">discontinue all Work and Goods pertaining to the Contract</li>
                    <li value="(b)">place no additional purchase order(s) with any third party;</li>
                    <li value="(c)">use its best efforts to effect the immediate termination of purchase order(s) which it may have placed with any third party in relation to the Contract if so requested 
by the PURCHASER;
</li>
          <li value="(d)">preserve and protect the Goods or any part thereof an hand purchased for or committed to the Contract</li>
          <li value="(e)">preserve and protect both Work in progress and all completed Work whether in the Vendor's plant or that of its Sub-Vendor(s), pending the PURCHASER's 
instructions concerning disposition ;</li>
          <li value="(f)">dispose of the said Work in accordance with the PURCHASER's instructions .</li>  
         </ol>
    Payment to the Supplier, or refund to the PURCHASER , as the case may be, shall be based on the following termination fees.
   </li>
  <li value="08.1"> <b>Termination fees</b><br />
    In case the Contractor terminates this Contract, in whole or in part, at any time, by giving notice to Supplier in writing, Supplier compensation for such termination shall be 
payment by Contractor of the Termination Fee. 
The Termination Fees are pre-determined percentages of the Contract Price in relation with the time when the Termination is notified by Contractor, and are here below 
indicated:<br /> -->

<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
 <p  style="font-size: 10px;">
    ${record.custbody3_ed_textfield}
  </p>

   <p  style="font-size: 10px;">
    ${record.custbody4_ed_textfield}
  </p>
 <!-- <p  style="font-size: 10px;">
    ${record.custbody5}
  </p>
  <p  style="font-size: 10px;">
    ${record.custbody6}
  </p>
    <p  style="font-size: 10px;">
    ${record.custbody7}
  </p>
      <p  style="font-size: 10px;">
    ${record.custbody8}
  </p>
        <p  style="font-size: 10px;">
    ${record.custbody8_tabella}
  </p>-->
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->  
<!-- <li>    <table class="minimalistBlack">
      <tr>
        <td><b>Weeks after effective date</b></td>
        <td><b>% of the contract amount to be paid in 
case of Termination for Convenience</b></td>
      </tr>
      <tr>
        <td>1</td>
        <td>5%</td>
      </tr>
      <tr>
        <td>2</td>
        <td>10%</td>
      </tr>
      <tr>
        <td>3</td>
        <td>15%</td>
      </tr>
      <tr>
        <td>4</td>
        <td>40%</td>
      </tr>
      <tr>
        <td>5</td>
        <td>60%</td>
      </tr>
      <tr>
        <td>6</td>
        <td>65%</td>
      </tr>
      <tr>
        <td>7</td>
        <td>70%</td>
      </tr>
      <tr>
        <td>8</td>
        <td>75%</td>
      </tr>
      <tr>
        <td>9</td>
        <td>90%</td>
      </tr>
      <tr>
        <td>10</td>
        <td>93%</td>
      </tr>
      <tr>
        <td>11</td>
        <td>95%</td>
      </tr>
      <tr>
        <td>12</td>
        <td>100%</td>
      </tr>
    </table> -->
<!--    The timing above will be extended of the same period of time in case of delay in delivery caused by Supplier or suspension requested by the Contractor.
The Termination Fees are applicable also in the case that the Contractor will terminates the Contract during the Suspension Period resulting from a Suspension of the 
Contract, officially communicated in writing by the Contractor to the Supplier.
    The indicated Termination Fees shall be the sole right and remedy available to the Supplier in case of termination for Contractor’s discretion.
    </li>-->
<!--  <li value="09.0"> <b>QUALITY ASSURANCE</b><br />
    Supplier shall have established and maintained a quality system based on ISO 9001 or an approved equivalent or have established a quality system to fulfil the requirements 
of this Contract.
Contractor reserves the right to approve and carry out audits of the quality assurance system of Supplier or any sub-suppliers. Supplier shall provide any necessary assistance 
in this respect.
Contractor requires that the Supplier follow his Quality Control Plan to secure the agreed quality of the equipment and the documentation.
  </li>
  <li value="10.0"> <b>EXPEDITING AND QUALITY CONTROL</b><br />
Supplier shall submit to Contractor a Quality Control Plan and an Inspection and Test Plan for the supply for comments and approval.
    Inspection and test requirements valid for this Contract are specified in attachments and shall be reflected in the "Inspection and Test Plan" issued by the Supplier.
  The Contractor shall at all reasonable times during each stage of the Supply development, such as design, manufacture, assembly, testing and packing, be entitled to examine, 
inspect, measure and tests the Supply, or any part thereof, and to check and expedite the progress of the Supply.
Contractor's invitation to witnessed and/or hold points inspection activities, in accordance with the Inspection and Test Plan, should be communicated through official 
Inspection Notification no later than ten(10) working days in advance of the date of performance of any inspection or factory test. Should any postponement become 
necessary, the Supplier shall provide written notification of the same at least three (3) working days prior to the originally scheduled date.
If the Supplier fails to give Inspection Notification, the test shall be postponed in order to allow the Contractor to attend the same. Supplier shall be responsible for all 
consequences arising therefrom, including any delay. If such notice is given in due time and the Contractor or its designated representatives fails to attend the test, then the 
Supplier shall proceed with the test in the absence of Contractor and shall provide the Contractor with a certified report of the results thereof.
  </li>
  <li value="10.1"> <b>Kick-Off Meeting</b><br />
Upon Contractor’s invitation, the supplier is required to participate at the Kick-off Meeting, in the form in which the Contractor will organize it, either by telephone, by 
teleconference or in person.
Not later than the Contractor’s invitation to the Kick-off Meeting, the Supplier shall appoint in writing the Project Manager for the execution of the Contract.
The Supplier’s Project Manager shall attend the Kick-Off Meeting, along with Supplier’s people to be involved for the good execution of the Contract
  </li>
  <li value="11.0"> <b>MARKING, PACKING AND SHIPPING</b><br />
The Supply shall be adequately marked and packed for transportation, handling and storage in an open-air area (the goods will be palletized and protected with plastic film.)
The Supplier will be liable for any damage to the Supply due to insufficient, defective or inadequate packaging.
    The Supplier, prior the shipment, shall provide a Preservation Procedure to manage the Supply materials and equipment at destination.
Spare parts shall be packed separately (commissioning/start-up in separate packing, two years spare parts in separate packing, etc)
  </li>
  <li value="11.1"> <b>Packing List</b><br />
3 weeks earlier than the ready for shipment notice, the Supplier shall supply by e-mail the packing list duly filled in the electronic format on the form provided by Contractor. 
Failure by Supplier to provide in due time the packing list shall constitute a material breach of Supplier's obligations under the Contract
  </li>
  <li value="11.2"><b>Shipping Authorization</b><br />
The Supplier may proceed with the shipment of the Supply upon receipt of authorization from Contractor. The Contractor is entitled to withhold the shipping authorization 
until the delivery of the documents and deliverables required by the Contract, and due at the date of the readiness for shipment, including the Certificates required at Art. 4.6 
“Certificates”.
Supplier shall be liable for any delay of shipment of the Equipment in case of delay of issuance of the export license by the authority. Supplier shall bear any extra cost 
incurred in export activities, nothing (compensation, reimbursement or cost damages of whatsoever nature) will be claimed by Supplier to the Contractor.
  </li>
   <li value="11.3"><b>Free Storage</b><br />
The Supplier will grant, upon written request by the Contractor, a free storage of the Supply for a period up to three (3) months from the date of ready for shipment. During 
such period, the Supplier shall keep the Supply inside its storage facilities and/or warehouse at its own risk and at no cost to the Contractor and in compliance with the 
applicable preservation procedure. After 30 Days of free storage, the supplier is entitle to issue the invoice (c) as per clause 14.1.
     After a free storage of 3 months, the Supplier shall be entitled to receive reimbursement of the documented costs incurred by the Supplier to store the supply from the day 
after the three months to the release of this reuest of storage from the Purchaser, provided however that the Supplier shall take all reasonable steps to mitigate such 
additional costs. In no case, the Supplier shall be authorized to claim for compensation for loss or prospective profits or damages caused by such storage or withdrawals of 
storage.
  </li>
   <li value="12.0"><b>DELIVERY TERMS</b><br />
All Goods included in the Supplier's Scope of Work shall be delivered within the contractual delivery date, delivery terms and address indicated in this purchase order. 
Delivery terms and address can be modified by the Contractor with a written communication.
It is hereby clarified that the turnaround period, set forth in the Contract Documents, needed for the approval procedure has been already considered by the Supplier as part 
of the Delivery Dates.
  </li>
   <li value="12.1"><b>Delivery Time for Documents</b><br />
The documents, including all minimum requirements, data and information, are specified in the Vendor Document List, Attachment (B)
Above documents shall be delivered to Contractor within the deadlines specified in the Vendor Document List, Attachment (B)
  </li>
  <li value="12.2"><b>Commissioning &amp; Site Acceptance test</b><br />
The Supplier shall carry out the performance test following agreed procedure in full compliance with the norm AMCA 210. Performance test shall determine whether the 
Equipment complies with the Contract and with agreed the Performance Criteria. If the performances do not fall within the values of the DataSheet, liquidated damage will 
be apply as per clause 13.3.
  </li>
   <li value="13.0"><b>LIQUIDATED DAMAGES</b><br />
The Liquidated Damages for failure by Supplier to comply with the contractual delivery, performance and availability terms shall be calculated as follows
  </li>
  <li value="13.1"><b>Liquidated Damages for documents late delivery</b><br />
In the event of delays with respect to the Documents with guaranteed delivery date (as indicated in the Vendor Document List):
-0,5% of the total value of the supply for each week for each document in delay indicated as penalized in the attachment (b)
  </li>
  <li value="13.2"><b>Liquidated Damages for materials late delivery</b><br />
In the event of delays with respect to the materials delivery date:
- 1% (one percent) of total Contract Price for the 2 weeks of delay, then 2% (two percent) of total Contract Price per each full week of delay, up to a maximum of 10% (ten 
percent). The first full week of delay It will not be counted as a delay.
After 5 weeks of delay, the Contractor shall be entitled, at its option:
a) to cancel the Purchase Order, in which event the Supplier shall refund any payments made by the Purchaser for relevant Goods, without prejudice to the Purchaser’s right to 
claim liquidated damages for delay; or
b)to reschedule the delivery date. In the event of delay in delivery beyond the re-scheduled delivery date the Contractor shall be entitled again to liquidated damages. In this 
case the rescheduled date is mutually agreed and such new condition of additional liquidated damages are signed-off by both parties and not automatic.
  </li>
  <li value="13.3"><b>Liquidated Damages for performances</b><br />
As indicated in the Art. 12.2, the guaranteed performances specified in this article shall be verified during the Performance Test. If the Goods fails to attain in whole or in part 
the minimum performance levels, the Supplier shall at its own cost and expense make such changes, modifications and/or additions to the Supply or any part thereof as may 
be necessary to reach the performance agreed and meet at least such minimum performance levels (unlimited make good). If the performances do not fall within the 
guaranteed values, the Supplier must necessarily apply the Make good of the non-performing part at its expenses. If the Supplier fails to comply therewith after 2 attemps or 
within 15 (fiftheen) days(wichever is lower), the Contractor shall be entitled to reject the Supply, without prejudice to any other right or remedy the Contractor may have 
under the Contract.
Definitition: <br />
Absorbed electric power: it is the power that the motor has to provide to the blower in order to guarantee the required mechanical work. It depends on the motor electrical 
efficiency, the blower mechanical and isentropic efficiencies and on the process conditions (at suction and delivery sections). The absorbed electric power is measured on the 
motor electrical terminals.
Following parameters indicated in the datasheet must be guaranteed for each test condition:<br />
     <ol style="list-style-type: none; font-size: 10px;">
<li value="1)">Absorbed electric power</li>
<li value="2)">Total isentropic efficiency</li>
<li value="3)">Volumetric flow rate</li>
<li value="4)">The suction and delivery static pressures</li>
<li value="5)">The suction and delivery total pressures</li>
<li value="6)">The delivery temperature (suction temperature is the ambient temperature)</li>
   </ol>
Failure to meet the guaranteed performance values shall result in the immediate application of liquidated damages to be calculated in the following way:<br />
a)Absorbed electric power : 2% of the PO amount for each 1% of additional electrical power on the guaranteed value. Cap 15 % of PO Amount, over this make good.<br />
 Absorbed electric power less then -5%  No penalty.<br />
 Absorbed electric power more then -5% and less then -20%  Penalty applied<br />
 Absorbed electric power more then -20%  Make good is required <br />
    <b>Absorbed electric power</b><br />
    <table>
      <tr>
        <td>
          No LD
        </td>
        <td>
          LD Apply
        </td>
        <td>
          Make good
        </td>
      </tr>
      <tr>
        <td>
          0%
        </td>
        <td>
          -5%
        </td>
        <td>
          -20%
        </td>
      </tr>
    </table>
</li>
   <li value="13.4"><b>Liquidated Damages for availability</b><br />
Not applicable
  </li>
  <li value="13.5"><b>Aggregate Liquidated Damages Amount</b><br />
The aggregate amount of delay Liquidated Damages and performances Liquidated Damages shall in no event exceed the maximum amount of 15% (fitfthteen percent) of the 
Contract Price
  </li>
  <li value="14.0"><b>INVOICING AND PAYMENT</b><br />
Each Invoice shall contain the following information:<br />
 - Project Reference<br />
 - Purchase Order Number and Date<br />
 - Description of the supplied goods/equipment<br />
 - Invoiced milestone description and Packing List No <br />
Each invoice shall be headed to:<br />
 ENERGY DOME S.p.A.<br />
 Att. Administration Dept.<br />
 Viale Abruzzi 94<br />
 20131 Milano (MI). Italia. 2023 .<br />
the invoice shall be sent by e-mail to: amministrazione@energydome.com
  </li>
    <li value="14.1"><b>Invoice issuance</b><br />
The invoices shall be issued as follows (each percentage here below stated is referred to the Contract Price):
      <ol style="list-style-type: none; font-size: 10px;">
                    <li value="(a)">20% of total Contract value, as advanced payment at Purchase Order issue upon Contractor's receipt of:<br />
- signed formal Purchase Order acceptance, <br />
- Contractor's receipt of Insurance Policy, as per GTC requirement.</li>
                    <li value="(b)">30% of total Contract value, upon completion of Satisfactory performance Test at supplier’s facility and Contractor's receipt of:<br />
- Satisfactory performance report signed by Contractor or Contractor's inspector.<br />
- Material readiness notice<br />
- packing list approved by the Contractor <br />
- technical documentation issued and approved by the Contractor
- test certificates issued and approved by the Contractor</li>
                    <li value="(c)">50% of total Contract value at delivery.</li>
         </ol>
  </li>
   <li value="14.2"><b>Payment</b><br />
The ammounts of the undisputed invoices received will be paid by T/T as detailed below:<br />
For (a): 5 days from invoice issuance<br />
For (b): 5 days from invoice issuance prior the pick up<br />
For (c): 60 days from invoice issuance
  </li>
   <li value="15.0"><b>BANK GUARANTEES</b><br />
Not applicable
  </li>
   <li value="15.1"><b>Payment bond</b><br />
Not applicable
  </li>
   <li value="15.2"><b>Warranty bond</b><br />
Not applicable
  </li>
  <li value="16.0"><b>WARRANTY</b><br />
The Supplier warrants that the Supply fit for purpose and will be performed in a workmanlike and professional manner and in full accordance with all requirements under the 
Contract, using proven modern engineering, design, supervisory principles and practices. The Supplier further warrants that the Supply (and any component incorporated 
therein) shall be brand new, merchantable, and free from any defects in design, engineering, materials and workmanship.
    Any defects, damages and failure to achieve the performance guarantees resulting from the Supplier's Scope of Work shall be remedied, corrected by unlimited Make Good 
at Site by Supplier at its own costs and expenses. 
    The Supply shall be subject to a Warranty Period, that shall have a duration of 24 months from the positive performance test of the Supply at factory or 30 months from the 
last actual delivery date, whichever first occurs.
    If the Supplier replaces, repairs, or renews any portion of the Supply, the Warranty period for such portion shall last 6 (six) months from the completion date of replacement, 
repair or renewal. 
  </li>
  <li value="17.0"><b>COMPLETION OF THE SUPPLY</b><br />
The delivered materials at the contractual delivery point will be considered as completed and then Take-Over of the Equipment is completed when, at least, the following 
conditions are met:<br />
- packing list approved by the Contractor and supply delivered<br />
- technical documentation issued and approved by the Contractor<br />
- test certificates issued and approved by the Contractor<br />
- All the manuals, including operationg and erection are issued and approved by Contractor<br />
- Performance Tests have been positively passed<br />
- The punch list (if present) in charge to the Supplier is closed successfully with written Contractor's approval<br />
- The supply is satisfactory completed and the as built drawings have been issued and approved by Contractor<br />
When the take over is completed, the Take-Over Certificate, shall be issued and signed by both Parties. The Contractor’s payment obligation(s) linked to Take-Over (if any) 
must be fulfilled when the Take-Over Certificate has signed and the minor deficiencies have been all solved.
  </li>
   <li value="18.0"><b>PURCHASE ORDER ACCEPTANCE</b><br />
Supplier to review this Purchase Order and provide its unconditional acceptance by stamping and signing by its duly authorized representative and returning it to the 
Contractor, within five (5) working days from the receipt thereof. 
For the avoidance of any doubts, by signing this Purchase Order as aforesaid, all other Contract Documents and their enclosures, annexes or attachments shall be deemed to 
have been fully accepted by the Supplier. All the terms and conditions in the Purchase order and its attachments, including any condition or clause that can be considered 
heavy restrictive are well know, freely negotiated and agreed between the Supplier and the Contractor and so the Supplier declare to accept expressly the conditions as is. 
Exceptions, amendments or qualifications to the Purchase Order and/ or to any Contract Document shall not be accepted and, if this occurs, Contractor reserves the right to 
withdraw the Purchase Order and to consider it null and void. -->

<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
<!-- <p  style="font-size: 10px;">
    ${record.custbody9}
  </p>
 <p  style="font-size: 10px;">
    ${record.custbody10}
  </p>
 <p  style="font-size: 10px;">
    ${record.custbody11}
  </p>
 <p  style="font-size: 10px;">
    ${record.custbody12}
  </p>
 <p  style="font-size: 10px;">
    ${record.custbody13}
  </p>-->
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss--> 
  
     <table class="minimalistBlack">
      <tr>
        <td><b>${record.subsidiary}</b><br /><br /><br />________________________________________</td>
        <td><b>SUPPLIER</b><br />(stamp and signature)<br /><br />________________________________________<br /></td>
      </tr>
     </table>
      <#if record.custbody_ed_double_signature == true>
<!--              Pursuant to and for the purposes of articles 1341 and 1342 of the Italian Civil Code, the Supplier expressly accept and sign the following clauses of GENERAL TERMS AND 
CONDITIONS OF PURCHASE; 3 (Scope of the Agreement), 4 (Purchase Order), 5 (Suspension and change of order – Cancellation of order), 6 (Price and payment), 7 
(Delivery), 8 (Delay in delivery), 10 (Passing of Risk and Title), 11 (Warranties), 14 (Liability), 16 (Audit and Tests), 18 (Spare parts), 21 (Force Majeure), 22 (Confidentiality), 
23 (Termination), 26 (Governing Law and Dispute Resolution); and the following clauses of the Purchase Order: 4 (Inclusions and Details), 5 (Possible scope changes), 6 
(Options), 7 (Additional Price Definitions), 8 (Termination fees), 10 (Expediting and quality control), 11 (Packing List), 12 (Delivery terms), 13 (Liquidated Damages), 14 
(Invoicing and payment), 15 (Bank Guarantees), 16 (Warranty)-->

<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss-->
 <p  style="font-size: 10px;">
    ${record.custbody14_ed_textfield}
  </p>
<!-- sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss--> 
        
     <table class="minimalistBlack" align='center'>
      <tr>
        <td><b>${record.subsidiary}</b><br /><br /><br />________________________________________</td>
        <td><b>SUPPLIER</b><br />(stamp and signature)<br /><br />________________________________________<br /></td>
      </tr>
     </table>
      </#if>
    

      
    <!--  Campo di tipo rich text: <#if record.custbody_contractual_documents??>${record.custbody_contractual_documents}</#if> -->
</body>
</pdf>