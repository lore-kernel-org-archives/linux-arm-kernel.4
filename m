Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DC1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 10:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rYvrUjBZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gk1zfOxg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jy8rh+GU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=rYvrUjBZuMkZiQ
	BwS5aUB7Ag0xdx9TF+mVH91yCmOPuf1dcLr8VNJzEkYrfdUyFdTAfV8bsfVDJ21yDhO/ip2NU40f1
	VgFl7NXc+Y2C30kFhOR0do3SsN0yd+g/A4aGe/hwgA3HBAGiiPQbY81TxSVMD06ndBZQKZD57Qqy/
	7hCUSzgpwZUAgMNHeonI+Oierx/arXCc05Tx+KSbrRXfprsnB4uLqYqJgdmmVIF9ksT2LeljeUNZr
	WscQc9mqOtpxbY29vChpsbAYg0vvrAFpcT9ouShH3s3Ux1vlJsI2hlM5p6kQvyJz4nLfzQaOnfpln
	qg0hTjwdFuaJxsC4N4gw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUrk-00000001xux-3C02;
	Fri, 18 Dec 2026 10:07:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUqz-00000001xXN-46aU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 10:06:29 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsdG1844289
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:06:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=; b=Gk1zfOxgAPj9cRBO
	OfW2R5mIOhQDTxkEH/13rxVAfCZlZKtLPDUeIGc7nUerCeSkSPypqggJqqYTLTFf
	Bru/rLnFFIatkf6yi+Z1tXsbY0x1B1P+yUepOJfVC1n5z5EHYwTTAH9WwNyvPVbx
	q7Hi+o+F/UYmakUIKABinYzVyIACGSow+S9GLA3/x0RTwgiGSwuvdT7oO0qp1KNR
	XYLzVvQ5CBrVe+AT771scYR9yZIXQ4rvGh7vCobhtk1uTLUmVdpc5WaF45MKWUvP
	NG2b5zUOrcMlTFEagwspKPn3HIgIAQjwNSbbh0+iyLA7K+6K7PJPxdePRmIK5WMK
	dOzC/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0wxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 10:06:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b08c7a969so47804485a.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 02:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588380; x=1798193180; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=Jy8rh+GUhziLGPkIEThoz6a2tmGZ9uPHmJBMYCSgHpHqbHc726Jm1JqG6VjTouohEK
         U5v5UGZzjc417j+1AP2bMvg3HiuAskEYVD8lhkEh86Bcqvv6Hpady1WwpL8ziY2GLH8u
         S4E2MCNNU7XnlJKgxbFyvDfUhrHEiZZu0+SIeIIoYRbaetI+0Utm/Jdgxiyjux/QgMBX
         jG6TUQBYyg43PJWvtFWLmn55Tt0qGCS6xILPqA0+WiJjm7nwFUb29O9g7VzmVXDztmOM
         KlUm71MHwZGGjflfyt+Fq7dJz3FwO/eKfpYBHV3ByOQcPo5wPFtfS0m1Wp1g5p6lw3fa
         OPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588380; x=1798193180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfJcdh4Q2cRVBGm4mLrpxxFXTuzcF2FSJb3aCFZ8Lfc=;
        b=Zky6mlh2GiddJbiTBfG7hod1ENLcM4xsbrPpDP8aRFOykMxqVn+UR3UVbsTwH2ZoGS
         l4IuiVif6rAEoVd7LyRrP6bNfM/zU3rDPC1NVqFe6bptREqJIyXp0fgfkiQ/UFERc9+w
         CDomJfDEQ0NtGc+lK6alCwE5gs2jTiO/z69WtGaoqikkoHUWgpMz/M+sjp9t7DtUtaTs
         fYNcm7diZ1H/oceySZeqZoiV+ICyRs9xhgEbp+GX/yiUindsn9aLN3V8yZzOv4CRClPr
         +n4IEJ3xJZE6znovZBw6R8SuzPStOh6bcBboIjbuCOVLM5/Xn3O2zt1TaMamSmyV8VOT
         rCZg==
