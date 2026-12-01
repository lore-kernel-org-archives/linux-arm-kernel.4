Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0297606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FSRrYDs0;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e1yRDC3x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K2yBM+Dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=FSRrYDs0BzMNWs
	AGtqQugR4Gn58+cnNssgMu1OGqj7MsWBC3TaCTBiwnRkTzsV4DPyma5eZ9xs1Etb5pLgmortOYiLI
	DVAQshWV7sAAUNRpnE2HaXThx3Q67TEB+IAt7Un4uwv/JwxgBSt52hir9S2lZCikRbIkHqZZ7NhGJ
	OIVZHp5b1xTbIKj3EvjUyrBK6o/otmMvZAQEwsTQZ54iRhmbOpYwXNQrSJw8ZcLMktlyGkgjIIJmw
	ff5cMH/KR/wlG3q0cFF6/Uim+glB0x9xdXi/nSt52WjwUk0hF7gSRva4BQtwwVD/IQb1tO7vEWk18
	O4U17Ivsn3Cv/3+WQS3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNDS-00000007ozJ-3mPF;
	Tue, 01 Dec 2026 12:44:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNDP-00000007oyB-2RIq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:44:13 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQfZ61379257
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 12:44:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=; b=e1yRDC3xupgUAdIu
	hhrX/suJRPwlS5o8viTqnRaVPSbtvsqDf0Z4LdUJj/B2VsUvoZVUBVgSLTP/cjM5
	VBQ+VkIhYUtKG9gT7XIIspRTXulXuLG7gRdt9ek1WPEw6+pefFi0lUi3iiOdlxxB
	h57Jpohobwf57LDHloizk+P9xRGawioM1J1gflzQfG40PzBAM+fQSzD5okKrdoPK
	vB9366nbPnO4W7DWp3cITi3UB9jPp6P2b6LanxVQWubDAu+jo/0S6foYqJBKe4wf
	AvErFFe6C/C0fwR49NLhroZQvOnr51rlvfbgkYC57HlTskgoZDweyvGfTOZ9Fhb+
	U3N93A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkb2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:44:10 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc0ae52207so410949137.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129050; x=1796733850; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=K2yBM+Dr9rJwLcfYbY0hKAddemQomKDoUrrJrmWVHgiP2Kc3uuuJ4whjl3nzi6Jcfn
         GwyV7TVrG+SNjNaMdMrlcabfU3rL7DglxjpH50d34WUJwohXSEofyPjYnmlqGdJdSHKy
         zyVaPdwjpOTTWkhyi07dHlo+llIIj5yQYt0fcWdN36eAZo8cKQeuVgV28Hgv7KIcIl2I
         guBE8LI+dbSh+KGAPHCPAofDkCstET4NPbEsH/XF3yi6kRZy+KaAXIV6hjvh8vAeAmNw
         BqNuOKhQyU8J9g7ZlX3uwztNfqYj/vMNqVIJ8QAMEOpG/RXnYOQtg6h0ZqTblIjTT0lo
         Tx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129050; x=1796733850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zHLy1baubF3+QRYNQ7ilEoneTwNgvred9CIF16kuOM=;
        b=GDqbMSeWdASfe7RYa2ONCroL15GdAtK4pkTFzo/VWg0JoaTT6Idf2lPUkIy/ZL/moL
         EiOr0Q+oTMAl74NaXOjWtzwmSeALCg5ND4gFpMrknCLzRmxO83rlA1t8dArHlM1q1XWU
         WbCUVMaHHn0IbqENX9WMAFcQ/0Iaq7QYsaBsykPt4Yuc/q3xePxjhnJYKt0sVz69sHzG
         HUN4qW33pEw15TLnh8JD91g3A8ZeM9DjvGRMCSqJgix27d6/gAoL9qJe2ULDplxf/muJ
         1a5L0lODGMpdFdkNyOuHmOMGS31rWA7kiNuOYKS0QAbqEjVv5HBauIUuwcJcWrn2SZl0
         ma/g==
X-Forwarded-Encrypted: i=1; AL+hErH83KZnJHyJIVCkXXyyMLQ9oaspDg896ug1i8MrS8DDgpx9fFblfj1bIiYVU97Kzg3CuJBgCNP2aqrV5IenKH7x@lists.infradead.org
X-Gm-Message-State: APuU4Z8P+H7h8GIu6+YSKHsT3vQTmaxOo6Z0YzqI3Ba0F3EfWJG51mux
	zBaYPpFdw6QooOfe1GyQY50IC6ALgxz7TG00P+hDHHu85w0F+PErYgO4QrRRzsbeh38onV3Ebwv
	UBVr/h0GkRBGQncTcMXW8q9zDgdx7hdPBzBcv+jhYOoB78a/6a8eolDcpzVvs46ubKdnUE0CRxB
	0Y1w==
