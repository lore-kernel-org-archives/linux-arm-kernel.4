Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F768606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 00:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zP8S8y3B;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BKx/yJkk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cz6ABRpcVxBeOsEySJims+2iWUz4aiFzb515WQm9ZaI=; b=zP8S8y3BPKxPLE
	bYhf3St2Rnc72AFgFsuGNXB2KWl39OGTcqmCP70NmpLxoVm98nNVsL7ebYGL/JAfbPT5+Q+muz0tf
	2F4vOucMFiJAt7mQK5SfAjjMgKSf1nhpxAcXk0eFMxEfitoCV4Whww9tuiIlW/cuGEh4IrIoHH5P1
	4rdSln1Wzz2WYVI5smq3Oj0DFNcIZrdBXcR+z16HLfo3hIcB21eIs1bXKISe2lG/IcovuhU6PbeF0
	HXU6JXyk0vaN1gJ1cfY2Lqlu7tNAuwLMS9iSorLipyW+W88CQ/ItviLDAsYZK+Xh07diLHUQdVSNg
	4iJMRNN7YKMedjcIL6lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRId-00000006ySA-38Es;
	Mon, 21 Dec 2026 00:30:47 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRIa-00000006yRi-1iVq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:30:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD3151477;
	Sun, 20 Dec 2026 16:30:38 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 59B0A3F85F;
	Sun, 20 Dec 2026 16:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797813041; bh=I0xk92/clyh4SBGApjV0gj0bD0BQAEekJR1o8HtRXb0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=BKx/yJkkmTAw9B99yCZ/EimWfsIgOxwiegFBCgpaUJRXmLrztzCSg0oy9XDsSUfYy
	 RzHuCLsG1aQNrr4XvZUVBl8+batyAd0gCrb6/kS9LCVFbuDOlKKBK8OSgKrgf/Ea1z
	 Ey1LKfW5GUvSSieqCJIPHgCDSQV9NeuF1HQjbABI=
Date: Mon, 21 Dec 2026 01:29:58 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Paulo
 =?UTF-8?B?Sm9zw6k=?= Rolim Braga Filho <paulojjj@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>, linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
Message-ID: <20261221012958.49b9dcef@ryzen.lan>
In-Reply-To: <20261220223254.3478569-2-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
	<20261220223254.3478569-2-alastair@d-silva.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_163044_623641_76B489B5 
X-CRM114-Status: GOOD (  19.54  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 09:32:47 +1100
Alastair D'Silva <alastair@d-silva.org> wrote:

Hi,

> Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> controllers.
> 
> Each controller uses its peripheral clocks, resets, PHY, and the
> MSI-Lite2 power domain for MBUS DMA access.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../usb/allwinner,sun60i-a733-ehci.yaml       | 78 +++++++++++++++++++
>  .../usb/allwinner,sun60i-a733-ohci.yaml       | 73 +++++++++++++++++
>  2 files changed, 151 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> 
> diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
> new file mode 100644
> index 000000000000..51d46b576b2c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
> @@ -0,0 +1,78 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 USB EHCI Controller
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +  - Samuel Holland <samuel@sholland.org>
> +
> +allOf:
> +  - $ref: usb-hcd.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-ehci
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Companion OHCI AHB bus clock
> +      - description: EHCI AHB bus clock
> +      - description: Companion OHCI 12 MHz module clock

But having just three clocks would be supported by the existing generic
binding? So in this case Rob's comment on v2 to use a separate binding
wouldn't apply, since he was apparently aiming at not wanting to
support more than 4 clocks?

The fact that patches 2 and 3 do not add anything to the driver code
except the compatible seems to support that.

So can't we use the existing generic binding, add the platform
specific compatible, but keep the generic fallback? This would also
mean no driver changes at all - as we always did in the past with new
Allwinner SoCs, at least for the host controller part.

Cheers,
Andre

> +
> +  resets:
> +    items:
> +      - description: Companion OHCI AHB bus reset
> +      - description: EHCI AHB bus reset
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: usb
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - resets
> +  - interrupts
> +  - phys
> +  - phy-names
> +  - power-domains
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
> +
> +    usb@4200000 {
> +        compatible = "allwinner,sun60i-a733-ehci";
> +        reg = <0x04200000 0x100>;
> +        clocks = <&ccu CLK_BUS_OHCI1>,
> +                 <&ccu CLK_BUS_EHCI1>,
> +                 <&ccu CLK_USB_OHCI1>;
> +        resets = <&ccu RST_BUS_OHCI1>,
> +                 <&ccu RST_BUS_EHCI1>;
> +        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
> +        phys = <&usbphy 1>;
> +        phy-names = "usb";
> +        power-domains = <&msi_lite2>;
> +    };
> diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> new file mode 100644
> index 000000000000..b8f23e8e532c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> @@ -0,0 +1,73 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ohci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 USB OHCI Controller
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +  - Samuel Holland <samuel@sholland.org>
> +
> +allOf:
> +  - $ref: usb-hcd.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-ohci
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: OHCI AHB bus clock
> +      - description: OHCI 12 MHz module clock
> +
> +  resets:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: usb
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - resets
> +  - interrupts
> +  - phys
> +  - phy-names
> +  - power-domains
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
> +
> +    usb@4200400 {
> +        compatible = "allwinner,sun60i-a733-ohci";
> +        reg = <0x04200400 0x100>;
> +        clocks = <&ccu CLK_BUS_OHCI1>,
> +                 <&ccu CLK_USB_OHCI1>;
> +        resets = <&ccu RST_BUS_OHCI1>;
> +        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
> +        phys = <&usbphy 1>;
> +        phy-names = "usb";
> +        power-domains = <&msi_lite2>;
> +    };


