Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647B0606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 11:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YhqCdutk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkEyJdkM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ztq1/H2TCgOQWgxh5GR89bt5L/bvKeElQpCuM8W1WxE=; b=YhqCdutktveV5vj2doxsqceF8w
	a9SBuj+eHGwU8uxwlnELLiAjjT/MdQZBQ8AhDiZnnnyPCN/ux78gMjZd86j0IsIqt+jxsYK38Svv0
	O7nOxzaXd5Kg1HuhsvQiRTzsYaBs/AQwrELaKkHMsau9Jcg7v0DcB93rPuela5AXyXAN7s6dJfuq8
	WKDsrKJ/UBFfKkG1xadsWeqBDS/269UqeOIRoEGXWqP0OSH778L4nqFDPfvGwjgsEUeCmLmu/9TBL
	UHA2K+hNCHYjRw7YI3kO+G8RAEHzVvWsvxZWc7Uu/Zgo/R/n9DxvpF0v4PizYTN+9Bw/6J0mJh7Va
	rZIeBPbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4oz-0000000EMpI-1N3J;
	Thu, 03 Dec 2026 11:17:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4ov-0000000EMp9-03CU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 11:17:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6116762727;
	Thu,  3 Dec 2026 11:17:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229B21F000C1;
	Thu,  3 Dec 2026 11:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296668;
	bh=Ztq1/H2TCgOQWgxh5GR89bt5L/bvKeElQpCuM8W1WxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JkEyJdkMh7VGL0YdEUppl9Ce2JDDdBk7MtmKMpYk90IP20rUYvANe58YoTKGs0Rb9
	 vKeoh63uDpbK6cEs2OZGhVBFvnw50qF5dxYH8aBHVUoL4y3jUvPEtkOtLhSDzSd9Jv
	 fiIWR8iXbNoVoUltRNDzOkbLexzSUcEy3hnmLsJ6DMnNo7fC112Lg5VUl3f2TLhxgx
	 ASSQd9gCfmrP9UZpktq56meR+2bEpKzp1X2F01cZLOvFlVN2zZfNWixyDsGg/WTnGW
	 o/LncuxaH1ljJn7ZZ2iNM4SStdUxZaYH8145pQuaOAzOxTKapSDRI9DJobdxR6LRKt
	 79M9rjb+ITIAw==
Date: Thu, 3 Dec 2026 18:57:20 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: Richard GENOUD <richard.genoud@posteo.net>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v3 07/13] reset: add Synaptics SL2610 reset controller
 support
Message-ID: <axFLENpRAYMS7omd@xhacker>
References: <20261130170352.12853-1-jszhang@kernel.org>
 <20261130170352.12853-8-jszhang@kernel.org>
 <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cebd31b1-a246-4c58-8a97-f784a0c612dd@posteo.net>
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

On Thu, Dec 03, 2026 at 10:29:02AM +0000, Richard GENOUD wrote:
> Hi Jisheng,
> 
> Le 30/11/2026 à 18:03, Jisheng Zhang a écrit :
> > Support the SoC and MCU reset controls exposed by the SL2610 system
> > controllers. Match the MFD-created platform devices, use the parent
> > syscon regmap and register each reset provider against the parent DT node.
> > 
> > Handle both pulse resets and sticky resets with assert/deassert controls.
> > 
> > Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
> > ---
> >   drivers/reset/Kconfig        |  13 ++
> >   drivers/reset/Makefile       |   1 +
> >   drivers/reset/reset-sl2610.c | 224 +++++++++++++++++++++++++++++++++++
> >   3 files changed, 238 insertions(+)
> >   create mode 100644 drivers/reset/reset-sl2610.c
> > 
> > diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> > index eda9c698a95f..981d3ec29595 100644
> > --- a/drivers/reset/Kconfig
> > +++ b/drivers/reset/Kconfig
> > @@ -358,6 +358,19 @@ config RESET_SUNXI
> >   	help
> >   	  This enables the reset driver for Allwinner SoCs.
> > +config RESET_SL2610
> > +	tristate "Synaptics SL2610 Reset Driver"
> > +	depends on ARCH_BERLIN || COMPILE_TEST
> > +	depends on OF && HAS_IOMEM
> > +	depends on MFD_SL2610_SYSCON
> > +	help
> > +	  Support the reset controllers in the SoC and MCU system control
> > +	  blocks of Synaptics SL2610 SoCs. Both pulse and sticky reset lines
> > +	  are supported.
> > +
> > +	  To compile this driver as a module, choose M here. The module will
> > +	  be called reset-sl2610.
> > +
> >   config RESET_TENSTORRENT_ATLANTIS
> >   	tristate "Tenstorrent atlantis reset driver"
> >   	depends on ARCH_TENSTORRENT || COMPILE_TEST
> > diff --git a/drivers/reset/Makefile b/drivers/reset/Makefile
> > index 489fafd6bbe3..d28276a4f2ea 100644
> > --- a/drivers/reset/Makefile
> > +++ b/drivers/reset/Makefile
> > @@ -42,6 +42,7 @@ obj-$(CONFIG_RESET_SCMI) += reset-scmi.o
> >   obj-$(CONFIG_RESET_SIMPLE) += reset-simple.o
> >   obj-$(CONFIG_RESET_SKY1) += reset-sky1.o
> >   obj-$(CONFIG_RESET_SKY1_AUDSS) += reset-sky1-audss.o
> > +obj-$(CONFIG_RESET_SL2610) += reset-sl2610.o
> >   obj-$(CONFIG_RESET_SOCFPGA) += reset-socfpga.o
> >   obj-$(CONFIG_RESET_SUNPLUS) += reset-sunplus.o
> >   obj-$(CONFIG_RESET_SUNXI) += reset-sunxi.o
> > diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> > new file mode 100644
> > index 000000000000..dc55a05d29d8
> > --- /dev/null
> > +++ b/drivers/reset/reset-sl2610.c
> > @@ -0,0 +1,224 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Copyright (C) 2026 Synaptics Incorporated
> > + *
> > + * Synaptics SL2610 reset driver
> > + *
> > + * Author: Jisheng Zhang <jszhang@kernel.org>
> > + */
> > +
> 
> [...]
> 
> > +
> > +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> > +			       unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return -ENOTSUPP;
> 
> Prefer EOPNOTSUPP over ENOTSUPP

The reset core use ENOTSUPP, so I follow its style.

Hi Philipp,

which do you prefer?

Thanks
> 
> > +
> > +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> > +
> > +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> > +				 unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (!cfg->sticky)
> > +		return 0;
> > +
> > +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> > +}
> > +
> > +static int sl2610_reset_reset(struct reset_controller_dev *rcdev,
> > +			      unsigned long id)
> > +{
> > +	struct sl2610_reset_priv *priv = to_sl2610_reset_priv(rcdev);
> > +	const struct sl2610_reset_cfg *cfg = &priv->cfgs[id];
> > +
> > +	if (cfg->sticky)
> > +		return -ENOTSUPP;
> ditto
> 
> 