X-Gm-Gg: AZFdTZelyEBDbArB3Xiiuow/LE1vW0aVy7d1Fp92K0M9RiSUJnB31ztZVLv97F6R/Fv
	ctoWeguDx8GnwrOcuOF/T4JWkXBdtWzkRb7wtWxY4rRXbQeA1BEZ10cWsYdRDT/HadFKfpOCoGQ
	3luTznzaJC3L/3joPNOymOdKofbRvqcnqHHtGx6mrJDa1tTQGtbHHHdXoU/DCe8jlEzSti9AA8G
	f8SLRp/+51fXyWfrmRcCFxCBrgJs0TwBCk58NPndb0vULLtyDSUYJQQWIYSyS2/y+eG1FBqTQno
	nBXvT/rwKcOPTXW0OZE7kkh1NvWGYZ2oKgiE45qwvqUojVW2wlTOW9JMOvsn3KmG55QXOG1+nJT
	UTFuRcQ99gVOTALFxdyVZQdoIVEORx1FH/D4wnyqQao7YTRuyY6kuYhRoQxHCmi7qhEDPsg==
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505687e0c.1.1796129049632;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
X-Received: by 2002:a05:6123:424b:20b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5ee8adf2d02mr25505656e0c.1.1796129049190;
        Tue, 01 Dec 2026 04:44:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc5396sm1242375766b.58.2026.12.01.04.44.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:44:08 -0800 (PST)
Message-ID: <3ab7abcd-c8c0-4284-91ac-73983d938a82@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:44:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] leds: qcom-lpg: Add PM7550 PWM compatible
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-4-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec11a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=cXa7m5GcArKUln-XBakA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzG76f9ghcPcR
 tG3WBRXEhcjb5BkfgoZdklwLAnr2Yxrpxpv0pE2V+JsJl/Qivrje9g9VvysdtMn+L/92lCX+rEb
 1WhGr/E76MdeG7F3n4ZXd/Hkhe+p1tU=
X-Proofpoint-GUID: B6mpjXTYb3URxUunA2aB9NHAh3uZDyb1
X-Proofpoint-ORIG-GUID: B6mpjXTYb3URxUunA2aB9NHAh3uZDyb1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5p5rZzqZxoTo
 BytPyABpjb5Yple6wf592xBzWM+of2nFTqB7JVlj7N9CF+nQOFkRq5LMt3UHKlvjxaaaCA958SB
 I5Tnj+dtxcT1D1TJycJp47VUbUlRsbxYOAQdX5F3gcVRXn6+Eocf0HoRGNLhZ0/LmZAGGWa9hyS
 WjxAw+RJzOSp9Uir5lSu2WPU2ljkf5oxRKFAU+ePKSv4YaRnSC5MnIFwKgQ4TYki1467kBOzGaQ
 C2G49tDhiS6u8aMGRVv00jLPhEeetRrY/Gw9/+YOT//rc5AL2Om6yHe3FimGB8lBoO4N0YtGwC9
 Uwz4O0TNiwsbkbr1EwRPghiHSrvhm0kZlnjBG1Ye6fqXY27THC2GMndmAUONb47kg3t+7CdUU0g
 w/tX9hI8Eq3E2sL5iW4M+kwJcuvhwDOcH+bp3ti8HhHinPeJAabWvZb3Rv+JV1CeAvZvEPb1+ak
 apcSDjS8KKOBGYZT8CA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_044411_626204_047BEFE3 
X-CRM114-Status: GOOD (  17.43  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> PM7550 provides an LPG block compatible with the PM8350C PWM programming
> model.
> 
> Add the PM7550 PWM compatible to the LPG OF match table and reuse the
> existing PM8350C PWM data.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---
>  drivers/leds/rgb/leds-qcom-lpg.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
> index 98e39e03b9a1..6c9cbc75bbfb 100644
> --- a/drivers/leds/rgb/leds-qcom-lpg.c
> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
> @@ -1827,6 +1827,7 @@ static const struct of_device_id lpg_of_table[] = {
>  	{ .compatible = "qcom,pm660l-lpg", .data = &pm660l_lpg_data },
>  	{ .compatible = "qcom,pm8150b-lpg", .data = &pm8150b_lpg_data },
>  	{ .compatible = "qcom,pm8150l-lpg", .data = &pm8150l_lpg_data },
> +	{ .compatible = "qcom,pm7550-pwm", .data = &pm8350c_pwm_data },

This is out of sorting order. Are the PM7550 and PM8350C blocks
1:1 identical? In that case, you could use a fallback compatible

Konrad

>  	{ .compatible = "qcom,pm8350c-pwm", .data = &pm8350c_pwm_data },
>  	{ .compatible = "qcom,pm8916-pwm", .data = &pm8916_pwm_data },
>  	{ .compatible = "qcom,pm8941-lpg", .data = &pm8941_lpg_data },
> 

