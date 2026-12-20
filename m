Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D828606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cF5Mu1BZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMoXF3XZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9bHDfERf6a+42cAgHfBDIhW1GDc0zpLrcMr5fNk12YE=; b=cF5Mu1BZRW0S0STO6HtTeB/zlA
	IBaZxnzOoTq93AaWkDsf87YoJGQnXCN+T75M2LpirJD1PgJX1QoW37yoIdfFfrjRXzCH9H6ek6jsr
	C24hNuUGMX5E41MFb1dQ0MakGzpDPKeT+/i1YuEEgJJIZB9+aSVk3afTLDIZTJoM4peqyh16+rQxP
	pisky6e0TTc3cM+A3LrS5Uhzc5JFo7dWxMkbwUFL9K/mGCRbVYKXJUYELkXe4pPmaIYxwMW3e7ucq
	m4m2ejOpDagG5O9PcAd0JNyyauB0k4V8hcLfWLaMYvYnUE/RAmaqrN3WmAOvZ9LPebCMs6D5aCpvB
	SCzy/Iug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Cz-00000005VZl-3eGJ;
	Sun, 20 Dec 2026 00:55:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5Cp-00000005VXX-1JTw
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 00:55:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2ED140DA9;
	Sun, 20 Dec 2026 00:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F22A1F000DE;
	Sun, 20 Dec 2026 00:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728118;
	bh=9bHDfERf6a+42cAgHfBDIhW1GDc0zpLrcMr5fNk12YE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hMoXF3XZm4W2KxH+nmmavdlIjGDA8zh0QLLxebj0CbLgRJqwlrEzy3vCXomHyHhlr
	 nivr/gxBjK9p6GfNEpfGbBoQ/JCcg/o+CeJ3BnFyENjbqLKZPoT9rVKfkbTToyQ7jB
	 kNCXY0yUuHPHmMVd0I4IGYQq1QFvg0XaxS+TWUmnKsZv/ln8Pp7jz3BfxjmdvMtb3K
	 /64HYSU4JcRuAyWZh8wWnNrKZFcDhb5iXTx00rknlKwb4lArEkRHpDdpe8jHHwEkTH
	 FXFf6Mw2J4zEWTQCwLjpGTGc1sj1eYZdZBZlxbBSTvaa/MMk4fZ3pYdUATSzAV3Ag5
	 f+X4Vx3SlWJdA==
