Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470AF606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJLVaQeU;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kahFpdjz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJsMAsLU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=; b=bJLVaQeUKnOfi6
	RZUOCb4ZEsfeT5tBnYhlvvBTXIG4YtMoPz6+lroO3RDblupfYWA6O17Ivgdp1UMaGOYS8zXgciokY
	LxrWwgEREaPvUV/t5TfoziiA1fpYqkSOpna5CaUuIZIiuDZTXxm5LcYH01ob78fBh7OMKBeTf4v2n
	MQg6C/EMz82DcWJu/NPOl7F5llqP5cMF+C2Xb8lK1uqNQzLXfG/u3gKX/UkVncj1v6RCj/jziR51B
	uooeuKIp22JFjK+S8Zi4Wp9lZ2w80/e8uRCxNsn9h6KFNINC9hpAZjVnbGaebeApPYOMYRuUp6FrO
	O2+37g8GpNTVqMXqfFxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNFs-00000004IXh-3r7m;
	Mon, 07 Dec 2026 01:11:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNFq-00000004IXL-0csG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:10:59 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706mnT1664910
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 01:10:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=; b=kahFpdjzr7YwlYJd
	tv96nGV2pvUCcUMIIQpH5hjTivWT/uqIwgxc+gllSa5CELKMlO1M1w8bl+j97c63
	RZ237ii8WyCQgzwGBu0EXKw8bdbUoOs0crBbTrhNPjcT9Q+kIAvMw123KgnjXoVS
	IyyULJVMuOYtKhxf+GE4XqcLBIioNa4ZOjVFkJjB9qrLCG/r6nNTJ/XWa9H/ku+i
	4+4w2pi2L69koCPmAfDQkjVANSOkXi6zmv4+TwUxIyOKz7ANZOxaDZ3+3xcY8kRs
	FTeA0ZAHBEokxdAhvA0jKWG3YCLmHAfU6J02JXHyeP6HSPyr3nsFb6o4vzCi6tcQ
	8cjZlg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtmy19-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 01:10:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso2581431a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796605855; x=1797210655; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=NJsMAsLUE6lKJynsJ0VlePMhl78D2cHZq54WLH0DZErRXTRCrU2oyppmcskaqVZaTm
         LMhODSpAh52M3QasnhVEDldmLTVgJlTwQmz83ktJ8SCnlp1tjJ0ncPkXdRUOPlttc39/
         EjfhA2oKNLRw1gVOBud46e/T25WSqquq4HX6lRob23tlh1kC8W6rncFsFugHs9T6WyGt
         nxSDfQ1VrPZSKdNdmu8l5B9ymMu638k643kum/qykqYh3mX6pXVzlHwaudVDc/gOfAfU
         Y0f5L4nyGPiJVs9dbxKQhPF1TEAWMATTWUPbijQav8EjVPC0qY5jxZiBU9ix3+i597wY
         sIzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796605855; x=1797210655;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hOWaaekZrgFvYlykBe8VXo+mJPJLc7PJ4ZEIzpUUbnE=;
        b=S3cfgaOApTvPGHNU8NrLS0U1Av7w+UtjDitYjlwnM2WF3AuZj8kZGF/M/EZEPDVUY4
         f1e8AFwK0UgurX01PC5fnH9jjEfSLGeN/9+unVAGnsRjHTxmL1rIjpgaeuHWFBBkpFQ+
         R6fVxRBkMmL2cv8lHZJ25HKelTRQdLnDel2davpT1birKqD+Qt2SDDIFwjPnjr7MV1G6
         TkOLBfNRFYTsBG58TLB5PUILSU6ThJ7T9LN9tWS08JI8ApasIh8tu9m/Eycw3cIywCDQ
         qsFpvPBC/Dt65Hk3E4dqEKiWCYs49fAewJ2FKWRfNX2cgLFAckNHrDryAhb4vI+my5wh
         VmKA==
X-Forwarded-Encrypted: i=1; AL+hErGeKDa44fgd3Ct7iFaHIs8CIwMVXW+HPp26UZfq3K78kStPPHsT4mrfGf0BfA02eSF7i+prD45n7+jjIVpsFXop@lists.infradead.org
X-Gm-Message-State: AB4q+uEc7PaAbjYdNdH7lyqqy1eQRHC+hk+z2LXP5GM2oM30cWLMPv9P
	Z+HILnAUr1f7FKdScI1yDccYE4sszGNdwFw/yF9FCpzkZ12KHmkSYaoHD4d9zEL1xgwi/oOxmGX
	j7yJ/DWdl3W3tSWGNwK/OauIg4F0AGGHwVSCVt1YdtYuwdxeckjQ3IfI5+UJOFp1XTA58ou14g0
	4y5Q==
