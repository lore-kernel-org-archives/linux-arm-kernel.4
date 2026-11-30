Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61660606A683
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mtvvH+FE;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvDV8Hq2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=; b=mtvvH+FEq7J95P
	fUS58jDLvasjbiF1US1HhPvixIdiE+RDLDXiFoqt8LCsyUntIizyUpKuHEXuWiSknB2dFMic5eejT
	kQSwBI98KiK7HrYzDRMbUXXpRhqaFwgSwO2mCB8z3F0OS1zph4ODtc2gsNNNmKwidGuJPcWH8mbz+
	mlLgUb5RU/gL0nEbfrX/4yOexQtynERlkZJ4T1HKZOpvh2HCQ8/rYWUDUKn9XLm8ZNvDJc/4T5RHc
	8t9IFvwGmVqebvOeX61SG7nrQxwTHABayBHle/XJZEkl4tv0da2rwpyytsORXnWunFOQmvHF+n4gb
	NhmdB+xWN0M/W7ba+AQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040Ay-16pL;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2Z-00000003zbT-0C39
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:27 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uvri2612674
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=; b=BYVpoAiCxnutMyHg
	WF/epduMvikTPWpzxS+oj1Lda9bulYrGoeNMtX7WRombIrdSsYAaRhCWjQNaSj0T
	NepVGmAqNlCNE5V4OdDQdH3gOaSgwd6xy4EpHfi/5cXqD0FpwN5gyMhy5jNqcKL5
	BOp1qK33XNkAKKdhlSNbu02J1xDmw6sAqslEfp4+NWSUOm9u3RrNqEg9tq7vJrE8
	cvnrVnI/ykLX1SOgihtq8F3GO76/u3f273MM0V9VmiaQ/jE5QeAPfb6ytG8wnef+
	SXdBisBTnvLqr1W80J8su8L9q4lXDLkqyHOBu/gApQ6VenOtALeqwCAqLtp+Plor
	qv6efg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qus2pq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:18 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9211275acf5so4377146d6.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032277; x=1796637077; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=OvDV8Hq2S9uTrjIuw4eprQIYY/3gvx2dTILfz7YlosTxAGljab0h4HmIgYqx1+jIi0
         iyXvG52ScFfCCBzR0iabUQOLYSGRZxDHkqSKTJ6I4py6H1Qd7NDVioAG0FFUo9bLmPCz
         jsj2nup4otvuHkTNOpprmHDPWRnZv5CZIOzIi+fU1f0CO60KFMCDI8e6IVU+lKNbg+8U
         JjThCz/eFVioGVZNl7M5/jA0Cn6IdiXrdKmTwygbDtSktkKRzXUJXYsRo+QvSYSh4yeD
         iyDgEpCY+IeEOHWAqClv6TwHxjdX2BbaX2NTcwEypCcISaEcdP5ZB9LcPub3TD7pxzui
         oRCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032277; x=1796637077;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=jRDfmjs7Fbv6xNSgQVW6CiRYXQIlGduZFoL8UE1tdOvB/QhDzkIYQ/Cx7XGnF0DWBz
         V2AYlrOHJ52ARtoWMTKQQJ2FgA4WFHojAUY9K42pglagMQnn2DrD9q6J6u7fIWYg+p/x
         tWTqEzzanpOWXbzv1E4AY9DNW+xFXUUxr478Y2TNYpZoI0bp19bARDzZeuaHYGnzHUTf
         v+nfw/X/j5d98Q4SoZBkExOHWrxFfo8cZTwvyQ/u1hlob3HWk+6cx/Tl91fdfvN7DAaW
         Em3Pm7tcZgsG0IwX7KUF/SrsrPA4YUz3zx/WO0LzWLwdHDLLWdEC6QvPv0E2tw/iXSyU
         ABig==
X-Gm-Message-State: APuU4Z8AHuZ1Tgkr7TpzJ3j7dWPkWajDOCqfl+nVYQVfZXJoThpKvy7v
	QKKmjosw1m59Vjqjvw8DEkC5YAl9f/26oftxYfFVF0gwwM/Qg+O+0LL7hx4iLz+tbLbMmuuPfTe
	1gs4+/p9+vtLzZny2kdkY5uhM39VG2OAblChN28e+GK2a3x4ndxw3RphVmxw4/AFoCdPrJPCVSp
	NK+w==
X-Gm-Gg: AZFdTZfGeO3Xz7Hb1J3QhQ/6vRBC5pIlJ+l0KgxAjqLmcoiLahuWmhh/8emeo5XsSnq
	Fi0bN38zGaaCZxRmBsIqtk5GDMbTu3FOOlzcycs8az2R1y3OKyBYD8NJIT1sfFTrdHdkrzAvfXY
	DuqLir4IrF+z7NJ0TznNqMZVUQrHgzXF0T0fEtlBjf8MdHFGtNaJgh+LeH1HH8NuS72MrC98LFf
	FOx9LqlX9GzDV39DFqdJZ71vaCUPLfkoBQJliN0hpjc2N2hwyW8suQrVTHeeNTNjP71cZ111+3V
	WLiKFfs4JSUGXt+VnSn8a7VTssoOCIIrDivOBWgWziNVz6DjwKMngiXESSPyC+c2mDYvCjuNmM4
	+jPH4tjyn7VN2nM2rvYesNgbV5xDpCyG4wUq4QCIzktXphGUDyDHUE5M0Rc/KgeHvruJ2JLk=
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806121985a.6.1796032277567;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806120185a.6.1796032277135;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:16 -0800 (PST)
Message-ID: <45df397d-bf52-4c2f-b3ef-74751eeb7c96@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 15/20] arm64: dts: qcom: hamoa: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1vdavNEc7hIVATU7fVbuW9aKm2rnQH8B
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d4716 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=AOp_SCdKuZT4TQ9wWcUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyf+4zkPlxrHh
 /Wdu2Yf++6jR7ItNs2eb61OCewPMz5ZcTCZ7dOUBSRxYesCAuBfk7D7WalwP3i7DNksTTxfnaJA
 3LTF1a1nxIC1IaUz118MTsldOvrfY6n1iMz9cg4N2FRTuFPmypWx8K3UXWcrHsIG/sA6HknnC4t
 IarYQmfrPQmG/OUwwWQ/w7ABGUBOMrO/nmBUbCIYUthBU7T8cuvXrwtYhOm35+1pBpmOouRrp5I
 6M+ZOTsDTMJX43UEy5Pr3HJ29ynfd/qC7HuKAQD+rSKYTq0lQlHmRh42l9FUhUJio1pX8li1dRU
 zfTuiXNcBdGiAGaDGvZMMU/YIyfvNoSLVNvk3vwpvRe6qMLiLsSohmHuHwdQhYDbXkekUhkNjtY
 z+q2wspi89+oBbmAifbX0PceidTRCuAyQnFs+x9gS1lxNdkfEYTIhlL/7YtAI/dSq7LcXx9c9FX
 8lSsz/ODlAy1jEhmn/Q==
X-Proofpoint-ORIG-GUID: 1vdavNEc7hIVATU7fVbuW9aKm2rnQH8B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX5gIpiGKTyr26
 xeUnJOeHOZRDUtQrQ/KYJlFBDGUuCo79IbwOet+N0Xgd4pQlgerhpcp1o/DyPKbCcyeHq3ZKIVI
 74omgHKSBd9ZRLemsLbEY+CGZ1Jh9ns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015119_860173_304F6543 
X-CRM114-Status: GOOD (  11.26  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

