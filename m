Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1D560A2602
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rh7xeSM;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q4R8wtGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JGMbesvO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=4rh7xeSMFu6aHE
	3juaHyqnnNbAMG6SfnsMgJQ3MZ25x2i5EfoOM5Ho6YT1msH9qcNvT5/UFKUnXiz8LTuX3ldFRZ47x
	E+EQATWHlOIyfOZ262Krl9HSbyg+kyrCGvzw3WtvJ31N1HSxc2mlaA7gnpToclg61M2q/W4jit/NE
	CtVyejcAbRmXpDI9q0j/5ggvt5z3NIpvzldRPGA8Cwdfru0mMUGdZoxIDAQKfU197qszMDMmMEIpX
	Gf2sCWRatJO0Rr7XZxeHqemWszc5A91xbWlfH2MYV4MtZ2TCLkF8ZFV24B+sfBTUtszEUrHXx9YTX
	tBB3tq2xTwtqnsLqMqJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2H-00000003zUZ-0kAc;
	Mon, 30 Nov 2026 09:51:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy1Y-00000003zJE-2IJN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:50:20 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XlLI3935578
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=; b=Q4R8wtGIt1qYrtZd
	IUw1BXcWLZXz9XixFaLeNoXZQCjq68171H8wZD0hTyoEYywAgKFWKVshd1s5J/+J
	3vZD4JJhAF4phIAuqJU4HnsocgNqeloA5uNWorbqzHld3BPCtf66dUkJFRof57Ap
	xG5BSQ4KTZjpT1LW7jxesCJ/KFb5miMC01LX06T4KMpNH41002ilbW0D0YdbuW4C
	llL+boznebQ0j8P1MC2s6xhzC1wgL31SlGFi4xNm2Z/+oviunGgUS3w7ZWgrC3Ti
	WHjkn4CZ6qAvme6HLdsN8uqiNRDFoMgE2W+sr3ZjMqe5CDzZKeJyg2+DkPDP5ROj
	DUiPOg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj68y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:50:15 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92110774491so9993426d6.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032215; x=1796637015; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=JGMbesvO6BQZ5kIPd66epMJQY6VzMBHbtLaJmFMkL6XZZvd9jO96mWSxEOFVTVTgRr
         LM0zs5JjYZRsyYtHflPtK9ysAlGiZ2xqw/yvaK3xpOBvomFvgOtzg3J3ZglP3vqA+5jJ
         JyyDBjj2XIg5Sb/hMVDJCcYVSqemO1vPGCM6U5J634TNCKT6g493yufVhRJ4ySi8MzYc
         yAChbx4P0UnnSA1MOhLoEaROmftJxrOtcF5NgqAdwcJonquuai0GFHrlZGasheR/pIQ+
         3Ek3HgRJl0HLmgWs4HzMFmyWDYsiIi3T26E77okFAUMHBwnfaMurNb2vpEyR/h+tKbV4
         hMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032215; x=1796637015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qR7MP+f6fWz9xJCrsgzDyoCBoLWvdz+nuayap1+WnBg=;
        b=uA7iFaLCGG6hd1rWgtP3MahCtU8HVO5/JXUNv39a3Fm+pc71wnozPDTHBVeydqZT6Z
         k8fTMeQzB/G+bMHHJxx2gvy4OqcLRWKnSi2M7L7S2iibTYE/U/66ieHoqmK/5SnKCpV8
         2mLDwBq6jJBYndI4empLpJNRgZirdO5Tv6MN/IxCdOQpXeUqTuqIezFrHgR4Oi8wErf/
         yJuCpYvi8IUR8d/c4KR8aJppTV5sxcmZObySU+EbUFnhpA2LTG/6hX8I8H3dLVO8nqfN
         BvlXSPJ8dLk2aW/czfJVcSt9PlRK6S4eViDchi2/FsHfrxYTOILM38iAZC/XsjaEtgqa
         7hkA==
