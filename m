Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA6C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dW4iDqoW;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YfXkRF93
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=; b=dW4iDqoWSj/6hQ
	BHN1kEtr/5dHSLC6KT3+CVErApD3ZfmHm2s3ODN3jepsspdigFAfg4Hp3+DSWGV6H8yl+Kl3KSBSf
	IjiBigkMnitGzcFfO0FzsBgHXgWo2e0wmPxcHlDxB890DUm7YL63axvmzDv49qazoyschdrGpuiNj
	HLCBDWm1BqrUXvEnoqZjlwUuAAUaX4FptClzwbran53MeoDeWis5fYyvh5PzGvPjBdKuckqUMfdlx
	omcRxBX/VnXM0c5PRndZy0QLHEW54TNQp8cTyM132xf45N/VC9JDtj5BFVf2f0341Tznh49d4qgFO
	9tA4nscV8gttRkALNhoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38g-00000001Fy0-43UR;
	Fri, 11 Dec 2026 16:06:30 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc38Z-00000001Ft2-0Ib6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:06:24 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so782790f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797005181; x=1797609981; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=;
        b=YfXkRF93GsnbDd5w4EjByI3gBiuK2k9QWJVT5Togu/UlUylR2lWwkBMuc6FFCuA3J0
         J4FsUoVk2vb623lWhBSQH80bjLW+jjXlboResKJBihQO3wq/wB3VDlBVn5cjYtjPUubP
         BwEdozUuRuJuBGdgVtsSFQiNp3pD9t8Ylc7zyvGw4SSONpL9zM94zx47A8pOv0Gpp+nt
         vsqksExToZhHBr30IT8wiNcEdJjAxHn0gbXGhp10yJUMT8ICGbHcKz3C14dgv72oThpe
         eZfM5BbKzcwd5zt9Ke9uHUIDRDXovsmlabNm26cv4jiFNeTd8jauwVvMfykgyYAhh8g5
         zSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005181; x=1797609981;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2CMlt463CUUVLVL7LfyRspqYrncIeAvd/QbPjcbmECU=;
        b=F1lwHnFXwCk+pz+wU2CS8zwy0uDJZsvGV4c5bFCWoyWso3gcNAXnL7cAOilLRSYaUK
         bUFQGj7nB5mOJce+/r4LLh3adINtKC0rdXpbH0ZEk92lGHyX/nklHnIxEi0RGiqR9vFH
         DJ/NfLK9b2G/pd7o2NAUHK6JyYKA5Vxk/SZ9CrG7tk0uuIF0WH7Aac/iRfO232aJwSN0
         66tLjBJ8JtAREcrn2miEvuz/QpFC/u6vU/zvb2H8Ds5+6JyM4dgs1DfORaJVcvtHulVg
         Sm6+gRoCK53W/RyDUi8uN/X5+VuA1bCO8v5s6EwA/dOVqhCjkDmiFfPGMn4Q/ImPNEmU
         OX+Q==
X-Forwarded-Encrypted: i=1; AL+hErGz/GMjBRFSD+n4vZyPbOS9bTHUIlPKx+7mTFCsb+Olf6JEnN5ehy6Wo8xyVd9bc60cLfZLo2jqhYqua+9l0sXR@lists.infradead.org
X-Gm-Message-State: APuU4Z9VF/Z5/dR7uT9gE95VX6FyxJu0MmNAssLZ+Km+x5zAYZ8LvCab
	phBOsRHIRjDS1ET8iQL92yi+/jHHOrC3kHxP2a0eJL2ilxcjZYBQGSDtYIUrYUvUHJE=
X-Gm-Gg: AZFdTZdTxPrt33Q370aHGVuVdSa9x4zDIxwNmuOZxZ2N63XmhAQMEaue4+4zd7X3FcD
	84iz6i0h22NcI8kthj0eYC/Qu/jv78LzMljCRNM6IH80cuyEfjOCa8RnUl2vvgHdSXyCpXbay6M
	sQQkl33cN0hX1Uw/67zvsXS0f0LlzFf0EylQBMxEw8+8aAKQ+KVMzsKlcGaNysfTyiQGxWSDtWB
	XvYQN/D5LlDr9psPStJbG4adJzkezKeYvEHboqdQEblFni2wEeLgnIu6dMKUJv9ZbpYXqj1BMos
	57vq8H8haNWuifxb33g6rmrG/ywmfqk3nswbDBrsgEJXkx/Mbz48b1NkaCK52+I4Q17egbP6eSF
	58HqscxDxoXRCKJ0M9eM+C/BKIKYqb7KaOAAn+J3YEHERWTCwDUyB6/Si60ThwdSSkgJe7ZABoG
	HFngZA0TSEFNc9Ve+QxnDCkdKibTHDWniM3UxaZzgQBc9Yiu0/CbvMr8rV9Yt6qsHhAi0rnj+Er
	+j72SviQQD2viU+1uG+pBw8Vz6320wiUUDlqMQvEJDHOqruxsC8k8CDZ3+JWdoLKGwJTMLRjBBC
	OmLCN1Cb1nUQk30Ld+k851g2pnhUR1Z2baq8CjZBrOpd0sgX
