Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1289C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ovBPzRD/;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fR0RSi/R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWdRi0BF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=; b=ovBPzRD/gOO93zT100Z9rzlnTe
	2eAsjs0Qbva7cHuqJTM4Ff/947vkrlZ4AcDejRMRWMjNhFQY01QvdflvhZhwKYyO3snNM/sQNFlou
	bHrvuvGq9iRr9lKCnh0hkfE0njvCfmoQ3WSbgn/ZzBPgNVQJcRxUmPKNQg+/eq2r9aCEAvHFq1+F1
	UlSzU7+i5FlEoORIHHgNiLUXpcJtMOQlRNdDEOweGeIHh9nT3tmXq5LtivuW5tGDIXlWtaFEouNeI
	KBxUL3iZu4ck6KQcfuRjlvo8WHOsZda+aRM6Lm6ii2vZw3MVaPiibT3XYLTGnfU5k5/xF5kPG/Q5D
	rqpdn3Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn85-0000000DYaP-2xiE;
	Wed, 16 Dec 2026 11:25:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn82-0000000DYZY-1y1V
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:25:03 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKqK3034828
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kVGUMxom/N9IxGhADeqve2D3
	qiOQthY/s6br+cqwGW0=; b=fR0RSi/RUIB+omktOQkRUxNRU5Q8e81lBJsXt06J
	JuxRMXkhvSnl1q57A5+SWFNy3AS/KuP8+8rjePnvnwQEwP/dmI90qtcDQHcf6RXz
	775BEZq2wViSjEL7LtwnfV4k/PTVHI5uPjmKh4b1uaQHswfmrV/CfacRfviwAMAK
	wDH1KgQP2DatM7BFPm9UDzzRFgZAWebGy0rUHkoMTIyV7ESW4fCbmIDZQWRP1Apz
	rk+kph8PjnEsYgZdkcshqQYwaa8b6GF9Fio362C9MASmKkLzaNdMZaYBxBxu/5rc
	yeq/USdP1tP+jpZ8LnnZgZf5J/XkFgIGLJFWeKEbJOxqTA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tp85-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 11:25:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e66b88b31so3406401cf.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420301; x=1798025101; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=hWdRi0BFJHsRxW9L0wNkLnGVERISIBdlQJTOXX9izmyusL06YsmdpSdCPS+SMGPzPg
         PmwYwG3nEvTbGlFsHaaTLH0N7GoYfqeqpSqwyS1E96vHlFqIUfp2KzzkYKaEOcKfOr8q
         3y6IeuGbbVGBWKyAGJFmycrchm6vG2oIy7T7a9qHcmYygfUT2zXYgmcMTk6BmlcDOpMA
         8jowlOoR3heUhy1Z0juhs0f8+va9zqTE0cqMDZtzmNDUamwcNPfmtWb3TMPPBguCpbvy
         Rz+k0SeooVMS3rJoR6xrPHIIdShEH7QFVIkzzqHBXevFSFNtWZFqGEDWWs5lIiNAUHW0
         cfJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420301; x=1798025101;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kVGUMxom/N9IxGhADeqve2D3qiOQthY/s6br+cqwGW0=;
        b=Vat/za6PXefjHoR9xtRH91jwd0PyFR6VR6fmEjfKdcOZVANKD2QdlE38RLcBT++8aU
         YTowqMvAtg4wMk8udIDpH/Xfl/6V55HWoq3KD9HHAYq8mo5GjdXgsIVjPegnzlBfbm2i
         kYkRtX/rdtnQTAgwtyB8h0Byr2I3TuiCeVuFrvifibRhdNpdKFz2Zsfxjq5hZWmiQyzh
         OMStOdTXElB9BcsNlP7xftVTZvVRoXDQ7VPZqL7yW8Wz8cad66EU8WzRvtaqKmuZFll3
         8q/ulN3p2KWIavlsRRCBnquCB1YWWSmBDwMSwC4z6L7JbkKFmfZr9gvufSfc3KfO8WQk
         HShw==
X-Forwarded-Encrypted: i=1; AL+hErEng9f46dCNR+tzIDy3ZcMacxZ5kYzh5TMJgH+rqgAIdDQQJ2mh+ARVa5j6RHs+Re2v8LeC0XE8oU1xZim3LWvv@lists.infradead.org
X-Gm-Message-State: AB4q+uEXsnsWeAz5MCEA2D9hbtv1/mNh71e6l8IfNu40Igd15KfutKN6
	dr8TCYIj7GBFMgNC/mUtXyKgQFYyQ9TOnuXfLcoxFHxH965l09G5mIDtl4csOssTQacsQGqYU/C
	bnV4Ctzi6qY4lQ1cexI5I0nl6IE0BWq5/50/eReYtuQU4f/asWzErldHMhEJiOkTe0h7crC11qf
	ELaQ==
