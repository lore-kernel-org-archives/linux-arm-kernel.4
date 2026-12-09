Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A94606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v+zaaO1e;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANIgdBNX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xHQ644P+oSjGPyeb2qDXfthjCFmq8wJeNlk5wV1KGM4=; b=v+zaaO1efynhddDLEUDMcy04cs
	+swdqsZu7V9lnXw7UG5sHIp9eVks/QOVJj6ELlKj4WURzK+6p6CthWpLeSIKN05U4mPUEyaha/H+S
	vrX5inIuCyHXlhfJocNp97/hIza6SkBu2+JVuxOSQB+/vFYFY08JsVfscsr+zx4w2DZ5KM+bevvLK
	elVFgD/ZLzkr0y6T8pcpfoTBaZZ8V3J487QXGF3CTSMyn+G1T32foRAvLfmo8pHCvy1vVymKAxnMQ
	0MuTFI/VeMFnr8w50XgOYidhkx6yLtWRwyJWVS8GhhrlnI9L001jWzL8J22phqkPTODfnd5w+YXuj
	C5sRPqWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOfX-0000000DI6t-3XdT;
	Wed, 09 Dec 2026 20:53:43 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOfQ-0000000DI2Y-0OXb;
	Wed, 09 Dec 2026 20:53:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 79FE460F89;
	Wed,  9 Dec 2026 20:53:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1EF1F0092B;
	Wed,  9 Dec 2026 20:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849615;
	bh=xHQ644P+oSjGPyeb2qDXfthjCFmq8wJeNlk5wV1KGM4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ANIgdBNXxXLrfF+Zzg1tmBhKi0dQT/CWsvxT6C8dSxYsXwdzVAvN4c6neuFrNLUvY
	 /e5E8WnsvQ/8tifLSYzHTKt5VBVjXK6VripMQvMJnko1QAZMKq9QUhmBrANcgcPwOv
	 Ww3s30vebrlvcYevGyplTz9b0xQ7CEdpfUhPW4jI/4xRpNtlj49PFMManG2N2naG/o
	 gLivFzMh3jH6auPLVlS7TsFyf/IJlePq50f6GO7EVcVEkRnJoxLLSyiDM6xsDACUGW
	 8c7I2f/QVKOJnoKeXNGDRzIZIQq3r1aPT2sgH1ua8qYhmUv9lW1GYLN23nODY3eqq0
	 YluWu4zXXDKZQ==
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
From: netdev-bot+sashiko@kernel.org
To: zelong.dong@amlogic.com
Cc: neil.armstrong@linaro.org, khilman@baylibre.com, robh@kernel.org,
 martin.blumenstingl@googlemail.com, jbrunet@baylibre.com, mkl@pengutronix.de,
 mailhol@kernel.org, linux-kernel@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 09 Dec 2026 20:53:34 +0000
Message-ID: <179684961400.3144.9255049231454537111@kernel.org>
In-Reply-To: <20261208064513.857997-3-zelong.dong@amlogic.com>
References: <20261208064513.857997-3-zelong.dong@amlogic.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In flexcan_probe() (drivers/net/can/flexcan/flexcan-core.c),
  the new 'core' clock lookup throws away every error from…
- [Medium] flexcan_probe() calls devm_platform_ioremap_resource(pdev, 1)
  for every FlexCAN instance, whatever its devtype, and treats -EINVAL…
- [Medium] The Amlogic top-level registers (TS: TS_EN | EXT_TICK_EN |
  TICK_VAL=10; CTRL: GLITCH_FILTER_EN | GLITCH_FILTER_SEL=2) are written…
- [Low] flexcan_probe() adds `if (PTR_ERR(transceiver) == -ENODEV)
  transceiver = NULL;` after devm_phy_optional_get(), and the commit…

--

can: flexcan: add support for Amlogic A9 SoC

This adds a devtype for the FlexCAN controller on the Amlogic A9 SoC. It
programs an extra top-level register block once during probe. It also adds
an optional "core" clock and changes how -ENODEV from the PHY lookup is
handled.

> diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
> index e9b8226782135..ec910f75ed053 100644
> --- a/drivers/net/can/flexcan/flexcan-core.c
> +++ b/drivers/net/can/flexcan/flexcan-core.c

[ ... ]

> @@ -1354,6 +1392,22 @@ static void flexcan_set_bittiming(struct net_device *dev)
>  		return flexcan_set_bittiming_ctrl(dev);
>  }
>  
> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> +{
> +	u32 reg;
> +	struct flexcan_top_regs __iomem *top_regs = priv->top_regs;
> +
> +	reg = FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> +	priv->write(reg, &top_regs->ts);
> +
> +	reg = priv->read(&top_regs->ctrl);
> +	reg &= ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> +	reg |= FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
> +	priv->write(reg, &top_regs->ctrl);
> +}

[Severity: Medium]
Are these TS and CTRL settings lost once the device runtime-suspends?

The only caller of flexcan_top_level_init() is register_flexcandev() during
probe, and register_flexcandev() ends with pm_runtime_put(). None of the PM
paths write the top-level block again:

flexcan_runtime_resume()
    return flexcan_clks_enable(priv);

