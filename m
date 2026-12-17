Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC36E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BLWD65Az;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP/hJJgR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ka2+Gf1dKoQldSqZjx9EVHNrn362VTR0Cs1PoxskQzI=; b=BLWD65AzzRnWHTmGOdrY/Wr+BD
	ZH+Mdd1PGJV2Hj/YYAydprIDtpdW5zERfin/cvTFsp8aEGzXOjD/0ycEV62FOuVjeg2WGS60vpwBv
	3HFuO4qA1IVd0ri2JGL/f5ExTpuXaiA4Uz8Q8O7g27RyR91TJGG4KXJg+r0rln7cTjI2hFp4kDpGJ
	Ou3i7WU5QU8xvtWUvBS0XFwJfmTuDmfHgp2C/rxbeTraSlDI+6qwOFjmdFay+nnWFdqzDucnLtHqd
	YhLY2yrPfBiQYphfUq6KGigWh7PuXqbhZ5CxuSpAoXW+MO7/UgFOxmbj33KJ1eiwjT52/8iECBjf/
	DH4SsXpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCR7-0000000H3fk-3FHv;
	Thu, 17 Dec 2026 14:26:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCR6-0000000H3fH-1wIF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:26:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 991D9626E2;
	Thu, 17 Dec 2026 14:26:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03B981F01564;
	Thu, 17 Dec 2026 14:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517583;
	bh=ka2+Gf1dKoQldSqZjx9EVHNrn362VTR0Cs1PoxskQzI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BP/hJJgRAmMnzdlsn2n+fmQaUsXcDEBUJzHIYlwSjq7rDQ5a5CHETfJQvH6DaTyB/
	 Y0h0r0IBkb9IQPiqnQnterG2j8dF63fWrs7CCAWI8i1Ezw62GNK90C8r2edDCcOPde
	 mxLqiXd6d6aU8JdEbJVvndWWnBXRYQFOjjj9euxtdcM15fAWSRSjhP0Qa4b3/v5tnz
	 yLPVNzG1zHyjG/jeQcqPxGD8/CW0B1GRiaogYid5bMLAqafbcOfrWTWtwJyroocQLv
	 axTUvQxVgA4G7XxvDs3VildQzAoHJwoRpAdde7uEPJa45nq+AMyotjAak4t+y66hzz
	 YiZofw4O4e1/Q==
Date: Thu, 17 Dec 2026 08:26:21 -0600
From: Rob Herring <robh@kernel.org>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Michal Simek <michal.simek@amd.com>,
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, git@amd.com
Subject: Re: [PATCH net-next v6 2/5] dt-bindings: net: xlnx,xxv-ethernet: Add
 Xilinx XXV 10G/25G Ethernet
Message-ID: <20261217142621.GA4026176-robh@kernel.org>
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-3-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217072114.3620317-3-suraj.gupta2@amd.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:51:11PM +0530, Suraj Gupta wrote:
> The XXV Ethernet IP integrates a 10G/25G Ethernet MAC with an in-core
> PCS/PMA driving a high-speed serial transceiver. Its data is moved by an
> external AXI DMA or MCDMA controller referenced through dmas/dma-names.
> 
> Add the "xlnx,xxv-ethernet-1.0" compatible with the 10gbase-r and
> 25gbase-r phy-modes, the rx_core/drp/s_axi clocks and an optional "ref"
> clock for the GT reference, for boards where Linux manages it.
> 
> The statistics counters are an optional build option of the IP and,
> unlike the 1G MAC, no register reports whether they are present, so add
> "xlnx,has-statistics-counters". Require "xlnx,rxmem", which the driver
> needs to bound the MTU.
> 
> The subsystem has no MDIO bus and its PCS is in-core, so disallow
> phy-handle (and its deprecated spellings), pcs-handle and fixed-link,
> and constrain managed to in-band-status.
> 
> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
> ---
>  .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++++++++++++++++
>  MAINTAINERS                                   |   1 +
>  2 files changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> new file mode 100644
> index 000000000000..0f969f480f63
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
> @@ -0,0 +1,148 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/xlnx,xxv-ethernet.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Xilinx XXV 10G/25G Ethernet Subsystem
> +
> +maintainers:
> +  - Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
> +  - Suraj Gupta <suraj.gupta2@amd.com>
> +
> +description:
> +  The Xilinx XXV Ethernet Subsystem implements a 10G/25G Ethernet MAC with an
> +  in-core PCS/PMA driving a high-speed serial transceiver. It supports the
> +  10GBASE-R and 25GBASE-R line rates, with 25G operation following the 25G
> +  Ethernet Consortium specification. Because the PCS/PMA is integrated into
> +  the IP, the subsystem has no MDIO bus master and is not managed through an
> +  external MDIO PHY; link state is read from the MAC's own status registers.
> +  As there is no PHY to manage, the link is always managed in-band.
> +  Any SFP module management (e.g. I2C) is handled by separate IP outside this
> +  binding. Its payload is moved by an external AXI DMA (or multichannel DMA)
> +  controller referenced through the "dmas" property.
> +
> +properties:
> +  compatible:
> +    const: xlnx,xxv-ethernet-1.0

