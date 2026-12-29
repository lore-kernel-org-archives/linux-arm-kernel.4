Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BF4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 18:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yOQiaie9;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YSAMHeDY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSQs3/54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=yOQiaie9m0+v9QSx6J7vvOYuIK
	WVlDrJJ73sEiobetL45+ku/nXhb/wREhsPgIzv6+MWjHz2+FZX2ggthSy8fkhj3aZ5hKr1/Bg06MC
	ktZoPPrcOKfufMoKrYNkoIwKLc8ohTlZzF5+UF23YmLTqpFNjyz5+LArEOXHg4tRIl5NQITQ8XilE
	HhmTepjthILYuz+RUqcTO2sjyT50oKe+qaot2weEHMThOetMREngYLAz0WtMoB9X27ECBbjGKPlT8
	fEE/QtZ9KoqRCNiHqKtpitGbXuTvFKx4FXJ+ko+eR2tPCIXYTXHWve2BrEaQeRgEKmNYXu4YLI5Gx
	UFdACI+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicQ4-00000004S98-1VCe;
	Tue, 29 Dec 2026 18:59:36 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicQ1-00000004S8g-305S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 18:59:35 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGC4K03642454
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 18:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=; b=YSAMHeDYyN1F/dnK
	NJIxAa2pY2WqnIAUSsZoKg5wS+YPzAnRCUUL1xeFllbJkFk9kh2qgyEFJ1omF3y8
	VSicHODU+3zO+8LxgLlHEc8CHckKW5bRReyF/cN+p7YfhsF9HLwvvVs5TEAABkhI
	7bE0ygmtty7yAzV8YCRYmmcwhFBZa1X0ZIylowN9w6XauSmIq+gLZXNSE+PW6F4p
	lYw9BxnoxwpaekABSxU3xJm5FDKl5joB5pXIDan/uGeqwT7Wjb5QXjGzYOBRa850
	R+b3gh9UUPbaub89uhoo/2iOByPZmJwfGljKR75cBIycdUh5BYklgkq8BhoebCZM
	UHz+KQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn57c9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 18:59:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso977591485a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 10:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570771; x=1799175571; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=QSQs3/54O2VUUR3XfINrABTEucwyog8Z6DLbXjcJpyjbAPL9j5HYWjrU+30IZDOHYx
         MqcKizebIcWUZoQz3zyDBfbDOwMLjJByJaIzv2Y2yTJGQ8NyfMedamnxqADqDQ6CgUms
         QrrdaGSJcM7iJ7XRGb7jbMuEjs8thK8ntEhgNctlr05Otl9mkdi+feAgXOVEHRX2SZEH
         O7vhWRIOM7fODcufEClDFQwzWwkbCb9JtA/cVUjIHoy+Mhb4BTu9cyBEq00mf28dK+ml
         Q2ILHpUyKTmTwwmg3i0btIVSLkBY2wQwWM+6+v0r/kuSU6awjDJ97ZPL5iwF29+JplKY
         DfyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570771; x=1799175571;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vDh0ffLD9U1J09wcvjNVXEPULhL7QWI7Ak8J/xxip04=;
        b=UsK46hXUDd0wbk5sYhHccA4KDRCnTPaYZwRWwOgsJ6PNQkB8g2+nZAeT9/U/tKUhFE
         m0MI118pp2SJ70gi557OO+Xjd8y4AvXTrtytXHYfB/yQ1AKsr7eA5IRjhtzJ6k98vtzT
         pckbx/11ySb+7fZ7+2ePM8BKW0PMMvLQoLkLQFLMRPSojFL7gRxWnJhIvz4fIwIY/QTc
         3Iij/FKxRvjYDsQBGOBoOUelNdoF+7TmrGfOUBOz/8gBZxxknodT+5C+Z/PKYyh3mymc
         Zqn+W8aoVjLIOE7TtAbdmGfyILGzEOgid2x0qyGf4KeYubdETy8z4/fQYlb3pF1tdygy
         IlWw==
X-Forwarded-Encrypted: i=1; AL+hErFH2YGM5uUsDFNqoWTOrYhfrMWrtrM+vZ35++/V0PAt+J3FmMIkAf+9X/BW5JnzV2OkLwzPT63lcIxhE74VD1K/@lists.infradead.org
X-Gm-Message-State: AB4q+uGwz2/+g1z42rjlfRJt6b5qXitgVP6Iz5NC5C9cZrH/WPJDNVXG
	sN9cqiWnCa+cbHWinf8OoTMiMTn4PvWTe91SWFjCiuf8VYVpwn7qjyTH9qwSNpNmVE52NV3YWGb
	J3822Rm2SvH334ol0SHGodmY0Bqxj1W6dTERulGbfxLObq66EAPExYmt4wCCPZ9Tj0s7FQgRSFn
	n9HIvY10+2h//E
