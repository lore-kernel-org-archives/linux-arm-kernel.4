Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cBUPMCuQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ov6Jn8u6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=cBUPMCuQ5OIUsK
	vXhDHL9EGmCjxQGqYJjao5s+hlAn+K8KCE6mow+Kgl0lxJUqsqrncc7BMQn5mxDkd7oULmVEJIqzr
	MoOLvWCSolBg0ORcBXLQMUQ2n1BSINnHad9STOLyDPNJd4lKvGCOo0kbB8PTd0G9jIqeNDT1cxnC7
	lpjLAGTiFU0DJukpHhK55humk7+eKicGq8bIfhl0u7mTL4bLnzAMyaQmYpbna/0teiyJcHNeKGhqM
	YkMy+1oF1VV5l7ZSDg3tcHrUov4OdxcE+D3T6u0x94yTTqsKFLEvdu72PIkHI47buaB+0SwxbXBtV
	ULqu0E1YoBgY0N1M1WIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI39-0000000Cpvo-13rA;
	Wed, 23 Dec 2026 08:50:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI37-0000000CpvQ-2zgr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:50:18 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qZHX1631470
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=GVKqwGIeZIOrUg91
	GBooDWkRFZcVl0Qyp4SV0J2Lsork+i46iKw4gXTrkCTYjkVF//Rr8NH3O3SPMgei
	shrAyimu3FEPQ0iMsT1O/NrwU6IS/ntBPOX/asHN5yZjJ5Ss0f5wlK0inpMVxG1i
	V7ZWs/xbJ01kyQj2+0WlbFoPGAmek5082wsBF0Xvr2MF6npkRJtgAc6uZGiawsTA
	SSBiQAGmXJ3/OosDSoMEe+Q+mX9joHlFd74Wf49bQIE1QRrCamp/OkT4+SDuVTX3
	k3m/IXEuxU1W5ZnOxg2hlGZTcTvPQk+pOTOmiO4vIt9jniZcZ9LNdYe6YK+mSf0E
	5qfUJA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb3ac2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 08:50:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bba327a527so2326179a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 00:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015815; x=1798620615; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=Ov6Jn8u6BDfky/Jn1h4fihfF1W/fcp0oeD2TB1dERytPUdhPMgnXTrnPRJ4DpKPfYA
         znMd6vIagpaqPXnleXzNlCfSnxOsxLJl/E+6+pzp6bQupZkw7RoZa4eYz3dHWyICY2y+
         AuWOMBVIsAs9YA7HChufJ+HQ646pvk6RUW2UAkbpqu9BzP5/HYe5M0xaJqssV4FX/6HT
         DlgzAV3gyGpltOYsPl95Orb0rjTbsoMt4w1uXm0wORo529Sv0ww0Hmq0jXVMMfYrQxye
         a53nrpapdZPDAZ1Mm+JYdLI+rFfaj1gxjUjYEZzartTDCCVFhqr2PRQCjH84RUXRIWdA
         SeVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015815; x=1798620615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=QqTh+BG29vqlSuD+9W1VWvxnCr/nZ3swEs9tVsNSzEW3KTdHoB04YkWiM/Bhd7O9bs
         Fh1oqUsM2E4RwmtrNIzwWsYY3y72ccrU+6NtV8F+FgoKOqP930ktGc3Ei1myJvVCUEPe
         nFMp8gGdsQfGPNVR1/nCQtvSssqu+x6yPsqTVCv+Id5JQ0ihtBEUa0U2HxA0m8UAnKEb
         Tz7qGPQTKmrP+IHXjJjz9dZZktw8VtHa/GCRiBWT8vp7rXr/G/KHTv5AHLnjrlbV81Em
         xHLG+o5xm/xcBk+G4fgc63yrIbKYKIWSecRQR6iblD/homXFRyvTt0s/a0DCIOzCujNA
         uwUw==
X-Forwarded-Encrypted: i=1; AL+hErH1MyV0NoEGuRBYSU5gUf3KltQTzRoRHx4A3MbQz8pHFRpr9GNYcv8b0hpUTrTJSDYhFD8OvBJVYhRYCptU7HjK@lists.infradead.org
X-Gm-Message-State: AB4q+uFihXfLoVTQ0ylpq8u7UL+zLDbcDrgjx5oJckO9NiDIYqW0rdI1
	YAU161UIGCGlvcw9olevXA5cXMAgocFjnbtPUVWEF/cYxe5rdd9WnFk6mEhnbrgaB4dLaWdEMss
	zEJDYWZlx90fWVfl/K9iW2Ypd214Xub6jy/uHe/aySDudl0iSmLFfp6YvQ5uv+9/tSEuf1nFjqV
	u6FlnE+9VFeQ==
