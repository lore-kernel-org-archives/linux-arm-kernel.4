Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B57606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 09:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E0cy2079;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGQR2yf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7YFeg2+10fvd7F9C0hbo2gH0cg3tbBc0Fuu2xp6+nJk=; b=E0cy2079L/LAUKAeQoBktPbyIG
	7vaLOnixWyk5m9ThGKvXDg+SRp4eospq73fuELefhAawik2t3sjA2ApfV24se5NkHx1w9u70NC/TS
	57jBH8MPRZhysN4CXiYt+2lEpGYWyPrYB5a0Ct8D1/+AU8Nb56ATab18s0rZtNBpgUY8qE7EKSCFY
	ehzbgvt415PU78vJXOsMOrNI8Fe1O5DR4x0Z6x3ArATFuFYHcnM4OouchsthRQWswF7EdyWgaASSo
	UtrGD1xlLgODjKdnfw9ASArRUM2oyw0YFcAhTUVQQ8kZJOn3ae3oz++W4JWJHb5M7ib+Uv35Rv0nU
	n5LLlFWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfjn-00000004PCt-0vPx;
	Sun, 13 Dec 2026 09:19:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcfjl-00000004PCf-38k4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 09:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D9C836181D;
	Sun, 13 Dec 2026 09:19:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5F71F00936;
	Sun, 13 Dec 2026 09:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153560;
	bh=7YFeg2+10fvd7F9C0hbo2gH0cg3tbBc0Fuu2xp6+nJk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cRGQR2yfRUOvvzwJSFZHBletre1xLJ2Kf1KZgrKTMOgb2Ix+0t3nh3GD5VmOGu6eY
	 LvDkC2fSgLFOopJPb1n63f+GzyXO003G4IDL3dNvDY0W/Mw+ztZtU2sd1ytsw38C9e
	 vlTu3/4MZY8gol9oLtiSqf8K/CfMa1/UJlvxIv245q72646Ixl3R/HDRgxG4TomWAd
	 yscdu7Syod3n9ABDgNIxg2kFNpWPXaIbKxvlLfyLq+BMxYL7hr5KJxzH3S2VTj23+4
	 4PzP9zuGHnds6wCLwYxP0y6p75HEv4i3R0nm14A+YyYdWJYkjIOZfohFGqd08pIPan
	 vLFQphZTSRtBg==
Subject: Re: [PATCH net-next v3 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 09:19:18 +0000
Message-ID: <179715355895.3136.10388669317711800325@kernel.org>
In-Reply-To: <20261209080642.24787-2-wafgo01@gmail.com>
References: <20261209080642.24787-2-wafgo01@gmail.com>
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

- [Low] The new binding
  Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml…
- [Low] This finding is speculative.

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This adds a new YAML binding for the SYSTEMPORT Ethernet controller in the
BCM47622 SoC, which the commit says is also used in BCM6755. The commit
says the block uses the same UniMAC as brcm,systemport. The DMA engine is
different, so the two are not compatible.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 0000000000000..e42f324454502
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml

[ ... ]

> +description:
> +  SYSTEMPORT Ethernet controller in the BCM47622 SoC. BCM6755 is a
> +  variant of BCM47622 with the same block and uses the same compatible.
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

[Severity: Low]
Should BCM6755 get its own SoC-specific compatible here?

The description says BCM6755 "uses the same compatible", and compatible is
a single const. Schema validation would then reject a BCM6755 node written
like this:

    compatible = "brcm,bcm6755-systemport", "brcm,bcm47622-systemport";

Documentation/devicetree/bindings/writing-bindings.rst says:

    DO use a SoC-specific compatible for all SoC devices, followed by a
    fallback if appropriate.

It also says to add new compatibles when there are new features or bugs.
If BCM6755 needs a quirk later, its DTs would look the same as BCM47622
DTs. Fixing that would mean changing the DT ABI.

Other BCM47622 blocks already use the per-SoC plus fallback form. For
example, the hsspi node in arch/arm/boot/dts/broadcom/bcm47622.dtsi:

    compatible = "brcm,bcm47622-hsspi", "brcm,bcmbca-hsspi-v1.0";

There are two possible fixes. One is a oneOf with a plain
brcm,bcm47622-systemport entry, plus an items list of
brcm,bcm6755-systemport followed by brcm,bcm47622-systemport. The other
is to drop the BCM6755 statement until BCM6755 support is submitted.
The later driver patch in this series ("net: ethernet: broadcom: Add
BCMBCA SYSTEMPORT driver") does not change the binding.

[ ... ]

> +      - description: Wake-on-LAN (magic packet) interrupt

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false

[Severity: Low]
This one is speculative. Does this block have a clock, reset or power
domain that the binding should describe?

The binding defines no clocks, clock-names, resets or power-domains, and
it sets unevaluatedProperties to false. Any DT that describes those
resources for this node will fail dt_binding_check.

The commit message says this block uses the same UniMAC as
brcm,systemport. brcm,systemport.yaml documents a main clock (sw_sysport)
and a separate Wake-on-LAN clock (sw_sysportwol). This binding requires a
dedicated wol interrupt, but gives no way to describe a clock or power
resource that keeps the WoL logic running during suspend.

Some evidence suggests the hardware has none of these controls:

  - arch/arm/boot/dts/broadcom/bcm47622.dtsi only describes fixed clocks.
  - include/dt-bindings/soc/bcm-pmb.h has no PMB ID for Ethernet.
  - brcm,bcm4908-enet.yaml also has no clocks, resets or power-domains.
  - bcmbca_sysport.c in this series does not use clocks or resets.

Can you confirm that the clock, reset and power for this block are always
on or managed by firmware, including during WoL suspend? If they are not,
writing-bindings.rst asks for the binding to be complete even when the
driver does not use a resource. Optional properties could still be added
later without breaking existing DTs.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209080642.24787-1-wafgo01%40gmail.com

