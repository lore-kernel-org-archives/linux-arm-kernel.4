Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723F3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lO6EIpou;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WX4+CkpS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=; b=lO6EIpou4vrj8d
	K+nW99xXGWpc9vS6KJkGBVd30bg/Xn+4f4F4OHmsP8XRpUYvkHjKiUhDYtTrI+/SWfo/k3OQm0eSC
	hrMGdPWTrbKhPmz+ChJrUCDWc+ZnLQtvKo8a2FBYvZUuh3bjAIgUCSx5XOUdGNfN7KlQpkUHh7uQS
	cg6pB8+sl6ZJANsV7um5R0ldjCuJCTcCJVglYeW5Qbe/Sq18FfuFYBrTf6ePUM9lqjqXbQNdhP4t7
	QdiOnF9rfabY/t7nZS14eucKpfmdi1E633QyT0UOWoi8+bahO607ed7/ZIVo4vm1saTdUhw+CkHdr
	JmD6gGEmD1mxQvGWJPxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPt3-0000000AArJ-2fQf;
	Tue, 15 Dec 2026 10:36:01 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPt0-0000000AAqL-2RZj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:35:59 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a357b1c649so419180f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797330956; x=1797935756; darn=lists.infradead.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=WX4+CkpSBbFHVkzvpM6pDffA1qSy3LNf4SVCEVPSby38tUpPwfMc99S/UapGj0n4TS
         l2SDNRrwG5fraYRAEvVOMNFqpB47PkbwRu7WsrRXUC9qnolV2rEwiTglmHgFs0e1Szdo
         Xs9dvKlcWFbfI0nX04+oVBOr2DZP2bISrRqsFaPi0yizZFYxuZzt4TnJRN/JvGKbbWu9
         e1b1TU5xKORIKeWzaf0qvIQ67XtsUeK+CVyaw13Z13jpfbfSqLn8M4u60UH4AQJVGIIs
         cjjlaomymS6lmwqVfK3F4xD6qhh3bT+LbIoso74Kaszj/wLI6jGrk5uWp+U/bOtaZAEt
         lxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330956; x=1797935756;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Xh6JKqechtoGpTI2+hLoT5lakvq75e737BWug0XVdQ=;
        b=LHPFyaSZCgUfMTKCoFo+IvZAkFGw6giDliL3pEr2B/A/vOBs64mUjTj00g3cJH2Fz1
         qNhdzVut3S8COdhkjcklSDKY3Wgd0DPqkS7Tt/S6pq0IWQh4HEaFgyMBpycc+Z7MUNs+
         ueKve7e/ezTZwnuwOFJmAbP/fwEsxaluG7HWRCkn8GtC8c7eCQfbSrysBWBLWchaPUkh
         +8z7OysJido2cvyufRu9PnneZ2lYZsz3MqQIZv1gquWajuTsdy5Ow18HqCqXKmxGtH6J
         eRSr+Je0iDtnS52qaVtgjX6wXKOZzvVzTenRCo33AClDTREOyx+isF6zsa6wC36gGK0K
         B/Ow==
X-Gm-Message-State: AB4q+uE9ZkP9YfrItUoEWlvFVHx8hk7ezDTKtV1RdNpOns8AgvtyJ/w5
	Z9Ecekd2TUWn+MZHy2jhGfvrIz4RjIk/5woT7bmXsSt5LAUbp1XmcYFA39rUr7Y9ac4=
