Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09981606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2aRThWC;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh49AcB+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=; b=X2aRThWC6GFztTvc/a1XNKvoJ1
	arrQIDGTa9bISi+QMqPdjVV9Rn/sMZCDYLxwkRWWIsJzIXplgd5Wzzq7EpaUvDXxQnB1O6CU2d5ZX
	IgIoxUMb667X3ZR0yX0/yH1dQLekIrT3a3aEKFlXaQf4h/6q2lcywW59GNIOvSCep7xc4hkqijEkY
	a/kHOZuqwSO/TeidiKkvZJyou0HzvgYlpFHjDwNVxONNcM1Ohg3IvbeypLPgD4fEwE+sHaOYmnoKv
	+O6q2iX0GzQJMAiF+0Uw1U7FiyH2Fv30G4+lD4gNn3sD2YYLhARyxDCZOG/UmSkwp5HOdm+qrKD6p
	WPQ/A0sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnBL-0000000DZMv-0z0s;
	Wed, 16 Dec 2026 11:28:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnBF-0000000DZLW-1dgp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:28:26 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BC4X1558833
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zUwYZNxvGPXe26r/iGW6gP7b
	YoCBQAzNSLJKSp2Mrgo=; b=DWFRtfmxwznkdseic+3OCy9puvNFaX4WhtcBOgHC
	TxEigF2Ca/IC88HDt09uGRGFUr68LTGeY98Cnlx6mU1f8YAJMAWbvJPK8GttPNRI
	7McM4hAaHCI+HM9Z1q1umL/XBXXE4jwl7tPM2lCJ6y7c8rHJG65HlAUZJvuNO0iS
	23yyLC2JNrerxdG28lQ0x2L4srrzV4Aoq57YTio/GlOD7Efnn5bVd33RE3K5JRPW
	0Xya0EObs6ayG7UCcRI4dCqR7waKC154FD4XedDsdRGedQKDWVIf0Qa79fDdcAMs
	ihLALpYzjxu9YoYkVzdGQTOirYPgw0Je0qalF2QnyDOS1Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjj8fm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f9631cso27055075ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797420500; cv=none;
        d=google.com; s=arc-20260327;
        b=BqYYHK/YUwd6hEIPsoVfNEJKXkIwNdi4OTYIHk8FHyG3p6rQyIRFh7fWZCZZ4xj1mU
         bLO/o43+jAAp87lps88v/Sy4PZb00yRMUEE1DG8wfdZafcD+l0M2noN8tQ/cLJt3Uk3w
         n/qgNKC2Ntn5F+VqbrxS+EbrNNX0UtL07uOW4h/2nnbfuZaqW4Y9oPRcNqyDsC1psNNq
         PhdMfGbEbq8GN1LM/OZqo5W3KymgPTSvKP4ERc05a3WLz+40JRg3+9KUlxzEyQ4IYD15
         uuSBUOgRNgqkDcKevR8dhbAeAc9xNR50DrfzA6LOE5UgqzpY6j6r6PbBtaKqwmskm23i
         NOhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        fh=NNjowFX3so4DpRptxWf/q5xuBzlR0CSBaLK+vAYoWXM=;
        b=cRrjoNm0QosqdADo0Li+5k7zAcO+bwjMnqJ7UjQfeapxWGIqqd2wnWuQ6yGhm7fBGE
         9l98gHbv9vFGjQFUMBY1Gv3Dez9eehFj4xMPP3Rd7BzwMnf0v8E9n7UG+ot6e0COI/w3
         KLtEivPRyeQ74cZJVjYbWoQI8GRHv8WvMVV0ctGdjE70EnXMaci20Au8wR8vLUABsEqi
         Ms65OT4LJMY2v+Kj8WwDZjfCQUqRGbNQoERKFqQXdFHaOmkVUN3u8TnbIXc/QgxZ1RJI
         k5STK52XSRiyxFiC7yCPCAU694MGEInL46CE4kYHRpzRCr5suEBpnnRGvIMZ+r5y3aUh
         0ebw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420500; x=1798025300; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=Hh49AcB+QeVhztmKQYvhMUFJPjFNdrndi9zE6F4USU5mzA9/1A5MfvhlhdE8N4aA6/
         fr6Fs+4/lH595y9pAl7IFY7Te7+F0m6TwDkn5bTT98jA3/py+xmGZwrLW1V7FXjdBDpA
         UlQRM/R4wOoa8Isx5i3sol4wA6/iUAF6Z9Ahy9ZI2Z4XyJz5zmEmRls2gPyQLxWlA0yj
         Orts0zD9S02z1rQef64BK4nRdK+24PpnWVFOK38xABQw0SzbXdpGJAlhbq2J+t1iQGjv
         ogmPkM7JGgF28v196WXGgEzhGxGyaNicqYKm4yqIvqouE8F002cv/D80bmy7Hhhfifw5
         SZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420500; x=1798025300;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=piSlOzucBvFVivqHi5K45tFXMuWIW7a/FlYzdd6JSZekObGmbN347hWKWTtgAIxNqH
         9neWtVZUwMikrj/QYV9nX96fGxhdAaUl526px3KfZRE8TM2KRQbFMRqirodb+Poczzgu
         yRS94HzouQjCadd9/BWUgAJECBIhchyoC1mt09CfEbuorO06Oi8DO+xAQl7rSewP9VQU
         eaoj9bm3Fphx7GfJ/Rqd+t1CrEOsNIlA04qP/Xi2QELx6q7ltXrxMR+nWKGoTzjPpo9j
         sGzbSDl6DYX7M8fhRT7+mDNQ5HTNA9VrOswWFBj0/rWcmb2eCHEDzIySKlFpgIc3AN12
         zPRQ==
