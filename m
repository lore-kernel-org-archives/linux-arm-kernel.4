Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F6E606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r8+3faUC;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GaSNNxxl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=; b=r8+3faUCl9Z+d8uAWy3eDB1L16
	hgqBdfL05jqOtqJwUgItm3zyxt4+bACqUfniY7fEXau5EascugvkMaolYtyPVf7dkLBCSZME7PyFd
	0ofX2PWnNBQSPu52Ro4jMQ3PyvqpEWqLjamBqUwZV5S0jLFs1WQCuj0ZVcE7WsAHdzYwqrjRuK2oB
	rPRzF/eGQNAIQDNYGiLxxtZZB+iXY7gWMKot8jxb73iD39QWmT2jDIMjh8xggzbV6VMOtJr8f9lls
	/d6pkXMCWTNK9mZSLjFNWkHGkYiF2OyrZQO7oLiq2u1CPMwpN9eeh3RxP46YNz9MSrRs1sFy07f7v
	DyUkytmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWbY-00000000zgD-4Bjb;
	Fri, 04 Dec 2026 16:57:53 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWbW-00000000zeB-1jCZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:57:52 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so1334363a12.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 08:57:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403468; cv=none;
        d=google.com; s=arc-20260327;
        b=Gzs2mI+RmRnH8jxugO/W8+s+FnUboI7agHzSbWAO06LB0nh3DV9iAs8PecGpjkKvgG
         R2jMDrp2ALKncFmqTBhgtAcw+BYDjzbZBDLW/yMYDQxCt82s3IvgjoNanR4TftAQm/vv
         c3V3fUmWfapN+Fq3y/+6Mi9XpNqX9H4saY1S6UukyPX29HDz99oLuovv2hAJdajCiUcd
         n+6KUV11hACW0a+6tq0YGmkOm4A3oFPU4k2BlXK4+9o+Pd18J0kLnDi1k9nd1QTiH2Ve
         GqzOF1dUAB7CIMmgkqIREi/byXMmySyLNvP8sHLOig3AwRSRQq0vNOmRBuoILM9Zcj0X
         9h3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        fh=ToKKqEJCMqn5CyY9ONORZ+fw1ulq3yNvfULYB4z2ud4=;
        b=mepUS8vkX4NJZWc4rwGMIIZZIxGE4YVTlt7sIC95jUNggnucs5Bl9/gF4jTRsa4T7X
         0YoEhZBX4HM0tH8X+An8Jjzd98KBQ9//y/K9+pddxz01XVzfbfPH0N7fJvcxW5tt2x7B
         0BULhZ0dpZPduTGJ9pESVzwzSpFAI6hx1FjI/k6h2ds9va1cia+O8fGQjvEt6h0vMV6n
         VSP9UgQkGM8mnydPF8SrG/DipNeZ8ojjDUMur6w6fP7x3VOQfQgIUORr6sfHNZZxe9nQ
         x6g10OxSnvnFvBKa+X2THwfma1OtHT9WBDyCKZtETCMHDvUBzrHEyIwsP911P6MpLFK5
         XaFQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796403468; x=1797008268; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=GaSNNxxlAtlqID7ra3rMVPAZFSidhOBCIljrmqPY/Xn05paDhtzNHdblQf8S7RwUva
         JtxHVJWB/z7+VNH48AEqpjlZ5RNJHPktTZYvdJXgmyyNuu2ZbqrGD6ncVT/Q71j8+3XS
         STJdUJ8fzG4VxjYmXHZGfUuy7sIiYwdI8K2FbHoYgWEZwoKgZMRJ/k/4xC7SpispWbch
         YzhcpX9sYzfYYb4Mn2RDMI4RNwRCtU4fWJu1OocuFoWh8itaETtMDo483kygE876NSsR
         o0wTl7WKEYkPrY+mD/muosYrQTnkGHPxNc/maADzbDYzQc4F5e2vswIMhp1h2DD8CvIZ
         cL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403468; x=1797008268;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JMA81eOm/tv/fxVcTlzMTuaOrUq9195NY1Wy/oS/a3Y=;
        b=mJpShEurkNgjD9a9PWGnFNjwZdUsaz/SJYQINDQk/FLtEQFgRyQkSuDGO8q5JqbXOH
         yPs6/NozqgbAYWAIQtXcEA3wz6McbePrK0p8QufAznQJ6dGXgKmleNOkYGkx+qGxIbsx
         /HV6tq9GqnfRDYwLPLsxCBmwqbnv18kqlyziA/XE7M0ugzvitkqT2X2px1NWyBMiOKn6
         3qPVQXgh3JVng6hFuf6/ElIy16QHxsOO25Uws0zocJaRnG8OD3eeIKKgxSj7mtlYtAAM
         N7w7qgvCrdDtofeIv2HwFHjfqAZmTuCa5TW15Sa9Y1W+/Pj7nXdzP6epbHDHpCrMzOMT
         XKRw==
