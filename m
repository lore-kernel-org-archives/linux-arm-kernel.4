Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F49606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DB5zEB7Z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbYjDYH9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=; b=DB5zEB7ZjvXm8a
	2/QQYYnWCL9lEIzt8X2k/R2T0tv+GJlhl5oP1VrwqCI09+SSOmIJ7MeajV67s019x00HHcEmZ0Guv
	5uBZ6w/MQ49vNEHRHSynTVuvT2/euvFWqCi+at7sSl1LhWRMaxXp8HB62aB3l4yMCIQmchJU1hbMy
	ZWePASuXe8mLKeMGQu582ReQSQMFLGPggpxFhiS5TknzMXYpqLeUGZcrsNfg5BxLQZE1GF+0EBkjr
	s+YvEcIOokjww89n6YSDd4Ni5kjobSPtJ02ekhG23xRTphRzrUElkOFHW/NL2QxWQqM6l7PS2MLTa
	rsdZKpAXQvCWJ35mD3Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoOx-0000000Dkky-2yZf;
	Wed, 16 Dec 2026 12:46:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoOu-0000000Dkjw-3TTx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:46:33 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEna2331012
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:46:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=; b=M2BJgORBHEod1VfD
	JCvKpS642InM74oMdDq5QLRelyRmPJY5J04A+cKvz/hnui94/dIzFhzlcxdrLvpO
	Qn7Z6H0SPCbJDkK4W2fHftWbDrbEe0WOGDiO8hGYrDwmjC6K4fR+WFY+ftiN5cvF
	7GgwoZt3nYHNEoMKw3CTnAyjmHSchywdgp5lSuyqJloxsevkQyWa4dVNFWQA1h8S
	YyjJ0RyBvIdU8q+lnjxMQfv/Tr9JLI9ZA3nlJBM2P8Rrh6MSgQljW+cngqF3aoG+
	iAIaED2tOwNCqjzOGgZyVvA0rjt+zQ2Qz1HBRCRZTAAq031NsbBgj4Oy5ncvmHVa
	OTs7Lw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53tm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 12:46:32 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17b5dea10so125807e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425191; x=1798029991; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=RbYjDYH92xa/KzOYjpipBarxseRRxhBlVsZvX42e/2xlb5R659GcbkcurNRFSpKpuW
         51mSvWVk+bc0wGpucdTcJ/8pmGa4RpiaI94xfW7E8NbypQPf0FETGwyrDgx80mTibWg1
         YyVxFeCCENPW4EAFi2RnkpAMu79RdgZD+K/mHLH3VOQgh8rE2OgApJWm6bkVMZc98tDh
         ZzcUNIXBDNPgtRF2YZPDdv0W165l86pqNqqNyrMZLo9jTSOcFY7B0Rtq8aAbfSLh/YXy
         iR9whfjSIk1x7+W/cYb389ubeVIiCrm0gBJZi9CwxrcIbDhwq2zKd3mdwuTQwUulAeuN
         Z54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425191; x=1798029991;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=sutY/cbAiLqf/bOKVU207YUoRhpcVAqey/sEaHjSRnZ6fB9RjDLY70jwXUOLxxzi8C
         0XQhA7LBx/YQJRuHQasMGcM946Q0+D6B6K3vzXZQM3lgJ+awzv4QqRMLsgkSTcCbvCdf
         XYU/jH1z6MRyKJG7hnFd3x0qf1wIs53tiqlUIidYj59+Zc3GZ2iemcDNt3XNrCPRT+kd
         EVdoJR6esDe9phR5dyVMadNH0hWpljevQ4G6qe5t3IXvISjOTqWiDY9022+94oucDIH2
         YSAaRRCfGu1is3gf16GryDCGOQcLXDxN8JVR0/da8CfG75AHGhj2IM+EhgpSOC0npGct
         I2/A==
X-Forwarded-Encrypted: i=1; AL+hErGYlWwQ7Og6YE1kbi65/QWDlSqtlRlNer6MpduE7/VVhYw61NglS8oXIvrXlwk7iRkHlv/S/rA4SOZ5g7rDcHPP@lists.infradead.org
X-Gm-Message-State: AB4q+uGy6e85XWXtSjeLjiWCasxF3y3B6UJNuxhQquMN/cQlr4ZIU4wq
	d+uAdLBJb6qTiCZTnVRR5ap2Qoe13cXHUUmAJs9ApuhNWPj29X1ohd2d4l2tuq0x8Bqike0IwQn
	uzdbmWTOo3jiWzzKiTOgds1SQfxIInGbDD3T0cyRxDDUj1KkhGlogFCdN0dRlhJMg3keWrbTFfW
	X59Q==
