Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 358E1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 10:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f780yC4o;
	dkim=pass (2048-bit key) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=S6mqng62
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TlscxpZeKkP0vfI5wM7mVHiwmzhKNyJkedQiF2ABKJ8=; b=f780yC4oEfyGfy
	356OQFY684gPs2G0MNikJS/HpQM12Q7Gg3h2lGjbfj3jJAojZeBwj4rQJ/YeYqwPnXxqvlQVA74mJ
	TNETeZQNSmCzTcAJSa3radXVUIGtBZiwEYMJfbKkg2rs64y1WlabEgXOk3+Ynl4BuwTs4baZJ2B46
	IWNzXXwvaoG3GZoOdJ2XkzoWD9rzeNrcnD1PhcnE2TwosGnZDD1McvJtojvcS+KDUQjxpd9jA0mJz
	nslk3lC22jyp+sA1Vo3ojIc2/QmM5Xa3mQhSAe6kKoQrxXEy18gnR9MGVM4e2ViNZXHCv0T+fxvhs
	y3jw+vz+mnSam1wyMGIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ43r-0000000EA6C-02jY;
	Thu, 03 Dec 2026 10:29:11 +0000
Received: from mout02.posteo.de ([185.67.36.66])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ43n-0000000EA57-2I4P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 10:29:10 +0000
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 6C349240107
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 11:29:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1796293743;
	bh=TlscxpZeKkP0vfI5wM7mVHiwmzhKNyJkedQiF2ABKJ8=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:From:Content-Type:
	 Content-Transfer-Encoding:From;
	b=S6mqng62BzN5ol+NZwb4+gYomUeb0T3o59QPcbguoVyqyJuJKO5eFbljvW9bKyvSK
	 3EVGftayUd2V2VdhYLxF5dgGd7DO6X2nTqxf5I6aXF3x6A3NWMzuQyb/LufcPZA2RG
	 B9P0BqumSnH8/If++K2DbuSiPYmmRGX2n3QTfU9yOIHx6JMclwOOM9AIOHcsOo2GDn
	 f1QmM8KHEi7MsCwiLl7qs+9SyYb9Eab0ty8fJkk2q6ivSt7XSIVufn4uiXVRARD2QB
	 b2R6rt7PlI2gpca+Dt1WbM0ArlDQS4MiCrNQXuMRZV42JOP26fwPTbRQJOq/sXxXXU
	 ZkDCHgkR8xRZA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jg9pN4L4cz9rxW;
	Thu,  3 Dec 2026 11:29:00 +0100 (CET)
Message-ID: <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
Date: Thu, 03 Dec 2026 10:29:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
To: Jisheng Zhang <jszhang@kernel.org>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
References: <20261130170352.12853-1-jszhang@kernel.org>
 <20261130170352.12853-8-jszhang@kernel.org>
From: Richard GENOUD <richard.genoud@posteo.net>
Content-Language: en-US, fr
In-Reply-To: <20261130170352.12853-8-jszhang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_022907_878878_0859F72D 
X-CRM114-Status: GOOD (  23.07  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jisheng,

Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> Support the SoC and MCU reset controls exposed by the SL2610 system
> controllers. Match the MFD-created platform devices, use the parent
> syscon regmap and register each reset provider against the parent DT node.
> 
> Handle both pulse resets and sticky resets with assert/deassert controls.
> 
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> ---
>   drivers/reset/Kconfig        |  13 ++
>   drivers/reset/Makefile       |   1 +
>   drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
>   3 files changed, 238 insertions(+)
>   create mode 100644 drivers/reset/reset-sl2610.c
> 
> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index eda9c698a95f..981d3ec29595 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -358,6 +358,19 @@ config RESET_SUNXI
>   	help
>   	  This enables the reset driver for Allwinner SoCs.
>   
> +config RESET_SL2610
> +	tristate "Synaptics SL2610 Reset Driver"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM
> +	depends on MFD_SL2610_SYSCON
> +	help
> +	  Support the reset controllers in the SoC and MCU system control
> +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset lines
> +	  are supported.
> +
> +	  To compile this driver as a module, choose M here. The module will
> +	  be called reset-sl2610.
> +
>   config RESET_TENSTORRENT_ATLANTIS
>   	tristate "Tenstorrent atlantis reset driver"
>   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> index 489fafd6bbe3..d28276a4f2ea 100644
> --- a/drivers/reset/Makefile
> +++ b/drivers/reset/Makefile
> @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
>   obj-$(CONFIG_RESET_SIMPLE) += reset-simple.o
>   obj-$(CONFIG_RESET_SKY1) += reset-sky1.o
>   obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
> +obj-$(CONFIG_RESET_SL2610) += reset-sl2610.o
>   obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
>   obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
>   obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
> diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> new file mode 100644
> index 000000000000..dc55a05d29d8
> --- /dev/null
> +++ b/drivers/reset/reset-sl2610.c
> @@ -0,0 +1,224 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2026 Synaptics Incorporated
> + *
> + * Synaptics SL2610 reset driver
> + *
> + * Author: Jisheng Zhang <jszhang@kernel.org>
> + */
> +

[...]

> +
> +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> +			       unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return -ENOTSUPP;

Prefer EOPNOTSUPP over ENOTSUPP

> +
> +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> +				 unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return 0;
> +
> +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_reset(struct reset_controller_dev *rcdev,
> +			      unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> +
> +	if (cfg->sticky)
> +		return -ENOTSUPP;
ditto



