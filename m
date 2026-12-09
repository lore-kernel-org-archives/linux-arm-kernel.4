Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8A0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 01:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=njJa4KQN;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPqbLK4f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gAQOwmNs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=; b=njJa4KQNv+bCBV
	xUt/y936+dFYUHcpZKsBioZ21RQKYKtnzq26CSDk3a4rk6zDUawSOKm/igpvXMTHt1qk0qqDu4a9X
	RJVP1MxbH4e2n3b8ZDcQ/NX7qnoRKXDPMFPHwSFnhwSzMtJrVG16EGBNsbdkjgYYJL4dByYGAW1W6
	Q6gQMHybvv53qIMbvJ3F+kqf9Hmclp7mlleafC8PqxyXqYXbCJEfNUZS6gG4EJKO2N7uwMg43JFFT
	8CE5XbdTEHymqq/0aBDHnzsXqRRMt4IZiuePGyXvAb3cBb6hOW8rGlOYMfQSUQ327qrN8N8eptHR0
	1s9PSRAErYum1PMjLM4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6K9-0000000AfR7-3y9H;
	Wed, 09 Dec 2026 01:18:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb6Jv-0000000AfQG-3q2G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 01:18:23 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkF30403430
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 01:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=; b=RPqbLK4f+kvj35RG
	1cn+dcO368oD2Szl0bEp36c/vR9R+IPOU5mIncQcmJJYXMpWoPXBtpSa5djPOT80
	ho+X/Qlc2xkTy/zHa0ZoCpyv9nTBeX2MP1mHy6j8sY9Kij+eCOU6w22JGrWTw2Q8
	Hjjp+rEVIsI97pMGKM/9KyyIfSkmwkn09n3bx6Q3ApFpSZoUi0zlekdMWLMIR7yw
	Qje7vDrAcYRRjcvjDz/B00mEzcxGnedn6xLyQbg8DgXizpEpKca8m5gR3A0cf6oN
	zeqXORfX5OVKOmsb//RbZfGBpVS44ehd0wkOPWX2b7a8KI40wH3NbgNsUGAjmCGR
	H/YQtQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nbu2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:18:10 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd66551e02cso152300a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 17:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796779089; x=1797383889; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=gAQOwmNsiOKiB+npihToKkRxueR+rozN6a51EyJfzL8YE5m3bEjTF2Sh/kWpONggW3
         b/vYnPV6OXATT7oGTYlhe+L20xnt7HDt1VWTottDDcUmvlt6FTuM4WYhJBhPnQk9UQHI
         0A3jWSDvA9xbVj2kTQTNj3V4R5h2nmIzFOsMwTqvkuJmYfHenHL1P0FhpvzVyZ7wljIJ
         c5pYCS25Vclt4AtyJaFWlGQ6uCXqWzOlq2L9EufNHuKBj3uAUK6E5SjWExrSb1b0Pl4G
         HTZdeOoZEdMheEb3pSz+nf5qmHqDSgn+ol5vxreGrVvgR+bj5zwrEZ9F+4s/Js1Y89KO
         wcwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796779089; x=1797383889;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itIXXYcfgkGsA3548kLfq1+MU7FxljlQlyv01UpLQEs=;
        b=wI6hzsWjgb7sifb9uw3qpcfPmtoPTqbrFMQG2oa/PflAmEP4i+XLrQgHyrU90FAoKu
         tl7n9EPuwX1IojQdaUiwvBwa/kfYiOykE7ntgRHZsmrZT8NqPTuE3LnzVlothdQx3HJD
         7CHx7tNl/4aJcdt0CpOLNQZhyteCeSp/nQyE9C7Sl9cCeS2gv4gULv5OQwbTdxoEhfGc
         enbzzmCm1NyrtXlQhOwZexDL+LIA7J7oGVYqPg9203anviTYmjAhJ04I1yWZqqMhaDns
         ZVXsfxJ97ktqxgndyRAS0fAC93euwUT0vk1EGKtcMKHcgGRKIaREAH8tlS7RsDUWXuth
         1kBg==
X-Forwarded-Encrypted: i=1; AL+hErEPCvGbxDA4B5aypYDngjTf11Hs2mVtkMG1c1alCr3PYkINHccFScFLdhWgPde6bwoRP2qxeSKSGUqk66jp7vpc@lists.infradead.org
X-Gm-Message-State: APuU4Z+wBnjj50m/C0KMzyZGKNORmNr6NFGEPVI55+Tch5TVA7TZDLWM
	I5uQDFZeZ5otM4hcgAaxAaOYFZpPhdJpxWlI0WjZsF+KdhyOAmOS/+NB9QQp+8BhvtfbTudU7ui
	qxBBbzreQMh557PBMpUZC65pxAh3ZBkNmYlAmc1KSernvuNYKcIKFFQUwYgRzuinqs5O6UUiox3
	YWiA==
