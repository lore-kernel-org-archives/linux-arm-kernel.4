Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A79606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DvYU//xL;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d2MZfBFF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=DvYU//xLj+pr+V
	2WyUMdhr2BXaNRjHHXWTpHw3om+Y5OzTuHRRKWm31bvw4OOerqHWrfWIzHgeqBWdOqWntQqKC3qqy
	plZNwWQyCKgV84/iC4eRCLR5CKjDTWHmQNFtfZsNrGiGKCAaonKAPN78YF/2xNAbvbx5mHzDuh5w5
	LlHO56YASnrReqE/LSEa9ifxCkcR+ehsZCA/TFoKtfBZ07q+XqAYrJO1MNxC4qZI0EwMhYcyKhYAh
	zMaXQymM65CSneKEp38xu4Z+8vMegevHdT8PCNA1XGc9l8jWSpgFVaM5NvQwcXA3Hr5YA2yA49fU8
	8ZKlTR3OUspbW1yDojRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy7F-000000041NQ-3grp;
	Mon, 30 Nov 2026 09:56:09 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy3f-0000000404a-484q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:52:36 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrPO576004
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=STRgnqsi0MwS+WvE
	A2Cy+yhKIQ8rB62F8ZwHgub58tfL85Im8WMHRJ03+m+23DMfULLA/4U2VsexF0M7
	3MxVQSbGm91IAzaqVtZM7+bfXf/0cknlrfCxWx63ctDbEwMRas2gsGeBcxdUBV8A
	xUqoGnWLfD5DHK3sE8zrjR5a/bGxcMk+lT2/ZXhkcWmIIb1KNhh0/Oh1XGDUq65S
	mJ/0j6aU5BRmOKEkA/V8t8Omeon22MX2d7bJ17/y7vmHmJZKoFSQa3a6Ch28UyOI
	E7LVWSKJWK5WyRSdWR/1nCV5TTO1q3zjco8Ve1fQdd/s+1O9yjy4KeJbd6hMUSyX
	e71D8A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgn10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:52:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so23954111cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032346; x=1796637146; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=d2MZfBFFC3uNOwK8YNEyL7ttOkDMR9/qsvifuPEK/GfX08gK1o1IcWy9hyr8m5tpJj
         rFKUfaoqFdU5lq1HJxRjwwi35XnGe8hg0/la/UFPJN8Us5C+OKqJC150E5XEovHpBXNZ
         bFKL/4ib1U/uTRkIE7WWMI3ds/KdIn/aWCEyVbIAbAeeD6zK9aaKWoXzqbIq5279DT4V
         MQ6e4WojKfmvAW9SoYoDKWiEcL7EU1mxTc1jvMWPW1GhpJsrl+sbdgx3ExlR6ZQqFXPa
         fsKPu3vfoAjookIPi+CTelj0sINDGBmySv2AR5IuTjDqlhZHo3rhJLLQEhNtZNsix06G
         O6Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032346; x=1796637146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=l7Ig1Kb83fDn2H1EnVXAGMEgcsDQuhGte6dZOtw3CLKB/sceQDepiHLxhTQNC3/6wV
         pY0zTrenW/BqMzIYZdlgxNaIc3dlf+Q47eZXKEWyDWHvLV9DP2VXhRRQMimHqMUCJu5d
         ySoGwtjTD7/7Gaw0U2hcq98FpxRa0454Tj4q/Efx8EEpNuqm42mygfuOz54BuwaFBsxK
         VC3XZQ4L7hijkYUcB9nqQ02oRx+/LphY3JiKCIJa0rH48mm17mbmH3dP9iTjj40TK9Vf
         vsGvffrbTxQUIZ//eWYm/rsmFZtqQx2asvok8fgTtR40SvuPFPXfWdjSMPkBWYMPPP4f
         YyeA==
