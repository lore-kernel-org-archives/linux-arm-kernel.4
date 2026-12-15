Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BE2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xt6ABUyQ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WqNbjpZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=; b=xt6ABUyQ+qyL8H38ZD6c/Mk8FM
	OO2r/1kKEHtDgc8yX0Ukspth2D6dQbb1cyo/v6YmW0jbt8mvIC07FZysEpYOHydSAi/+DT/tJVzd9
	Iy7wmUfKMjgJ2LUICU0+mw14I/0GEM02jNHQhduDNmfu4weQzLCTdtMtHQEkVHPGk17ZXfdHpjmGX
	koP494HHJSOuj88WqO7vrFWC/HbXLlg/yISGp8U3B9zS07aa3/ik8NV1ubPixjj/pIcnELRpzNGcA
	Xf3+UphhcB28KyaJU9764NOXqFiRqGgq/V32fxxCg3Fv0EBYPbzUe1XxntbjMcC8wiI8S2YQLvkal
	zSLFfc8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT5f-0000000AlSR-48Gz;
	Tue, 15 Dec 2026 14:01:15 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdT5c-0000000AlRS-3sPW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:01:14 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1prJ469213
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=647j28u+zUpDcGGyLnlNmsIg
	pwbEi8u/MItU691N/4w=; b=Yiep0GmRnxHfVkQyzb2LGprkc8Llag1bF1DQkl6x
	z5f7syniEch7Iyrrk6rA6KW0ixwNy+ZQ9dIZ9mjvV46yPoGBInrzxVNATtlmmsTS
	05SIob0MBa9r+IZMpU3/DjbT9Llg8m7Q1ja7UMLG0BA3o7PTxTpl5xEL0yrf2/a6
	NTTbSgLseBDGFJonUoL0PosAs01fEPcCdQEZnriFZT9IQklFt6Kpc+AkrfN7VyDk
	xqN2FY/WTl+Kkw2tyb9oWndbnvVW6CLA92uLS2ZT2ihXKbqkrT3C/GqChjvCQsG6
	sR7dZpqTMyno1ojq/UXC98g27T9C1djBeqMBlzNjXAcZwA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgspyb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 14:01:10 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so235273e0c.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343270; x=1797948070; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=WqNbjpZBURCgzmKbCBMSliWC4dE0vDX5O865IfZdiQBlOBkMoCpQ2jhAZfaVHWY0jU
         WmJKXXSbp6XwkYCUp7HuIwuYaKJZUBe/7lHPPbRpyVrHavZMIQjUx9DB+ZXPXDpS/uFt
         cD1ue12MLoG9fu7q5BUDaTrLpsW0pK43u6kW0sbYjAp+X43+w7zhvwuOE1jwHvzlBtgu
         O8ry2JD/8S6GlRUfNlNstj/WkDnTFJsrSHxZJEPX8mpVhAZxUV8liFNTASf7tPkz1v1K
         tN5hM/CobVsd7ROF2MfSb4PetQTFQJWCGK3ePb+QPLcZq963wRC3uT4L1JC2eOJkVWtw
         tQrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343270; x=1797948070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=kOmGYgoP0CFL0t+36Md6A9gYPk5BQFpKN83mm6UA3FNHyZVVZsppMgrSjt9WZ4TGf3
         5rTjDQyuibFCDwDMg2KxVRoeEZgsKcjeDx/x95ljCPMuKdLofBhKbcBJffPLYujGAyCB
         9ll4Ufi9JffnGo/vC2RJk/ETNO1O8nxhHW6gfN4Perx3vbNDrYbe3wDOczELtq7NY3vm
         1WJKQahtWUpl4DkIqKwX+I9QZS9x/V7ZWiNcqpmxTEg7GhJ6HzqHiIIZgJZU6Ss5dPFN
         2cpzgjBd3tOP0c6ije4+m29WF8L/d67Xd0D03lh0PokQFpGMV9yEqGox5g/I2TLx4IJb
         d9fQ==