X-Gm-Gg: AZFdTZeTQEv9oTL8Wrnph/rnTGhlWG3JCKdz3pk4r5mc/S0xA/zp8mIsRHBy9l6BoDx
	bfTQG2V0ca8hHXhqm/vt0mNhvf2/eZrnYtrf3kCdml5KKbiZfu0VWFGu43pkPxWZE+rQW94aeoA
	zaDcNfYvBfLv7sjqO9ZcOThAMA/4yowAoYEGUs7HOrGcBEGvtAz+676SOswzJvwUeGiqTYQ0I70
	hJ8hI6pxJCT05aaFg2pD2rWnLf9eNjqwphNdYxjC78Rr+Gu8jP+6IXAHdXyyGS5IOhn5ks7NUo7
	c0IHZvqHlkcOwstRzzI8nZu6jcSJGMJG+tS/NmNi50NXsIUqpdVBarcSZnKQxf+W41zzzbEEdT1
	DfbGgp4U+Cu5Jz6cbqgqI3UPy2mO4KxV3IYsL2/MLpcLI4gebeY2Mvjrnsqm12TbxJc7y
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199286637.32.1796779089340;
        Tue, 08 Dec 2026 17:18:09 -0800 (PST)
X-Received: by 2002:a05:6a20:e20f:b0:3eb:aa33:e586 with SMTP id adf61e73a8af0-41c5aff6640mr1199257637.32.1796779088914;
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm408696a12.23.2026.12.08.17.18.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:18:08 -0800 (PST)
Message-ID: <c3c364a3-f527-4862-8e45-7b4cb8876f30@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:18:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: eliza: Add CoreSight debug nodes
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, coresight@lists.linaro.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com>
 <20261124-add-coresight-nodes-for-eliza-v2-2-48926f5a97ed@oss.qualcomm.com>
 <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <5f5vwnltcs2kprny7xgidbv57j6no6hmk3guyzubxeqgskomm3@ppki6wodszoz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: k-MCWxsMUYWCqtYMZRKItX-yjRTj1XKd
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18ac52 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=WNnuawYe37m7yjWuY84A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX2XK+CuHpL6KS
 qxBMC9PoXCNgRFSwc0LxVCcW04efe31bnTkUpFq/Nx2hll3q96EU4o3Ty8483uIvANTDb2VIcjr
 HmpaGP03miJWrHPOaHW1PyYjeKbXXgo=
X-Proofpoint-GUID: k-MCWxsMUYWCqtYMZRKItX-yjRTj1XKd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNCBTYWx0ZWRfX5wUbo0EOCdu4
 MIvQE8KWZ0dTuh+fX9qRklx4T8b37d5lDbCBHmDY5xkZPs8HbCKboguPFiYiJXei912K98wNs0Z
 FV6ScogQkwHYoo/U7gUUJVm+z9jYPQDzEJhW5U2YaqBY0Egj7wrSGVPOGZC+G1r7t9XTK2xkkF+
 o0R82lo0nxs74nYF9COEJSL82Ke0VR1SGB5sxVuJLsQvml3E1EqvjtwHGjYtueVlzKS18dTQaSj
 xXhDA68eX4HZqmkzr9EECCcY8uKzX1p9RjPWe78u46LjxSpDa6p9i07mrbXgp4mLytSsqS23z4c
 S5MRyGQFt7HeKYDDtI/vB5QgBj+KvJr+J6r8IKdMd9H0dKeOcu6j8C+ek62o7P1PEGYe4FnW8Ds
 7dOo+/gh1V2H7uB8BGQKw5o28hMYWY0VKm9R3/Yt/6diXolCjFv4woxreLcphtr9lPpSInLpvvM
 YQKbqqghE/d/FXcgmPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090004
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_171812_100539_5E336068 
X-CRM114-Status: GOOD (  17.15  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/2026 6:23 PM, Abel Vesa wrote:
> On 26-11-24 18:35:32, Jie Gan wrote:
>> Add DT nodes for the CoreSight debug and trace subsystem on the
>> Qualcomm Eliza SoC.
>>
>> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/eliza.dtsi | 2137 +++++++++++++++++++++++++++++++++++
>>   1 file changed, 2137 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> index 4a125ef386c0..f8774d1e615d 100644
>> --- a/arch/arm64/boot/dts/qcom/eliza.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
>> @@ -33,6 +33,36 @@ / {
>>   	#address-cells = <2>;
>>   	#size-cells = <2>;
>>   
> 
> [...]
> 
>> +
>> +		cti@1098b000 {
>> +			compatible = "arm,coresight-cti", "arm,primecell";
>> +			reg = <0x0 0x1098b000 0x0 0x1000>;
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +			label = "cti_cdsp_qdsp";
>> +		};
>> +
>> +		tn@109a0000 {
>> +			compatible = "qcom,coresight-tnoc", "arm,primecell";
>> +			reg = <0x0 0x109a0000 0x0 0x3080>;
> 
> I think sm8750 and kaanapali have 0x4200 size here. Is this correct here?

Confirmed with ipcat. 0x3080 is correct.

> 
>> +
>> +			clocks = <&aoss_qmp>;
>> +			clock-names = "apb_pclk";
>> +
>> +			arm,primecell-periphid = <0x000f0c00>;
>> +
> 
> [...]
> 
>> +
>> +	tpdm-modem-rscc {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_rscc";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_rscc_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_crm_in0>;
>> +				};
>> +			};
>> +		};
>> +	};
>> +
>> +	tpdm-modem-1 {
>> +		compatible = "qcom,coresight-static-tpdm";
>> +		label = "tpdm_modem_1";
>> +
>> +		qcom,cmb-element-bits = <32>;
>> +
>> +		out-ports {
>> +			port {
>> +				tpdm_modem_1_out: endpoint {
>> +					remote-endpoint = <&tpda_modem_in1>;
>> +				};
>> +			};
>> +		};
>> +	};
> 
> Nit: this one goes above tpdm-modem-rscc.

Will send a new version to fix it.

Thanks,
Jie

> 
> The rest looks good, so:
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>


