Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C99606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kkGuShyT;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iC/xr+RO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4QNjnsV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=kkGuShyTc0qQ9h
	XFFlsr/B2kOGEiXC7GUEfH6JUEpm+2ZYlob1u2sWuBT0s8zULrczLcK8FYr8MA49qrdcfy96d17w8
	KQIVnSUF6OOJBwHUt5aNMYzuzRCsbO0y1lrIdcja3p3QDCHjEV18JUQoRav6DERsJNX63XUK9xJjD
	qDW9GrQ+q3AprVZ0HZkBibKsLvPxmW7Yruw5/GaSaYXibMFBcpIzUDBXPu328n7hSIcbHsnoCAdvx
	AvtrW81r2BVOPFwDVGjWilL6cgZkquTqBqdhwyeua6wbP1mrCTsDy71a+24T2jSFJoSLkM3AwujTJ
	JBEQWUp3sSIb6zY/cCeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0c-00000003yoE-29S8;
	Mon, 30 Nov 2026 09:49:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy0W-00000003ynS-24bs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:49:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VO6J1359212
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=iC/xr+RObjiUFNs3
	Ahr+BvRXHxBroV1cE8p7jSMI4Rjts1OC2d1eXdd9zH5Uubh72AHMCuuyQgi3oRdu
	nJm/U//R2UpY0mQhewPFf2PNt5C8Vz03TBRe+vgxSHxn7a2SkP14EGIpbqoeNHRy
	CfZTlWbFR0Mv/FVzL1lfRS2p8hWw/+Xt65/IeVbapoLjkxtO5K96bfPE5F+cLVuI
	t9j5vsMY4NYtcd6xkG0jtci0J32+1icZrvdb+ZhLKeUpAnPiIXjG4Rgn+2zo5aiq
	tR0dVu8TTSE9Xm3lnqUz3jl2v/qr0iv+2hT0JQ483l+4B14mpTCLVQSq5kcGvPJl
	dvmfow==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkb9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:49:11 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9212747f4a4so11842936d6.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032151; x=1796636951; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=a4QNjnsVVZ310GxDxOiR2oKlhtTGgVfBdl2RBSZoU4UtmIxaDjLhcaDBkqofnCdSbP
         rxW3v0dqall6IAGiiOwvFXf1IJlfNL1HacC0GI4OLPpa35cuXGZbSNgvUlne1H+aBeCo
         bxVzPjQ+zPz+gvHu1qKMt61XCWNQclFp058xLqdvp87Kcnmb9AhTX1IBRDOuQ2MDuHU8
         IJ0oUfShWvRXei+yyOq6rYmh3SD6IeJyWpaI++t9i5SeRka7vjj25o8ruUsEELfsByKc
         j7u8j5tuqOD851mgaKoRbnz7Rmul0MyoELamqgpud0H12yRJPKrPnSXMSxXu32xrt3j2
         osbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032151; x=1796636951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=E3Nxw5uXDhizx6TRgIYMpI9KIuGfW0gppUqbA+BCaFgDdZKAb/CohiBRkHd98WTecV
         1PwSg29P6vpzeltN2oMOQykAr8c0aUMvcKWX95uhGFfzFBSWRA3mojK1jIizDa0bSEq4
         5o2snqcSgqdXmFXxTH2J51YGbZHbDfaTuz0FYsmPj5kmNifTOJq6YgDxSdxF4KacKb6r
         mGQ/jVPT//C15eLItjJC9YzzKk5su1oZWiV0oYSH2Tx1KIH09T54f/rSMgouXTfWZ+fC
         z4v8QbdrpKUKt4u3v5DlycZUJvYCgG3A+v64n6ioBytqUvTRRcH4kxCtV3GGa1ydP5mo
         zGHQ==
X-Gm-Message-State: APuU4Z8zu+OIyEN9C5X7lVZiYZlLaM0QTraAw2ZFwNq1fMoLFAv9jKNP
	nRCvcBFEJWJwnc9k4lTx7KOBINaXGiOUeSzwqcID0olRl8UIjr3Q5+OhUU1qEs55rB6sO6KG82l
	BeJN6wvFs2UHgLJtehOfuut6N4w7N7kQMUQsOJeuOfEwe9VwbVY0hZRpE4ob26E//6m4u5zwuBi
	4+XQ==
X-Gm-Gg: AZFdTZePDEZUgPxXkfpI1DyPMTWjpPxwNVO9W/s83mGcI1tEQb/Ek5LJWidZ3UCFoxc
	CQTsLTgxHMyvN0RlIWvsi33b2LnqS7vDBlFzfK0Cvh+7Sdws1PKP9WWqZ35GYih27tKxGoIAoFZ
	QAQ6anE6cLIZYvqpFc+orA27kBraBrzaz+aJ5SkXXmJ0xa/LsKMzN3+oQInh/fwa3u4txZITbp1
	kN1NjdG3qjVhhf8MxFgwJH8vTEq/kQnDscgFhhIa/kDjZCsQEaISLeJujTkxYYOSRHw20p5V7SV
	PplaGIekNM2TSiy5eDC8/xQXCbRDnBAcaQPxMTBdfGil4QMLlbOeun5FHdDXD/5PipcAeKH+oXd
	VZs6PMUQFQYuSy/QeZHw4rOhtBKXuONWlAYxBvC+PQKdU4qUP1JD+9V6M4sL6miimLj1Lbmc=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218947385a.3.1796032150980;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218944385a.3.1796032150587;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:09 -0800 (PST)
Message-ID: <28d5703d-8e29-4864-b06c-ccb240c4cff0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7Tfi0umgojtulqdl7lzXbjX-gTEXfA_t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+rTTNr6cT/+g
 yjUnEkwvpRwWIJmJnyMwstB3NBBhFYa33j+UrEOaNzNkKYG0TLdz2+WqSydv6SoFyE5VXqpMGAl
 kbAm9UtzcHnShYTpHlUslkr4frRcCgI=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d4697 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Rb4spO3wO8GJKjlRkwMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX3I3rI3VcvImU
 Ha0eXkNygjdq7/Lm0mSn5wYaGNQTgB8H38TG5R5QiFcmI+5due5mhBZob6KuUnR/ySrGNLI9/T2
 wzpA8u3pIZElBTkAagy7IBhw6BLU3H8hZgJhy4TFTxnAshrTCthJBx/JAOtCFyGz/S8i8WDo2qC
 pT0zRm82EY/jOnHwhdVqzN5ca2S0Ejk7x07NfsVWyBkRSgXFPh0IgjZBqSeQtbGf8FiCOT68QUL
 7qxGcwuXtyFc7Kh4xBNcIPmvuonHJqF+S5HQwrk+g+zwH7Rl/AdhYqCvYEvWqzy6Km3Lz2AZTdd
 Vg1RNcb6TVT1y+cydEaqOKd/WPpXTfpSzpNTosVWem4e/gb1miuRsRbU2dmXvGTWZck5LhCsync
 OC2ZTrHPe8k1zn6TD5U4OV+fh1zpAhmR3vqQ0hxl9sOrnZ/b3MEhDTjWdnBn47VWr6dpG13+25K
 AbDoBOn4JuyAEXoM1XQ==
X-Proofpoint-GUID: 7Tfi0umgojtulqdl7lzXbjX-gTEXfA_t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014913_000959_990FAF2A 
X-CRM114-Status: GOOD (  11.11  )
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
> On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