X-Gm-Message-State: APuU4Z/13WTXIGHET4OFMzQaNWbk04huuqPBaK0KRJfn4Tjle3sz2Hpk
	RFhOQk5B9P/kCEvSB3R8IgQljRJD9saxvksL8xIX1RwTqByQrF7OtLn8KA4SRH00/Xvyt/X3r72
	MEBzcda/Njb18F1LJnOhmeJI3KC4ZUFFTaZooUcCXmQUR0tFZO4zFifokO7am0F6dQWlLdYLedv
	T0XQ==
X-Gm-Gg: AZFdTZesxCtrBYI+J0RTp8HxClrozrJGcBIIhUNHZbQfmvc5xGFaiDH4oaRvyPwDhJW
	rYiPkG3p8xzNTXU9lDth3rDXQIBTIWgW89BmxJMIb9YO9oB60n/wwKdFqfct/gxok3k8fny8UhV
	nmXKWfdpcRH/r3XmFD3ZIsbAFo/+MjsbsvMjs4dmfmv15pFpv5YcNtVzpBvJnx2k/MPwMoj5cbt
	/9V4a4v64TDuiDvTj9cK+LsHobkdGe+ZJuQDDZre+2akJVCwnJSvqz5ZF7GchZmHwz6gusepVxa
	YmoTlJn4mSAmeA2xf0yRolsKqulqlLXfPOQk4wBgOmyigrrbrhCbBnLS1C3n6+FXjptgijkdm4r
	6GX+9BXzaWrU1gwtKTOWgrkqOVLW6CIIjhOKoGSwzL6CTv/JQBu0kpgxqAU4IZrFpgJFU3xM=
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986636d6.5.1796032214981;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
X-Received: by 2002:a05:6214:226b:b0:921:320c:bdf0 with SMTP id 6a1803df08f44-92134b88e8emr784986346d6.5.1796032214589;
        Mon, 30 Nov 2026 01:50:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba371072f6sm14317513a12.28.2026.11.30.01.50.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:50:13 -0800 (PST)
Message-ID: <7cc58e6b-4628-48c4-a72d-845bbb272f18@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 12/20] arm64: dts: qcom: sm8450: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-12-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX/k/x0RLyESdZ
 i7FSnELLYO4FVeYOKHfwYsAajhoChvakYRQb2CTe0cPm711HhKABYzNHK6qk+7rPMj1OXwzepJa
 Wi/lfl8vIDzHP46rXqOXnjySKi5c1JjeiVGsyCwL1HFrfLH2UH4qDNI/ex3QlE40rDYfoVwTZUU
 KCI6MIwZNvrYPWh8LjBqXEZud0r5716/a+imIV/V47DG92GVL0Fno30xahmU7klTmv/XUGhxNRu
 fIgZBuiGdkFwQYi8bMhRasnasAThRoDVK43YNjnJo0wZdws4Yr4Bb2nahWwx71b+WM1qt74LUti
 G6WwjPclY8G6yyX6F0iv1LMV+mx5szqUWmb4/ffs8oWZ5zLt8vCW2+LUL1fnTDlq8zG/9OoJjDw
 LFdyMHUT8P9dxls15nLlG5dvSr+AUhDR9V9rbxP00qWpCwJQsPSq+7BmN67gL8b9LfaNCVbthZF
 9q6KzfSGSnbw/KXFG8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXzXpd3IZZetoX
 qm3CtxLTWPeZmv5laL35AG0/i2f4ewci26sLvBsU1kAUJJekMxaQod0+rfZfMQT2RhfsMjDXKG6
 b9oO/1GkRluX6aGHnUZMZHTE0Jn5zPc=
X-Proofpoint-ORIG-GUID: rWsPkAGvI62Afx8yMiqkYfIdR0KWmaJK
X-Proofpoint-GUID: rWsPkAGvI62Afx8yMiqkYfIdR0KWmaJK
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d46d7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=tqgAClBdF32E8GTgv3IA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015017_276958_81C63E50 
X-CRM114-Status: GOOD (  11.08  )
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
> On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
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