X-Gm-Gg: AZFdTZfiACaQ4PntgKPP9lwYn+/afDf2F+74rnIpM7KCzwxVrllIN5RIPV38lKNP7ks
	Lmh91fK7S+09VllQDUYAuYJshJoZ+JGo8ABpzy5GBhztGZcL4aIT0jEXz0eS811nRjNrVxDqOX4
	GkYd3X8zBCpPUl/rRBurjIV8xD+0T3fYY1/5Exq4anm4VBqORv6xLVdoOTJ9XRsEpB9qr1ORcSy
	P4y2HhAHW0d6hIEiRdeQttN6wOyOKM5vwlxcGii9F8xW9i7OmZl85nZUNhfDG2kwm5f4eqMhsj4
	gdChC8UjhDGRXX2e+Fzfvc+uur3P9VdXT8jihRNxVhAe/Jdua1XuS/TH5RGNkxB3VPeUsZPJ7H1
	KSSCDBiTjw4eyu2JPL9vIalTB1mewY20g23MrzU0CzhcUYZYrRH7vZb9eLtf9SLdZ3776XRzcfF
	8jli9NSimValDLAg8ctImHmqKATLUX+TDSeMa/vW4/q3H2czduHqDm/Qb+IdjYELtJtYbh/RZe
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649073785a.20.1798570771164;
        Tue, 29 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88b7 with SMTP id af79cd13be357-95c5f1f8a41mr2649070085a.20.1798570770611;
        Tue, 29 Dec 2026 10:59:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1709533e87.15.2026.12.29.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:59:28 -0800 (PST)
Date: Tue, 29 Dec 2026 20:59:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yijie Yang <yijie.yang@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
Message-ID: <gyrskvh5zu45h3w7qdmdlkm5qjyv3osmgmrdknmbq6lwljhdt3@z37bk52my4b4>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
 <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
X-Proofpoint-GUID: D0-lKqII4i9GqnS990AkFuuN_sYqsGbF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX4EA/kbasszYX
 RDM/xLoTFNMYs+XRe6ArPoVwFfZn6QGPu9xR3FTbNfrAHZ1FPyliF5GyEt+Tf3uIm3J/Ny1/I0X
 PEMrkSeu62npZgPfTI8HxTkVuSN6dms=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b340313 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=YoQQDMMg8GFRObDApBQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: D0-lKqII4i9GqnS990AkFuuN_sYqsGbF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX2xD82SmE+vCH
 S7+o7JtgggpeZQQJtOZ/bDMqgYq4Cv8fY/EGkULA4ZZpk002zMeps1eXvYTXY+GzuGR2tBZD4AN
 OUC+vEJEgbffpgftGIUnKhE4Jlp5Cysrod+8D0KKnNhr9sVG/AFlbMPDaxNwsfGdPNm89+aMNZn
 ABdvPyYGl9qIA0n477UxBVL4ilIDrs0fawuk7E4oGAzIKjReM6TwWipYWMs6Im0kBjpOna4IohE
 XJieIo9NiVbIDBYDEkImyDE6b8f6/uMciRGrpijP92TIu2sBBIwseKFfmNMr/WgRG7Y+98ggUpu
 P83c0ABI3yrFxImoyPVrzfYwdxZK5WLeqS5BcavjV3tns4beWBP5TO+CnFl9ZbLp5W22p6d8k2l
 Cu4LqCcuquhCWPuRyAQjROV+pal0VMkdQORik6yGeUti2vwnUtXGTMePJoK+aLGWVZhbeK4reCs
 2Bras0Y1sQND6y+7tBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_105933_883037_13F6D7B7 
X-CRM114-Status: GOOD (  22.27  )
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

On Wed, Dec 23, 2026 at 04:50:06PM +0800, Yijie Yang wrote:
> 
> 
> On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> > Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> > IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> > 
> > Describe the IOMMU instances and point the GPU and the MDP at theirs.
> > The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> > qcom_iommu convention: ranges points at the context bank array
> > (base + 0x8000) so that context node offsets equal the context bank
> > indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> > instance.
> > 
> > Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
> >   1 file changed, 73 insertions(+), 1 deletion(-)
> > 
> > diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > index e405cf754c57..6b50782b22d6 100644
> > --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> > +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> 
> [...]
> 
> > +		gpu_iommu: iommu@fdb10000 {
> > +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> > +			reg = <0xfdb10000 0x10000>;
> > +			#iommu-cells = <1>;
> > +			#global-interrupts = <2>;
> > +			/* context faults are signalled on context interrupt 1 only */
> > +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> > +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;
> 
> Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't index
> 0 be SPI 240?

Yes! Thanks for catching. I'll correct it for the enxt revision.

-- 
With best wishes
Dmitry

