Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A628606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xtf3R9zJ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hRMOkkHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SxloTLny28Hk0aEiCpCnobvsPx4ccJmq5zybjVC58zI=; b=Xtf3R9zJVufkNl7sd8fjUAfJqo
	gmMnsCMjIDY9I6+vHaTWtB0tlPsWjPtitlr2VUTCyBZTwNEhxLF1IvBtrqehp1tUkUr86fsehtKQL
	rFAv7sNCR0TpJsOOPkWignh9hQdEL4UmdKtbN1wppSLaGLmbsGGaTLE5ndoUHUeDKDPZwihrBjjC5
	NdVdqP3pFO5TiPX/2lMZN9KEscW42NIOWy1GXNbum27TEBQSAPMnfD9zvVGDOcKyrFiMguk3B184E
	VuZXZ0lRg5kjeMtWE9xUafWRj63hecpxfiQbqzytg4RcKj+z8SYZLWoAxwpeR4AbLDK9tTosWCcK1
	X1MvK2sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHnL-0000000CoCl-3YRD;
	Wed, 23 Dec 2026 08:33:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHnJ-0000000CoCE-0qNm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:33:59 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p4FJ813408;
	Wed, 23 Dec 2026 08:33:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SxloTLny28Hk0aEiCpCnobvsPx4ccJmq5zybjVC58zI=; b=hRMOkkHsoF8BZv87
	VsKRLhqOozHzw7Xi9iFQXFyKd9wN6VHcfpDv1EGuwNs3RaSeu0mQA6VUUeJm8Bat
	OZhm8gGj4ffo8X3fHyfO8RgUAyYGntISkw7dHVk9j2rfgrPIqd5UXI6NI9sCxtiF
	fP1NX+dNyZfQuQhdaUFnZIuDpetDZTxjnJjr4JZyeD2oZJPI5zoGv4srfn+ia7en
	k0l/9F9D5d6sYNq88EvLn9fVA19OvVaXuX1TuoHONFSoVMZ9tkZ9aUMr65s8lePV
	rKNOvJqW9NHf2fPOXOq1UmZ7/0PDny1UfYjWVhjwYeDOBa0TT4gMrX3nHa0d+6e3
	Uh7zIQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30c0ny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:33:49 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8XkC62349501;
	Wed, 23 Dec 2026 08:33:46 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.250.136])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BN8Xjed2349495
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:33:45 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4253010)
	id A126421C61; Wed, 23 Dec 2026 14:03:45 +0530 (+0530)
Date: Wed, 23 Dec 2026 14:03:45 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Val Packett <val@packett.cool>,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
Message-ID: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com>
 <aypRUlGOmcN63u9-@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aypRUlGOmcN63u9-@willie-the-truck>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: 5l_h1WTkoc3uwIGHfSdCnyMO7sryCrg9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX9OOfqk2RtrJ6
 WqVMMj8L9q85+FAYyHYaLdtE8gLqplLPETSWj3y5hMPcMwH0rS2ZY8QXc5gfveM9mHzIIDYJqws
 yXSZkqjc8y4MAteej1h4A6kUH3eCc1U=
X-Proofpoint-GUID: 5l_h1WTkoc3uwIGHfSdCnyMO7sryCrg9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX72RKqpQpIGfF
 LnwB3ww/hC2DkjuCXe6UGbCTJ43BD9+O0prJFyNVzbJXiLOpNXKvUi8RnONOEt3mW7aIDAMhsYv
 S5ZI/epvdzRjkwpkMhUjZX5t+d6QRzbmB00fuhf/KkfvgIfJW/93vtV5EBrRop6c9D6tbEwZyWI
 55Wm19P0S3Vj+ifaS5yEN046bt+6LiFHAcb/LruhSV4DwoBgIsKszYo+KHWSjKWebBhiL+rvdDd
 wJg86a2bY2iwAdIp/sEB/EIA39xSeY4nzUrCltEKNcdQ5D2sEf8xVMEke5G51G4TPWJuK+mXH+O
 /qKKRvpyvc+Bv6yE1aR/uxrdPpNlrojsu5WlEi9aV+Ft2MhdZlW4PDxsCGKhZjjX2xEuWXhx2EB
 N1PYC93z2MNjhhAshVaIQ8H2v/OiTDTPkZofq4n5ygCRXyvhKqFlNU3dn5O1O5PkKk1vEeS5mev
 9tF105b802UkBOoE4yg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b876d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Rvqzlnjp_ftj27TmopwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230031
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_003357_685485_9D9B1F26 
X-CRM114-Status: GOOD (  20.36  )
X-Spam-Score: -2.6 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Dec 22, Will Deacon wrote:
>On Mon, Dec 21, 2026 at 10:58:42PM -0300, Fabricio Akio wrote:
>> On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
>> > @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>> >  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>> >  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>> >  	.tlb_sync = qcom_smmu_tlb_sync,
>> > +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
>> > +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>> >  	.context_fault_needs_threaded_irq = true,
>> >  };
>>
>> In fc543b428340 as applied, and in next-20261221, these two lines are in
>> qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
>> context is the same in both structs, and git apply of this mail on
>> fc543b428340^ puts it in the first one (offset 27, the other hunks 33
>> and 37).
>>
>> So qcom_smmu_500_impl0_data gets the path in icc_init and
>> qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
>> to test.
>
>Thanks, this is probably due to a conflict with the identity domain stuff
>which initially broke the build :(
>
>I also can't test any of this stuff, so I'll have to rely on the Qualcomm
>folks to send a fix for this if it's broken, as it's now in Linus' tree.
>I'm also going to be away until the 4th.
>

Thanks Fabricio for catching this, and apologies for the mishap.

   Confirmed — the hunk offset conflict caused git apply to place the
   runtime_resume/runtime_suspend hooks in qcom_adreno_smmu_v2_impl instead
   of qcom_adreno_smmu_500_impl, so SMMU-500 platforms never actually vote
   the interconnect bandwidth.

Since the tree changes have already landed into master, so did not raise it in arm/smmu/updates,
instead raised the fix[1] on top of next-20261221 Will.
Given the holiday season , no rush :) . Help pick this fix once you're back. 

Do lmk, incase any other help needed in the posted fix rebase or other changes touching this file .

[1]: https://lore.kernel.org/all/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com/

Thanks & regards,
Bibek

>Will