X-Forwarded-Encrypted: i=1; AL+hErG0ir/J1UhtOUCK7NRu9wRUdjlTom3yJJym82jjFtO+YbA0tCJ+e84cmqUvtNL57vN3po8k0k/1M1TUPX0xT1on@lists.infradead.org
X-Gm-Message-State: AB4q+uFIRrox2ETcHtpq+lUl3b/v7R4ne2bzS/76VYHHrAHBAGnsN6CI
	s/qNkHyGiGRJxMNJBAxqyoQ4cKUSUnNB/2UsxrIydhkM+tNivT7AYQ4T2g9G6QnokSUx4bW/HnJ
	A/9nxhr8+cQpuApM3pOe0ukSo2leE1mNDGgoYFHlq8LYtvJjdYHng+XyWHitXccAjYFDktic65c
	UfAMtOMP73Zg==
X-Gm-Gg: AZFdTZeD+xDRjamAqSVbEqBsZBGO+crwmGL+ZAbf47mGfijlDJu3IudEFpKNWsdF4gP
	deMSvB6B0kTC3a2NDdo1AkAkg0tqxmwib26fPk6Gp7kWhCoorh4r0r3XeV2QTfYpYr+sGUGkUG+
	0wtWN2fc85H7MDkA7NNX8kM+nNhjDzBcjX8l8ESKjx3Ho7e6odoyu9/Mk2Uejmb8uToGAt+Sokk
	aVgvo2jutbDQ7r/5d1mihs1rvqTMQBBJcYAHvQSejyLRx8vMZofmuMgVSAtAj0z5pJYudaTyXGH
	x9DOS9eMafmmkVX8cOJd2OMIKKDHgcCYHqywW8TOSKbrLwgKDR4xToFFEx3aREIHNy6VEqMEeBy
	3iI3CC85AlPe/60AndD6fE73jf77ZE58DKcrJlo8cvgeVmtMazDOeWFOtJzOwkjyCl0GjHw==
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244309e0c.10.1797343269574;
        Tue, 15 Dec 2026 06:01:09 -0800 (PST)
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244231e0c.10.1797343268919;
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1009594f8f.21.2026.12.15.06.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Date: Tue, 15 Dec 2026 15:01:06 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <ayFIIjUc-nseSFXz@mai.linaro.org>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Proofpoint-GUID: 3PLuSnEbDgJckRRkBkCKC34nTBCQKQyh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX61OOLEhiyfgp
 sBQG0hd++4NN7N727UGrehX7EhDHw+7wrv29v9mAsDMYSmfQuP8zlOAgYNIWywVeNkiSOu4abHu
 k7aYs8JevxtM8PjLhJ/bur5CB6TKEZM=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b214826 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=BY5PBP3jAAAA:8
 a=av3bsWqm2hqw359KhfEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=hhpmQAJR8DioWGSBphRh:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1Rf/rdckmnoU
 wuCk6Vk9t4fV4RNuC9ak+kwuCdhbqRDCgbg6BZy4T+lCj3t6ZAPJUPdnBi0738dXvB5rIM2VGtj
 KWN8vXTlFGawQsrasQHfNMHt4YMLSWf/KOhJmXdypzvLxCXK3KvNJKyyS7Rq6KSdTvSaLjdAf33
 M/U3h2eB4E/WHZYYRSfen6lbQDn55UuwBEKPiqHAFRSaSKb0mxN8xRf9PiteXUvIN2ltCI2pI3A
 qrJJ22oIyYVMz6PP8VusNm2r2ieoFWjalhdVi9iQi5VqeKCPwGVDJxVJX5L5cT8alAI4txWk1mA
 iVAz6ja7QsIuNZmncx9JdlINiA52SRcgLCsTj85BUY6szHsPVjayLOY+Mb9LuCNkZV0pO2QZqv3
 2CR+Qmn9p4TrWAJUNanKG2aipa147W+oSu21i3CLKgpdwNthwdWpAuCe18+NNNF7WTcS8rlg6ph
 K8OdLy7pr1NIT7JDwyw==
X-Proofpoint-ORIG-GUID: 3PLuSnEbDgJckRRkBkCKC34nTBCQKQyh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_060113_109674_BF27C80E 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:33:23AM +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---

Applied, thanks

