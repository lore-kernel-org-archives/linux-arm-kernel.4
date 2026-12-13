Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44188606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 15:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SCkJUJQ6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlOC3CGK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DfTt1+8pgrDtJKm3dy1qo0Oe/H0wC/exsOnWnvkZzwk=; b=SCkJUJQ6ZpqlMohGldHqKkK48j
	lUhGZor5+hv++klG4Bd6gP68pNml9ySbyUFP0tcH9pMIhj6EPr4m95Gc+x/KG4kGmEJ2j0ygRRlOO
	EyAHXxAkg01pt4y9+KCFlVGsbti/3PvAc/rMfzHy6i04BRhjE9ljIt7+m38hWXyVOxOqiNOCI8EoY
	4d6Waspt6ZOZ24XGGGdK4b8+ieXUa23hW9VOr5zUrTVAXpQWhOD9fednK3vq59fZ17I99ig8FNYl+
	GjrMuYeax6xwymCTkqwJfWyg0hfraPNvVeCH2Cz6QincOVNlwAFcjkdj7MzvS6O9HlMjMGzEv8x69
	j6cDJRpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclO4-00000005CXg-43pv;
	Sun, 13 Dec 2026 15:21:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclO3-00000005CXI-0btQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 15:21:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 950A660F67;
	Sun, 13 Dec 2026 15:21:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E121F01562;
	Sun, 13 Dec 2026 15:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797175277;
	bh=DfTt1+8pgrDtJKm3dy1qo0Oe/H0wC/exsOnWnvkZzwk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OlOC3CGKVeJngzJfPeSPseWUX29HV/v23OI96F6fUpXndtPMLN/xpZKLxD8+XzSr4
	 bBpLfEdh71Qv3FBugfqH6klCJtqC2LmQQu/9hBgY2XNJU/FKGeO73IlxYJScBoQbsv
	 CwQ4DC5NtNCSaMqq1Coe3Bto4tx8x4oCVoZc/2qUm0H/rjL/FwWs6olRVmOf/R9Ozy
	 TXbEbkkCz+ukmuXTHRMHpwN14H3YGpLA+RfK4jxETTaEgc2Qq2KVaBvQippr0cZqBQ
	 v8+TgLUcDCbEi0gIBaiIfeuEnJT+LSKAsxlo2oGVQKkZIIq1zzeTMzPOsmiBh/zlGX
	 vZLo3ZtLOgMSw==
