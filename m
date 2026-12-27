Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41E6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 05:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FVnJMb/z;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aBfWsHCZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkijFo+m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=; b=FVnJMb/zTTTCFlnTs38PBiBadt
	e83JrjszqG1duN12e2MQahpGmWe++VgkptUdCKqWUGG6SbGxINXfp8cK4WR60cgNVa8UmFs+0NT+x
	cKqQRshlnp2pOJXT2lMpuiyg/zuDFiETYsfsSV2lQdFJguUnosD1/2XhhCcD1JR0vZjuObJbbiCyV
	jkqKyV/p1+kcNLycj3LaMLGfVh/PSlAHfOz/dUn0GXkgHjAwxJ9thbGu2ibPZRB9brR3wfYmXebfP
	O2aAUZTSqcbKerFhEt81TCF6kD6uP82tTkTF4lcS+b/C+0XI1sF1a7DpVdooSEEbGZrq+j2ptryz8
	GnzrymAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgZH-00000000TNQ-0Sd0;
	Sun, 27 Dec 2026 05:13:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhgZE-00000000TMe-2aIb
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 05:13:13 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR4RFTt3358702
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:13:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kJeJO8WQohdTCLYgU4XsnloW
	lnYUDC9fzMwq4Zb1kIM=; b=aBfWsHCZr9g3D9Yftl2H7UzUOCczkISa+P+SWFhG
	3rf2NFrkdKDVx6h37LPG6TuJwmMUKTWpPaNgb5przsFk8roDp8c7CPP/epFBWgc9
	dswUWhsUR4MEcFTQhpEaQ4391G9Z/b09M4vVY2K51aY56eJdm53lhuQKUzd7gyl9
	P5FVk7bU1c1a3UITit9K4SwGkUmkbJ1E4JMVfHSMoLxFiYQ6oniILR6lomzgJN2g
	zbniuFIvqcvMty8TeaYp4b6nN/Y5a+MIzoWyYu1otScBjr4oDPMAn7ukySS3YZF+
	IDFCtk36NoPPam3lhohnhXpHfPm6NafQU8gcNiwl2ppWSA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0svk4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 05:13:12 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531f865af0so827301085a.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 21:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798348391; x=1798953191; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=VkijFo+mahLigGL/PrytE9v/sEucaEzYEHckRyiBrKS97H3kogNggLrzUWmV/3Hcy8
         gTKyySToaizwj5OqJsDfta0ecMdDoenUtM/CW6DoSQMWHkXBba1J2Yz/LkNXSEgq8HHQ
         0622xVMGaTHPJsmcb0LzvA1eK8NBFxiXRb0Tiz2CGhAu9X1NvoN6kfmyaU1uy55Kp6WZ
         VyX8iPUk9Lqzd4pKctNoouymk1QrZRvWkiAQBZ/89gEspQFaQqDMehpphi4wPpW6jw7P
         iAe76Foo3SaQWVmWiYh4LZF+MkcPoBeSE3vh6iyXFyYOeqTbYcwf61ePrN/XS18QjTi3
         Wlzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348391; x=1798953191;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kJeJO8WQohdTCLYgU4XsnloWlnYUDC9fzMwq4Zb1kIM=;
        b=jiYWa4pCKuppe3uomEuSilFg4wXyS47zgVd46nOVJbxUk7icGGl9bV/wNVCSU+ECLH
         wDFr/iB009UXjzq5EbFL63U8atibuI8aeqIcuRZzFTdxPvmLSlilXps+6N8Q8XLdmLq5
         dc/BI4iLtZWiTq+e2tgQLp7wqmXpCbkJJfGKeNoY8mOGB/nniN8nz1CXBUVI1898CiSD
         bl/G5DLMV9GoW9ThSdg+MGBkCW2MdjgCGlKoDINtVsTPlSgvQHFpD0l7hIfFdR1487+d
         DymR+aKY+9qVW/bdu2aKF/eSZAl/HU8KYmyUpHwfxr5CoiaXiDTnODF9zjeq8H2Q7WC/
         XS+w==
X-Forwarded-Encrypted: i=1; AL+hErFycvsKmdDi/ciejFvSFf2Bpe7ri/0/PP2alwaJy15pxyPpBeL4OJaJW91CcWKCq2iF4BFcF3udEHONatnQz1N3@lists.infradead.org
X-Gm-Message-State: AB4q+uHkqOvTicRrxCdkg5jHo/zc9d52K9+hyIMrTjCdOEd2RWtUruh2
	1rDMUbtg5zoQ3eTc4xqILV4wx7g7JdrACD2ok9chQErLgoFGPjMM/BKgDciak7txNLgzNg2RrjO
	9Bg/F0C9syeatA6fbRy8E1Ni4gs1oJo0zrbnbw9Cau5ee5UyCVX0a0LIw+f+yxlpe3biWIH+51v
	K6Pg==