X-Forwarded-Encrypted: i=1; AL+hErE4aD1ZSn26QidwUAXuR44KAG3g7V6y4MxD+g/dQdcQNoIwPSTeprZ9ISP6XbQRWJs++T74kkf2ZA5Fzdd5ZotW@lists.infradead.org
X-Gm-Message-State: AB4q+uHZbmKg3l4ZnpnaVcPqNNL97HSzaOXr7c5vZSY6QQoV4W7ha0LP
	0y92qR4zQfVjDjIhjLhDuE5u7SfoFWerU9jf8lhzqUbsDRVGnwYTEeidolHCx5XWFhLwr2doNNo
	LOZMbiI4EJcWW34UuAK+zy4PiZRQKw005Sn6Zi9+61hOjJcGYHcXUMoKnBrY+ACc9CeHJtzT5JX
	/7dw==
X-Gm-Gg: AZFdTZfNAc+uVEqjABvzASMeaGvfi8ZNR2SfM94uUdVUIZhSxDqCOITtPnaO0wv1YKf
	YCF4O9yJ7AXnYx2DaIS0xvTF+HkDsRl50DglvGBmAgRodR6mOJc0/1GsEq2C4/zlM6LTW2qwNgp
	s8PzOBuSvuB2bDRnSH53er2fROFLSZhENmz5Op1vM0iumZD0ZhdCqK63ooUSZp9yzs6q81hx5EG
	TIMk2H8jqpAe95z1S/9Y/WAC9JlVMTRLDsafDWiX3R0FgtijPnXBBa7RevOjTK8R4Trcq6HAyt+
	FFnMOQfYj9IQ4jeyHBcJ50r56lLi9NbVjJqTH4umO8Svzns/jMYfSWKdnWpklSXUf1UOjdPZZbr
	cCuqpVqMibzQT8koVtiX/qEabvClTORJ4aWZ3n+ewtvKy07PyiqSUsgJ/v7tN4afY+q+QpXWsWz
	YDBkgDnQ==
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781556785a.5.1797588379776;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
X-Received: by 2002:a05:620a:a196:10b0:94e:6396:45 with SMTP id af79cd13be357-94f12f8619cmr781553085a.5.1797588379266;
        Fri, 18 Dec 2026 02:06:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm251622666b.48.2026.12.18.02.06.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:18 -0800 (PST)
Message-ID: <5fcefaa9-a2da-4f6b-8121-4db7704099ed@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5k6Pf-CUP67Czew3ucquYbQhtYXJyc_J
X-Proofpoint-ORIG-GUID: 5k6Pf-CUP67Czew3ucquYbQhtYXJyc_J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXwK8/HJLlrxeZ
 y4MZIoqVxwALY3+wVBnF3QTodxKffRj8Ko5E8Wj19YY1ZaHDVVCheidalDrqVoT4BaKaR4Uk7CI
 DMXenNXx6cJK+MX1B5hA83jIcq2R24OY2v578sLeAbmVHi1eTuF16Ncw3qf+n4KfCaObGey3TZY
 wo7VqNhh4S2LMzRFUiO0nfDR+cVKBtx1dsvBMaNnC8MQ9TignT0CnhXdmUwc7Jgav7GUdPmJadT
 15uQRBAbKeX7y5rEwEgY/AhfKtIWhO9FNYNzXOL3Zi8yBzScdy9Z2bVyLzkIzyrfEqbNUzQOW5I
 3zb0jWrk9ggUvRPrliOkHqsdg3cNm+Xn1ugc8XSzPcQV1OWrt05MBhopysRQfqufqkear1X8F/2
 2X8ZgLda6bSz+6JAfENU84mdagTvEUBG4Riy/DY+GfPMaszsG3zZpHqqXJKhyw9/9u+oSJUmibL
 pdrAPJXBculghR4tc6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX4YgPsQyfPmJZ
 QBhKjS2jOcMKRSEX8H9KKBKOiJZX/HHb5FagkzzgOyW6w+ZEh2qkxcGKP0wjKVX2YMKzJnjZEN1
 IyXb4hSd9Cbb0gGo7zcKR2SBkXykNs0=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25059c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=V3JOME3gzvYMhgVGtCQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020622_190315_17DB9A11 
X-CRM114-Status: GOOD (  16.76  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> index 2311c5fb44e4..d6c09e351d4a 100644
> --- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
> @@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
>  			no-map;
>  		};
>  
> +		slpi_mem: slpi-region@98c00000 {
> +			reg = <0x0 0x98c00000 0x0 0x1400000>;

The reference memory map suggests base=0x9730_0000 size=20MiB

But since you say it's relocatable, can we just make it dynamically
allocated?

Konrad