X-Forwarded-Encrypted: i=1; AL+hErHG667LV8J+gGOtu16qVicoEhy5cVh9ye07dmIYwMh7jQpXvLv8Gl0Y9sqP9BtiBAOU7EK3VvTH2I5k1TjpnHnc@lists.infradead.org
X-Gm-Message-State: AB4q+uGnZxS5VusEzqe9TbP1xeKrVmbO0opWnj1J+AS0F5PDnk6V4QlG
	miaODREd2dUKWuHzIBKfeIHp2u9pYoDmYW3hFOg2hf0yGNvRmaS3dTOxHFGIQG9dAzsByKqn9kh
	3vrjCKqhlXlsgPp6LwgKEtcCZxU7Fk6h/b0U7IzlbT7yTVoHgdEoZPuCFan92JAu1uOePnXV09g
	0stKxK8enQOOqVem3ECOcXrW3U5FsoBnHrkHzrYlu0KZLD2V+0Gln3
X-Gm-Gg: AZFdTZdFKcfygfqlZYVsRmZjbnrP1ni0h6poFgqRS4btSVHK79a6pid2BYA4c9DWneV
	jcv7e+tVzLNUc9PhAV+q2woCvFketc248wKr6FuDkXL6CqPbjnQIJ5GZyIvub/TtQRmcY/ZlZXE
	rfo15SdBTMU1SI9SieliETB/ZoWYi1rUxoLhFZvbKX0/0zb9Tc49z2MvqTYIge0rYo4AKNB6dTt
	wupqqTZWg==
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f5212bd83bmr24269965ad.55.1797420500031;
        Wed, 16 Dec 2026 03:28:20 -0800 (PST)
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id
 d9443c01a7336-2f5212bd83bmr24269425ad.55.1797420499440; Wed, 16 Dec 2026
 03:28:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com> <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl> <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
In-Reply-To: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:28:07 +0200
X-Gm-Features: Aa3M54ogYn3a35TRI-vE6F6Zsw7pjWwlj0g6YR82fJqWYnirTXD5IdzKk21lv6A
Message-ID: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-GUID: BmJ7KJl6cAIN8A9-oytwYNp6a8PvUVBT
X-Proofpoint-ORIG-GUID: BmJ7KJl6cAIN8A9-oytwYNp6a8PvUVBT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX3gL5VMogYyZ+
 DjsXRPSZJ5PAyvK0UbKT8X9RIoOpB0s9j8BEDnHhaEN8UvOlltPGouCIOcg4neWGKGFUJGs2vrR
 rFzH7JdgiKuYGj0RQlL4D/loJTEqGCk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX90RCYPQ41+RY
 UOvujUwM8fQUCoJW0lWIvxETdG4DNOUG4zR26o2zFjhImiunGnKEpql2AqS2jmbHch0NgCpaVMS
 RXl95d+jrIWgs/nZww0bC6RjFc+aoqeAvxVMZXS4gqk+iJftS4/H7adCHnwtpPWTHl/K+KHvHpo
 JrrBQoSSZ55KPE+aQUO+Seaaft5xzWIhll+tsXQTjoW5Vi8jAMrsz/svVCivY2xxK92Wx3m1wak
 yk5WfBDxCqBZYORVKFrwfKiPoLAsP0brwMogQozQ6vnZ1q/QrTfrrtLNfxjeO1ZV0l14nwh7fnG
 ua0Ak/nXnPrATijcjdTZIz1ZbnfnQk+ymEMevAu6pWgkBHm/HaO1YiPMUyvR9PkeMm1X/bDBbax
 /crr70obiatzVRO4NokSOIUoaxBjiBvlmF5nnKEAe77d0HpJ4BIiFLA9crZbyv/397NtFdNyINW
 wIcda0R3KU2bnh4vzNw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2275d4 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=0zv2oiG6yNYiaeWpi80A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032821_731130_CBB21CC4 
X-CRM114-Status: GOOD (  29.08  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> > On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> >> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> >>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> >>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
> >>>> cannot be driven: unlike the MSM8916-style instances this driver
> >>>> supports, where the secure world owns the SMMU global register space
> >>>> and the OS programs just the context banks after a restore_sec_cfg SCM
> >>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> >>>> up its stream mapping, so attaching a domain leaves every transaction
> >>>> unmatched and the GPU faults on its first memory access. Verified on
> >>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> >>>> secured instances, while the GPU instance exposes its ID registers to
> >>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
> >>>>
> >>>> Add a non-secure programming mode, derived from the downstream
> >>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> >>>> program the global space at runtime resume instead of calling into TZ:
> >>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> >>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> >>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> >>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> >>>> the downstream terminate model). The stream ID map is per-instance
> >>>> configuration data since it is not discoverable from the hardware; the
> >>>> SMR index allocation keeps ASID == context bank index, which this
> >>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> >>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> >>>> requests to the L2 slave port, as the downstream driver does for every
> >>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> >>>> driver never needed to touch it before.
> >>>
> >>> At this point, would it make more sense to retrofit this atop
> >>> arm-smmu-qcom.c given all of the differences vs 8916?
> >>
> >> I'll take a look.
> >
> > I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> > concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> > depending on the firmware. But, I guess, if we ever get to that point,
> > we can let the board select the "hardware" compat string.
>
> Can you share some more details on the "either" point? Does that
> depends on the SoC? Or maybe on revision?


+               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
+                                             &version))
+                       version = 0;
+
+               /* Old TZ does not manage this instance despite the sec-id */
+               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
+                       qcom_iommu->non_secure = true;


-- 
With best wishes
Dmitry

