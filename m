Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7BB6606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zYG/oEAF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LwkAD5tD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FEqUiXuK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=zYG/oEAFLlGNS3
	19Zd79RtiAEzpY+PPsL5zpdK5wCj0FxJGCCeoB9AC8NFqrKPRMurKC7WeTe1tA2tIzIHN/f5ZaRYW
	2xQvE+la+N2YcnA/HJG5m8Sl0SaWFuhrfHWnMSKwjXVLTCjis+NJdus2hQIDvBSu1URlVMlGP45UO
	3rF9Q7gq/3EISc3u5ngAYMRZoYyi5ySKHkYgWjo9vxSXzX2gIlGgJXrt5TvKEr2YD24k7XzMgN83A
	te4u812DAbjzje3xsb3t14wjEQzbt7QDV/yIxmMi9AZOCD/yacvwbYFWkvOe9Gdrvbl8qXwB1WC/v
	AeLHwl/6P8ZNMh+gvWJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4J-000000040BM-1z2E;
	Mon, 30 Nov 2026 09:53:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2v-00000003zkp-0SdZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:42 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V5xh2284186
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=; b=LwkAD5tDIhkpvi4h
	wvfxEefBUihk8ci/75IE4XwDJIi38ZHp+60Qb0Lbk1g/TdBEFNSBrpmIF51b/tva
	V6nIWB4nnBWRVcjFNIw/0rsOwCcGvxNlyrhlsL+hzrOu/au2oXJTTXnexjCGC+dT
	o7vfMOZ42D3TK7unnDKuIYFf2bT0a74ysPhDc3182t0YqK7E8tvPiKIjBdd0ktnk
	JAOoW5L3VwddkEci+BCqoGLpu0mvee7KoWC2Z5hMtSVpiYj5sR0K4vXFRyhOXzkJ
	dmlVr+dRU2hAdhsGgs/9KtbQu9tsyTJWW4EYgxAJBruwfRWE258HA37u8S9RriYl
	Y2sZOA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrc2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so23952871cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032300; x=1796637100; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=FEqUiXuKJ/EYdMfk1k8wKSsD98EUT0P1PBmXW+JIvEkvguPcr7TahUaJMXqUIHah5R
         Ye9jRiYVENOGgGMU9IUsUpOGEkaBVTX3EZc0D/If1MtQdU7gvUjRYWN4Q95GrGco/v3O
         MIA7mLYJ8aufoi2ZHWyat1xsBublBzueXJDJUky9TmpV7UxYmC7Nkp0EakwYYht6NYFs
         ZuUEaw8pTJ519YC3OA6mMD1i6d/Uyvdssp8eJlY1praPWP8X+LQWY53Gu7v+2exEWiBR
         RfHL/RHhd/I8SeT8bA6gspGfyPmIA8gbdf4Se2X0uCWUafoDL0xinCzD4l+QAPpkkZ4l
         WZsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032300; x=1796637100;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGSlXhRjAhothb4d3mAETAxNRZUDRLXpMmiY7FZoocA=;
        b=FtN5QF8vURGzWXqkHwvAu7X6r+sigfaWpld3Wf8U1++6pIRtspRyg1WdPX+q3JR9+F
         mihLodzUr4Rwlwc7jxjIvFf/3EwYijLQkeR9Zmir5savGVC5LYP8jo9Mseb2WjZO4ioZ
         jJ8q6jdZucGEte7bPIbBuLIzxCFV8zuaxWLG+kp6OCHtA29Zq6tiYb7/CeiFeHZ8vqGu
         UtJKBnaz2qtaDImeO8l3F35BPn+Y9yPTgDVgUqgNVyiE0bB0MQHX3Rykh7OYElbNBErb
         HM6+N9wWEmX5pXJPpqbluNAq5JsjO0Fme8q0LPOKK6+yxYJgBiKAa2D0D2IbOUmgSPGC
         U1fQ==
