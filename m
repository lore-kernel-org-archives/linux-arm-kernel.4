Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A26606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=33nDGArm;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JpxtcJeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iJkEyjet
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=33nDGArmjGklyW
	s8UcaBUK0u4umyQBiJ11qY4ZSVD+JIgsy20u1p3uCAUp367IDI9J3FrIAcWzCGMyFpU0U2inDqq6c
	HJRBf3rms/XR0pw+Cz5AN+pvS1Gqx9C5tMA+lVkPNTudT5CiXrIQ+/Vd6V9B27xpWmQQitqttCegt
	ubVZfLFsGnQ4uqWMIGz/DiFYC3ZwwadvMr44AzXsypgkm/oFp/VnhZ0Z+OBt1gx0VaOk2u1ORhv4s
	BwcwCZ4LuXMGJ9Y7rVawgM7+oHcLhWe5CJ7SaVKTiQcDNUzXsY2hWDdC1WCdveAOyc6UHFbhTUNnB
	Z3TkDs+wgKvOFKCmZCuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2H-00000003zUP-07K7;
	Mon, 30 Nov 2026 09:51:01 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy1R-00000003zFs-1exa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:50:10 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uo672283343
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:50:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=; b=JpxtcJeVFYlvo/Wj
	yGDvHU3fi71A2toXbgkp/obbJTsYDkij6O2CNVMiyf90VkOI4WNNmviQ/bYDwgQJ
	7pJTpLl95sUpv8tjlHjnGaKFVNHeNVs+Z918vsVpQ4RHR89XtntWetRuPEiUPTem
	Uj/HeIrCuGU+8UqoIs+e17erSCSChEFAYlsEMmMoWgUj9nWUwrOPoPWG7NNd00E1
	3/mXpcKvLWlpI8fx8WNXxX0rAFRherV7UWE2loR2pUrZtNk6bD+HzX9a2+UfOfen
	YuHKyA5bxVCC5g7LM3Q0/9BgKpnAeTYLLKqH8HV3NZiBAiNtNoqzFCoFVGSh2nxr
	K98ssw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrbsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:50:08 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so15117681cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032208; x=1796637008; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=iJkEyjetIxIyhs+8m7Q+XsBhgZWMPniWeH8LeejjZk04tZtJdhIPkZqwZbvQotFyKd
         9FQZGOnG7I3acB8ilMV2VYU+nYFdA1iLncmVGdszSrUIiUuXBfXG32uGz2wRwdc1DS+a
         49mq2Ldzve+rfdhYVvlOJkelFIsCOnoPoC+Mb+0pstjumlFFQ871IaV8FnDsBWIlSYx4
         2wYAPznFbdxIHBrYn43V6I9SoHt0i0Vws7dbe2XlFqhvkgw0vR0Lk730x7kvGWN/el99
         Mwx2GvIc52mN68SCtafGHqWonjBaWCvSuK3Mw7PnhbMoX7VVRKwywxUvCaSH7VM7sdm9
         xnxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032208; x=1796637008;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YV4keJOTOJ9euDiRrHMCWjs8itTn/HAmpraiweAiCg=;
        b=C8i/Uj2c2Wzoio5p9Nm0gqRJlM2aqCGgbthcBNawMu7GG+mxJtZx5NqRCWq1sOZY+P
         SITGSb7N8/5LF0O8DwqzXnMLpqNRS3hATZGmS5Yh2LRK3oLqTFYUdopvgZUaya8J1wTE
         SafBE5T3105gnE0lbAZ3Q8+prqjJpNS3L/T5222BWxBCoHROY2z8MfncttS7/UPj75lI
         Hci1CjSVJ9MdxrfDfFlywh1lNT+rJ7qNYxQx/YMfMIwXCOuu+EjNiISHWaGpu/SDlAZe
         IhEULYY1AVw/Vo2V3tVegucztH2/kNpruzi69OzAxYYcF2rA+yo8mCJw/n8PyBloiTsV
         aEvQ==