Subject: Re: [PATCH net-next v15 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 15:21:15 +0000
Message-ID: <179717527587.3136.4918588885641847150@kernel.org>
In-Reply-To: <20261212-b4-cs7542-ethernet-v15-1-97afd80ff2b3@gmail.com>
References: <20261212-b4-cs7542-ethernet-v15-1-97afd80ff2b3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding requires the vendor phandle 'cortina,global-syscon',
  described as 'Global control syscon for network drive strength and…
- [Low] In the ethernet-port child schema, 'reg' has only 'maxItems: 1'
  (lines 98-99) and no value range.
- [Low] The DMA reset entry (line 64) is described as 'Shared DMA-LSO/SSP
  reset, exclusively owned by this consumer.' That is software ownership…
- [Low] The binding lists only three interrupts, eth0-eth2, all described
  as 'GMACn CPU receive queue interrupt' (lines 45-49).

--

dt-bindings: net: Add Cortina CS7542 network engine

This adds a new YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three per-GMAC receive interrupts,
seven resets, a reserved queue manager memory region, a global control
syscon phandle and up to three ethernet-port child nodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..6389f8bd5ca5c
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
Only the three GMAC receive queue interrupts are described here. The
top-level description also lists packet DMA, QM, TM, FE and the scheduler
as parts of the engine. Does this block route TX completion, DMA or error
interrupt lines to the GIC?

The driver added later in the series ("net: cortina: Add CS7542 CPU
network datapath") reaps TX completions from NAPI and an hrtimer. In
cs_ne_ni_init() in drivers/net/ethernet/cortina/cs752x_ne.c it also clears
an engine interrupt enable register through the syscon:

    ret = regmap_write(ne->global, GLOBAL_NETWORK_ENGINE_INTENABLE_0, 0);

If more lines exist, should they be described now? Adding them later means
appending entries to keep the interrupts order compatible. If the hardware
really has only these three lines, could the description say so?

[ ... ]

> +  resets:
> +    items:
> +      - description: Network interface reset.
> +      - description: Forwarding engine reset.
> +      - description: Traffic manager reset.
> +      - description: Scheduler reset.
> +      - description: Queue manager reset.
> +      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.

[Severity: Low]
This isn't a bug, but "exclusively owned by this consumer" reads like a
software ownership policy, not a hardware description. It matches the
driver's choice in cs_ne_probe():

    ret = devm_reset_control_bulk_get_exclusive(dev, CS_NE_NUM_RESETS, ne->resets);

The reg entry "Complete DMA-LSO and DMA-SSP registers" also gives the
whole window to this node. Would it be better to state the hardware fact
instead? For example, the binding could say that the SSP function is part
of the network engine and cannot be used on its own.

If an SSP function is ever described as a separate node, this wording and
the exclusive reset model would conflict with it.

> +      - description: Network interface XRAM reset.

[ ... ]

> +  cortina,global-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and status.

[Severity: Low]
This vendor phandle is listed in required, but the commit message doesn't
mention it. The message says only:

  "Describe the register windows, interrupts, resets, GMACs and reserved
  queue-manager memory."

Could the commit message describe this dependency and explain why it is
needed?

The driver later in the series uses the syscon to set GMAC pad drive
strength directly in cs_ne_ni_init():

    ret = regmap_update_bits(ne->global, GLOBAL_IO_DRIVE_STRENGTH,
                             GMAC_DS_MASK, GMAC_DS_MASK);

Pad drive strength is normally pin configuration, described with pinctrl-*
properties. Here the maximum strength is hard-coded, so board DTs cannot
tune it. Would pinctrl be a better fit for the drive strength part of this
syscon dependency?

> +
> +patternProperties:
> +  "^ethernet-port@[0-2]$":
> +    type: object
> +    $ref: ethernet-controller.yaml#
> +    unevaluatedProperties: false
> +
> +    properties:
> +      reg:
> +        maxItems: 1

[Severity: Low]
The port reg has only an item count constraint, no value range. The node
name pattern checks only the text of the unit address. Something like this
would pass dt_binding_check and dtbs_check, even though only GMAC0-2
exist:

    ethernet-port@1 {
        reg = <7>;
        ...
    };

The driver rejects this at probe in cs_ne_cache_addresses():

    if (ret || id >= CS_NE_PORTS || (present & BIT(id)))
        return -EINVAL;

So there is no out-of-range access. Should reg still get "maximum: 2" or
"enum: [0, 1, 2]" so that schema validation catches this?

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[Severity: Medium]
Does this header exist anywhere in the tree? The only cortina headers under
include/dt-bindings are reset/cortina,gemini-reset.h and
clock/cortina,gemini-clock.h. Nothing in this series adds
include/dt-bindings/reset/cortina,cs7542-reset.h.

dt_binding_check runs each example through cpp. The missing include is a
fatal error, so the tree-wide dt_binding_check run fails once this patch is
applied. Without the header, the CS7542_RESET_* macros in the example
resets property are also undefined.

No binding in the tree describes the global control/reset/syscon node that
&global and cortina,global-syscon point to either. So the reset index ABI
is not defined anywhere in the tree.

This commit message doesn't mention a dependency. Only the later driver
commit "net: cortina: Add CS7542 CPU network datapath" says it needs "the
CS7542 global reset provider from global-controls v7", which is an
external series. Could this patch state that dependency explicitly, or be
sent together with the global control binding and header?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212-b4-cs7542-ethernet-v15-0-97afd80ff2b3%40gmail.com

