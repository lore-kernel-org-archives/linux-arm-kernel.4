Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A288C606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uGfZ78Lr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XevsnwCI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uhMydKgO8p/41VYtVOm4n0ZFsUp4vZp248d3ekQ0f/g=; b=uGfZ78LrP8Y1lpJL45El6yvltG
	DDjprns6MSz3SrC2LVrj8OCDcrCqKQAqoeX98T3DtI9eaVrFGl2yytPteEr6UyqHgvIQoei5xE/Pk
	Q949ZX4nK81RDKzY0f13o14X5e/RvgV1VgecTVx/muu5kzAL4qlpCTROqfdmRBzTifBh71IvzikXM
	F2w6pKgA4YIxdHnzl05n3ulVhGlhnJ4ViFzJAoS/6uENgD0Ap+nhJHFddAtt1ekrU5APORe8fbUOc
	Y5AZiRSAaLWoNmsZGW6m4znXiEN8mqUmW69DMcfZuee5oYZOSbtfS623tAbmK4ON5mwy4I70sbgQD
	iorJNAow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDBZ-00000008viL-2z7a;
	Mon, 14 Dec 2026 21:02:17 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDBY-00000008vhk-3m5V
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:02:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BDE061249;
	Mon, 14 Dec 2026 21:02:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E40481F01574;
	Mon, 14 Dec 2026 21:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282136;
	bh=uhMydKgO8p/41VYtVOm4n0ZFsUp4vZp248d3ekQ0f/g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XevsnwCIDOh+xOHISEUFbXJ5yKeA/roxhVjfa2VzowaG9A1DmfzcEHvOYfUwnTiZV
	 8isxt17ZwD/pQGrUbMpvUAN3JJRpQOZk8WE1/mjH40wRONNIgW5fCldbpfY2ioQvaF
	 o78aNEq6ZpYh1Hr6deWvw5PW2tQ3SmdJ2pQoE3cWQgDalpPZ3pMoG00btxSpg74pcN
	 vaQaSiDmW2b6qTWplRDedXIcGbnIhwhdFYTk8yj9L+hRDmiy9jEgkQnRLH5EaWZYq1
	 4HOHOT3Bt5eb0rGHh63I7tl85c2NHk09n6ihZYHJBqF2NQuYbYyc9pbnnSo5AhqQS+
	 xcCZAvN/OCnbQ==
Subject: Re: [PATCH net-next v7 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
From: netdev-bot+sashiko@kernel.org
To: jszhang@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
Date: Mon, 14 Dec 2026 21:02:14 +0000
Message-ID: <179728213441.3136.741792223581225750@kernel.org>
In-Reply-To: <20261211145940.9010-2-jszhang@kernel.org>
References: <20261211145940.9010-2-jszhang@kernel.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new binding says the first clock, 'stmmaceth', is the MAC
  reference clock *before* the SL2610 divide-by-two, so it must run at…

--

dt-bindings: net: Add Synaptics SL2610 DWMAC

This adds a binding for the Synaptics SL2610 integration of DWMAC 5.40a.
On this SoC, system-controller registers control the PHY interface mode
and the routing of the shared MDC/MDIO signals. The commit also adds the
compatible to the common snps,dwmac.yaml schema.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..42e8bf4463d1e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml

[ ... ]

> +  clocks:
> +    items:
> +      - description:
> +          MAC reference clock, divided by two by the SL2610 clock logic
> +          before reaching the MAC. In RGMII mode, the DWMAC IP automatically
> +          selects the transmit clock rate according to its speed selection
> +          bits. The reference clock must run at 250 MHz for RGMII or
> +          100 MHz for RMII.
> +      - description: Peripheral register interface clock
> +      - description: PTP reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref

[Severity: Medium]
Will the stmmac core get correct values from this clock?

The binding describes stmmaceth as the clock before the divide-by-two. So
the MAC receives 125 MHz (RGMII) or 50 MHz (RMII), but clk_get_rate() on
stmmaceth returns 250 MHz or 100 MHz.

The stmmac core treats plat->stmmac_clk as the CSR clock. For example,
dwmac4_core_init() programs the 1us tick counter from it:

drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c:dwmac4_core_init() {
    ...
	clk_rate = clk_get_rate(priv->plat->stmmac_clk);
	if (clk_rate >= 1000000)
		writel((clk_rate / 1000000) - 1,
		       ioaddr + GMAC4_MAC_ONEUS_TIC_COUNTER);
    ...
}

With this binding, that writes 249 instead of 124 for RGMII, or 99 instead
of 49 for RMII. EEE/LPI timing would then be off by a factor of two.

Other users of the same rate:

  - stmmac_clk_csr_set(), to pick the MDC divider
  - stmmac_usec2riwt() and stmmac_riwt2usec(), for RIWT coalescing
  - csr_clk_mhz, which is passed to stmmac_safety_feat_config()

The glue driver added later in this series (syna_dwmac_probe() in
dwmac-syna.c) does not set plat->clk_csr and does not account for the
divider in any other way. The pre-divider rate therefore reaches the core
unchanged.

If pclk is what actually drives clk_csr_i, all of these values come from
an unrelated clock whose rate changes with phy-mode. In that case MDC
could exceed the IEEE 802.3 2.5 MHz limit if pclk is faster than the
reported stmmaceth rate.

Should stmmaceth describe the clock that actually reaches the MAC (or its
CSR clock input), with the divider modelled in the clock provider? Or
should the glue driver compensate for the divider?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211145940.9010-1-jszhang%40kernel.org