X-Gm-Message-State: APuU4Z9U7QO8RC0gf96nfTcumr64gW7pP18PWxLQ8KZqh2BQXT2K2nbi
	m/CZKMqyzhJX2SH2zjuFikyTI2vcVrZlVt3k11ZRNpraKfYr3GN3ScO4YFrr/ovP2p9i9vZxk88
	iYX8q2TQuhPrAa8ZevOgsI0g4D5y77e5Z10adFYf7sBSwOjoOZzdYguOGe29U1UnifrelP1Bh9d
	9GZRIEEIck6A==
X-Gm-Gg: AZFdTZclcqCoekXred1AXP4LZ+6g1ooCXB54Mz15lykH4jSK33+cnFOLYcXmMMaZ/ww
	TULJfbZ2uLV3d9acBgMQNlpb9RsOo9+2p1moxiUefflllQ2PSiYQqW1zh9HHSxjIRWHotyCf3Js
	1D2APvDXAzUrnDW0807Od+egN3Kora1V3iuEd8PQpZ9HovlB9q9CipC0p4gDd9trx0rujCtzbp4
	VPL/5SZPdjRiyg4LVo0xEwxlebOUwl51OMM7D9R1g+25tcC0DzQHi+WoxYLyVH3ETEqDdGmH4A3
	0Hyal9/mhWrdo9xz64806FzKy63G6uxKkG6CHP8MxMjAbI3DFRoemokUlBreJcENNSEkWv2gL6O
	DR5LpKipPMsEDJLqcxuLCdstxbulAKjtNknotDpvIDZgq35rgvWlOVotlTAqs2SBUaFBHywE=
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379567185a.2.1796032207837;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
X-Received: by 2002:a05:620a:a017:b0:949:7642:6de7 with SMTP id af79cd13be357-949ba85c0b3mr6379561485a.2.1796032207306;
        Mon, 30 Nov 2026 01:50:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:06 -0800 (PST)
Message-ID: <11120c08-6e5c-4c59-8043-64e94e1cf6af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 11/20] arm64: dts: qcom: sc8280xp: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-11-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d46d0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=w7WIiO11R-0H0eekvWMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: -TdMDyRjnIdB0fZrgoG0JCnwumBpkMOi
X-Proofpoint-ORIG-GUID: -TdMDyRjnIdB0fZrgoG0JCnwumBpkMOi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/mhICLZ9F6rU
 0ujTQ2UZsvOZAf34MwV3B3p/TmgF/LqaqfXWutA5p9QgCkyh5B12S7b/jKXjEA9KizlYiG2btBT
 gNpybx2SkrOcDlgqPL45SaN3ubIeWaU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXwXgfx/kPwRhf
 1Lh35PFaJlMQgJcR4GNA9sYlMInX5UfPn44ZfQneffZednYA1uEvCBUG5lb1Qv+bOL2JH8z5a2u
 yTpx99Jlg2lCXIxFSwU/fTZvjN6aRp7wCJfJ26swYyljvrMsLfCNkZYFiW1GYTTPvnFDG/ungpd
 HfsInZ6JkV4DMoGZNtvoNKRuTkHUHi9NEPnZLufYNhkTkI/3DjZRWTNLVT8ooaxF+6sLbGLiyDp
 MbFLv/xD3l876qOgMxR4V2BeATo4ixVmJJZf20HYwxv/XzfGuLx/D0/4FGNEXN/Se7L4jh2XggF
 Q2nQ8XlOTDOwypbN/qaGQHMwY5IP9XdpIFwluPxroE/GasRL0JOPdR8QbddKQ2ayUk9NWrNWAoj
 HLC0aNFW2V5eUas6+/tnzajXFQGflG2aGbdcNPxgqtHMQeJmlkyEndBQStIWlj3Ag7o3RyLlXhG
 kqdYX37H/XhoPaVYRnA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015009_450920_EB57B47D 
X-CRM114-Status: GOOD (  10.86  )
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
> On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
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