X-Forwarded-Encrypted: i=1; AL+hErHzA81yPYjK1Wq84o5wrEDKs9sh2K2w0pEN67r79v34f+ZkA6yNVuo2951AkU5v3ddWYoZDABDu9R8c9c8Yx+9W@lists.infradead.org
X-Gm-Message-State: APuU4Z/jzqvseQNn6N2AAmVwFlKPl0262jFc6LwTXWtgHKeFs0RqbC7J
	ytEA8WJ2A0/rDnJe/m3OEbfhfNVYvZomS5uA1ehCekzggrcgStMOqOpfTxdAfol13skaDunsHGa
	vj/ddrNEcTKUjNX4qyfJODKmmo/VGniGBhRlLCFj3kNNDCCyTR9TF1T78FwiXSKnT5Z/r5iY9gU
	4UKg==
X-Gm-Gg: AZFdTZchMqc+H2O5M1wb/ylGKtRxBzN2UgXjO5ibwovUsrdKJVBUkNkVlQaEaFqOXHy
	+ELsyWs7uXB0QbRGXoWFdizUfMv2Rv8l0ga+Gp13tGj+Bu89wx0uyG7uOQWE97WOBOONF+qoFHw
	/wC9eHQyhwYG6M5XBG7kqYEioBpxWNMBkMBoJIXTa2rS3AFQ9A8TydKNoBq4Cq09pruZ/m5pxHq
	Pq/DubMtSi32F9/e8lkhYTSeb1d8TqisHolPQ+g1ce+3mc40m/KsqXx19sWh7UxmXODdTNnGA4Z
	YlNIx4Y77wak3FWXnOb+NxZVlipF0CYa/RunipVrXnQop57rDeTPMDGhQe18eKYjBEcwuClHMfX
	mK5KerKFTae3p0RHOiUY5TVcShV9oFDkGnk3pn1a5Vkqq74DCSkjudHZjxQvtkto4Y537PdY=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508701cf.2.1796032346178;
        Mon, 30 Nov 2026 01:52:26 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508341cf.2.1796032345775;
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1130736666b.53.2026.11.30.01.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Message-ID: <31d3d138-f9f8-4289-aeea-e36adf2c2572@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:52:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client
 match table
To: venkat.yadlapati@yahoo.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0NTK0/OBetWM
 3DTk64Effmebue4noPkwSlas7qDFp7I3q9YyDzaMeKhJ/tyHuaEwL2sZV1NTTGRCFY8AkZwTvvf
 16rkxpSuAK0JIaD2XvY4DZBGiHnyHipKSoLp1V8JPUlSHcS2ldB5z95B79hsqDtivNE+nQpklv/
 dHBDNTEHiVckGpOEdCZXqq1kQ3ZqVGwhZbbkhXtCbPoEkJ7zP/4DDgZNwKZ/md2b8iUpgHGjzF1
 BXORJmPvRzCBKGDiYSUoMIIx+KX5mHMKbQ7sNQW0Oqiujw9szEJ00PTpqL63t06OR/HEO74zezp
 vfvSy5yJTRRWTWGakggQ1389wOKJj5GhXAC6orBWdqL7FDyz0VnvPozHKk/6pXGpGMdx2fBugMf
 8gB6HaazN5QTnJXDDZS3lnWwZkUdMnam9NxZ9FqQe/zeoWqLjpz4BJ0SOT1C7lh4+lgziZN3EdZ
 W507GtDthAHeZN+67NA==
X-Proofpoint-ORIG-GUID: 44LNukjHy19OTr0UkjOk_ocL2Z-29xPU
X-Proofpoint-GUID: 44LNukjHy19OTr0UkjOk_ocL2Z-29xPU
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d475b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=ErhbRJfSu3SVNpJovMIA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXynFTuqYcsfQy
 FurxxbqgMIc0S60S5a2wSnyRUmic7fUFf9cL0wE9wrWuUjb3aTNgUdPwTHMTrfXCscKA2nd8Hqm
 D9sispdVj2A7BgdL8Eoa7n3NhvzOovM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015229_089602_1C527D40 
X-CRM114-Status: GOOD (  12.82  )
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

On 11/22/26 8:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

