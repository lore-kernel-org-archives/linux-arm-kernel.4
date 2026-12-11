Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057FF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ukAYIG+n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlkoioH8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4+rwViq0sNhmuYHw4djvTZWhE6Us/q4BADeRPamPJiM=; b=ukAYIG+n1cTTo2PyB+tjzPr9TP
	sVdaV9c0TfitzUFwbKB9l6CMjtxB3ncfYIAFBKFaSXhsX6a2LLBcsnGnBMzK9Stmt4ebQxOVRmYfP
	h4lYrD7nva+rOQuad8GuhgS0mldgVvo0l5FUUxOWyk7G76HXrtaIWFaTOpf9R2ZIEAuJ0SZ2B6Fnd
	pZG/ZG8KYyHEsjCitARMVhimIiFpNLzNGvjtA3ji06ozrskj8QdvrDaAZoGQzlb3+BcP/efJQcTLs
	qy8zt4jgRBqy/YiqKnkJis7yyGhSOrfYV0SerZ25KGPleucVwtNGxGU3x49W3fw2CJfo1LoPhpyJA
	oLAL9wCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gG-00000001BP6-0NlM;
	Fri, 11 Dec 2026 15:37:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2gE-00000001BOx-3BTh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:37:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC3E562044;
	Fri, 11 Dec 2026 15:37:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9561F01562;
	Fri, 11 Dec 2026 15:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003425;
	bh=4+rwViq0sNhmuYHw4djvTZWhE6Us/q4BADeRPamPJiM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KlkoioH8Z9FWPS+4dcgS/f/MPyqPv93glfTFwO1fUDeCPrC3YaOitNtxB+EZYA85j
	 JgKX8OySQkSkWyGieArNWJ94duqQ/bph22a8k22gCyBoYahC+HVOzrNlSGLhYUw+OQ
	 0lmhZ3Q3D6ser8AWGo1+lkRUrl32orx9QL6FYDmf4x9cobpm17a6oT1iLQrH7yIIes
	 G/W0sgVb9Uag/7ShdeinLcn79aVJtjgjdDLKdzIrxc82df0HjB2wT8pfloR86TwH2M
	 nxgUX8gQHD6H11YL8kqmwqClSV2y+urANPt7Pm1BuKU57MbM0lCZZLuUAWy3V/56P/
	 RXcj3jWshvloQ==
Date: Fri, 11 Dec 2026 23:16:37 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, sebastian.hesselbarth@gmail.com,
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610
 DWMAC
Message-ID: <axwT1enJRP8PjtmG@xhacker>
References: <20261210004105.7311-2-jszhang@kernel.org>
 <179695103180.3148.891121779832331365@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179695103180.3148.891121779832331365@kernel.org>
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

On Fri, Dec 11, 2026 at 01:03:51AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The SL2610 binding accepts phy-mode values rmii, rgmii, rgmii-id,
>   rgmii-rxid and rgmii-txid (syna,sl2610-dwmac.yaml lines 67-73).
> 
> --
> 
> dt-bindings: net: Add Synaptics SL2610 DWMAC
> 
> This adds a binding for the Synaptics SL2610 integration of DWMAC 5.20.
> It also adds the compatible to the common snps,dwmac.yaml schema. The PHY
> interface mode and the shared MDC/MDIO routing are set through
> system-controller registers referenced by syna,syscon.
> 
> > diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > new file mode 100644
> > index 0000000000000..1d81f4934b7ea
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> > @@ -0,0 +1,128 @@
> 
> [ ... ]
> 
> > +  clocks:
> > +    items:
> > +      - description: MAC clock
> > +      - description: Peripheral register interface clock
> > +      - description: PTP reference clock
> > +
> > +  clock-names:
> > +    items:
> > +      - const: stmmaceth
> > +      - const: pclk
> > +      - const: ptp_ref
> 
> [ ... ]
> 
> > +  phy-mode:
> > +    enum:
> > +      - rmii
> > +      - rgmii
> > +      - rgmii-id
> > +      - rgmii-rxid
> > +      - rgmii-txid
> > +
> > +  syna,syscon:
> > +    $ref: /schemas/types.yaml#/definitions/phandle-array
> > +    items:
> > +      - items:
> > +          - description: Phandle to the SL2610 system controller.
> > +          - description: Offset of the Ethernet interface control register.
> > +            enum: [0xa18, 0xa3c]
> > +    description:
> > +      Phandle and register offset used to configure the Ethernet PHY
> > +      interface mode. The offset also identifies the Ethernet controller,
> > +      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
> > +      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
> > +      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.
> 
> [Severity: Low]
> 
> The phy-mode enum allows rmii and all of the rgmii variants. The clocks
> list, though, is fixed at exactly stmmaceth, pclk and ptp_ref.
> 
> How does this SoC produce the speed-dependent RGMII TX clock (125/25/2.5
> MHz for 1000/100/10 Mb/s)? Where does the 50 MHz RMII reference clock
> come from, and which way is it driven?
> 
> The syna,syscon description gives the interface control register only one
> role, setting the PHY interface mode. The only other register it mentions
> is the MDIO routing bit in TW_PORT_CTRL.
> 
> The glue driver later in the series has the same gap. syna_dwmac_probe()
> in drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c only sets:
> 
> 	plat->init = syna_dwmac_init;
> 	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;
> 
> It never fills in plat->clk_tx_i or plat->set_clk_tx_rate. As a result,
> stmmac_mac_link_up() leaves the TX clock alone when the link speed
> changes. syna_dwmac_set_phy_intf_sel() only programs CTL_PHY_INTF_SEL and
> has no speed field.
> 
> If the SoC does not adjust the RGMII TX clock in hardware, would RGMII
> links at 10 or 100 Mb/s fail to pass traffic? The tree has no SL2610 DTS,

From dwmac 5.40a, the adjust is automatically handled by HW.

> clock header or SoC documentation, so this could not be checked against
> the hardware.
> 
> If a TX clock or an RMII REF_CLK does need to be described, an optional
> fourth clock (with minItems: 3) could be added without breaking
> compatibility. Could the binding at least say how these clocks are
> provided on SL2610?
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210004105.7311-1-jszhang%40kernel.org

