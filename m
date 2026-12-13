Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638D5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 12:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ddia6tAf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dm4ilveT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6bd9Zffvd8EKY50RThozQ9KAmw2HFp2z6G50/uamGhs=; b=ddia6tAfoyVuTiv9gJz2czV4gg
	XEN1hyKLrFiRAfVS79/sSKDCIXsP1JdRxVNisIqtwUlcNRlWJMHGn/h/IpxPW81UG2sPHlmfDjutR
	r2+SkdIDM4zLOAiPdHXL7lJM/7aDL8riz8AGL1bCEK2cJ8rrz5G3/ceDLA5Rx4ZYdXTmK27/+GiZI
	GpwqK7C0wxJkA1H5dgNMs1X5yuLGZ3h6yM+1cwkC61TbqCmACFJDm98NqJ7KpO6DzJWGYTSt0vMdR
	bkMz1/YvmkcITwvp6i0tgwvPomGvxvOs+Mikw+p1akglCkOdW35WaqYvEMClCgjQlnsAPAJ1xC9CW
	kJXuUPTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciTW-00000004ncY-2yQL;
	Sun, 13 Dec 2026 12:14:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciTV-00000004ncA-18Ok
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 12:14:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A46D54183D;
	Sun, 13 Dec 2026 12:14:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8397D1F00936;
	Sun, 13 Dec 2026 12:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164084;
	bh=6bd9Zffvd8EKY50RThozQ9KAmw2HFp2z6G50/uamGhs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dm4ilveTiOkP40P6p4vF7Wo75WgfP/dzphuYg3QwiVEU62SQYmFTLc//9gFVtl0nE
	 UQKWA8z31q7cViX/EAE6ifV2pptoS0a7ws0L58SZrgwJGKDDDOYooUiWonBVFstyu+
	 ThLvVpP75eNBoxqo3lDj4WQR75FHW73p2/INdTqPodSZ0c6QW61A96d+fL6zQs+jzS
	 kbcHq/kf+p5ragjApgkrDIIGmmkRjXGy6kzDVHX+IGkVnwmRiQIwPBkm/UPVEwrcQb
	 ciop7LAQkALdosc2unqlb8oolg4TSpwC0hsOtwav+51Of/6LhPbmpnpey3CgNvfmij
	 x2R4w8u3dv6aw==
