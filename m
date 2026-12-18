Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B04606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3f64fbxF;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kVzlS0d5;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W7xxLn5q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=3f64fbxFk8ym8X
	xpQodtKZgWHN6Iudko6D1VL7niLhQ3DasXT0pqxSfgomis+aS0CeIIX5yFQb5TQtJUy5wyqc7YjWE
	ZkfoAZgUuycx385VXUMrutRpUwBS9i7DWtdn8VGxkcGoduNBFjVKLr/cdfmB8c8urEib6aIALgSuI
	M1ARk8u/ueV2Uk+G7GwqVEb497lSexjDY/yE/Su5Hr4mw0+TsjUhFByFP5iyZ+DALuegT0E9Qu4jn
	kWXmGOkgIRgxBJdBhqvDKrQVQfp7caUOG2t8e2+aloXbKnY8Ise/EtlngjTHxekTgEOoBecn+VRcT
	lPDNLMF2weRBhUmCgSsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUpg-00000001x6u-32A4;
	Fri, 18 Dec 2026 10:05:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUpH-00000001x0f-42VV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:04:43 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QBvV1837228
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:04:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=; b=kVzlS0d5xpkHeZ/R
	iwTbLTcc+aQtopR8P5RgNVjTUW9edBPpsBHy9ulxq0+0hQ8N7RBZQXsygA49LJHi
	ePbnqqDOtks1ESOKLzTIcNES9Mz7B7FMwuVfoXa02KbqZVFWeltTjB+h8Hv35x1x
	DL97JZrF82qwLKUmSSBpsHLSc6EyRxVlOus58m6+gc2onQdo/9M3m/z7Q+IvVv2g
	CGSgVQ6GNSUj3agrzdJ0yJssPThREKrbphSSVU/LunW/b1R1EBJClcdNXMIEyzhV
	5gV5KbQo6XCiPft33O4R+XFvOpliru9mk0sty1OPlheYaR6PcTnC3WaIcJoUbBKK
	h7CJOQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a21mh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:04:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so3619641cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588274; x=1798193074; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=W7xxLn5qWabKlggcY4WSrpa1CorwhraZNIsypHr6X3Qt1piBBslUGfK6/EnnEiYpcW
         0bCQN/gEEiId/hcspRnePApB8XGjukoEpQ8aVxVeVgE5/TxwJAy9xoRh+ghLX12WkYi9
         kexBXHgKdBvOPX/11xfItwXsmtIzHhEtsp6Fn9AtajTQw2FBBE/0yartOjGd/0NR3O9S
         whWl1OzxVMSrMQvJnQ5vOjzAuFq79L+7yrB3ok3KkIyQ5DjLOMOk9llDDQZVrSgwuEvn
         hi9llNdXv9KV0GEvOWtbulZTlejsQiBTQi1DfOBMsliQD7QO36DVhoXaN6VWL4fjIVg7
         tVrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588274; x=1798193074;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LF5LcW1J2WM8tuC+XTTGGEu6lKbapLaFzbw0gD8VwA=;
        b=haRFhyJBTq/S9z634qhae/Mbc2e0rPLjOTLzhw62ZTkqXB/dJTWULDZX0CqndAFmjZ
         qsewxsFDcQNaQwXRARX+LFQREikSCNJp3LvEBniiBCUCEjBYie+6xggRy9QdTbljwaYq
         hsQopRS+RgB5ZykTqB5qUGxdhpI4RmTGFEmPrjuCnYKZChbbg0dRHpheqDHchGzmd6Ef
         BM2CCEabonZflY7q20Su3vJJgD1N5wZwNXg5cfgfYdUxC44DIIBu65CMkQobCSfSaCtt
         kh479nP2fBB0GMbsrSCATc1dK3WDXUm/z1ZbIjD/ru3VAKuzipB+/UiZSL2SLQRE9Ove
         pODA==
X-Forwarded-Encrypted: i=1; AL+hErGqE8ylXeW2j+jhg11MZUC0OLeCJvx1Tx3ullRDyTe8UtGNG5o+4AnnNBYrqfQhpcwU8juu1bArOMqFOLzq3M6w@lists.infradead.org
X-Gm-Message-State: AB4q+uGj7SV8wmTahLIsa9hvU8v6YySHAoMbPWvGqj5V9ANbb5EtXv3F
	q1Bt70ftw3DdHwdhCn++cnOaCO1pjJwUXmcG5xcPmISfjV+8IhrisNB3og3/iQ2Q/NBj+GWO6Hx
	k27iWiwQzsO95SLzzzmhBqD3jEiEr8m+IBPCePhcwbepaZF2A82BPAWVoiFZSNz3cgcf2q1+nBu
	c4tw==