flexcan_noirq_resume() -> pm_runtime_force_resume() uses the same callback.
flexcan_resume() goes through flexcan_chip_start().

The A9 DTS in this series uses power-domains = <&pwrc PWRC_A9_CAN0_ID>.
meson-secure-pwrc declares that domain as SEC_PD(A9_CAN0, 0), so it is not
always-on, and genpd can power it off as soon as the device suspends after
probe.

If that resets the top block, the first flexcan_open() would run
pm_runtime_resume_and_get() -> flexcan_runtime_resume() ->
flexcan_chip_start() with the timestamp tick and glitch filter back at reset
values. Is that expected? This devtype uses USE_RX_MAILBOX, and
can_rx_offload relies on those timestamps to order received frames.

Could this be called from flexcan_chip_start() or from the runtime resume
path instead?

[ ... ]

> @@ -2106,7 +2165,9 @@ static int flexcan_probe(struct platform_device *pdev)
>  		return PTR_ERR(reg_xceiver);
>  
>  	transceiver = devm_phy_optional_get(&pdev->dev, NULL);
> -	if (IS_ERR(transceiver))
> +	if (PTR_ERR(transceiver) == -ENODEV)
> +		transceiver = NULL;
> +	else if (IS_ERR(transceiver))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(transceiver),
>  				     "failed to get phy\n");

[Severity: Low]
Can this new -ENODEV branch ever be taken? devm_phy_optional_get() already
turns -ENODEV into NULL:

drivers/phy/phy-core.c:devm_phy_optional_get() {
	struct phy *phy = devm_phy_get(dev, string);

	if (PTR_ERR(phy) == -ENODEV)
		phy = NULL;

	return phy;
}

Its kernel-doc also says -ENODEV will not be returned, and the
!CONFIG_GENERIC_PHY stub returns NULL.

The commit message says:

  The transceiver PHY is optional on this SoC, so treat -ENODEV returned by
  devm_phy_optional_get() as "no PHY" instead of failing the probe.

If an A9 board did fail probe in the PHY lookup, the error was something
other than -ENODEV. It would still fail through the unchanged IS_ERR()
branch.

Could this hunk be dropped and the commit message updated?

> @@ -2124,6 +2185,10 @@ static int flexcan_probe(struct platform_device *pdev)
>  	}
>  
>  	if (!clock_freq) {
> +		clk_core = devm_clk_get(&pdev->dev, "core");
> +		if (IS_ERR(clk_core))
> +			clk_core = NULL;
> +

[Severity: Medium]
Should every error from devm_clk_get() be discarded here? That includes
-EPROBE_DEFER, -ENOMEM and a malformed clocks specifier.

The commit message says "A "core" clock is required in addition to "ipg"
and "per"". The binding in this series also lists core as a required clock
for amlogic,a9-flexcan.

When the lookup fails, probe continues with priv->clk_core == NULL and
flexcan_clks_enable() skips the clock. register_flexcandev() ->
flexcan_top_level_init() then accesses top_regs->ts and top_regs->ctrl,
followed by regs->mcr and regs->ctrl, with the core clock possibly gated.

A deferral is never retried in this case, so the device stays bound without
the clock, including across every runtime resume.

With the DTS in this series all three clocks come from the same clock
controller, so an ipg deferral right after this would currently hide the
problem. A different provider layout or a non-defer error would not.

Would devm_clk_get_optional() with errors propagated work here? A required
devm_clk_get() for the A9 devtype would be the other option.

[ ... ]

> @@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device *pdev)
>  	regs = devm_platform_ioremap_resource(pdev, 0);
>  	if (IS_ERR(regs))
>  		return PTR_ERR(regs);
> +	top_regs = devm_platform_ioremap_resource(pdev, 1);
> +	if (IS_ERR(top_regs)) {
> +		if (PTR_ERR(top_regs) != -EINVAL)
> +			return PTR_ERR(top_regs);
> +		top_regs = NULL;
> +	}

[Severity: Medium]
Will this print an error on every existing FlexCAN platform? When resource 1
is missing, __devm_ioremap_resource() logs it:

lib/devres.c:__devm_ioremap_resource() {
    ...
	if (!res || resource_type(res) != IORESOURCE_MEM) {
		ret = dev_err_probe(dev, -EINVAL, "invalid resource %pR\n", res);
		return IOMEM_ERR_PTR(ret);
	}
    ...
}

dev_err_probe() logs -EINVAL at error level. The i.MX, Layerscape, VF610,
LX2160, S32G and P1010 nodes each have one memory resource, and so does the
mcf5441x platform device. The binding also limits non-A9 nodes to one reg
entry. Each of these probes would now log something like "error -EINVAL:
invalid resource (null)".

register_flexcandev() only checks priv->top_regs before calling
flexcan_top_level_init(). Two related questions follow from that.

An A9 node that is missing its required second reg entry will probe with
the timestamp tick and glitch filter left unconfigured. Should that be an
error for the A9 devtype?

A non-Amlogic instance that does have a second memory resource will have it
mapped. It will then get the Amlogic values written at offsets 0x04 and
0x0c. Is that intended?

Could the mapping and the flexcan_top_level_init() call be tied to an A9
devtype quirk instead of the resource being present?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208064513.857997-1-zelong.dong%40amlogic.com

