Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B914A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tl2OkEbF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJzX+rT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aUVc0cnE6pjY/gGh6YrcBrgeVwBKTzAEfQG+H8KTPRY=; b=tl2OkEbFNQ5ow5jSW71d6iEDqb
	KZFfgPnudncU2ZtaeK4qO8bMsMY8qsjx7sByE+uBtaEsKKQSgyUc3Hv1khj4yWsTBuDUaWqA9OvRf
	MrsFMNIRoenwuehiHfy/OzMvBVw/REvaw6tiE6YQ5zA+/XEeHefB0oJnAc1D/boIY/M/cXgxKBGLV
	RKL7dF7WDlvH8rSuJA2w34Np04u77iWfWqb7aNKnPm8pSyPMxYL7qy7WSX5sOpiT96UqQpYtbhtDm
	uxVpwPoJwywIi9XKTtj3FxgZ6x7xNnlKg03sr/ffF3zyFxiop6XaNZwpiDPKgYHH1yKtdXFHORwVc
	jawZF+Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkC-0000000H284-06Oq;
	Fri, 11 Dec 2026 01:48:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpk9-0000000H27o-3x4s;
	Fri, 11 Dec 2026 01:48:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EECED605D3;
	Fri, 11 Dec 2026 01:48:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FA441F0092B;
	Fri, 11 Dec 2026 01:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953696;
	bh=aUVc0cnE6pjY/gGh6YrcBrgeVwBKTzAEfQG+H8KTPRY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jfJzX+rTCe2K1z8+Aw7jI91vO75aGlu4pfFNirbaSJ22xKTx5UdEk9g2RvbqfdYVm
	 Ydg913vKYRw/csQyhfGZGsGVhbFMtCxZjq/VzChEFPZEF81+q7bK7KWPClR5jGl2n5
	 CpHBrqzeFoY4hHts/zTLi651QpnBGCOh6Fr5y5CrZDURRtCNLbzos7rsNBAbVhJLTb
	 NaGJc1WpGpz179TqoILWx5OyWFVN4Tb3AhdtarPENDnI1kjxJt9aSCc6yJPe/l2/nN
	 WDOtEeuVALqTmDrUMtxeJ+1sGnxYd7zTyBG0qEHjNC1lFx1MV1aUIjf5wOzhk3lrib
	 xEhXoX37pSjHg==
Date: Thu, 10 Dec 2026 19:48:14 -0600
From: Rob Herring <robh@kernel.org>
To: Fil Dunsky <filipp.dunsky@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/6] dt-bindings: PCI: Describe the CS7542 host
 controller
Message-ID: <20261211014814.GA116259-robh@kernel.org>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
 <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-b4-cs7542-pcie-v4-4-6d0101b281b4@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 01:22:48AM +0300, Fil Dunsky wrote:
> Describe the DesignWare host wrapper, clock/reset/PHY consumers, combined
> interrupt and INTx domain. Document the root configuration access limit.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  .../bindings/pci/cortina,cs7542-pcie.yaml          | 157 +++++++++++++++++++++
>  1 file changed, 157 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
> new file mode 100644
> index 000000000..64cd7c744
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/pci/cortina,cs7542-pcie.yaml
> @@ -0,0 +1,157 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/pci/cortina,cs7542-pcie.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 PCIe host controller
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description: |

Don't need '|' here.

> +  DesignWare host with a Cortina application wrapper. A single interrupt
> +  multiplexes four INTx lines, the internal MSI receiver and link errors.
> +  Root-port configuration is accessible only below offset 0x200; the
> +  DesignWare private register bank starts at offset 0x700.
> +
> +allOf:
> +  - $ref: /schemas/pci/snps,dw-pcie.yaml#
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-pcie
> +
> +  reg:
> +    items:
> +      - description: DBI registers including the viewport iATU
> +      - description: Downstream configuration window
> +      - description: Application wrapper registers
> +
> +  reg-names:
> +    items:
> +      - const: dbi
> +      - const: config
> +      - const: app
> +
> +  clocks:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-names:
> +    const: msi
> +
> +  resets:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: pcie
> +
> +  num-lanes:
> +    const: 1
> +
> +  reset-gpios: false
> +
> +  interrupt-controller:
> +    type: object
> +    additionalProperties: false

blank line

> +    properties:
> +      "#address-cells":
> +        const: 0

blank line and so on.

> +      "#interrupt-cells":
> +        const: 1
> +      interrupt-controller: true
> +    required:
> +      - "#address-cells"
> +      - "#interrupt-cells"
> +      - interrupt-controller
> +
> +patternProperties:
> +  "^pcie@[0-9a-f]+,[0-7]$":
> +    type: object
> +    $ref: /schemas/pci/pci-pci-bridge.yaml#
> +    additionalProperties: true

Cannot be true.

unevaluatedProperties: false

> +    description: |

Don't need '|'.

> +      The single Root Port of this controller. Endpoint PERST# belongs to
> +      this port, rather than the host bridge.
> +    properties:
> +      reset-gpios:
> +        maxItems: 1
> +        description: Optional active-low endpoint PERST#
> +    required:
> +      - compatible
> +      - reg
> +      - device_type
> +      - '#address-cells'
> +      - '#size-cells'
> +      - ranges
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - clocks
> +  - interrupts
> +  - interrupt-names
> +  - resets
> +  - phys
> +  - phy-names
> +  - num-lanes
> +  - pcie@0,0
> +  - interrupt-controller
> +  - interrupt-map
> +  - interrupt-map-mask
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/cortina,cs7542-clock.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>
> +
> +    pcie@80000000 {
> +        compatible = "cortina,cs7542-pcie";
> +        reg = <0x80000000 0x1000>, <0x80001000 0x1000>,
> +              <0xf00a0000 0x100>;
> +        reg-names = "dbi", "config", "app";
> +        #address-cells = <3>;
> +        #size-cells = <2>;
> +        device_type = "pci";
> +        bus-range = <0 0xff>;
> +        num-lanes = <1>;
> +        ranges = <0x82000000 0 0x80200000 0x80200000 0 0x1fe00000>;
> +        clocks = <&global CS7542_CLK_PCIE0>;
> +        interrupt-parent = <&gic>;
> +        interrupts = <GIC_SPI 33 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "msi";
> +        resets = <&global CS7542_RESET_PCIE0>;
> +        phys = <&serdes 0>;
> +        phy-names = "pcie";
> +        #interrupt-cells = <1>;
> +        interrupt-map-mask = <0 0 0 7>;
> +        interrupt-map = <0 0 0 1 &pcie_intc 1>,
> +                        <0 0 0 2 &pcie_intc 2>,
> +                        <0 0 0 3 &pcie_intc 3>,
> +                        <0 0 0 4 &pcie_intc 4>;
> +
> +        pcie@0,0 {
> +            compatible = "pciclass,0604";
> +            reg = <0 0 0 0 0>;
> +            device_type = "pci";
> +            #address-cells = <3>;
> +            #size-cells = <2>;
> +            ranges;
> +        };
> +
> +        pcie_intc: interrupt-controller {
> +            #address-cells = <0>;
> +            #interrupt-cells = <1>;
> +            interrupt-controller;
> +        };
> +    };
> 
> -- 
> 2.53.0
> 