Where does 1.0 come from?

Maybe I asked, but I'll keep asking if this patch doesn't answer the 
question.

> +
> +  reg:
> +    maxItems: 1
> +    description: MAC control and status register space.
> +
> +  clocks:
> +    minItems: 3
> +    items:
> +      - description: RX AXI4-Stream clock.
> +      - description: GT helper (dclk) stable clock.
> +      - description: AXI4-Lite register clock.
> +      - description: GT transceiver reference clock (refclk).
> +
> +  clock-names:
> +    minItems: 3
> +    items:
> +      - const: rx_core
> +      - const: drp
> +      - const: s_axi
> +      - const: ref
> +
> +  phy-mode:
> +    enum:
> +      - 10gbase-r
> +      - 25gbase-r
> +
> +  # The subsystem has no MDIO bus master and its PCS is in-core, so neither
> +  # an external PHY nor an external PCS can be attached. phy and phy-device
> +  # are the deprecated spellings of phy-handle. The link state always comes
> +  # from the in-core PCS, so a fixed link cannot be described either.
> +  phy-handle: false
> +  phy: false
> +  phy-device: false
> +  pcs-handle: false
> +  fixed-link: false
> +
> +  managed:
> +    const: in-band-status
> +
> +  xlnx,rxmem:
> +    description:
> +      Size in bytes of the Rx/Tx packet buffer memory built into the IP. It is
> +      fixed by the hardware design and bounds the largest frame (jumbo MTU) the
> +      device can accept.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +
> +  xlnx,has-statistics-counters:
> +    description:
> +      The statistics counters are an optional part of the IP, selected by the
> +      "Include Statistics Counters" build option, and the subsystem does not
> +      advertise whether they were included. Present when the design was built
> +      with them, in which case the driver reports the MAC counters through
> +      ethtool and ndo_get_stats64.
> +    type: boolean

vendor properties go after common properties.

> +
> +  dmas:
> +    minItems: 2
> +    maxItems: 32
> +    description:
> +      TX and RX DMA channel phandles, one per entry in "dma-names".
> +
> +  dma-names:
> +    minItems: 2
> +    maxItems: 32
> +    items:
> +      pattern: "^[tr]x_chan([0-9]|1[0-5])$"
> +    allOf:
> +      - contains:
> +          const: tx_chan0
> +      - contains:
> +          const: rx_chan0
> +    description:
> +      Should be "tx_chan0", "tx_chan1" ... "tx_chan15" for DMA Tx channel and
> +      "rx_chan0", "rx_chan1" ... "rx_chan15" for DMA Rx channel. The first
> +      Tx/Rx channel pair ("tx_chan0" and "rx_chan0") is always required. There
> +      is one name per entry in "dmas", in the same order.
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - phy-mode
> +  - xlnx,rxmem
> +  - dmas
> +  - dma-names
> +
> +allOf:
> +  - $ref: /schemas/net/ethernet-controller.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  # Single AXI DMA channel pair
> +  - |
> +    ethernet@80000000 {
> +        compatible = "xlnx,xxv-ethernet-1.0";
> +        reg = <0x80000000 0x10000>;
> +        clock-names = "rx_core", "drp", "s_axi";
> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
> +        dma-names = "tx_chan0", "rx_chan0";
> +        dmas = <&axi_dma 0>, <&axi_dma 1>;
> +        phy-mode = "25gbase-r";
> +        managed = "in-band-status";
> +        xlnx,rxmem = <0x8000>;
> +        xlnx,has-statistics-counters;
> +    };
> +  # Multichannel DMA (MCDMA) with multiple Tx/Rx channels
> +  - |
> +    ethernet@80010000 {
> +        compatible = "xlnx,xxv-ethernet-1.0";
> +        reg = <0x80010000 0x10000>;
> +        clock-names = "rx_core", "drp", "s_axi";
> +        clocks = <&rx_clk>, <&drp_clk>, <&axi_clk>;
> +        dma-names = "tx_chan0", "tx_chan1", "rx_chan0", "rx_chan1";
> +        dmas = <&axi_mcdma 0>, <&axi_mcdma 1>,
> +               <&axi_mcdma 16>, <&axi_mcdma 17>;
> +        phy-mode = "10gbase-r";
> +        managed = "in-band-status";
> +        xlnx,rxmem = <0x8000>;
> +    };

One example is enough.

Rob

