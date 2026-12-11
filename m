Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900B2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1zWNJ93A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6h9zOBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F7sBaONW2Ldv/hCyeLhkOo3zrUcEpIzkLIdUxwCzYdY=; b=1zWNJ93AVjnAot6AbECoV9nNpT
	jqaqw8uDDVAkqZzDYjo1C5bcAhwIvc7RnD7pozIeG8fztzCcrBQ+R2ZJDHoAYny/BSqo1Xk45POxP
	mievYf9NppAeCRn4qWveDGQPzeMj2v9AbTAA7mK1aAtoNX4q24ugaeHeycNdKKDNacASlACIKXcnZ
	wcP3juUTXUhx8H6KKrjWWs7TpL8eAOzUAzvoZd4OL4cerydICZcnpW7Wi+nZOm/rniH2Io8NXsk6C
	5tqB+g3lgR0BK/xwzt4619p808AYGdlGCi99rkL+c/BzJCIc8go8o8ifEl7cDtH1EX6xe7dlM85JR
	4iyl35tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp3D-0000000GxMw-0JBx;
	Fri, 11 Dec 2026 01:03:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp3C-0000000GxMp-1q7p
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:03:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1FC2611D4;
	Fri, 11 Dec 2026 01:03:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49B6D1F0092B;
	Fri, 11 Dec 2026 01:03:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951033;
	bh=F7sBaONW2Ldv/hCyeLhkOo3zrUcEpIzkLIdUxwCzYdY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=T6h9zOBk5VHfG2zfmYsbdgBamJOBulDJuxITfxUxiBTlHujx+0PeOLhdB4Hxw0hav
	 XShGY/JMSLMvdyugMUAPs9qvOmdwKHpZRAQYYFh5AS/1vvS4K+LA8T3qmeG66RN0wC
	 wxBfRG4Vouh0+LoHqVyKUhCq3R8tn63VdOH/EMho1WZl5mNBotVsJD2jeFOGKC0kIJ
	 iOp3o5ZKEAmG9e5MjPekEWT59wo7mU5U79jXRQvkVXH9/X+zHP2DI5c8YgEfEFvehy
	 ZUBOpf/mP/jfauFCCoaT0fNNVJelZvVtzKleAm7qUQhnCFBh95psn2rgmTLn8Oj9Qd
	 8/jVOSrW2YKoA==
Subject: Re: [PATCH net-next v6 1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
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
Date: Fri, 11 Dec 2026 01:03:51 +0000
Message-ID: <179695103180.3148.891121779832331365@kernel.org>
In-Reply-To: <20261210004105.7311-2-jszhang@kernel.org>
References: <20261210004105.7311-2-jszhang@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The SL2610 binding accepts phy-mode values rmii, rgmii, rgmii-id,
  rgmii-rxid and rgmii-txid (syna,sl2610-dwmac.yaml lines 67-73).

--

dt-bindings: net: Add Synaptics SL2610 DWMAC

This adds a binding for the Synaptics SL2610 integration of DWMAC 5.20.
It also adds the compatible to the common snps,dwmac.yaml schema. The PHY
interface mode and the shared MDC/MDIO routing are set through
system-controller registers referenced by syna,syscon.

> diff --git a/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> new file mode 100644
> index 0000000000000..1d81f4934b7ea
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/syna,sl2610-dwmac.yaml
> @@ -0,0 +1,128 @@

[ ... ]

> +  clocks:
> +    items:
> +      - description: MAC clock
> +      - description: Peripheral register interface clock
> +      - description: PTP reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref

[ ... ]

> +  phy-mode:
> +    enum:
> +      - rmii
> +      - rgmii
> +      - rgmii-id
> +      - rgmii-rxid
> +      - rgmii-txid
> +
> +  syna,syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    items:
> +      - items:
> +          - description: Phandle to the SL2610 system controller.
> +          - description: Offset of the Ethernet interface control register.
> +            enum: [0xa18, 0xa3c]
> +    description:
> +      Phandle and register offset used to configure the Ethernet PHY
> +      interface mode. The offset also identifies the Ethernet controller,
> +      with 0xa18 corresponding to MAC0 and 0xa3c to MAC1. The shared MDC/MDIO
> +      routing is controlled by bit 4 of TW_PORT_CTRL at system-controller
> +      offset 0xa04. A value of 0 selects MAC0 and a value of 1 selects MAC1.

[Severity: Low]

The phy-mode enum allows rmii and all of the rgmii variants. The clocks
list, though, is fixed at exactly stmmaceth, pclk and ptp_ref.

How does this SoC produce the speed-dependent RGMII TX clock (125/25/2.5
MHz for 1000/100/10 Mb/s)? Where does the 50 MHz RMII reference clock
come from, and which way is it driven?

The syna,syscon description gives the interface control register only one
role, setting the PHY interface mode. The only other register it mentions
is the MDIO routing bit in TW_PORT_CTRL.

The glue driver later in the series has the same gap. syna_dwmac_probe()
in drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c only sets:

	plat->init = syna_dwmac_init;
	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;

It never fills in plat->clk_tx_i or plat->set_clk_tx_rate. As a result,
stmmac_mac_link_up() leaves the TX clock alone when the link speed
changes. syna_dwmac_set_phy_intf_sel() only programs CTL_PHY_INTF_SEL and
has no speed field.

If the SoC does not adjust the RGMII TX clock in hardware, would RGMII
links at 10 or 100 Mb/s fail to pass traffic? The tree has no SL2610 DTS,
clock header or SoC documentation, so this could not be checked against
the hardware.

If a TX clock or an RMII REF_CLK does need to be described, an optional
fourth clock (with minItems: 3) could be added without breaking
compatibility. Could the binding at least say how these clocks are
provided on SL2610?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210004105.7311-1-jszhang%40kernel.org

