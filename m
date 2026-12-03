Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AC2606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 23:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MV9kceaA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDFv1oB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ul9rDg9U/9RZ5dkOJMbba1q3vMBTmJnj6vyAuoJ1HUo=; b=MV9kceaAy54noa/w/VdfjM9edB
	DasCcjeAkIx2x3fbTwQWzclNZVyp2Qm+0cnq7fsILmjTC8a9OYk9fj3U0bGSftN82AGAylMWCYPxw
	0SZ8Uq4nGkGL/GTX5PUF50kn1EWcktlBWLWLkKzXYGPmtfBuESfdPfH9J0P4GOMPmq/1go52aJTQ7
	kYztaVsk/cOGuDOW6WjEfsz8YCRHqI673Avqafay3VtgQKtwB4q7zKLxVJZYd+tv8YETRYtcodqwm
	lS75LraIDbCmhE7H/5sxLG3whiA3/uskxAj8CRQEDsF3kI2oQbYxApXM3LAyEHecmhuIYu8fXTCzm
	cWV8qd7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZErd-0000000G4Pr-1nch;
	Thu, 03 Dec 2026 22:01:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZErc-0000000G4Pb-18hH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 22:01:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A380E410D3;
	Thu,  3 Dec 2026 22:01:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B5D1F00931;
	Thu,  3 Dec 2026 22:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335275;
	bh=ul9rDg9U/9RZ5dkOJMbba1q3vMBTmJnj6vyAuoJ1HUo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fDFv1oB24kJ4QYwKsCNaRNqBruaFW3vxRETnjfloexATk1Tm/ax7dtpwhhYY2FMKE
	 GrLNhrlt3iCelu4L1aee/6EOX7JUyNxxGkDp9g3L3if3Zzv2zEx1wcwxEr/cLZn5vX
	 NJD3uYyV+TTWNo1YVeaBO6XRupaefkLmJk+DRcTQ40KyOp7jpginOeAk9DnUZBRuKH
	 kgC0La7RV+OYMg+OIoX6mG2ftAyRlsXhETElOeAbo91AwOz7lc6BnbpSmbwDpZJuhy
	 LQHvHmXwNSkVPjdcpMGqW1hoMbObxRl/HM1VwlhYts2xacNAEQPzhDeiSxIpjNyscq
	 co0Qz/Sf71/dg==
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller:
 Allow a device-specific nvmem cell
From: netdev-bot+sashiko@kernel.org
To: joseph@telaak.dev
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, richardcochran@gmail.com, alexandre.torgue@foss.st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, gch981213@gmail.com, linux@armlinux.org.uk,
 linux-mips@vger.kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 03 Dec 2026 22:01:13 +0000
Message-ID: <179633527382.3146.12751374093521833744@kernel.org>
In-Reply-To: <20261201-sf19a2890-gmac-v2-1-8d2c513db496@telaak.dev>
References: <20261201-sf19a2890-gmac-v2-1-8d2c513db496@telaak.dev>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Commit "dt-bindings: net: ethernet-controller: Allow a device-
  specific nvmem cell" loosens the common schema in…
