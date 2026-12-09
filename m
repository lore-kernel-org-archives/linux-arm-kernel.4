Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0255606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C2m34ta6;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8JXf77w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=C2m34ta6C1Dawa
	vOfwCpgKHj7GsKNQEpvfDUBFNiFTfjG2vDaXlErwTkThmwu/Svxlrn5ep+1nRpu9XNGseTpue/CEh
	uui6/p510qc2xuuxu63Q2PdvpfylkpkZv4BTToPiWXHq/M2JeV1Ndqd3z/ubwRm9p6ynIZXaAE5TD
	hE2z+vSLfwc9PuGKiF1lAOPgY+NDpifq1l6dvg2Fgg7/wqUYnFHXHkM7tJWMozt+F3OUmu82E4Ie0
	UVYHMzuCgHtBFk4swYs0fywleiH2ry+mif48sKCXsn+4sdOMUEWDlJS0m8KZGV7syk7y3IAj7kCVc
	6bNMoeFC4cFCeGdeuxuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIUO-0000000CESm-3fKA;
	Wed, 09 Dec 2026 14:17:48 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIUL-0000000CERx-33uu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:17:47 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATAbo1101596
	for <linux-arm-kernel@lists.infradead.org>; Wed, 9 Dec 2026 14:17:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93tgr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949664eec1fso24299985a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=T8JXf77wEeTFg7LiLRCj4knVv0VANf5JKz5ZvQ6F2gKauLr43TfnRID8jqIJQtBt/f
         nj5lTxdzKozCps2q80dibZKrDT2q3DVmA0m3ZPXLzIUFxshfrXtY0gKbfvP1Y2uitlbU
         DRojn3nyaDLb6tw1u4y96hsQkc93CslkVaaufRKrooE9tVMfBBlmUJXVwJqoooL9E9L9
         NuiXxGkqZFvgx9J06MIZvqvK37simJdVTOH7pcHtW0/+Nb+LGkmjvgqTGoqAOThlRFgW
         ZNpXMalzxZYa0FbRRmyi9d/I+G6hGTE+tC5W6pW/njo8X1L+hMnE5VBCWmV4GkisZDiF
         K4fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=KpGBxaa3NC3+64HPvh+GHb2zdDSiqjwlk1TVu8ebf7gEKoRLUyLlG2qvQPrjwdtmg5
         gWObzPSmArjt5ZSGJxIrEnGsmP/CEHLM3zPgu5HmD79y+DOYfeRlHeCvQMzffHgQxtx1
         TJb9N0O3RVIZPifJErMttth5u/n7gJ8Pr8jUYQbsBJw8DkTpY5ndOmcyB0dkthaUGKxq
         3up0kntULSJml6lREXy7OvPmMBQyAPcqvTAlIHACqgFxNtWdhkwmt+WCosFDcXS4TpRM
         bBbpo3nE35FTFsv/FfWTuMzvcfPoUxtp11jSzCukiYKy3uNafHt7zDjh8M5rl3QfBdlj
         QUhQ==
X-Forwarded-Encrypted: i=1; AL+hErFk2xwXjF+EgecrXvYjycRMf5ekTsN+p2jsWd2BcyGqPJypWPvSMOzPY8xp3DOCGCtbire8BmkIYjFfJRkhbWmE@lists.infradead.org
X-Gm-Message-State: APuU4Z+veBi4SJY+Q1WX5HRu5L9w3ZOxrNhlwlS2Wux8vXpGZUGv6hM3
	q/8QYJaeeGE+ZDcQ2iBekqIbR/p+1/C4iRGBgTYcblpGp6ZUicYXPa+7HfUXU5Xz2Wtf62fQX1W
	qYqMVUCUWElp1G7cDrBEtEiaMsbQGsrCB8BN8vgxMzrNEByHZe2bYvXy4/rS0lJsKVP2g5hbUuY
	fPUQ==
X-Gm-Gg: AZFdTZePUz9A0IZTbBcHBqW120QiMVu8oP876GeNlAhYd9GN2xOs8tgtFtB+lz6QvPM
	QOIy5q5a9F3uSH5UvQDe8G1vDOh/09twbYNVs+JVjlatwwk/DjMx0NKek6ZCYO/4i8yr4R/DKZr
	nRNilUUtwD0/c+Hx6AKKSbLqTmsA7F5tGISBlEtudoD7pH1qvY5MR5r4pVJig6EmMGI26HfP9ZU
	O2JIKQqBM5u9dF3xsukk/5alUdIeFw0Mi4zWt3nkDT1uYLmRXPnF0Bzw+nDDebZpyhwWSHkxXRD
	Q3RKsvloGCW5pDgt+fwkOXAdiJeI3xwR358b/n9ryG4PWkqrClIMC9KNIB4hc+SUrgnmLFY+w/m
	UX6jmnbyQLzH3R5VznmfhCEUJ9lknYNOmStdf2teF0mAp8m9LCqpmIsxxuzvH3kZ9TXNgkQ==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213750485a.2.1796825863740;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX/kYm5Q2zN+l6
 EvivdbIuNz53PN6Z7rd4wiEbD6ro2qUQfIt+vp5dKjWpyASQDrRX6aIU7v0vBG98M4TujNDOdtv
 JXiohu9sxCH1XP1wjdiOWDu+dJZDvlAJch1tdm6qpoLUhlTy1OFUD4kNHv5J1yL/5zNuaCVkL/K
 NMXF/ldOEHrBBi9a1D1sZjrlu/FAeuu1JwsWIHOYi7b0DanzDlPKfvmHvzh6ReLIML5XCNxgrBD
 DBCcsnLFbxPYc5YMcYXsiTLns24toKmSaxGeIgLHmU99ZMYgqMzEq2PuuDfyxA9G2/u5bUHnZ4z
 P/lpdA4W+RN0AEdIOq6KtIJPk3g3mkxIQKpCSL0Pw7fXQcdDxR9fdqf/C+UyWt0BIYDNYXKAWTL
 TTYXrs7+w+meT+tOlwqPvuUVgAmzRLK72iJ+iaZZvESPCkp8TFiZ19nN16De1XvxZhwCauMJYwJ
 HnqaLNw9J/tc5bKb28g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX1HsY5vVX5xAJ
 LhjaOYs7w/tElTounMlJhMOjXWaRL+9KKgVgCSZRQo3/AwQRE4AxjrbsWhtefjQrZgbZQNqB0KX
 EQV7WfdFuPWUYMms01h7NSgCdvRdnbY=
X-Proofpoint-ORIG-GUID: tnj-K2vQF8Iefby8Ax8P_pJFEi7fCtdw
X-Proofpoint-GUID: tnj-K2vQF8Iefby8Ax8P_pJFEi7fCtdw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_061745_950884_12F71570 
X-CRM114-Status: GOOD (  22.33  )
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

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