X-Gm-Gg: AZFdTZfrFpNBP9o0MRTHcrKbzGp9nVaHm73Z8L6U/jE9u6lPZyR13KZvmqFXjbK0iYy
	btCsdcasLhC0QGim505B7OLbcAOV8PZlx6fC0fwvX+X4ZnpvCaW+KmWN0U6+JUnF5xCccDZSd0D
	tSyfgJIjSLUJyfrQe8dqkKWVIyKfFinSiWsruNSsMBYlY6qHF04Z6D2YSb4LF4i9g0KqXL6LL3i
	xugX30j09t+Uza3CLHuWcWTNebpMbSmFD+MY9xGKxnmcFF7fZvaMuaOWpmiaF6xIm939xSDJ5Ce
	ad9cB3AbaLUdigT4VymEpf4XoIHM9BXYzMboD6Iv6QULqVbxhddvxoC3RxQAbzmYUB40WvRQSi2
	USgwyxLnl5Wi91IywQtR7s8ncOmbZOxrif/urBKKbXkjfdFYT6qDrjZt/J1qeBPN7kCNkJUT4ga
	3KDQG7KA==
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75477021cf.2.1797588274408;
        Fri, 18 Dec 2026 02:04:34 -0800 (PST)
X-Received: by 2002:a05:622a:a8c2:20b0:560:32a4:1c46 with SMTP id d75a77b69052e-5605087e26bmr75476131cf.2.1797588273546;
        Fri, 18 Dec 2026 02:04:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56ff1c7e6dsm28274566b.76.2026.12.18.02.04.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:04:32 -0800 (PST)
Message-ID: <9371d52b-7c2b-4326-8e49-33241de258c8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:04:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b250533 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=rbNGVt9Aom05c9ncFicA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1Ndug/8TesQu
 9uuxeJUcAtjfAyv46iAYKHYkeiWwJ0WVgVMQ7JWAwpqvPAJb//HEL46wG9ieYjaiRh4GWPSDCJ+
 pNNyz4PQdGcjVzB02+ICFI9Z68qnYotlJuen8XlTdaMdAApZKCcOSIzHoyVVcp9CC9HWwk9msuv
 aQeUgKPtTPPBS8HlC7NgmtKynZ5gk6+0an3gj43tKZ0OVCRA3jC3ZHeVdoNlFa1U892MAXGSZvs
 vcZZ+Nd+4yphBFcuwOhbLu9DOEcGPjoNmvzMD6OQ2oJuuD9EKOJ8WLC8JUlWTjrDpnJRG6+QeT0
 DCav9Vgs9ZfvEshN7lMK5ORS21Zmbd9vlp7kaNMx1X8GfXOwWtodVZIyzhrwnkHd2y1j1Iu7Bky
 9alndI93K+EAoKlIj1nWlm02gioTiHBHnWnDT+/aHeI6zyEVLDE/49RIzEFu5vZdt2bOY2Bphqs
 XaNEB+WWpncnRmUhhFQ==
X-Proofpoint-ORIG-GUID: MFxHehZE37UAC0jjTTAQCQ0cjMguOydV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+HeoycgM127q
 JV6NKcgD79KIIohrsrxiStG0UomtvBoo4PINS/eZSMTJCtHom4r0kk5teQLfur8HLcm8PIVgLUT
 WXZGaDQ+ElOFfmcyNZoMkRaQFNvMMrY=
X-Proofpoint-GUID: MFxHehZE37UAC0jjTTAQCQ0cjMguOydV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020436_017681_F008B102 
X-CRM114-Status: GOOD (  13.24  )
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

[...]

> +		remoteproc_slpi: remoteproc@5c00000 {
> +			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
> +			reg = <0x0 0x05c00000 0x0 0x4000>;

sz=0x4040

> +
> +			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
> +					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
> +			interrupt-names = "wdog", "fatal", "ready",
> +					  "handover", "stop-ack";

One a line would be best

[...]

> +				fastrpc {
> +					compatible = "qcom,fastrpc";
> +					qcom,glink-channels = "fastrpcglink-apps-dsp";
> +					label = "sdsp";
> +					qcom,non-secure-domain;

Do we need this? Or could the driver use some adjustments?

Konrad