X-Gm-Gg: AZFdTZcFAlSTwA1kIzyiYjcqhnhJ0E9c8FUviT+JDZUzviR2U7poJJP7O/HKBLBwNjP
	ep4v+eOn3VLfmdVBb7Bvo/HJgsT5UguAcI8vuwMD/cwrDKwwol5QyHu7cjkOwwndaSnE5Hvp8rI
	F0evVwRr39oNG24xC5nIcLUXA1bxiHVYdZfb01sEdJgkV6kyA/5TXBi9i99MeWaQrxcOf0Z3NEr
	imDDMxZ2sxqzAvXpDElj8Aj+1GB5EClNGVq8eb++Io+DggVhuD3uOJKjwBgyMD6eaAbgDks98nJ
	ygd8zeMl7cvnZZuw5aiJzwqWer0i+5Jne251cAPYpVw6imm6uVzuzQ/oy5MXIjolubmcIowefXh
	vmHpYU8DTJx14QFm4jusqluf+kIwrY5uGe4oQcI4XKpLhyj8uVz4sCdBcKZe+Sjd4zqqk1Mucrt
	bHvg1da8XZx9yIc6ABndVDSpmwJtWeIcMEea84DrJT8zr8is0rlIgl1br+5PpAMBpbRjuL5q/re
	TnCWfBQSzoTvB0wYttM6N6GvpBcWxLXxKC3AlAiuXLlL/yJGvLJTFjk8pq0und6eWdSCl4s0/LG
	c6ARHJgMwjMUCAg8YtS96tbJqolP//9GUpwd/FkjgylxW9P1LQHbV/wCAzcylsmi6AoKKuV5gBV
	HtIFxr8A1OYOc+/ynr5Kfx2nspc217cjtEXcH5IuPG7uuogdvNSM0NUJpi7jwkaIDkkIBvqasVa
	JMeCbIbvSJsE0vnag8ePbB3lQcPmwpxG3ZN3zd/GGl
X-Received: by 2002:a5d:5f49:0:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4e9257de6e1mr3060201f8f.40.1797330955886;
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2957e8sm3537824f8f.55.2026.12.15.02.35.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:35:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:35:54 +0000
Message-Id: <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
In-Reply-To: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023558_658895_FCD901ED 
X-CRM114-Status: GOOD (  21.06  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(update Sam's email, put new one in c/c)

Hi Adil,

On Mon Dec 14, 2026 at 7:53 AM GMT, Adil H=C3=BCsrev Tepe wrote:
> The APM (ACPM) firmware on Exynos850 reads the RTC tick counter (RTC
> CURTICCNT) over APB in its handler for coprocessor MIF requests, i.e.
> whenever WLBT, GNSS, CP or CHUB power up. The s3c-rtc driver gates
> gout_rtc_pclk after probe, and with the gate off that APB read never
> completes: the Cortex-M in the APM stalls without a fault and the SoC is

Well, I don't see any data that confirms that APM is Cortex-M based.
It looks like Cortex-M though.

> warm-reset about one second later by the APM watchdog. The firmware is a
> consumer the kernel cannot see.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK.
>
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>
> ---
>  drivers/clk/samsung/clk-exynos850.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-exynos850.c b/drivers/clk/samsung/cl=
k-exynos850.c
> index ebcdde93bd4..51784eb0e84 100644
> --- a/drivers/clk/samsung/clk-exynos850.c
> +++ b/drivers/clk/samsung/clk-exynos850.c
> @@ -681,8 +681,16 @@ static const struct samsung_gate_clock apm_gate_clks=
[] __initconst =3D {
>  	GATE(CLK_GOUT_CLKCMU_CHUB_BUS, "gout_clkcmu_chub_bus",
>  	     "mout_clkcmu_chub_bus",
>  	     CLK_CON_GAT_GATE_CLKCMU_CHUB_BUS, 21, 0, 0),
> +	/*
> +	 * The ACPM firmware reads the RTC tick counter (CURTICCNT) over APB in
> +	 * its handler for coprocessor (WLBT/GNSS/CP/CHUB) MIF requests. rtc-s3=
c
> +	 * gates gout_rtc_pclk after probe; with it off that APB read never
> +	 * completes and the Cortex-M in the APM stalls, resetting the SoC abou=
t
> +	 * one second after any coprocessor power-up. Keep the gate on; the
> +	 * firmware is a consumer the kernel cannot see.
> +	 */

How to reproduce this?
Or did you manage to pull ACPM logs somehow?

>  	GATE(CLK_GOUT_RTC_PCLK, "gout_rtc_pclk", "dout_apm_bus",
> -	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, 0, 0),
> +	     CLK_CON_GAT_GOUT_APM_APBIF_RTC_PCLK, 21, CLK_IS_CRITICAL, 0),
>  	GATE(CLK_GOUT_TOP_RTC_PCLK, "gout_top_rtc_pclk", "dout_apm_bus",
>  	     CLK_CON_GAT_GOUT_APM_APBIF_TOP_RTC_PCLK, 21, 0, 0),
>  	/* TODO: Should be dealt with or enabled in PMIC ACPM driver */
>

Best regards,
Alexey