X-Gm-Message-State: APuU4Z9tjqYanlUdCBByEi7Lq9HAudF4XbpOuvLPjdpTPwISKblWhNnu
	1LMMsrK0vsN6oiqIk9eCafBKKj4ce36aaatbxoMPRymQEqKVz/cY5mFprW8LCGuqQeaxxjG+sOY
	OxQatzzs8F1jn/WT9NRlfZKZFAAkl7Ij3ud3MsZI/7rxnMN9fry7pxKU9xG4/+10KIg0O4EOAkw
	ZF/g==
X-Gm-Gg: AZFdTZfM4U9UUEBSiJRhZ8iLLcdokRl8vLn9WUYvcZuTfv/ijvcy/0h10J+J+4RKbOQ
	wDMz+bZEKHd5ILYAqk+oLaz1xxXkSrQG0LBOgS159lbI+LADueNuriXnESQ8ZT5jF/JghlTbxnT
	7iGnFExoyiBFhTgXs5EeXXKXnX5BUYC+6wOrGHAb+PGv51v9HbXG2aDjgh6XHWEzIyAqAJZ8ttz
	pE8oNoyeK7VZDDb2+A0fke3f+/NkGRQ4Ql8BC+yQcF6ZPnlB975K4xg3dHPC49neybg6cy9YNwN
	wK8x+8XYrs1+JQIDQil9RlomC64zB9KAO0C1LqCgdQARPrElQDZE+OGVxIlkh2sKL/6P41PD5Hi
	SL0j1kcZKOFGwx9yiGj6s7gxbV5P15UIGx3sxgA4mr4T7xjuBVr1FYEBgUGDEmH/mxJeTQUc=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874571cf.5.1796032299515;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr656874101cf.5.1796032299005;
        Mon, 30 Nov 2026 01:51:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:38 -0800 (PST)
Message-ID: <e0db4580-d196-4eab-a454-93ca1ec71dfa@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 18/20] arm64: dts: qcom: milos: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-18-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d472c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=baR97Tkt6JAtNK7mSfgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: QJXIoTRC7zlfov9mmziYWp3hRpTEwVW3
X-Proofpoint-ORIG-GUID: QJXIoTRC7zlfov9mmziYWp3hRpTEwVW3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX4TolFQ9xSiUz
 9EE6cced9skLbv13bbOoPvv9a66v0zF1fV/koRfDNshANGRPIyug7ffvv4ztLpI2oYLiW7mbfwR
 YjogsP9og9/9V2NQnNuskWFlkxGJ0r4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3o3AiE4LGlQR
 n32dBNqeKVLqgahiiDJncFEtIKMFXRLALb24Ym4qk1tfb8pou9d0S5tuIL6QMJe1nvS2OqeQN/X
 RDRZ6qvTEugpHfDhEnTURoS5fcnwQ4q47d5GIeCbEPZR488HSMpEcS1JjcXXNNgA4pF1Z9ME6b8
 Ru/eSNU71ihxzzDX9f+cEW4b7QNxDmlwLKizy5xRWAtvi0mdo1t7dIbbnwL46IkM1X4G60hgnFx
 rKWjiRV1bF4kId1JnbiKUTaC38TGEOhjZ7tK24C+f0cCVW+3+166Y/KbqXNpQz2/LqabkcvsPId
 GKbW8p1XO8U5BEIrhJsmi/UP/pCiV20ATReTcV1awBLJxmllzy8Q0Bcn9fP8BMxEFIk5la9a9K1
 ePgg47v6OF1l2l6jVpKdcoFyGTqtwNiQdAcEO1PP0yB1rQnw8q5BkDgd6p6oNp9M4sPoMHiZF5g
 0WkY4SA3pwenadr9/og==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015141_159891_AF65C771 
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
> On Milos the Adreno SMMU GPU TCU is a separate hardware block with a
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

