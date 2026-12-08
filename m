Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C96606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=10JF90k+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YIVBO0+j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vwmmzn+23KtQgdekzNiMdU9TduZaL8WaRkV/Bi29Zno=; b=10JF90k+O8QKd4
	CLSfxE3LiMInI4T2Yt6GO1KE1ZFoL5yZ01+d0FwBNH5dMUlnShX730FJnlsY1UuR63cC8i1MfaBy5
	yDydEuwJ8SPw5ee5ustZVsZqQY9BuLZdBmajdcfPoG+xbn0T1V371wLuXDlC067rNYpyqQKS9iYI/
	t51T5CNhUCbhxWNWugJGbAtQwyFThV5TSuSrrA2+YJijZ++R6syI6B8eXaPKX9J1ZiTU5BBi3Mkve
	sCzrvzeYYLjP2/OHt1hr1pYr2Z0UY0m5N7mi/0PhHY642FVjvm04wePl5gCo1tIL+szib1T9kEcR7
	Qv14L7GZCjb29n8q0ddA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajvT-00000007uXH-1uhZ;
	Tue, 08 Dec 2026 01:23:27 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajvS-00000007uWv-1xNc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:23:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D30A9415AA;
	Tue,  8 Dec 2026 01:23:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9B91F00936;
	Tue,  8 Dec 2026 01:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693005;
	bh=vwmmzn+23KtQgdekzNiMdU9TduZaL8WaRkV/Bi29Zno=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YIVBO0+j4wio7Zw/d+84zo7e2muq77oB3f722Cb9m6NGm6oJ3JSTTxYtsoY7nP24o
	 Xh40C2GYAOIIEAm7rcLgM/1YXWWy/ilqO2QPOCKMl6LH5nAIPizM0YTzjSsj7+IYgc
	 gir7cWJxN8ZVTJWMuppLomWQwR7dLf1dUaNWKmA6JdSdivVmjD5QMGn1f5vCxyL5Kl
	 tDjWoKwCvGCXQKD2c2vculted1iezFCaFf5f3dsTaiuXPK0j3T1543p0DynYDQXnTp
	 MX6OQPRuYy9C+oVV4lLEPzyo9CBmNyroFHWDt6+aztkKogzmud9l5dBv86vQJjE1tV
	 74Hgjp2N/AGjA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 09/13] clk: berlin: add Synaptics clock controller
 helpers
From: Brian Masney <masneyb@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
 Richard GENOUD <richard.genoud@posteo.net>, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261204140732.31223-10-jszhang@kernel.org>
References: <20261204140732.31223-1-jszhang@kernel.org>
 <20261204140732.31223-10-jszhang@kernel.org>
Date: Mon, 07 Dec 2026 20:23:13 -0500
Message-Id: <179669299379.98726.13325389883623259631.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=1693; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=tGUMvlJ7o8ERros/jOLa2yojGhz3H13otVU+y3WY7/k=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFY5hSr0j8zmT6ZucYPqk9ZP7CCF+T5ht20ssP55jJp
 k5bKlLeUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwETOmTD8T72ewmcXvtel6GqV
 VXHDsnv2VwMvBHsoeK+3XPQt8oyOIiPDrRd/Gb//Vl8d8Ne/a19UduDEaVM5Nnsvbjt/k9Hijfg
 zXgA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

> Add the configurable divider and gate clock implementation shared by
> Synaptics system controllers. Provide the MCU system manager helper for
> registering its fixed clocks, gates and peripheral dividers.
> 
> Keep clock resources managed by the MFD clock device and obtain the
> register range and provider node from its parent.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
> +struct clk_hw *sl_clk_register(struct device *dev, void __iomem *reg,
> +			       const char *name, const char * const *parent_names,
> +			       unsigned int num_parents, unsigned long flags,
> +			       spinlock_t *lock)
> +{
> +	struct clk_init_data init = {};
> +	struct sl_clk *clk;
> +	unsigned int i;
> +	int ret;
> +
> +	if (!dev || !reg || !name || !parent_names || !num_parents ||
> +	    num_parents > SL_MAX_PARENTS || !lock)
> +		return ERR_PTR(-EINVAL);
> +
> +	for (i = 0; i < num_parents; i++)
> +		if (!parent_names[i])
> +			return ERR_PTR(-EINVAL);
> +
> +	clk = devm_kzalloc(dev, sizeof(*clk), GFP_KERNEL);
> +	if (!clk)
> +		return ERR_PTR(-ENOMEM);
> +
> +	clk->dev = dev;
> +	clk->reg = reg;
> +	clk->lock = lock;
> +
> +	init.name = name;
> +	init.ops = &sl_clk_ops;
> +	init.parent_names = parent_names;

Use parent_data instead of parent_names.

I see that Sashiko gave quite a bit of feedback about this driver and
the bit that I glanced at looks legit, so I'm not going to look further
at this driver. If you use a LLM, you can have it use the clk.md file
that I have at [1] to help you further.

[1] https://github.com/masoncl/review-prompts/pull/123

Brian

-- 
Brian Masney <masneyb@kernel.org>