X-Gm-Gg: AZFdTZffT9tIWFAsYkxxyezZekZnOHAkKcyQ88WWTOZjNjIGtEQe8SAQQjSqyp6BJuJ
	2Oa46yhi1NqHve8yjVfnPsBwQXMF3Dg/1n3uLhqiPhGb4Q3MT9ZzWP+rR1m+lz1dSY35O68aTcF
	B6Qc86J9NInF9JF6af6QcJztNeComhtc1B5lcgr7a1h5uALIhaT94pcNcIKsbRCxYV3D2vPZRAM
	5H8SfOLnWXI2PNvo8EhRD7uoJOpvXcEQGpVF3B5NHlBcRqG1Hmge600llRaGt0tyvTtHfSiIjN/
	vQql0YSX05YL/R0cRwXZiK6YMrKsXIzlm0jx8PAedzC9YGXW9t+zcwU/h2ZOJzo7SPivbGNaS4c
	XKY1TXCKH5IvIZXvxKN/kty3PkS2bT2iqpzoHr4G3HaQf/iVpNOY9OmpR3GzT678UH91yuqc0xB
	XIy3Peeg==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491204e0c.5.1797425191169;
        Wed, 16 Dec 2026 04:46:31 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491182e0c.5.1797425190700;
        Wed, 16 Dec 2026 04:46:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm76285866b.29.2026.12.16.04.46.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:46:29 -0800 (PST)
Message-ID: <71ba4285-5b03-4cb1-af69-842e500fdac9@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:46:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
 <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
 <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Bio3n9BAS-bPzdbszbXNC0MKSDYDbVaW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX+wbVH1WrbZ+O
 TRVK0N9bMspElWGOQO5awybcGBUykTl2BWd0nhVOjXGFIKxS6p9JQ++aM39ZbO/YHVzy9kYoF8G
 YulROiZYTOJ2nCKtzvQzsTIesRqY2mU=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228828 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tmxNvHPr3OEICiotEFMA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX0CxQHzgNqrLJ
 Zmm/qcEI5bAGz6oMYNv1ybmHiYx2NYrQUD/7OCqL6z6pm1wVkLv3tpN59UMMU7fhPrv06uSKaFS
 Tzq8ZyzaM+45dnlKzVcQWr5sKgC2C+31TCP8j9GYXlW+qB9FPe6UYb5BBie2gCBEe15ijYXpnKI
 KgnhJl7CrEGX4lzA73WGCUeNZFfnOFgdEpC0FUBV/nWv7ycJOA1CKaTAYVFvYWQXPJxYZJ6taBK
 6jQ0lhNFatDPYawkhG7Sul4TMZ/9H1hb/UlP1qShQudTvlWbP5M5CSF3Gjp7sBLL2MG65d3wilh
 OiU8oIoSCIWCe4U9udfve40WImDVbBnH9/XZJTjpL6FK7VYSqhtNRIvvUIYi2XGmAppgbGMkxAr
 oQpR7qnMiDi2D44HBfX+/XeYhcVRQ+3nF3rtDUdOy30b3C+1LQSa5bgshfY0QhRZCVBsYrd7Sb5
 zmmZGqZ/Y0UY+DP9YyA==
X-Proofpoint-ORIG-GUID: Bio3n9BAS-bPzdbszbXNC0MKSDYDbVaW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_044632_875890_C808FA25 
X-CRM114-Status: GOOD (  23.23  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 12:28 PM, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
>>> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>>>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>>>> supports, where the secure world owns the SMMU global register space
>>>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>>>> secured instances, while the GPU instance exposes its ID registers to
>>>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>>>
>>>>>> Add a non-secure programming mode, derived from the downstream
>>>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>>>> program the global space at runtime resume instead of calling into TZ:
>>>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>>>> the downstream terminate model). The stream ID map is per-instance
>>>>>> configuration data since it is not discoverable from the hardware; the
>>>>>> SMR index allocation keeps ASID == context bank index, which this
>>>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>>>> requests to the L2 slave port, as the downstream driver does for every
>>>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>>>> driver never needed to touch it before.
>>>>>
>>>>> At this point, would it make more sense to retrofit this atop
>>>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>>>
>>>> I'll take a look.
>>>
>>> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
>>> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
>>> depending on the firmware. But, I guess, if we ever get to that point,
>>> we can let the board select the "hardware" compat string.
>>
>> Can you share some more details on the "either" point? Does that
>> depends on the SoC? Or maybe on revision?
> 
> 
> +               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
> +                                             &version))
> +                       version = 0;
> +
> +               /* Old TZ does not manage this instance despite the sec-id */
> +               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
> +                       qcom_iommu->non_secure = true;

I tracked it down in internal Gerrit. Dated around the end of 2014Q1,
well past the release of msm8974. I doubt it shipped on this platform
in practice.

Konrad

