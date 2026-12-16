Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E21606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g9FXJqqq;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cHMNz0pZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=; b=g9FXJqqq6PQZ4E
	Lc9qX8h33Vo7S3bQ6oP2vuwK6pU3gUbB0CJMvd3H1V0dQ/EukO9cBILlF7KucjGPCyZu5RMnbr/PR
	/OImN6dkn90IowAO0B/dqZN2qrCWE1hKB5bvfLcjc41/ASWnBtpBBROSwIsKbwdwcklduXHwxsj8D
	iMGgyLOIgp4wbvXakjL5vDfuwZT3YlbjymxZuhhTPfEzd15IOXEnz11kc9VS5Onmpg2XDWNSRHcKG
	esxNqoSciB5Bvai1Ozh2W6mrmHUx86ScnapsVIC3n5+bp7sd0aOtLfOhOmMPkdB+TKRHEtbNe+YL7
	ZOSlTnIuOhOTx0jsT81Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldm-0000000DCML-0X5w;
	Wed, 16 Dec 2026 09:49:42 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldb-0000000DCIB-3343
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:49:32 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHx63827995
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=; b=TReiu6zxbwu3HANm
	uJe3gnyIowJiotRUsGpzzCHAq86S0paAe8V1lEvVAEfUTCQ5m3IdYHktfH4TSBps
	KYB/kgmO5ofcMFybLgdHdXIpApNoNd3TtzXGH45wiAbcBm1rrkrfD5ZLPA95fOvN
	kxLWPAChPPuJFBesWlxE7W6yugwT+Cc6s4cx1qdTBsOefQRPtmxY6thg3GGjBNLT
	3BQ/Bw3xW5p2b77dk3cksccLB3IERFoICO1me0y7sH0DieSIlV5tYc9EoCekpdWc
	v2410YtAJ3PR47JxHgecfK/DPXXLreSnKEB7Y3+KBB4WMCON150HV3qfu0vqavHr
	JIcyuA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f38ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:49:31 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-550b1b21674so3008081cf.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414570; x=1798019370; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=cHMNz0pZ01rHW7j6evyPrhDim/gNbxOcS3bNPToBqTVMvdLNB8BX24/LJf2bYPqNTc
         rl2JslrEKaF6wZCCjSJgqYB0uzTIvBZQAynCTj4bKa2CYbh7dPWsZh0AkmbF18DA3NB7
         SHPLqb2oxau+4mM19mW8cE0WuL3DZ6MfIKQjHWE9XTpib8+IDPLvc+mzaJy/mZYtfLPG
         flnR6Sa8TQJtkW23ZJi/61+XDjiWTvVwT+Zrljrk+LcFK/b4cKgvsZjKHIlxCM7X6k+F
         HtHkYyDbNcSGhV9yjC8sLrS3Q/oLyvyGt/NEOnLT1o3vxpz/X0vrPVuVkTRQHPOl9n6e
         UuKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414570; x=1798019370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=g2pnCUpmjyzm1d4Wk2ugggUcBujPi7hAIWuCdc8+nngdC0jtv5PfobWZoekAvogWuh
         KT2Hj08M9DjgCSZWCCyXji7zUlL4ybvGLhA2GtYs8zKs/1lp6obc7VSdziWQElv1x561
         QCBvgMKW2QIr/5HkeQDhNITjo2q14Amk7BEw2W20jyWd6G9tmeKTMxzaGoXSW3FS9LAT
         AVp8p1eU9rAjYmjoJGQ86ZFGIz5xEzjcyS6myM3WkZ4lwUE5wpAjRliPgX5GEFCqJ7nf
         fGhkeuaRAF05EUd12ym5KuSXmhbWThZzWBFZV7Yw4scJawhA+Q0DZDyJbPxquZha0IBJ
         imSA==
X-Forwarded-Encrypted: i=1; AL+hErHFNizrwHeO1MkPUE3dUTZ6oD+j0Z0k/7vcqztkcA5c7PwMlUZ51P31r86CNB6AzMJEnsIS6wQp70Gb53x7NZUX@lists.infradead.org
X-Gm-Message-State: AB4q+uGwhCNGSD6NezvZMSu0GLXe0okgyqESEEv2lYDcZ8rRZ2t7AMkg
	t5uFNEJGkblWoB4M0Uo/CtNomQ1xZCywnYMADrx0YKSbjEtPqXQ2krp1X9dLpPNBgu8U2jvyBU8
	GkGjwmYR63j7Yi3NsXhf5bPORJ5OZfX3irMiX1H6B4QO/PJDofu6n1ETM90qypHGljo+jspZf7z
	eZuA==
