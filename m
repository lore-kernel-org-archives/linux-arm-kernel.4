Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E5C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NLGQ5eI2;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UL9AkO9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ONp4mj6iYFYFOr7yEEn9IY2nwqoNe1Spjq2bnBBZbnY=; b=NLGQ5eI2gi+u+eEqnG4c6FdeHr
	ozXu9gombtPwHnSy3tCBbDUAXGvQbBunQDleRaIbpE7BBDTG9xOOVxt9VD4NXF35nQJE+4TJAeTIo
	HLaO+bMSiBzGFn7oJtmT1zHJLGfs7CH6w9mUeZxyQXZACjGA82d1RR0MY042hDhubvUb4IWK68MzO
	eQFAXPnDM/Kdh+5H77zGUdUj/865G69omaR1CYWZd0vU9VRIVzaxZqrmkeYUgNcGltWo2l9z00ZPP
	bKCWAUJWvMu+X/jpm9D5PD37jbUIYFrXGxehZQU8nkut65zwwc6NTa+mkSSfG/WhILwsg+eiBEs/I
	QqW4gvIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewKC-0000000524N-2e4G;
	Sat, 19 Dec 2026 15:26:21 +0000
Received: from mail-qk1-x745.google.com ([2607:f8b0:4864:20::745])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewK7-0000000523l-10Tv
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:26:18 +0000
Received: by mail-qk1-x745.google.com with SMTP id af79cd13be357-934963b2bc0so655257685a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797693973; x=1798298773; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONp4mj6iYFYFOr7yEEn9IY2nwqoNe1Spjq2bnBBZbnY=;
        b=UL9AkO9BftxDmNdxgz2ZU9MmixUO2ey4bAO54k+NWmnOHPmY43r0n//C9aphwaXm7l
         0ZpF62pBCS94B2U9DbPWT+GxnTjykhgKxdvvRDewQ6qYISQSt7fo4y3MWl6vmO3g1vDM
         c+t9oZZv/B9PjYszn/E4IMF7mRuVgvRZnFXQIboSHrPhLnTF9qNxIAgCDgnsn1+T34yO
         oTF9PlYgeECoEK4S8mpAIa1I4vVgk1oiXVj9hs+sN3jef7YnPvDPlzL9u0Db8tZzlMFm
         9REjAkuRPLm1wudUVgQRxqcSBUqBpt5rKq4HMQOgxW76jkMexF9E9iG2x1u6Vc/jKFyQ
         Vllg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797693973; x=1798298773;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ONp4mj6iYFYFOr7yEEn9IY2nwqoNe1Spjq2bnBBZbnY=;
        b=DJRQYQqYIqDKdn8WL+rwJRKvdJ6gSQ33ZOIIQ7cizQyYiXcshHRZwoe3ryTRYV04yc
         ezpftATP2etNNIkZFDrIwylm68GrgrO97s25ic2HWEQTcLmQqwbY+wUSASw3Ze77ykZ7
         W8cm8HFcL9Ef0887OUHoqgcnFzOMahgdghvb5cuWfrdxU9JAT0DUXNS9Tlk3hBhFKahO
         xy+nWeOzY9eTb/taNiz4kjZYKEF2Qfthkrx4IeW98B6Wu93Uad+m4wJgENiLQMRzxcEF
         IyoIjq3s74FKpOQ0TjGEVWD5TpkFVWM0qJ60Wqecp/VUiH1SSk7/+hdvUSw102jPoztM
         gudg==
X-Forwarded-Encrypted: i=1; AL+hErEWepT+pa8C8JUZ7aXViGALyCanJ3fA08z+tdSNg5UfP6AdWxNPq/eH8rCaKve5LTYw56A+IUYcBh8A+pZWddaR@lists.infradead.org
X-Gm-Message-State: AB4q+uHQ7wjpjDhn8yrBJJZ2vBNNj5Ge+Y3StWatVKcMAgX7TNDTTNli
	ouRBEynIgYoQlUzLyJAsG/vShpIuwJh30XGbGx7X/eI7OKHwRdyCN31z3i/Wjb1n3K0aaWWDVDa
	L0dS0gUu/FQ==
