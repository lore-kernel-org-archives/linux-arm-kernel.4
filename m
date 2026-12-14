Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABFD606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXIf5o9k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy21oaQR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ivv6bwsy4nCedElP4Lu6qXhHojmMwScapEtVZPCc5qU=; b=fXIf5o9kWz3oC4sSaEuSNjDdii
	IJ5PseiyLIl/aCgCQVKhTrvfkOcg3uBHNrJ1ZYfCUa4ViB+FDnRaPqPfG+SkmKGjAoIeo04k6QId5
	7TOy2+h1PzKjmyoOXqiSdKAKkXaxcvHezi15TpKRSqC9vyci3qYq2/ljrzkUKTpc5TTqNjaYkuv42
	DvpU9jqTtsqvh79hdiSWirVLXx86UcvMbqne9cQXEiDkHLvaCvjsjvgfaxOlaIRXET4QX9uCCN80k
	d5rnkUeDhqZINr/q7LOdO+yUGYHCZ9ZmEBGPFuab6NryV9iewIMpqEPvr95q/4is36I3fpG7qLrtn
	2EOIRb5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDBi-00000008vmM-3TtI;
	Mon, 14 Dec 2026 21:02:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDBa-00000008vib-13nG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:02:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0580344F41;
	Mon, 14 Dec 2026 21:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74B41F0156F;
	Mon, 14 Dec 2026 21:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282137;
	bh=ivv6bwsy4nCedElP4Lu6qXhHojmMwScapEtVZPCc5qU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cy21oaQRviaZov23XS9cSkgGKcCvWvzAtLJMQw4745tr89LWzEZMTuhRKqmHVhY7H
	 UAmGSJal3D6Xw1Fg8X5MWORXeUF4qzQJNfP8wgyN8wof8K9FzeWqK3dLGNGgB4L/3r
	 DIFq/lCltI8nCubuX4MYAsq07Lzr4GAu5+YD0E3PxFqLv/ifMIhBba9jxcCzFBepwU
	 L2WLtJoPY+L2Q0ByRNhUskxow9gW5rXvUgQfm/FCYjDC8aJ/BlMbSVpgcXAkKEGKjR
	 6a6OsnW2fNgAEtHE5A+T5wiewtBFQKoomsUyxAhTmUGCnoZWW+B2OEQngALaG7n4cv
	 JjkWaSsmzzpBg==
Subject: Re: [PATCH net-next v7 2/2] net: stmmac: Add glue layer for Synaptics
 SL2610 SoC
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
Date: Mon, 14 Dec 2026 21:02:16 +0000
Message-ID: <179728213625.3136.17431840282018644955@kernel.org>
In-Reply-To: <20261211145940.9010-3-jszhang@kernel.org>
References: <20261211145940.9010-3-jszhang@kernel.org>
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

- [Medium] The clock description in the SL2610 binding conflicts with how
  the stmmac core uses that clock, and the new glue driver does not…

--

net: stmmac: Add glue layer for Synaptics SL2610 SoC

This adds a glue driver for the DesignWare GMAC controllers in the
Synaptics SL2610 SoC. It configures the PHY interface mode through the
system controller and selects which MAC drives the shared external MDIO
bus, using a driver-wide atomic claim so that only one MAC can provide
it.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 0000000000000..07f60e152d444
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

[ ... ]

> +static int syna_dwmac_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	dwmac->dev = &pdev->dev;
> +	dwmac->plat = plat;
> +	plat->bsp_priv = dwmac;
> +	plat->init = syna_dwmac_init;
> +	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;

[Severity: Medium]
Will the stmmac core use the wrong CSR clock rate on this SoC?

The SL2610 binding (syna,sl2610-dwmac.yaml) describes the stmmaceth clock
like this:

    MAC reference clock, divided by two by the SL2610 clock logic
    before reaching the MAC. [ ... ] The reference clock must run at
    250 MHz for RGMII or 100 MHz for RMII.

It also lists pclk separately as the "Peripheral register interface
clock".

The stmmac core treats plat->stmmac_clk as the CSR clock and uses its
undivided rate directly. One example is dwmac4_core_init():

	clk_rate = clk_get_rate(priv->plat->stmmac_clk);
	if (clk_rate >= 1000000)
		writel((clk_rate / 1000000) - 1,
		       ioaddr + GMAC4_MAC_ONEUS_TIC_COUNTER);

The same rate is also used in these places:

  stmmac_clk_csr_set(), to pick the MDC divider when plat->clk_csr is
  not set
  stmmac_usec2riwt() and stmmac_riwt2usec(), for rx-usecs coalescing
  stmmac_safety_feat_configuration(), for csr_clk_mhz

syna_dwmac_probe() does not set plat->clk_csr. It also does nothing else
to account for the divide-by-two or for the separate pclk.

If the divided clock feeds the CSR domain, the 1us tick is programmed as
249 instead of 124 for RGMII, or 99 instead of 49 for RMII. The EEE LPI
timers would then run twice as long, and the RIWT conversions would be
off by a factor of two.

If pclk is the real CSR clock, all of these calculations are based on an
unrelated clock. In RMII mode, stmmac_clk_csr_set() picks the /42 divider
for 100 MHz. That would drive MDC above the IEEE 802.3 limit of 2.5 MHz
whenever pclk runs faster than about 105 MHz.

Should the glue set plat->clk_csr and adjust the other derived values?
Or should the binding's clock description be brought in line with what
the core expects from the stmmaceth clock?

> +
> +	ret = syna_dwmac_claim_mdio(dwmac);
> +	if (ret)
> +		return ret;
> +
> +	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211145940.9010-1-jszhang%40kernel.org

