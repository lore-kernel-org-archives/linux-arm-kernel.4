Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB31D606A695
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B+9eq5Nl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXl2bv+U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+WoYYZGEgLROoKKMxurbkvYMv3RzfEei0RzI/pk+LaQ=; b=B+9eq5NlgPl2RIM6FgGqWTIJQO
	CRlR7ypEVgmgSchv5RfmKNjaoaE67d4GysdobDTEqMmNerywQNVNWfo6nP2oCl87Up219dalSDnTv
	Po2VDhpipOHOn68DCU1CIVnLz78RC6iii3Ye+juDC/VQT554+HMKe3IRYJgkABDwBgBn8N39o2ykk
	TsVFU5HfKo77UG665wodDyshcv6jip+GnEpAoxG7iVNLsR4pZDZUngVSTMmd0OR20I+PqsE6ONMZ5
	Ww9lZnO2RXAgKQNuNTx8BOfkGgkNTzzQXdZ4lwlahj1bLFxdR6mZAQ4eWrOzBaxExEhLiksDifrKa
	ZNZ/vfVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb51-0000000EVry-0NR3;
	Thu, 10 Dec 2026 10:08:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb4z-0000000EVrr-0OcK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:08:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A428A45065;
	Thu, 10 Dec 2026 10:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1461F0092B;
	Thu, 10 Dec 2026 10:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897328;
	bh=+WoYYZGEgLROoKKMxurbkvYMv3RzfEei0RzI/pk+LaQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hXl2bv+UO+bLjph4bQBM6Ob45gLAa+F9EbrfMEutigNsWsil05hBIOZGVEhPkENPY
	 NriBByki1jhNNAVyEVDrCJD1G8qSPhnNI085fe69SFEMJtvRRFDB9Bz6l3BNEE6D0H
	 gHl+r17PscW/Ge2qxFMCx/3Y+2+k+nLY3rK9zDA2lLoMr6ZFMWJ+9lDoOVC0xWqZ0B
	 YbqHGcklvuTEoPH2nMJjucwwl0BuvDMeK03PLXY3SMvAKbZQq6zwFhvUYnRn62nOXg
	 UGdPjNPhn3XuRHFpTp4PizmjCINQIUmMIR2LwVIY3IUByn14sOUDTBRRr0DeErW3nH
	 3+tZAW3t+ovPg==
Subject: Re: [PATCH net-next v11 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 10:08:47 +0000
Message-ID: <179689732708.3148.2299114981460369238@kernel.org>
In-Reply-To: <20261207-b4-cs7542-ethernet-v11-1-caef8eda49a3@gmail.com>
References: <20261207-b4-cs7542-ethernet-v11-1-caef8eda49a3@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The binding example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding mixes driver and board policy into the hardware ABI,
  and the commit message claims more than the schema enforces.

--

dt-bindings: net: Add Cortina CS7542 network engine

This commit adds a YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three GMAC receive interrupts, seven reset
lines from a global reset provider, a global syscon phandle, a reserved
queue-manager memory region, and up to three ethernet-port child nodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..c5ba9b30e2154
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,162 @@

[ ... ]

> +  memory-region:
> +    maxItems: 1
> +    description: |
> +      Reserved no-map DDR region used by the packet queue manager. Initial
> +      support uses the upper 64 MiB of the 512 MiB DDR layout at 0x1c000000.

[Severity: Low]
Should this text be in the binding? The sentence "Initial support uses the
upper 64 MiB of the 512 MiB DDR layout at 0x1c000000" describes what the
driver supports today and the DDR layout of one board. It does not describe
the hardware.

Documentation/devicetree/bindings/writing-bindings.rst says:

  - DON'T refer to Linux or "device driver" in bindings. Bindings should be
    based on what the hardware has, not what an OS and driver currently support.

The top-level description has similar notes about software usage:

  a separate SSP DMA consumer cannot operate concurrently. A NAND controller
  using PIO does not consume that DMA block.

Separately, the commit message says:

  Require exclusive ownership of the
  seven NI/FE/TM/SCH/QM/DMA/NI-XRAM reset controls from the global provider.

The schema only constrains the properties of this node. A DT where another
node also uses CS7542_RESET_DMA, or overlaps the "dma" reg window, still
passes dt_binding_check. The exclusivity is stated only in prose.

Could the commit message be reworded so it does not imply that the schema
enforces this?

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[ ... ]

> +        cortina,global-syscon = <&global>;
> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;

[Severity: Medium]
Where does dt-bindings/reset/cortina,cs7542-reset.h come from? It is not in
the tree at this commit. The only Cortina header in include/dt-bindings/reset/
is cortina,gemini-reset.h. A tree-wide grep for CS7542_RESET or cs7542-reset
matches only this YAML file, and no later patch in the series adds the
header.

Without the header, cpp stops at the missing include when dt_binding_check
preprocesses the example, so make dt_binding_check fails for this schema.
Even if the include line were removed, the undefined CS7542_RESET_* tokens
would still reach dtc and fail to parse.

There is a related gap. The binding requires cortina,global-syscon and seven
resets, all pointing at a CS7542 global syscon/reset provider. No binding for
that provider exists in the series. That leaves its #reset-cells and the
meaning of the reset index values used here undefined.

The commit message says the resets come "from the global provider" but does
not name a prerequisite. The MAINTAINERS patch in the series says only "The
shared global reset provider is maintained separately".

The driver added later in the series, "net: cortina: Add CS7542 CPU network
datapath", uses reg, reset and interrupt names that match this binding. The
missing header and the missing provider binding are what remain.

Could the reset header and provider binding be added to this series, or the
dependency be named, so this binding can be applied and checked on its own?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-cs7542-ethernet-v11-0-caef8eda49a3%40gmail.com

