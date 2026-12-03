Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E190E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S6rWeB/5;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZrrGazld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=; b=S6rWeB/5YHs1MW
	sH0ND/daY1p1ASY924cuB7BcyhRKYLYGVEgAW68EQkzbtsaNUl0QlH1GQtzuN0XCBUpkmMC2UyvxC
	q1xf11gofqieAx6s167CS+w4ITn5xbWRsATawvs1c5IrKPM5ukghlpTd6ikF/g+zOYIxxz+GIqdel
	zNsAO39xZhlYHwmXkx8mXw4lJa/x65/WQH7kDPZI6P6gHdi3GhREsdAhKjJEcGcko5T0UiyaUSZHV
	4QWEuL9nC/IVuYKDNKrWXXqJO9azMHD6lNwPAEe35BNmiM2LJSwv3uh1BgHo5O5Nxu+IpZKvN/YoN
	fHcu79BaTReWNIg5NyoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mM-0000000F8rl-2QHp;
	Thu, 03 Dec 2026 15:31:26 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mF-0000000F8d7-0fRI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:21 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1960716566b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311877; x=1796916677; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=ZrrGazld9dBkp8UsYLc26RqefgaXda9n538OV7oYErl/GceTkPm2P2qrlsA0t37am2
         B7MOVo/1fTqZYTAB8E0qx/6wDtVhrUAd2kfShpwasGDnyiSwRdLW9061OHPXTAu4y4Jx
         btSEHX2wkRoEWsG7PlHWolvAf2bzSsvwTejmVAl/xOqHkkPi0k679BX4Eca9lm8D1xd+
         FG3bIAKinfdwi7CbJ77GrDWXhrLCA8GPanR/RFkEv0azSGzRu0UGAHok/p6VxaxbeLm/
         LQAOlG1CLVPzQxWeL4qcD2p+aOEAG+014cc2z8qv8GBc5bhn6o92LZwvdOtODq2oG359
         2cVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311877; x=1796916677;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=xwDxpTOGv1GHyA/NtVYyROH1ay0T52oiHEQZ/rGu44lkGbcZ44ILWTtMMXnGcI366z
         HDiMnEeK5qUzHMU57mXS6nQpvX/oBJ8sbKbMy4ai7GpGqcl1DwcHrUVpNFuIdS/ltwDD
         03scWMYf4dxK9KbJ3j5O+sFBIEzhdTRhulhChkiYLkOnMja/U85X63sIqP4EE2Kmpg8p
         pyayVlZ/jF8pu5JsiLYeZQBFV/jX5PGmJGjG/XozMwzidBjORE7YOCqTzsE6y+JBljtC
         Y8wlCsn9198zJ/GyFZF8pSUtcmvGYMDUryJ9KHYpaEjfMBC7VZkFooNJoPY/VMdSnZZ6
         bEcA==
X-Forwarded-Encrypted: i=1; AL+hErHUmDs4AZN8S+F5aWLqZ46LKnvh0jhZc3aY48fp+ooJmizvWZ8WvUuF+aTfAeN/Efo9lE6/bdza8cPMgpukZp+B@lists.infradead.org
X-Gm-Message-State: APuU4Z9Nkr076AGR67Lh8XlrrwYH9hzoEK896MJzQmXRfqwqDfpYdC2z
	c10VHLSIgPraQwcAZAwuyhgAqE3k5fXgiDi6cfocbUFeaxPiH3fhxVg5k6b7BhRMyIo=