Subject: Re: [PATCH net-next v12 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 12:14:43 +0000
Message-ID: <179716408304.3136.11223150786393503883@kernel.org>
In-Reply-To: <20261209-b4-cs7542-ethernet-v12-1-388c22942101@gmail.com>
References: <20261209-b4-cs7542-ethernet-v12-1-388c22942101@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The comment in the ethernet-port@1 example justifies `phy-mode =
  "rgmii-id"` by which side adds the delays: '/* Fixed MAC-to-switch…
- [Low] The memory-region description puts driver and board policy into
  the hardware binding: 'Initial support uses the upper 64 MiB of the…
- [Low] In the `^ethernet-port@[0-2]$` subnode schema, the pattern only
  restricts the unit address in the node name.
- [Low] The binding describes seven MMIO windows (NI, DMA-LSO/SSP, FE,
  QM, TM, SCH, XRAM), three RGMII GMACs and a packet DMA engine, but has…
- [Low] The binding lists only three interrupts, one CPU receive-queue
  interrupt per GMAC (eth0..eth2).

--

dt-bindings: net: Add Cortina CS7542 network engine

This adds a YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three per-GMAC receive interrupts, seven
resets from a global syscon provider, a reserved queue-manager memory
region and up to three ethernet-port subnodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..c5ba9b30e2154
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  interrupts:
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt
> +      - description: GMAC1 CPU receive queue interrupt
> +      - description: GMAC2 CPU receive queue interrupt

[Severity: Low]
Are these the only interrupt outputs of the engine? The driver later in
this series has interrupt enable registers for the DMA-LSO block and its
TX queues, and a global network engine enable. It clears all of them:

drivers/net/ethernet/cortina/cs752x_ne.c:
	writel(0, ne->dma + DMA_LSO_INTENABLE_0);
	writel(0, ne->dma + DMA_LSO_TXQ_INTENABLE(0));
	...
	ret = regmap_write(ne->global, GLOBAL_NETWORK_ENGINE_INTENABLE_0, 0);

TX descriptors are reclaimed from an hrtimer (cs_ne_tx_timer) instead.

writing-bindings.rst asks for interrupts to be described even when the
driver only polls. If the DMA-LSO or global NE sources have their own GIC
lines, should they be listed here now instead of being added later as
optional entries? The tree doesn't show whether they are separate SPIs or
are folded into the eth0..eth2 lines.

[ ... ]

> +  memory-region:
> +    maxItems: 1
> +    description: |
> +      Reserved no-map DDR region used by the packet queue manager. Initial
> +      support uses the upper 64 MiB of the 512 MiB DDR layout at 0x1c000000.

[Severity: Low]
Does the second sentence describe the hardware or the current driver? It
matches the layout that cs_ne_check_reserved_memory() hard-codes:

drivers/net/ethernet/cortina/cs752x_ne.c:cs_ne_check_reserved_memory() {
    ...
	if (!rmem || !no_map || rmem->base != 0x1c000000 || rmem->size != SZ_64M)
    ...
}

The binding doesn't state what the queue manager itself needs: minimum
size, alignment, or which addresses its buffer pointers can reach (the
driver sets a 32-bit DMA mask). A board with a different DDR size can't
tell from this text where the region may go, and the sentence will be out
of date once the driver restriction is lifted.

There is also a wording issue. The commit message says:

  "Require exclusive ownership of the seven NI/FE/TM/SCH/QM/DMA/NI-XRAM
  reset controls from the global provider."

The top-level description also says the reset domain "must be exclusively
owned by this device". The schema can't enforce that. Only the driver's
devm_reset_control_bulk_get_exclusive() enforces it at runtime. Could the
wording be changed so it doesn't suggest that the binding validates this?

[ ... ]

> +patternProperties:
> +  "^ethernet-port@[0-2]$":
> +    type: object
> +    $ref: ethernet-controller.yaml#
> +    unevaluatedProperties: false
> +    properties:
> +      reg:
> +        maxItems: 1

[Severity: Low]
Should reg have "maximum: 2" here? The node name pattern limits the unit
address to 0-2, but nothing limits the reg value. For example, this passes
dt_binding_check:

    ethernet-port@1 {
        reg = <7>;
        ...
    };

The driver rejects it only at probe time, through the id >= CS_NE_PORTS
check in cs_ne_probe_port(). marvell,pp2.yaml also has three ports and
uses "reg: maximum: 2" for this.

[ ... ]

> +additionalProperties: false

[Severity: Low]
Does this block really have no clock or power domain inputs? The binding
has no clocks, clock-names or power-domains property, and
additionalProperties: false stops a DTS from adding them.

The engine has seven register windows, three RGMII GMACs and a packet DMA.
If the SoC or global controller can gate any of their clocks, the driver
has to assume firmware left the clocks running before it deasserts the
resets and touches registers.

writing-bindings.rst asks for bindings to be complete even when the driver
doesn't use a feature. If the clocks are free running, could the
description say so? There is no SoC dtsi or clock-controller binding in
the tree to confirm either way.

> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[Severity: Medium]
Where does this header come from? It isn't in the tree or in this series.
The only Cortina headers under include/dt-bindings are
cortina,gemini-reset.h and cortina,gemini-clock.h.

When dt_binding_check preprocesses the example, cpp stops with "No such
file or directory", so make dt_binding_check fails.

The reset indices used further down (CS7542_RESET_NI, CS7542_RESET_FE,
CS7542_RESET_TM, CS7542_RESET_SCH, CS7542_RESET_QM, CS7542_RESET_DMA and
CS7542_RESET_NI_XRAM) are not defined anywhere either.

The binding also requires cortina,global-syscon and seven resets from the
CS7542 global syscon/reset provider. No binding exists for that provider,
so its compatible, #reset-cells and reset index ABI are undocumented. The
commit message refers to "the global provider" as if it already exists.
The MAINTAINERS patch in this series only says the provider is
"maintained separately".

Should the provider binding and header be added first, or the dependency
on another series be stated?

[ ... ]

> +        ethernet-port@1 {
> +            reg = <1>;
> +            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
> +            phy-mode = "rgmii-id";

[Severity: Low]
The value is fine, but does the reason in this comment match
ethernet-controller.yaml? The commit message gives the same reason:

  "Use rgmii-id for the example switch peer which inserts RX and TX clock
  delays."

ethernet-controller.yaml, which the port nodes reference, defines
phy-mode in terms of the PCB:

  # Device Tree describes hardware, and in this case, it describes the
  # PCB between the MAC and the PHY, if the PCB implements delays or
  # not.

It also says:

  "When the PCB does not implement the delays, the MAC or PHY must. As
  such, this is software configuration, and so not described in Device
  Tree."

Could the comment and the commit message say that rgmii-id is used because
the PCB doesn't add the delays? As written, the example teaches choosing
phy-mode by which device inserts them.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-b4-cs7542-ethernet-v12-0-388c22942101%40gmail.com