X-Gm-Gg: AZFdTZei5I5doaf+9SnDdmvlEb4BOIHoZiL4Lud2uMvRkSirwVkzaQMf31UIzoGFfcn
	DgznW1r75WW5m+HZfO156nxysrZoXQ5YLevJFVMLzxuujcBFWw3yo4APvrgD9IRL1KZMO+6uSJ4
	v20FhrrF3kAkyIG1m4Tz+QTdnnfBbtxSGgGaWl05Enl71LydJuwNwHloiKfjzoV9y+7vsLS0ffo
	+T4aIx6DtcSsWqhBV0KrUnYLWCOFw8COWghwgsdMlyjhmF9el/XGi7/Ag7hzGk3ryLa+h6Ho/Cb
	23Hx50GT0rjQ95dN1LdzS2d58zx+RjxKkievJFK0W4Q0o2Cxel9gJU8rl/nFXjjOt7QALPhXCK6
	9Do05rMbaDkKezvrM094wZ/gCQAuTGGTxUaFmqUjXdV9gAYEG367ot+3AyRIB21bAIaUqiR5eij
	KcntjTkeP1sZ/07V8hSSG8XEla2VPSUYp3UZlSHdH9gQf85ABN18cwB/ha+vwltHoIAPqQzUyA
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828851cf.73.1797420300597;
        Wed, 16 Dec 2026 03:25:00 -0800 (PST)
X-Received: by 2002:a05:622a:17cb:b0:535:70b4:3f83 with SMTP id d75a77b69052e-5603dd1d417mr35828511cf.73.1797420299936;
        Wed, 16 Dec 2026 03:24:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df374c7esm5795991fa.38.2026.12.16.03.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:24:58 -0800 (PST)
Date: Wed, 16 Dec 2026 13:24:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
Message-ID: <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX/cSH2yzZeTsS
 F4+xieepekWj0HK64XcqZs3lg1folBY/D9OpqNe6bz79l9UsQ8tlcQp2h4fSwf1nWIBjyGvPwWU
 /JmzK3qBkLT2J0IstND2WYwVRTM3JQUzG38kWPHc5Fage+82kKORKKPDumz7/+KLa77yaJpu80W
 UKAhjEVm2rrX5f2uye8y3YqEm3gH4pJpIoIGXMi4emeAZNzMgu3pavxsqd9VcUV4XjTFngABekP
 KS9RmkwZnBUIOzlK+WOTY6tMv5W/HJ5uEeC7vpgf6ozMFqNoPJDqSNnqrmB+oCw0BrDC7xB1z9o
 +Eo8jar06L+XVaXQv5J4wKfBJtcjUdg8ZAy0eI4q5m6KAFCDEuC+TEYaulTSGDnnnV4k5QmPhX3
 wex2S0e1QGRFwkqKENIKC/lpoJ6qNw3l68ZBTeM2zPZa0WVIgCFPP6YxzcG2eAqpsAC+Hs0EHwc
 MYf3jIg1L8WbPtytxfA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22750d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=WnQ_bxl267RmYzO9YWkA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX8usGgyfpQSiR
 OPLt8kumNwhPONGkHIRF7aKl6qczN8lzPbrvfBHplOPQsbdf8NYUueHhu8cb5PEuNnZPkxHgn01
 WNctH74oeCyz3wKD7A5dP+szfPtEjSs=
X-Proofpoint-ORIG-GUID: 4ef5ColYvNCw1uryhtEFhQHbuwun4w33
X-Proofpoint-GUID: 4ef5ColYvNCw1uryhtEFhQHbuwun4w33
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_032502_626484_3D38FBED 
X-CRM114-Status: GOOD (  29.94  )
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

On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> > On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> > > The GPU on MSM8974 has never been usable upstream because its IOMMU
> > > cannot be driven: unlike the MSM8916-style instances this driver
> > > supports, where the secure world owns the SMMU global register space
> > > and the OS programs just the context banks after a restore_sec_cfg SCM
> > > call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> > > up its stream mapping, so attaching a domain leaves every transaction
> > > unmatched and the GPU faults on its first memory access. Verified on
> > > the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> > > secured instances, while the GPU instance exposes its ID registers to
> > > the OS (IDR0 0x78034404 / IDR1 0x10000003).
> > > 
> > > Add a non-secure programming mode, derived from the downstream
> > > msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> > > program the global space at runtime resume instead of calling into TZ:
> > > clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> > > SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> > > downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> > > fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> > > the downstream terminate model). The stream ID map is per-instance
> > > configuration data since it is not discoverable from the hardware; the
> > > SMR index allocation keeps ASID == context bank index, which this
> > > hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> > > msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> > > requests to the L2 slave port, as the downstream driver does for every
> > > context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> > > driver never needed to touch it before.
> > 
> > At this point, would it make more sense to retrofit this atop
> > arm-smmu-qcom.c given all of the differences vs 8916?
> 
> I'll take a look.

I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
depending on the firmware. But, I guess, if we ever get to that point,
we can let the board select the "hardware" compat string.

-- 
With best wishes
Dmitry