X-Gm-Gg: AZFdTZd6NmdNyUCQejFdzAkUeDDBijm+uObvXA7ubb52/Rn02UzhfUGMrfGcuaC+yGp
	61ZcrAZl1zbdH2kmvO2vzoofzO4h6znijaf2sIzvD+pvfTW5GBTqNjRWna0JDwdnpsp49iQUlXS
	o8ZH85uLquiVeM3/N9ZAVt43rvZEJJSu4+FYnFJ9kH40hGZaIJKYB4Wdjz1wsW/S6Juf/jR7Jfe
	Hg9b5d2UyprtxSokDG8bthx+XqdBZsv+3dZPQS1op8rSGjkdyK53NE2v9Qz9FZ2yrThua01IB2q
	hD/zXc0VJV0jaG2tXHGUzhJ9C5ZC/5dqrQbRwsGtchjbtT8E/ux43L/rP47DiE3Y2XAE/UvWMu1
	0rvDhyM4fmls98+y0vgjBQ/3q0u8AEh+8XBNctU0t4wnyXSgGYO7YVvmoRrz+jvOqC+V4Ja4YkM
	MhWXMRAU5nXy70dJHw3MM7ClksPe7JUgz45UXpr8oW
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265927a91.51.1798015814583;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265892a91.51.1798015814067;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
Received: from [10.133.33.204] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm5172258a91.13.2026.12.23.00.50.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:50:13 -0800 (PST)
Message-ID: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:50:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: S18BwqtLh1af2Aaw1SL7KSEVsU7MqZ_N
X-Proofpoint-ORIG-GUID: S18BwqtLh1af2Aaw1SL7KSEVsU7MqZ_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXz93Amzz0F2w+
 jCUUWr1j3jaXrSWF83pGwbQv+BoX175urlV1elYLvjBYKOYT4TKeM7ikgH2J+7Q26HaqhN4bwxE
 V3Wq7+hoISD4WsiJ2C8BUeZt5yYD90s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXy9aqVj2aatzX
 VO1WnfBnuaQf5Jcf3Gh8/TvcmFV75ANZDL3OR5LIO8st306+ESXuJakKtQPClmz5YhrhsV7MRO1
 d3J72yku9TSuYYH4L/26qS2IrLNkcCllvCU0KTOSDVxfXwaV5qVXwd164Si5TQ6HOSwZblhswEC
 h4jBtbpHtWt7Uv1FxM1Qlg2vPb55498SLcqUHTkUHAkiFH+dXeFjIMIhEDyS1GvfGkeF6KB7zLR
 oLRxlCXBp6xkjTsGs2d+s9bsyil8sRoGKT/yQzUnvN/zCFrn3OOPrlayQUaFh1mhdGO13dHILt6
 QVNUDEkULLFxVqkiKS9Mkg0h5GTkg6+2KDLqkBUaHGmqlrLoqm3587bxWX+8zvCvEiDQaQFhTr6
 JTPZ7wGJnMqxWs+Pt4QlWKY/3ucsRBkAvHYwfPGOZSgyW1G8k3pUMkdO4JmJcOhSxbwoX3cwp4I
 TKTBU2bDuJWR0zTaZkA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b8b47 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lmcUDJz8gdgzC2CIjksA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_005017_899697_5CCA52EE 
X-CRM114-Status: GOOD (  19.40  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> 
> Describe the IOMMU instances and point the GPU and the MDP at theirs.
> The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> qcom_iommu convention: ranges points at the context bank array
> (base + 0x8000) so that context node offsets equal the context bank
> indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> instance.
> 
> Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
>   1 file changed, 73 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index e405cf754c57..6b50782b22d6 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[...]

>   
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg = <0xfdb10000 0x10000>;
> +			#iommu-cells = <1>;
> +			#global-interrupts = <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;

Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't 
index 0 be SPI 240?

> +
> +			clocks = <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc OXILICX_GDSC>;
> +		};
> +
> +		venus_iommu: iommu@fdc84000 {
> +			compatible = "qcom,msm8974-venus-iommu";
> +			reg = <0xfdc84000 0x2600>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			#iommu-cells = <1>;
> +			ranges = <0 0xfdc8c000 0x3000>;
> +
> +			clocks = <&mmcc VENUS0_AHB_CLK>,
> +				 <&mmcc VENUS0_AXI_CLK>,
> +				 <&mmcc VENUS0_VCODEC0_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc VENUS0_GDSC>;
> +			qcom,iommu-secure-id = <0>;
> +
> +			/* VENUS_NS */
> +			iommu-ctx@0 {
> +				compatible = "qcom,msm-iommu-v1-ns";
> +				reg = <0x0 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			/* VENUS_FW */
> +			iommu-ctx@2000 {
> +				compatible = "qcom,msm-iommu-v1-sec";
> +				reg = <0x2000 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>   		sram@fdd00000 {
>   			compatible = "qcom,msm8974-ocmem";
>   			reg = <0xfdd00000 0x2000>,
> 

-- 
Best Regards,
Yijie