X-Gm-Gg: AZFdTZenIeFrwY68bI/lVxU3v+AezpFmAskeiO5soxzRp6S7TuVo5nrTg4PoYZx7uzj
	KOTbdrtVPDXHyapGML3vsa+Gl1TnlCDkOD2YlS3iv/d2xatvwO7FVgTAbI4qCxtwFokCqKkSjvR
	wXvCs2+qOTYSQpqK7qygduqKXskm5FSXYK37BS+mVfJvx9yy4bsvjcC9JbGEHqMVhlJSs831SJh
	0ys1oTOz4slUX3JED/7aH7thk36SheipQyg3jaHT2v+ReQJHJpYuA9JVZHuk8ge8JqVilagTGrZ
	fABNPSZLAhaEOg38SVfy5jpFoCgWOnKHYPTwVOXIdMyunOHSX6pcLw5K366yr/uJy0PeIyRLpuZ
	3+kvarB50JHfxTxilfymrsSb70eSIOWK0i+sZkm4KJzMYNhPQeU4Rac5zyrLdw9S5eq1BNjCxd7
	ceXRkiCWzgu7jVg136w6px0P3EuhN4+VxNhJu1zN0k2RSegx4LmciKoRD6npC78017JZUxVuXL
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790388085a.82.1798348391120;
        Sat, 26 Dec 2026 21:13:11 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr2790382885a.82.1798348390204;
        Sat, 26 Dec 2026 21:13:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2f76e6403sm33234091fa.35.2026.12.26.21.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:13:09 -0800 (PST)
Date: Sun, 27 Dec 2026 07:13:05 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <5g256hazix3cs3wnewtq6gxv7a3aa5m3opjf77atfn62f2lu7m@tfx2md55bsqb>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
 <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b309e68 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=vo-6GfheqGZHjQ5e0B4A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX+AvrhXHcd6IM
 UZymk/38NzDsFysR3ya46WUscLNvHuQwt2Cr90jOyf6p4v5aZPmTNXn4OIoL4x5qOeaqHbDB622
 zlhhaLwSj4VhRrk8/u4jjBWxpQbpFyU7+n9baE0CIaJZf0CGaTVWpgsyWB/9uWYPONoWP6PQAsg
 BBrrRjLH/XXu4kwQicH2NbSXzwKJyIgBJs812gI622DbLsGWWeQAmc8gTJ16XVmPPCCULZz8/pP
 lLpbXiHVsi+vx/ZZNfpT30LigNQjPwqyEW/auyYdrouirRqQaIetnL2lBV2Lm7OyMG8LfNLC/Ob
 a+eAiS14vsELuJimM+r4Csrky4fSQ9loINyUZK0S5FSFr84XIjwfsYwT0UJqAGJ4UUaw0ci18jZ
 QPJb58X9O1mF1H5UA03frTqtaptQoPz7AI/Q/Rf3fftkoK14oF8mEcErpfTYPU1xn82W1Jxe5ps
 +0JQtQCq1IfPPckg1Vg==
X-Proofpoint-GUID: qlrR5zSifowSc0k2o6ddqyqI6nfsGJRU
X-Proofpoint-ORIG-GUID: qlrR5zSifowSc0k2o6ddqyqI6nfsGJRU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAyMCBTYWx0ZWRfX5e8pNnOeTt0i
 Su3PY0gmT+fMFG/IPVDcu7o1vu1CtSZq2XSq8L3b1vLSaxXPZlJ+6Ll5knQ0dC4aAfQwF3TSost
 R3sq7BX+isrf+oXKOJ2ZxiNG03m5F2M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270020
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_211312_657519_D30024CA 
X-CRM114-Status: GOOD (  23.32  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:06:15AM +0100, Konrad Dybcio wrote:
> On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> > Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> > is relocatable and the Windows packages only ask for a 20 MiB region
> > with 1 MiB alignment, so place it in the free space after the GPU
> > region.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
> >  1 file changed, 12 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > index 2311c5fb44e4..d6c09e351d4a 100644
> > --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> > @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
> >  			no-map;
> >  		};
> >  
> > +		slpi_mem: slpi-region@98c00000 {
> > +			reg = <0x0 0x98c00000 0x0 0x1400000>;
> 
> The reference memory map suggests base=0x9730_0000 size=20MiB
> 
> But since you say it's relocatable, can we just make it dynamically
> allocated?

I'll update the commit message. The image is relocatable, but TZ doesn't
seem to allow it to be relocated to other addresses.

-- 
With best wishes
Dmitry