X-Forwarded-Encrypted: i=1; AL+hErHAnRoqNmVn8AvQLz3DqQP/ajWasvatdTyzkyDF5hmspJYFbTGcIPy+3cviAh7kegwRLQ9GlmO5w4X7S+/XSjoQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/JGZo1nLOIaDG5HuvDLdleOnB80eo73yevgFtvnn2XMsX0Dorz
	W1g2xMviSYMFjqH5f0sfFH6KTGtOdubqybbj6X31OPy/L9P+vV15lsGbNk8XZNzAWRSzkxCi9qR
	m1WLoTGwNb6vpfaZTHybvHApsnzkSf7wdtHzBVG2ZkA==
X-Gm-Gg: AZFdTZfMxtO5IL+nH8gM8IQcErArGT6B5wogRQAmTPK8B/gJuvkmG0eokP+OnJh4kIv
	DhZvHy8+vkITeGLAW/QKTY9Lbp0BqVL10zBM2vJD3azqnIpvHaRoBycRC2h/j+nmZ2P7WhX6UHh
	Lj1VonI4hfZOHPmyQVttwHdtbfCjQa64cetVMuPnesdvObZQN0fW3L89UXOQZ5ThNlXbZH0xEB6
	PKBiZQUswPr8xIVEGRVaQBzEfboOYiEkW5sHParrW+K5hJs2ZTpbojVdOtBCDxX3fXlrCiVex4b
	q9wI34fTk2szrll7kYkptIXoYDflY5V4yHNxKympbfyfhd+ircm3YUs0rypLTVYbe9GvE5oaOoq
	cWkiL6ynbfU8uIMWLScJqSQeposNR850Td7C0M89ZcogPTC/KRS8U/eb+2Bg0xkjICt1vkEg=
X-Received: by 2002:a05:6402:2812:b0:6b8:ac39:bb96 with SMTP id
 4fb4d7f45d1cf-6bcc1d0a4a0mr1582552a12.12.1796403467752; Fri, 04 Dec 2026
 08:57:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-6-raghav.s@samsung.com>
In-Reply-To: <20261203151046.1562399-6-raghav.s@samsung.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 16:57:35 +0000
X-Gm-Features: Aa3M54oJY03NLXWzx-bdqV2Q3ofAKMmSYu32UgxEFcQg7yMsIVVd1p4bWSH_Tw0
Message-ID: <CADrjBPp6TUzQ1UvqJsSqDb5ac7dvaNgHK=PUEDVodqeOeWhUJg@mail.gmail.com>
Subject: Re: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_085750_488141_7770A0AB 
X-CRM114-Status: GOOD (  21.76  )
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 15:10, Raghav Sharma <raghav.s@samsung.com> wrote:
>
> From: Alim Akhtar <alim.akhtar@samsung.com>
>
> PLLs 4313 are found in the Exynos8855 SoC and it is similar
> to pll_531x except for PLL_CON8 offset, so re-using code for
> pll_4313.
>
> Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
>  drivers/clk/samsung/clk-pll.h |  1 +
>  2 files changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
> index 3d837bd74355..7b0756127306 100644
> --- a/drivers/clk/samsung/clk-pll.c
> +++ b/drivers/clk/samsung/clk-pll.c
> @@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
>         u64 mdiv, fout = parent_rate;
>
>         pll_con0 = readl_relaxed(pll->con_reg);
> -       pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       if (pll->type == pll_4313) {
> +               /* Offset for PLL_CON8 which hold FDIV different for PLL_4313
> +                * which is PLL_LOCKTIME_OFFSET - 0x4
> +                */
> +               pll_con8 = readl_relaxed(pll->lock_reg - 4);
> +       } else {
> +               pll_con8 = readl_relaxed(pll->con_reg + 20);
> +       }
> +
>         mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
>         pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
>         sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
> @@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
>         case pll_309:
>         case pll_531x:
>         case pll_4311:
> +       case pll_4313:
>                 init.ops = &samsung_pll531x_clk_ops;
>                 break;
>         case pll_1031x:
> diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
> index 2457cf47c109..4825e1f5b9db 100644
> --- a/drivers/clk/samsung/clk-pll.h
> +++ b/drivers/clk/samsung/clk-pll.h
> @@ -49,6 +49,7 @@ enum samsung_pll_type {
>         pll_0718x,
>         pll_0732x,
>         pll_4311,
> +       pll_4313,
>         pll_1017x,
>         pll_1031x,
>         pll_a9fracm,
> --
> 2.34.1
>