- [Low] The common schema in ethernet-controller.yaml (and the Siflower
  binding added later in the series, which copies it) fixes `mac-…
- [Low] dt-bindings: net: nvmem-cells enumerates entries in free-form
  description

--

dt-bindings: net: ethernet-controller: Allow a device-specific nvmem cell

This commit relaxes nvmem-cells and nvmem-cell-names in
ethernet-controller.yaml so that a second nvmem cell, specific to the
device, can follow the mac-address cell. The first user is the Siflower
SF19A2890 GMAC, which keeps per-unit RGMII delay calibration in nvmem.

> diff --git a/Documentation/devicetree/bindings/net/ethernet-controller.yaml b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
> index 30b2a335116e9..da27ff8012eba 100644
> --- a/Documentation/devicetree/bindings/net/ethernet-controller.yaml
> +++ b/Documentation/devicetree/bindings/net/ethernet-controller.yaml
> @@ -22,12 +22,17 @@ properties:
>        Specifies maximum speed in Mbit/s supported by the device.
>  
>    nvmem-cells:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
>      description:
> -      Reference to an nvmem node for the MAC address
> +      Reference to an nvmem node for the MAC address, then optionally to a
> +      cell that the device's own binding describes
>  
>    nvmem-cell-names:
> -    const: mac-address
> +    minItems: 1
> +    items:
> +      - const: mac-address

[Severity: Low]
The nvmem-cells description now lists both entries in prose. It also
restates that the second entry is optional, which minItems: 1 already
says.

nvmem-cell-names below becomes an items list with a fixed position for
each entry. Would it be clearer to describe nvmem-cells the same way,
with one description per entry? For example:

    nvmem-cells:
      minItems: 1
      items:
        - description: MAC address
        - description: Cell named by the device's own binding

That keeps nvmem-cells and nvmem-cell-names in step. The text for each
entry also stays accurate when a device binding narrows the list, as
siflower,sf19a2890-gmac.yaml does later in this series.

Bindings normally use items with per-entry descriptions when each
entry has a fixed position. maxItems with a single free-form
description is meant for lists of interchangeable entries, and that
is not what this property is any more.

This has no runtime effect. It is only about how the schema documents
the property.

[Severity: Low]
With mac-address fixed at index 0, how can a node use the device-specific
cell when the MAC address is not stored in nvmem? Take a SF19A2890 board
that has only the calibration cell:

    nvmem-cells = <&rgmii_delay>;
    nvmem-cell-names = "rgmii-delay";

This would fail validation, because item 0 must be const: mac-address. The
MAC could still come from mac-address or local-mac-address set by the
bootloader.

At runtime both cells are optional and looked up by name. This is in
drivers/net/ethernet/stmicro/stmmac/dwmac-sf19a2890.c, added later in this
series:

	cell = devm_nvmem_cell_get(dev, "rgmii-delay");
	if (IS_ERR(cell)) {
		if (PTR_ERR(cell) == -ENOENT)
			return 0;

and this is in of_get_mac_address_nvmem() in net/core/of_net.c:

	cell = of_nvmem_cell_get(np, "mac-address");

So only the schema needs the fixed position. To pass dtbs_check, a board
would have to add a mac-address nvmem cell it doesn't otherwise use. That
cell would not override a MAC set by the bootloader, because
of_get_mac_address() checks the DT properties before it falls back to
nvmem.

siflower,sf19a2890-gmac.yaml, added later in the series, uses the same
order. The commit message says "Allow a second cell after mac-address", so
the order seems deliberate, but it doesn't handle this case.

Would an items: enum: list, as used in qcom,ath10k.yaml, work better here?

> +      - description: Named by the device's own binding

[Severity: Low]
This entry has only a description, with no const, enum or pattern, and
nvmem-cells now allows maxItems: 2. Does that mean any binding that
references ethernet-controller.yaml without narrowing these properties now
accepts any second nvmem cell?

For example, fsl,fec.yaml passes both properties through unchanged:

  nvmem-cells: true

  nvmem-cell-names: true

nxp,dwmac-imx.yaml, microchip,lan95xx.yaml and marvell,prestera.yaml do the
same. The switch port bindings also inherit this through
ethernet-switch-port.yaml.

On those nodes, this now passes dt_binding_check and dtbs_check:

    nvmem-cells = <&a>, <&b>;
    nvmem-cell-names = "mac-address", "anything";

Before this patch, const: mac-address rejected it. The drivers for these
nodes never read a second cell. The generic consumer,
of_get_mac_address_nvmem(), only looks up "mac-address" by name.

Later in the series, siflower,sf19a2890-gmac.yaml pins this entry to
const: rgmii-delay, so the Siflower binding is constrained. Every other
binding that uses the common schema has no constraint on the second name.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201-sf19a2890-gmac-v2-0-8d2c513db496%40telaak.dev