Subject: Re: [PATCH net-next v6 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
From: netdev-bot+sashiko@kernel.org
To: mohd.anwar@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, richardcochran@gmail.com, andersson@kernel.org,
 konradybcio@kernel.org, alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Sun, 20 Dec 2026 00:55:16 +0000
Message-ID: <179772811690.3147.2054847470034709769@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The Shikra branch of qcom,ethqos.yaml requires `pcie-tile-axi-
  noc` (clock index 5) on every qcom,shikra-ethqos node.
- [Low] In Documentation/devicetree/bindings/net/qcom,ethqos.yaml the
  patch declares `operating-points-v2` and `opp-table` under the top-…
- [Low] The commit message says "Shikra's EMAC supports RGMII only".
- [Low] For EMAC0, the operating-points-v2 description in
  qcom,ethqos.yaml (lines 86-89) asks for three separate OPP rates:…

--

dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible

This patch adds the qcom,shikra-ethqos compatible to the qcom,ethqos and
snps,dwmac bindings. Shikra needs six clocks, including two NOC access
clocks, plus operating-points-v2 and power-domains, and a new if/else
block in allOf enforces this. Existing compatibles stay limited to four
clocks.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> index ef520f8105773..3dd2bda1af514 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml

[ ... ]

> @@ -81,6 +83,14 @@ properties:
>        - const: cpu-mac
>        - const: mac-mem
>  
> +  operating-points-v2:
> +    description: |
> +      For Shikra, the OPP table specifies the rates for the NOC access
> +      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.

[Severity: Low]
For EMAC0, this description asks for three separate OPP rates. Can these
clocks actually run at different rates?

In drivers/clk/qcom/gcc-shikra.c, gcc_emac0_axi_clk,
gcc_emac0_axi_sys_noc_clk and gcc_pcie_tile_axi_sys_noc_clk are all
branches of gcc_emac0_axi_clk_src. None of them has its own divider, and
all of them pass rate requests up to the parent:

	.name = "gcc_emac0_axi_clk",
	.parent_hws = (const struct clk_hw*[]) {
		&gcc_emac0_axi_clk_src.clkr.hw,
	},
	.num_parents = 1,
	.flags = CLK_SET_RATE_PARENT,

The driver later in the series uses dev_pm_opp_config_clks_simple(),
which calls clk_set_rate() on each clock in turn. If so, every call
reprograms the same RCG and the last value wins.

A DT that gives these three clocks different opp-hz values would pass
validation. The hardware would then run at a rate other than the one the
selected OPP, and its required-opps VDD_CX vote, describes.

Should the description state that the three values must match, or
document the shared parent?

> +
> +  opp-table:
> +    type: object
> +

[ ... ]

> @@ -95,6 +105,32 @@ required:
>    - clock-names
>    - reg-names
>  
> +allOf:
> +  - $ref: snps,dwmac.yaml#
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,shikra-ethqos
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +        clock-names:
> +          minItems: 6

[Severity: Medium]
This makes pcie-tile-axi-noc mandatory on every qcom,shikra-ethqos node.
Is that right for both EMAC instances?

Shikra seems to have two EMACs, each with its own AXI RCG
(gcc_emac0_axi_clk_src and gcc_emac1_axi_clk_src) and its own GDSC.
There is only one PCIe-tile NOC branch, though, and its parent is EMAC0's
RCG:

drivers/clk/qcom/gcc-shikra.c:
	.name = "gcc_pcie_tile_axi_sys_noc_clk",
	.parent_hws = (const struct clk_hw*[]) {
		&gcc_emac0_axi_clk_src.clkr.hw,
	},
	.num_parents = 1,
	.flags = CLK_SET_RATE_PARENT,

The commit message says:

  The three clocks under the EMAC RCG gate DMA NOC access.

Does that hold for EMAC1? Its stmmaceth and axi-noc clocks come from
gcc_emac1_axi_clk_src, but pcie-tile-axi-noc comes from EMAC0's RCG.

In "net: stmmac: qcom-ethqos: add Shikra EMAC support", every instance
registers stmmaceth, axi-noc and pcie-tile-axi-noc through
dev_pm_opp_config_clks_simple(). An OPP set on EMAC1 would then go
through:

ethqos_clks_config(true)
  qcom_ethqos_set_opp()
    dev_pm_opp_set_opp()
      clk_set_rate() on pcie-tile-axi-noc
        -> gcc_emac0_axi_clk_src reprogrammed

If the two OPP tables give different rates, could EMAC1 probing or
resuming retune EMAC0's AXI/NOC RCG while EMAC0 DMA is running?

The binding has no per-instance way to describe this shared parent. I
could not tell from the tree whether EMAC1 needs the PCIe-tile path at
all.

> +          contains:
> +            const: rgmii

[Severity: Low]
The commit message says "Shikra's EMAC supports RGMII only", and this
contains: const: rgmii is how the binding enforces it, by ruling out
"phyaux". Other in-tree hardware descriptions seem to disagree.
Documentation/devicetree/bindings/clock/qcom,shikra-gcc.yaml lists these
GCC inputs:

      - description: EMAC0 sgmiiphy mac rclk source
      - description: EMAC0 sgmiiphy mac tclk source
      - description: EMAC1 sgmiiphy mac rclk source
      - description: EMAC1 sgmiiphy mac tclk source

gcc-shikra.c also implements gcc_emac{0,1}_cc_sgmiiphy_{rx,tx}_clk
phy-mux clocks and gcc_emac{0,1}_phy_aux_clk. That is the same layout
sa8775p uses for SGMII ethqos with "phyaux" and phys = <&serdes>.

If the silicon can do SGMII, does this exclude a valid phyaux/SerDes
configuration?

If it really is RGMII-only, the Shikra branch still accepts phys,
phy-names = "serdes" and any phy-mode. Should those be constrained too?

> +      required:
> +        - operating-points-v2
> +        - power-domains
> +    else:
> +      properties:
> +        clocks:
> +          maxItems: 4
> +        clock-names:
> +          maxItems: 4

[Severity: Low]
operating-points-v2 and opp-table are added under the top-level
properties, so every compatible now accepts them. Only the description
text limits them to Shikra.

Before this patch, unevaluatedProperties: false rejected both properties
on every ethqos compatible, and snps,dwmac.yaml does not define them.

This else branch only caps clocks and clock-names. Should it also set
operating-points-v2: false and opp-table: false? Otherwise qcs404,
qcs615, sa8775p, qcs8300, sc8280xp and sm8150 nodes with an OPP table
pass dtbs_check.

The commit message says existing compatibles "retain their four-clock
layout", but it does not mention this loosening.

> +
>  unevaluatedProperties: false

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com

