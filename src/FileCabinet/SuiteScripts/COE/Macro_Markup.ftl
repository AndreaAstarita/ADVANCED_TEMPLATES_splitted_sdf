<#macro m_riproporziona_markup items markup>
    <#assign recordDaRiproporzionare=[]>
        <#assign percentuali=[]>
            <table style="width: 100%; margin-top: 10px;">
                <!-- start items -->
                <#list record.item@list as item>
                    <#if item_index==0>
                        <thead>
                            <tr>
                                <!-- <th align="center" colspan="5" style="padding: 10px 6px;"></th> -->
                                <th colspan="20" style="padding: 10px 6px;">
                                    ${l_item}
                                </th>
                                <th align="center" colspan="4" style="padding: 10px 6px;">
                                    ${item.units@label}
                                </th>
                                <th align="center" colspan="5" style="padding: 10px 4px;">
                                    ${item.quantity@label}
                                </th>
                                <!-- <th colspan="9" style="padding: 10px 6px;">
${item.description@label}
</th> -->
                                <th align="right" colspan="6" style="padding: 10px 6px;">
                                    ${l_price}
                                </th>
                                <!-- <th align="right" colspan="4" style="padding: 10px 6px;">Sconto</th> -->
                                <th align="right" colspan="6" style="padding: 10px 6px;">Extra Sconti</th>
                                <th align="right" colspan="6" style="padding: 10px 6px;">Sconti</th>
                                <th align="right" colspan="6" style="padding: 10px 6px;">
                                    <#setting number_format=",##0.00 €">
                                        ${item.amount@label}
                                </th>
                                <th align="right" colspan="3" style="padding: 10px 6px;">
                                    <#if record.entity.language=='Italiano'>IVA<#else>
                                            ${item.taxcode@label}
                                    </#if>
                                </th>
                                <!-- <th align="right" colspan="5" style="padding: 10px 6px;">
${item.custcoldescrizione_tax_code_line@label}
</th>
            <th align="right" colspan="5" style="padding: 10px 6px;">
${item.tax1amt@label}
</th> -->
                                <th align="right" colspan="7" style="padding: 10px 6px;">
                                    <#if record.entity.language=='Italiano'>Data sped/rit indicativa<#else>
                                            ${item.expectedshipdate@label}
                                    </#if>
                                </th>
                            </tr>
                        </thead>
                    </#if>
                    <!-- <tr><td>