X-Gm-Gg: AZFdTZfPS6a7LLbnzEN4E7RU6dFzlneR/zFcjnpnxtd1vimvHa7tExOHIh+bIM3IQ9w
	VKNqj6tH8dPKjoqcEDh1PdBgiDTgi/5gDMyPsefIKyUS0c0WAdrHInibX26XBcxSojbpNgSo3X1
	7eXCUMXHmIMBbzUaYRklgs1DOUbjuGsR2mx7w0raDcOi7bGZH1/riocVEPwffRqoT2Yv1eg+8Ib
	zx7P+X48ouP3gwI8v8v6lTcvW+OgrhsAFn3/I5llNlc5y+jH/6iipN5jfZQMSybO+dMNb/53dyu
	gX7m4yjY1nWalxTPSuBDHUYDvyu1/xKgY1Mr6rVUOAUkiWePUc8o2S7YJx5eW0BtYlrb4c2y++6
	KU2HFXWOJkzq6Iah+yAKdv43+t2MLzkXgy8zG3twZrV4bnvNkdlmM25aVOpRw0Pv6xkxEMEC0gX
	jYeF0eKg==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548901cf.3.1797414570018;
        Wed, 16 Dec 2026 01:49:30 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548401cf.3.1797414569506;
        Wed, 16 Dec 2026 01:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm62425066b.47.2026.12.16.01.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:49:28 -0800 (PST)
Message-ID: <ef475eaf-7ee9-417f-85e9-902aa7f60c3a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:49:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: iBGCmTggV8RUA8mvvLWXgR24ipNjdnvg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX+CZGaQ+MkJYu
 poa99imbSI9Vfhid6MxX+Cyi7m6aVqx+8ioXExchv7T/fk033Tla8fPp+6ny+5RqNRuXcg4vkMW
 hKni1cL6cUEjNM49LhLhyycoaW0ABriW8FvCUMMBpt8WN9IWD9jskfU44JZ+g2LS6ms8efrcPod
 UTWKinQPvMVwCx+wia3FrnXDuBVPWdgGLsSNJh6LyfIRIuhtbxBIF1/sx27YgsAukxYChEsRJ/7
 0H42xSi/51hVe9DE6GTt/Ol2Xc0lJiqEkbZUuVcqQdC6d4e3CN32OMfjLLstGl3aEEwvKTELT+H
 Oz2zdTW26p5PMayTUqw49suHol/G9DylpTKbBkg8Aou5btNRajQQ68D3/ZuqoJ4EyYjlgcI8vEp
 WZ+IXLKmsN4ce0DdsMmxWJPUk1/MiphO27Sje2PMcgJ3sSMP4SAqrMxTAoFLGTNg9ji4JgbKTzJ
 OLiliq0P7tHHA17tZpA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX3/gmk5QRC0to
 czdBj4Y2Jb+oVi7qv2Ju/otyUwx0PUSSBAFeL5KLmPMdwvbfZXhS6Usl+Ec7WNAwEBi5y3CRY0L
 cu9FA9itRVaH5Q+9v/Ymq1SansBiUDE=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225eab cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=gD8edJ-M6nVBg6rRyhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: iBGCmTggV8RUA8mvvLWXgR24ipNjdnvg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014931_775013_826F3546 
X-CRM114-Status: GOOD (  21.32  )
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

On 12/16/26 10:33 AM, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>>
>>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> [...]
>>
>>
>>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>>> for this platform lately :(
>>>>
>>>> Quick self-update: tried with this diff that I made a while ago and it
>>>> works much much better! When starting up kmscube there's still a hang
>>>> but after it works.
>>>
>>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
>>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>>> that's the parent) is what's making it work (with that initial hang, but
>>> still)!
>>>
>>> Dmitry, any clue what a proper fix would be?
>>
>> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Can you enable pm tracing? Maybe something silently drops the vote
when it shouldn't be..

Konrad

