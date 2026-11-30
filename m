Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95B8606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 09:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WeOEzR++;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7D/aj+K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkgIiDEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=WeOEzR++NtDU7C
	QiuybBoivGp5P8JJecV5dRZ5OottjjP56CFAO2j/akIXydxzQfBXZg98oqlbCfwp1MGAWhwJs68lo
	EYfNmCy8Uq96OgMd3mfsonJuP+riJuNwMBH3Pz2L3G3geEMiINHnS4L2X8y7ZCcB7Sqlaz/5ZuxPl
	yEA/2mjjBsx/KwH2dKPeZCmDZr3jqUVkB7XEYrdSOnZg5N1Aje+R4LrOZTIlc1dd4V3JfmElDnvyt
	mT5HqnGnYIXnjtH9wlF2Q+EZ+gI8QMQ4nJ2VmhyRR6smKfQOr7EWKWmCfn+I8EgvGDKqlyilNYZZ2
	uOjNk15pBMUWZilmAyeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy4I-000000040Aa-3l8x;
	Mon, 30 Nov 2026 09:53:06 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXy2K-00000003zWm-3ApJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:51:17 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkAF3935371
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=S7D/aj+Ku0Gq3k7m
	Deg4iaKnkSFX3kkVPjvDsrtd8cj7lWUoYtPYaLTF6sn4EFcmKv10t3Waj2WYkhx+
	IdTwXF+Nqm8ebjQd7LEjFe+hd3w0pEB1N5ToTfmmLKvdvv1W60+aMg2zLqcMmG9d
	Pnh0sZd8VforM6n5TVatgJLKhYKLQGIoSBViwhsETOl1lp+BlrsQ6laOt24SGZ0X
	1OTv2T4SN6lMKCnb8W7W0ev024TTqE2Xkx+41BWj60lWWwewsVk298MR5aTEflRk
	oOdTwU3leeCjQnGFNl5vnL3uihnnyan1rbqDeTdVwHGnYVN8lEM36VyaxYgSwOrG
	eaf9Lw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj6d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 09:51:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53630cded29so32399811cf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032263; x=1796637063; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=OkgIiDEV47jZj6bLtVZjAjetfZDmWZQJ0RmmIDQuye+xRFC4UVOHnj2Vcb73WjXE6W
         pG+TWiQBPXadHoyAgxk1/HlMSYHDjG6d2rvxaOy+6LADFd/yDRm8ElRDuQ4XR1RHsr+p
         RF4is5rfmeF19eiIyyDWHNO89wrXpbOoNFHf000lq0tzYRbV0jBz3/f9u0IShrA+8BVv
         Ce5XHo8gW410xcExrqIWwM3xPkU/gbp5n74Jgc39aJNWSks5ECVcAyVN+J9neb9ShGp+
         DN4hlxCrocfCdhWCfqxnmX1PfbgCBhL76R24FVPD2h3NHods3NMRLkHktLZZlw4iGPfT
         uHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032263; x=1796637063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=xt+BZ2A5NPxAQqu7+P9yPwfOD2qlqCos2yBnH5e3TNVomw2Z66Hi7cvyUsd9V+KlmV
         C+3O5ZWEb6kbAdlDyVYl2PXHhGXDu2o/TUOrE2dpRxXLIZd9Y6b1u9jgKTEIv8bCCzJy
         mGw/8iqDNX3HyAemV13rjcbIWgr1ABVMYAhY+VNBiBljyKMnTS/Sykc4wPIbDs1Q+PkK
         zajm6ubjlG2Yz2tbJy7I8xJdUDYkYkxxObpXzDBO7OAJ3vSxS16/qH5brkvO6z0bPCF9
         I5EqjEZtt3ePxobyK408LSR0bSS6M3UER2MzR+zVSp4EuB5UmHd7XL04K+lKXcI0iuQs
         L1pA==
X-Gm-Message-State: APuU4Z+2E4+7ufgM/AMK7ffD7cPp801cxxfFmYYk0P1D5Wpx9+0OXT8M
	oH6be8eBTIEu1ppwdmpuff0oUx/ptz1+/pwOFnLkv3xf3C/6Zfpis75mMHk77IqHcaZNP8bmRW3
	V8/31SfpsRdz0dodBuSymq/pbcTK9TohQ1TFFv48aaDBhYLRanoietU2gHMUhc795BbWxBoaavF
	ccHg==
X-Gm-Gg: AZFdTZc8FXyMUwMDTdIt3R+yIVYUJm8yfYc/UREdXh96WVeN8qmz4CetJRNzO/34boz
	kREBXothZKHUzH5LsOtrQ5k3O7IEFUKILRjmnCO6l5Ou51vSMqp4DlOlU0Pm/3DPhV+mpOOv6gq
	+MnrqvWSSbqxZGH6+SFkgQriaI1sL9Irpg7sA6LkLqv0Pu4IvvBXT+ijkv6n2bvq0pqv+qFe0il
	GkzWgzTjIfA84Gpw38AVlDAaQ+fIcEMtFWT05aBysk1w6AP4iRq06EptixmpHCRgICJv50TOntx
	HOXY1ZzjEBXkfUm+rbESHycT4mAaBjaZFoEtH2PA6TYaCW1Yg2pnlIEkAXTi1ZMmpy0nwv1GxG3
	pETXXGQm1zwRM6/6HK6NvTNN8iWryF4pPsTrFwIECwWURlguFCceIhO98w0yaqfD0BTiK6+U=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734817685a.0.1796032263010;
        Mon, 30 Nov 2026 01:51:03 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734813685a.0.1796032262456;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:01 -0800 (PST)
Message-ID: <59dff1a4-672d-4c5d-be0e-e92ab5ee653e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 13/20] arm64: dts: qcom: sm8550: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX17uvB6/c3VfO
 /nW3L3TIu0xNy7qIp3N+T0SMBKJGWzKkRD8n1tLJ8MUCZuu04Uisg5jvIyPbez5aTIFuTPIUUma
 03pryiYoRShzC5vjzqkFAGbHEnShzQCPHIaV6hCyWka1Gau1RGMktIpaF+lEPZ+WGa5Nd8lveSa
 p2x+VjdvgD1X+hZ/Ux5+YGKDZF83DHLGN+NZ/5Ban5FQi3f0gRImkqzJPOLcVwfvXoE7qvtBK6U
 AdAkHv0OZ6dVg4NfNfiWTvLp6DdrED457yVE2SaePPLGEsmmgMglH/5Y1HyrLQ2LJrInGCuGtuD
 wAnoUXHy9490fGxnRCxDIgD9qYzGL3O+UHn8p/YaRjPHt00KcBY1JTMLuB5i8eGpdhigk3C/IOz
 fqP9y95NJJbh5xJnTgrFTuiqeSNEZmFheZuykUrlhlYVYu22Vy3nfPYD5KXne74So9xQFa7uZpL
 gBIcwbrAXP0WKsRNUSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXyo1Psc1taxh8
 Ba/2YDJP4Uz3eDOj0AwfEETn/Ve4zGEC+tW3fQYWt3eY8VljCelvgmFleuoIwxamkN1jJaxqHJD
 MkieSOBo0JPlRrhjFmLftSTKiWksrqc=
X-Proofpoint-ORIG-GUID: MCtUC8k2Q0Tm_9B050o8xtw34lzr3dGd
X-Proofpoint-GUID: MCtUC8k2Q0Tm_9B050o8xtw34lzr3dGd
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d4707 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=hxsashYKOrg_e0hSxz8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_015116_057853_75D02DE5 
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
> On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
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