X-Received: by 2002:a05:600c:4684:b0:4bc:2f0e:b8 with SMTP id 5b1f17b1804b1-4bc2f0e0470mr32528315e9.0.1797005181080;
        Fri, 11 Dec 2026 08:06:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341f72807sm5820167f8f.30.2026.12.11.08.06.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:06:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFT v4 08/14] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-8-c9c808b4a7ad@amlogic.com>
Date: Fri, 11 Dec 2026 17:06:16 +0100
Message-Id: <179700517685.4130260.14884316424203544511.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5513; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=3BvrzEvYE+eKs3Ojn+x5ed6VwrmqiCKMomnQcxcFBt0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNky8lWnNUpDtKumPv28dE94mMfpwLXpe7effvvVvd1Ec
 vnNH5M+d5SyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAiU18xMux80R7zadH3avkz
 AtF75LwzpPY3/b06+bGRfRjfH+0N/68x/LPaaTp9xt6V6RoJbw+4Rc3d+MTv9Z2vUo99/h5ZER7
 l+oIDAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_080623_158958_E0CF17EB 
X-CRM114-Status: GOOD (  25.90  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP0 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/gxbb.c | 259 +++++++++++++++++++++++++++++------------------
>  1 file changed, 158 insertions(+), 101 deletions(-)
>
> diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
> index 2d5128c0bf9e..69ba06c367f2 100644
> --- a/drivers/clk/meson/gxbb.c
> +++ b/drivers/clk/meson/gxbb.c
> @@ -115,6 +115,29 @@
>  #define HHI_BT656_CLK_CNTL		0x3d4
>  #define HHI_SAR_CLK_CNTL		0x3d8
>  
> +static struct clk_regmap gxbb_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * The GXBB and GXL fixed PLLs share this clock, but the
> +		 * pre-divider is fixed differently on each SoC:
> +		 *  - GXBB: divide by 4, 6 MHz input, 2.55 GHz output
> +		 *  - GXL:  divide by 3, 8 MHz input, 2 GHz output
> +		 */
> +		.flags = CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "fixed_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap gxbb_fixed_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -127,11 +150,6 @@ static struct clk_regmap gxbb_fixed_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_MPLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_MPLL_CNTL2,
>  			.shift   = 0,
> @@ -151,8 +169,8 @@ static struct clk_regmap gxbb_fixed_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "fixed_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&gxbb_fixed_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -192,6 +210,29 @@ static struct clk_fixed_factor gxbb_hdmi_pll_pre_mult = {
>  	},
>  };
>  
> +static struct clk_regmap gxbb_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_HDMI_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/* The pre-divider: divide by 1, 48 MHz input */
> +		.flags	= CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO,

I (and sashiko) have already commented on this. It is annoying to see it
un-adressed and nothing clearly explaining why it stays that way.

I should not to fish in your big series to see if the comments are addressed
or not.

Please reply comments, triming your reply when you disagree or have a question.
Do not reply to say "ok, I'll do it", just do it.

There are other unadressed points from v3. Please also address sashiko concerns
or clearly explain why you think they do not apply.

> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "hdmi_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&gxbb_hdmi_pll_pre_mult.hw
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * Display directly handle hdmi pll registers ATM, we need
> +		 * NOCACHE to keep our view of the clock as accurate as possible
> +		 */

what you claim here is wrong. NOCACHE rereads only if this predivider is read.
When display changes this behind CCF back, the cache value the PLL gets goes
stale. This is how it is.

> +		.flags = CLK_GET_RATE_NOCACHE,
> +	},
> +};
> +
>  static struct clk_regmap gxbb_hdmi_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -204,11 +245,6 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_HDMI_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_HDMI_PLL_CNTL2,
>  			.shift   = 0,
> @@ -229,7 +265,33 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
>  		.name = "hdmi_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
>  		.parent_hws = (const struct clk_hw *[]) {
> -			&gxbb_hdmi_pll_pre_mult.hw
> +			&gxbb_hdmi_prediv.hw
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * Display directly handle hdmi pll registers ATM, we need
> +		 * NOCACHE to keep our view of the clock as accurate as possible
> +		 */
> +		.flags = CLK_GET_RATE_NOCACHE,
> +	},
> +};
> +
> +static struct clk_regmap gxl_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_HDMI_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * The pre-divider: divide by 1, 24 MHz input.
> +		 * The same applies to below.

This sentence refers to nothing: there is no other pre-divider below.

The divide-by-1 statement has the same problem Carlo raised on S7 in
v3. The clock is read-only and reports what the register holds, so the
comment can only go stale or be wrong. On S7 the stated value was wrong
(N = 3), and Carlo suggested dropping the sentence. v4 fixed the value
on S7 only. The other read-only pre-divider comments of this kind (axg,
a1, g12a, s4, meson8-ddr, gxbb hdmi, sm1 gp1) should get the same
treatment.

-- 
Jerome