${item.item}
</td></tr> -->
                    <#if record.custbodyfatt_stampa_solo_acconto==false ||
                        (record.custbodyfatt_stampa_solo_acconto==true &&
                        (item.custcolxxns_dispalynamecodcoe=='ACCONTO' || item.custcolxxns_dispalynamecodcoe=='DEPOSITO' ))>
                        <#if !item.item?starts_with("ACCONTO -")>
                            <!-- CASO 1: tutto bene, nessun markup -->
                            <#if !(item.item?lower_case?contains("mark up")) && record.item[item_index-1]
                                !="Subtotal">
                                
                                <#assign recordDaRiproporzionare=recordDaRiproporzionare + [item.value]>

                                    <!-- CASO 2: markup su record singolo -->
                            <#elseif item.item?lower_case?contains("mark up") && record.item[item_index-1]
                                        !="Subtotal">
                                        CASO 2
                                        <tr>
                                            <td colspan="20"><span style="font-weight: bold; line-height: 150%; color: #333333;">
                                                    <#if record.item[item_index-1].description?? && record.item[item_index-1].description !="">
                                                        ${record.item[item_index-1].custcolxxns_dispalynamecodcoe} - ${record.item[item_index-1].description}
                                                        <#else>
                                                            ${record.item[item_index-1].item}
                                                    </#if>
                                                </span></td>
                                            <td align="center" colspan="4" line-height="150%">
                                                ${record.item[item_index-1].units}
                                            </td>
                                            <td align="center" colspan="5" line-height="150%">
                                                ${record.item[item_index-1].quantity?string.number}
                                            </td>
                                            <td align="right" colspan="6">
                                                <#if record.item[item_index-1].custcolprint_no_prince==false>
                                                    ${record.item[item_index-1].rate + item.rate}
                                                </#if>
                                            </td>
                                            <#assign percentuale1=record.item[item_index-1].custcolxxns_so_discount_1 * 100>
                                                <#assign percentuale2=record.item[item_index-1].custcolxxns_so_discount_2 * 100>
                                                    <td align="right" colspan="6">
                                                        ${percentuale1?string("0.##")}%</td>
                                                    <td align="right" colspan="6">
                                                        ${percentuale2?string("0.##")}%</td>
                                                    <td align="right" colspan="6">
                                                        <#setting number_format=",##0.00 €">
                                                            <#if record.item[item_index-1].custcolprint_no_prince==false>
                                                                <#if record.item[item_index-1].custcolxxns_dispalynamecodcoe=='ACCONTO' || record.item[item_index-1].custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                                                                    ${record.item[item_index-1].custcolacconto + item.custcolacconto}
                                                                    <#else>
                                                                        ${record.item[item_index-1].amount + item.amount}
                                                                </#if>
                                                            </#if>
                                                    </td>
                                                    <td align="right" colspan="3">
                                                        <#if record.item[item_index-1].taxcode!=''>
                                                            ${record.item[item_index-1].taxcode?split(":")[1]}
                                                        </#if>
                                                    </td>
                                                    <td align="right" colspan="7">
                                                        ${record.item[item_index-1].expectedshipdate}
                                                    </td>
                                        </tr>
                                        <!-- CASO 3: MARKUP SU PIù RIGHE -->
                                        <#elseif item.item?lower_case?contains("mark up") && record.item[item_index-1]=="Subtotal">
                                            <#elseif>
                            </#if>
                            <tr>
                                <td colspan="20"><span style="font-weight: bold; line-height: 150%; color: #333333;">
                                        <#if item.description?? && item.description !="">
                                            ${item.custcolxxns_dispalynamecodcoe} - ${item.description}
                                            <#else>
                                                ${item.item}
                                        </#if>
                                    </span></td>
                                <td align="center" colspan="4" line-height="150%">
                                    ${item.units}
                                </td>
                                <td align="center" colspan="5" line-height="150%">
                                    ${item.quantity?string.number}
                                </td>
                                <td align="right" colspan="6">
                                    <#if item.custcolprint_no_prince==false>
                                        ${item.rate}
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
                                                <#if item.custcolprint_no_prince==false>
                                                    <#if item.custcolxxns_dispalynamecodcoe=='ACCONTO' || item.custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                                                        ${item.custcolacconto}
                                                        <#else>
                                                            ${item.amount}
                                                    </#if>
                                                </#if>
                                        </td>
                                        <td align="right" colspan="3">
                                            <#if item.taxcode!=''>
                                                ${item.taxcode?split(":")[1]}
                                            </#if>
                                        </td>
                                        <td align="right" colspan="7">
                                            ${item.expectedshipdate}
                                        </td>
                            </tr>
                        </#if>
                    </#if>
                    <#if item.custcolxxns_dispalynamecodcoe=='ACCONTO'>
                        <#assign x=x + item.custcolacconto>
                            <#assign accIva=item.taxrate1>
                    </#if>
                    <#if item.custcolxxns_dispalynamecodcoe=='DEPOSITO'>
                        <#assign y=y + item.custcolacconto>
                            <#assign depIva=item.taxrate1>
                    </#if>
                </#list><!-- end items -->
            </table>
            <!-- <p>
      x = ${x}
      accIva = ${accIva}
    </p> -->
            <hr style="width: 100%; color: #d3d3d3; background-color: #d3d3d3; height: 1px;" />
            </#if>
</#macro>