X-Received: from qkbdy34.prod.google.com ([2002:a05:620a:60e2:b0:94d:fe13:dba3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4005:b0:94a:5dbf:ce63
 with SMTP id af79cd13be357-951dd5b7a99mr339580985a.19.1797693972377; Sat, 19
 Dec 2026 07:26:12 -0800 (PST)
Date: Sat, 19 Dec 2026 10:26:11 -0500
In-Reply-To: <20261217072114.3620317-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219152611.666059-1-willemb@google.com>
Subject: Re: [PATCH net-next v6 0/5] net: xilinx: axienet: Add 10G/25G (XXV)
 ethernet support
From: Willem de Bruijn <willemb@google.com>
To: Suraj Gupta <suraj.gupta2@amd.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek <michal.simek@amd.com>, 
	Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	git@amd.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_072615_309465_8D8F7EA8 
X-CRM114-Status: GOOD (  44.06  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 12:51:09 +0530, Suraj Gupta wrote:
> This patch series extends the AXI Ethernet driver to support the
> XXV Ethernet subsystem.
>
> - Refactor through struct axienet_config so per-MAC behaviour is
>   expressed as capability flags and callbacks instead of runtime
>   MAC-type checks in the shared code.
>
> - Document the XXV IP in Devicetree.
>
> - Add support for the XXV Ethernet subsystem.
>
> - Refactor the statistics into struct axienet_config ops, and add
>   ethtool / ndo_get_stats64 counter reporting for XXV.
> ---
> Notes:
> - This series depends on:
>   * the net series "net: xilinx: axienet: Fix teardown after failed MDIO
>     setup and open" [1]. Its ndo_open fixes are needed because the XXV
>     mac_init() can fail on a GT reset-done timeout.
>   * "net: xilinx: axienet: Derive RX frame length from residue in
>     dmaengine path" [2], which XXV needs for the RX completion length, as
>     the MAC has no status stream to fill the APP length word.
>   Neither is included here to avoid duplication.
> - The series advertises the core's active 10G or 25G rate only. Runtime
>   switching between 10GBASE-R and 25GBASE-R is not supported and can be
>   added later.
> - Pause/flow control is not advertised for XXV yet; it is not validated
>   on this IP and will be enabled in a later change.
>
> [1]: https://lore.kernel.org/r/20261209174554.547951-1-suraj.gupta2@amd.com
> [2]: https://lore.kernel.org/r/20261214144754.501532-1-srinivas.neeli@amd.com
>
> Changes in v6:
> - Drop v5 3/6. Its ndo_open reset check moves, with the mii_bus guard,
>   to a separate net series [1]; the resume handling is left for a later
>   change.
> - Patch 1/5: Skip the XAE_IE write and the missing MAC IRQ message on
>   MACs without a MAC interrupt.
> - Patch 2/5: Disallow fixed-link.
> - Patch 3/5:
>   * Poll the latched-low link status bit; use STAT_RX_BLOCK_LOCK on
>     cores older than v3.2.
>   * Limit ethtool -d to registers present in every build and stop
>     reading the AN status register.
>   * Update the Kconfig prompt and help text for XXV.
> - Patch 5/5:
>   * Latch the counters in the ethtool statistics callbacks while the
>     interface is up.
>   * Make the statistics work interval per MAC (1G 13 s, XXV 1 s).
>   * Do not start the statistics work when the counters are absent.
>   * Report FrameTooLongErrors from the RX oversize counter.
>
> V5: https://lore.kernel.org/r/20261114182947.2908628-1-suraj.gupta2@amd.com
>
> Changes in v5:
> - Patch 1/6:
>   * Move the comment on why axienet_dma_err_handler() ignores the
>     mac_init() return value into the patch that adds the call.
>   * Explain the lp->mii_bus NULL guard in the commit message, and fix the
>     axienet_config kernel-doc for pcs_ops, stats_update and internal_pcs.
>   * Keep a single axienet_setoptions() and put the option table in
>     axienet_config instead of adding a setoptions callback, which every
>     MAC would have implemented identically.
> - Patch 2/6:
>   * Constrain "managed" to in-band-status and disallow phy-handle,
>     pcs-handle and the deprecated phy and phy-device spellings.
>   * Add an optional "ref" GT reference clock, clarify that the second
>     clock is the GT helper (dclk), and require the first Tx/Rx DMA
>     channel pair. Note that dmas and dma-names pair up by position.
>   * Add xlnx,has-statistics-counters: the counters are a PG210 build
>     option and no ability register reports whether they were included.
>   * Explain in the commit message why xlnx,rxmem is required: probe reads
>     it unconditionally and it bounds the largest frame accepted.
>   * Drop Rob Herring's Reviewed-by, as the binding has changed since v3.
> - Patch 3/6 (new):
>   * Split the ndo_open / ndo_stop / resume changes out of the XXV patch,
>     as they change 1G behaviour and are a prerequisite for it.
>   * Propagate the axienet_device_reset() error, previously overwritten
>     by phylink_fwnode_phy_connect() before being checked.
>   * Clear reset_in_progress on the __axienet_device_reset() error paths,
>     which the propagated error would otherwise leave set, freezing the 1G
>     statistics readers.
>   * Make axienet_stop() a no-op after a failed open, replacing the
>     per-pointer NULL checks posted earlier, which covered neither the
>     NAPI and interrupt paths nor a failed dma_request_chan().
> - Patch 4/6:
>   * Derive the line rate from phy-mode instead of STAT_CORE_SPEED, which
>     PG210 provides only on 64-bit AXI4-Stream builds.
>   * Program the MAC RX max packet length from max_frm_size so oversized
>     frames are truncated rather than spilling across descriptors, and
>     finalize max_mtu from the MAC's jumbo capability.
>   * Set default_an_inband, request the optional "ref" clock, and skip the
>     GT registers in ethtool -d on IP versions that lack them.
>   * Stop advertising pause until flow control is validated, and demote
>     the RX block-lock timeout to a debug message.
>   * Name the XXV status registers after PG210; two of them described the
>     wrong register (0x0400 is STAT_TX_STATUS, 0x0408 is STAT_STATUS).
> - Drop the "Make axienet_rmon_ranges non-static for reuse" patch. The XXV
>   RMON callback reports only aggregate counters and leaves ranges NULL, so
>   the table was never reused and can stay static.
> - Patch 6/6:
>   * Gate XAE_FEATURE_STATS on xlnx,has-statistics-counters, and gate the
>     TICK drain, the periodic work and the final snapshot on it, so a
>     design without the block is never touched.
>   * Move the draining tick after GT reset-done, as the readable STAT_*
>     registers hold unknown data until the first TICK.
>   * Mask the counter MSB to its low 16 bits, so bits outside the 48-bit
>     counter are not accumulated.
>   * Report FrameCheckSequenceErrors / rx_crc_errors from
>     stat_rx_packet_bad_fcs, and drop "TX Bad FCS" and "TX Frame Error"
>     from ethtool -S, as both are already folded into tx_errors.
>   * Keep collection on the periodic work; queries copy the software
>     accumulator and can therefore lag it.
>
> V4: https://lore.kernel.org/all/20261006110550.1990213-1-suraj.gupta2@amd.com/
>
> Changes in v4:
> - Drop the "legacy" nomenclature and use dmaengine / non-dmaengine terminology
>  as it might confuse with MAC instead of driver flow (Andrew Lunn).
> - Patch 1/6: Gate the "xlnx,txcsum" DT property behind the MAC's tx_csum
>   capability, so TX checksum offload is not advertised for a MAC whose
>   hardware cannot complete checksums.
> - Patch 2/6: Reword the binding description to state that the
>   PCS/PMA is integrated into the IP, and that MDIO bus unavailability and
>   SFP module (I2C) management are detailed in the IP (Andrew Lunn).
> - Patch 3/6: Reword the dma_err_handler comment from "legacy embedded-DMA
>   (1G) path" to "non-dmaengine flow (1G MAC)" (Andrew Lunn).
> - Advertise only the core's active line rate.
>
> V3: https://lore.kernel.org/all/20260831150816.1020883-1-suraj.gupta2@amd.com/
>
> Changes in v3:
> - Dropped patch 1/7 ("clk: Add devm_clk_bulk_get_enable()"); it has been
>   applied to mainline as commit b698927accb1.
> - Patch 2/6 (dt-bindings):
>   * Added Reviewed-by from Rob Herring. Thanks Rob!
>
> V2: https://lore.kernel.org/all/20260806181153.1213996-1-suraj.gupta2@amd.com/
>
> Changes in v2:
> - Patch 1/7:
>   * Add Reviewed-by: Brian Masney <bmasney@redhat.com>. Thanks Brian!
> - Patch 3/7:
>   * Split the XXV binding into its own schema file
>     (xlnx,xxv-ethernet.yaml) instead of extending xlnx,axi-ethernet.yaml
>     with if/then branches, per Rob Herring's review.
>   * Add a multichannel (MCDMA) example.
> - Patch 4/7:
>   * Require both GT reset-done bits in axienet_xxv_poll_link_ready()
>     so polling does not exit before both the TX and RX resets complete.
> V1: https://lore.kernel.org/all/20260723123838.125145-1-suraj.gupta2@amd.com/
>
>
> Suraj Gupta (5):
>   net: xilinx: axienet: Introduce axienet_config for MAC-specific ops
>   dt-bindings: net: xlnx,xxv-ethernet: Add Xilinx XXV 10G/25G Ethernet
>   net: xilinx: axienet: Add 10G/25G (XXV) ethernet support
>   net: xilinx: axienet: Dispatch statistics through axienet_config ops
>   net: xilinx: axienet: Add statistics support for XXV ethernet
>
>  .../bindings/net/xlnx,xxv-ethernet.yaml       | 148 ++++
>  MAINTAINERS                                   |   1 +
>  drivers/net/ethernet/xilinx/Kconfig           |   7 +-
>  drivers/net/ethernet/xilinx/Makefile          |   3 +-
>  drivers/net/ethernet/xilinx/xilinx_axienet.h  | 101 ++-
>  .../net/ethernet/xilinx/xilinx_axienet_main.c | 621 +++++++++++-----
>  .../net/ethernet/xilinx/xilinx_axienet_xxv.c  | 661 ++++++++++++++++++
>  .../net/ethernet/xilinx/xilinx_axienet_xxv.h  | 118 ++++
>  8 files changed, 1474 insertions(+), 186 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/net/xlnx,xxv-ethernet.yaml
>  create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.c
>  create mode 100644 drivers/net/ethernet/xilinx/xilinx_axienet_xxv.h
>
>
> base-commit: 3a3cf3118f1f4fa3b5a51f5d88b27dd43737c380
> prerequisite-patch-id: c8894e69d68c93bfa735633e114d5e13473ef683
> prerequisite-patch-id: f5bf34385c746239e83d1a9754f9e2c8d1508385
> prerequisite-patch-id: ad35df3f48ea4049f4b5bcad8d3ce738936245ce
> prerequisite-patch-id: 8105f0d3af85df7aff29219b541efded94a10c77

This series does not apply cleanly to the current net-next tree. As a
result, the NIPA checks could not run. Please rebase onto the latest
net-next and resend as v7.

-- 
pw-bot: cr