X-Gm-Gg: AZFdTZffafQJelnlBInxqM09QXz8jd8mppfbr1w1zhYfwxXY4N/iT/HTvFnfq8RrjnA
	xP34+daJCpVcw9Mj86+BflrjSgz811UGUV6qVJ6q2d3g+qP6pRinqU2lSNEStOH983PCYCFDriE
	sTHnF1bDym9/C8MO/l1oMKgAxJQlY/lNbKqkZFUNS+5yuDYWXlHkQLq3ieJdciny+4whKR6DW0c
	5bMeXUM4w+eI6DTD87amzr7+vRJ0H+ce6wgNoNFqUEvsB0twlgICYRL0vCMRMTXBOOF4PB8O+9r
	ZofFCB7X4PLsRU2rupH8WEMtIIVkN8TS2ly+QGhiw2Us5fg6Dl7QlzrFFtRLCHlHTfhioM++2+O
	sSL0a785EYdU28I4wr/IGupFIChYUsavc7WkZA/dz4obx+LJU3ECyEdSYY37nRWGDOJQ/P92TXC
	y0n23i0gupmYn4g0R4YCacNf7qu9pDbt5uhsws+WHfVaIW+HQMUvgAgda2VEjtjh0zR3B/ra3C2
	O10GfbF0/QJleCqyhRJiJuvLeJkAtuM0PCgagtoyyHHo918lk1PflZ5a8WpwQJmKLEKgW5nQH8o
	bbS42x5Zb+u/iza3j7h5ul1MgIzY+CS/EzUAWUlZQaozKTTS6zjt6F2IO6XwakOcsOC29w==
X-Received: by 2002:a17:906:ee85:b0:c51:8d51:2907 with SMTP id a640c23a62f3a-c518d512fe8mr2671152966b.36.1796311877302;
        Thu, 03 Dec 2026 07:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm82078640f8f.6.2026.12.03.07.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC RFT v3 12/13] clk: meson: t7: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.12375491563355304515.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6225; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=pjYszQy58bkpou5JkxEBTYTSFa8OR2E3bzOB+5mEIxQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZS6hyJXFaP7i+3jjV/+7nznPUFH6M81mLhDnduw
 a//NOs6SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJH3Bgz/lALsNlr6H7j3b26G
 ouOBtTPWpx5+WqT5XGnL6ehu1yOHpzH803skM/0M9+zuNSamOqvCli9JuiJnl7Z/Xr3m0k++M26
 +ZgQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073119_249610_D403B92E 
X-CRM114-Status: GOOD (  24.39  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/t7-pll.c | 192 +++++++++++++++++++++++++++++++++++----------
>  1 file changed, 150 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa36..fb20e9e5f991 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c
> @@ -71,6 +71,34 @@
>  #define MCLK_PLL_CNTL4		0x10
>  #define MCLK_PLL_STS		0x14
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table t7_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap t7_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */
> +		.flags = CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp0_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct pll_mult_range t7_media_pll_mult_range = {
>  	.min = 125,
>  	.max = 250,
> @@ -97,11 +125,6 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP0PLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP0PLL_STS,
>  			.shift   = 31,
> @@ -119,10 +142,11 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp0_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp0_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -144,6 +168,24 @@ static struct clk_regmap t7_gp0_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_gp1_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP1PLL_CTRL0,
> +		.shift	= 16,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp1_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  /*
>   * Compared with GP0 PLL, GP1 PLL is a newly designed PLL with
>   * a DCO range of 1.6GHz to 3.2GHz.
> @@ -171,11 +213,6 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP1PLL_CTRL0,
> -			.shift   = 16,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP1PLL_STS,
>  			.shift   = 31,
> @@ -193,10 +230,11 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp1_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp1_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -218,6 +256,24 @@ static struct clk_regmap t7_gp1_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_hifi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HIFIPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "hifi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct reg_sequence t7_hifi_init_regs[] = {
>  	{ .reg = HIFIPLL_CTRL1, .def = 0x00000000 },
>  	{ .reg = HIFIPLL_CTRL2, .def = 0x00000000 },
> @@ -239,11 +295,6 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = HIFIPLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HIFIPLL_CTRL1,
>  			.shift   = 0,
> @@ -267,10 +318,11 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hifi_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_hifi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -292,6 +344,32 @@ static struct clk_regmap t7_hifi_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_pcie_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = PCIEPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,

So it means the valid value being, it divides by 2 at least ? 

> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "pcie_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * The PCIe prediv register reads zero on power-on.
> +		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
> +		 * which gets cached by CCF. The PCIe PLL enable callback
> +		 * later writes a valid non-zero divider value. Use
> +		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
> +		 */
> +		.flags = CLK_GET_RATE_NOCACHE,

DCO registers first so the no cache is not necessary and would not have
been a correct solution anyway

-- 
Jerome