X-Gm-Gg: AZFdTZf1oD0meUQGoHzwo7wvxK6hxiCj3MshOXyRGNzraKp7VOY1FcOSQHObmybkDNP
	n5++aQNYIxHr1/Bg+15gdB8uVPpry0Ja8POvcYCBAlC1E5NwmiE37p4wvJudwMF6XQPqx606lxA
	L4xM9DF+GyOfhjMdw1TxWNTmE0TgtnOLOmohs9izCP7uAJhqK+wvWuSD9F88HeLGf+pEdy1LmwZ
	OKYByIPfuJPGG5Ag0yAQ7hwhTSD1s79bOwNQcMzFlf93MMZNZFuN6ZyknxcwPmmfDOjPFJmtwZB
	irWD/w4MYb7KXd+OqI2tOXmElRAq+Ejihr0nx0uKYQr8EUWwrqkRYFJnOxAr8GdHfexPHJ55j7W
	bfWuSxMEYop8Nd5HWWmIkiGqEPAchU66jLYEUde/eEGgqyABG7PRzebR/xc+NQpt2LluV
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245928a91.29.1796605855263;
        Sun, 06 Dec 2026 17:10:55 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr3245886a91.29.1796605854814;
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddb881b3sm14155578a91.2.2026.12.06.17.10.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 17:10:54 -0800 (PST)
Message-ID: <cb8ceb75-821b-48b1-9b14-7a4c1b41f8af@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:10:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow
 arm,primecell-periphid
To: Joonhoe Kim <26rote@gmail.com>, Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: mike.leach@arm.com, james.clark@linaro.org, andersson@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, leo.yan@arm.com, jinlong.mao@oss.qualcomm.com,
        tao.zhang@oss.qualcomm.com, jingyi.wang@oss.qualcomm.com,
        abelvesa@kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203145953.1889-1-26rote@gmail.com>
 <20261203145953.1889-2-26rote@gmail.com>
 <d6e12a58-ddc4-40db-9037-6993bec6bd5a@arm.com>
 <20261204203455.16-1-26rote@gmail.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261204203455.16-1-26rote@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfXxyGTD6FGonJz
 wAfRGDB5aOTtQwOU4MDnyKElaGdRbq5l7FIJ1B94o/5nF2T2VnePtDxEg+D0UgUP0y2WdwPyAMT
 rIO4RovauS8F2vC0mgmnrkRxRmMMdpVpSz3IsI/7/32k1pnzHdnWmiMjC/8Ibjt0uwcP5ihl8T6
 OiDEb0DbMwc3RB+JMK63BZjnz4rHSDawURKePuCGCwKeBXRtoiOLbnzAodVGGB7mvA8z55QqA32
 RPTKFWEEShHc0PjbRMJAhGEkBd/kxJJ3L4ZxmICBJII0qOoVLNyEGNdOCQPDYV8CGlCkkrqL26a
 RpfrXQ4O2qRdCzSHgKH4a+5jPriCTxKr8QWK2d+wHcpls5+NIaWngV0s5ZC+Yo6ei+InpFelLEI
 vO2IlXXmZ8zp30xG+bA9sir/b6Q+3a8w9nO8Y8I5PkKta8xYey2MC91uEYhXxdQ3c07NN9Pl96d
 j8Y4j1aJwCmu+6BlcCA==
X-Proofpoint-GUID: 9HnabGDAF6YcgQxc2piAgWVjTKbj8GCZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwMSBTYWx0ZWRfX8DkTketG8uyU
 mo/0bYW+2lHDrHr38rbAYkcMlt/wJy7HTRF5RBO3WoJtgSgfTwlkk1tunXmmSVRU3EM3ptTxM5G
 U6f8t2dw/IpAusLCXYi53wiXiE7ZX24=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b1607a0 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Yi0U0nCl-qdG9Gu2zWIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 9HnabGDAF6YcgQxc2piAgWVjTKbj8GCZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_171058_362722_1A787C78 
X-CRM114-Status: GOOD (  16.01  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/2026 4:34 AM, Joonhoe Kim wrote:
> On Thu, Dec 03, 2026 at 05:12:50PM +0000, Suzuki K Poulose wrote:
>> Do we need such DT bindings changes ? This is indeed a documented
>> property for AMBA (arm,primecell) and is used by the AMBA bus driver
>> alone. What is the recommendation ?
> 
> Hi Suzuki,
> 
> Not anymore. v2 marks the node status = "fail" instead, as shikra.dtsi
> does for its DCC TPDM, so this patch is dropped:
> https://lore.kernel.org/all/20261204202341.1456-1-26rote@gmail.com/
> 

Please mark the device as fail. The root cause of the issue is about the 
power domain management of the device on the secure device(commercial 
device).

Thanks,
Jie

> Thanks,
> Joonhoe Kim
> 
> (Resent with the original Cc list; my first copy went to Suzuki only by
> mistake. Sorry for the duplicate.)


