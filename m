Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C347E606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ks7bmGSk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDr9Ryy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=; b=Ks7bmGSkMWY4OKt7xtP2i44wYj
	6sKSn1Z/qHVs+yoUhx6NWowKBtDfSiOrkRLuX7bQWr27kovXLUr0m9wgaajw+J6/34HnJ81XgWEfX
	scbQE0eZ3HNj/6HlafV/GdM2cdD8NZUeLtSU+YHLN7cU/9AtKO45miC6JICShd1b0+WRijxP62kqf
	8HoJ7HhRHMmB4G8hHwx/NGW/Vu6lWmhSSr3GRskab0sxnFqhTx7M0EDWud/xuPnainlxpgZwb6frS
	RjeSZ/VR7TaCfbsE8z6jrujl2XNQQy4lv6qwmtjlAfqRz6VDhk7ph4MSJUqGEPQ+Ywbhyit0GsMf5
	Frg54Jiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiqv-0000000CkaX-3WR0;
	Wed, 16 Dec 2026 06:51:05 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiqr-0000000Cka8-3j9Y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:51:04 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f03eeda984so10580815ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403861; x=1798008661; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=sDr9Ryy5n8pVL/lmklrASXpWB6yyZIay9B/8MSeNZfdRCpDFRLRddS9LKAb2dSJfc4
         bXYiK+Dn4OIiBVDqRUAOGcU27elnT0VgBe1fPS369zd0srazJoaKpBL/XNOaDHxZ/Pth
         hgj8BKi3g9aYZtAO//zrLdGkhpH34wBn9NGT39BtYRnLE8Jpn2UEoH+J5+mjaw79LnDj
         4KeWo0vqPtZA8/yO3t72BKBgXM6+QKwn1+Es4zBUmZGSyIiLNRk6ZbrkP/ku4ec+wmLy
         uTCR1Iqm6N6D/aEOY3Ddv4IAwXMTLUCdzOoqVq27bYSDLHnCc/qwpJXKLwqFwZIHGR0o
         6Uwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403861; x=1798008661;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ACcvkhBFOHyfUTvZmcpDbKTXGB4jolTAKfcFf58NT0U=;
        b=dg4JKJbVdJhXHGYxbm4anMAwFUr5tjaZPVbOwzTt0lBImprwfBvDYv974uc3FIk6re
         LXqDjMiB3VGodPzK9E9tPv/agW2/x2rt/mLeQkexnNyUEWeenLuYX3B+HUTGIyhUP9h/
         7/OYgJukUjcZ7TPgnSzX6s9OoECeAHNlLL+29xSvoCLC+V7j7JTqueJ0Iisv9UCVNZ61
         Tddzl5ly2/EM0+V9ju6kf6+y2n6sXtTCVky5gJ5HjYhcbxDBl0NMOk1aVKF3zGO5y4Ho
         80zk/JXerWLiuWc4rB9Qiq4oSuSYhvdACBmFECB7xOdYenCNpHG/mSMGjV+uw73Bfan9
         cHRQ==
X-Forwarded-Encrypted: i=1; AL+hErFSSiPAy6togx0kHOAe5a/kF6K8IpEz+ieB1y3lfkO1sxnWkAuceWRKYlY5SIFiFv7QZz1rQHxvdHvUl8tjUPX/@lists.infradead.org
X-Gm-Message-State: AB4q+uGfm+KMMLN3jroZIai09F5JzzC9b3cr2rVa0MlyKD0JrwThNquz
	V/TTBJayfud8BelCQcmLkNp+ETOeeGgx9ufwjVf19fZxfYQURhc97Mcb4Nf2Sg==
X-Gm-Gg: AZFdTZf+qqahuJ4A+yTpVROcQLE6y3CBzwOWaygm9n7JAkt4NRePpFibtKXEzaofb06
	Vo3tEnIksTb0HfSn2h6wuLF/ifRkW/2dijzRuRXhn+kHjhFwfA09ehvj9jFJdr8q2tFvTwjWqMT
	Fmd0qs+fWVZPXwebQQKIPq/977ZHNeGaOqjOtmHJrYRJb2L2W2iLSni7dxcTHvab/96zJe6P4CO
	FXXBkzU5Xcdiq9XqTJLFrtZrOjNeWHSQGaCI5OoofCojLazrBghQ4ZT/mGUIlcSthsdV4xyNL74
	CHAuu99xKjop8lamWID7h0zILD5FNAwXd79vxB4I6tfs4cKLmKjD9iXv24XV/AHv+pkc57EpC1d
	u9d9Bo+LksEu6JSiiUaEUS3YrpTI6Ab9Qk7Rmztg2baj5gvzV0NiQKXZH7iKlr4NeN2GUWrv2Oy
	crRPnN9YFKCrCIXEG1zvL8tThku0PmfOZ0+nP/+K0JuCf1pppXlj9EqqABmEdHW+Xwhtbkx434H
	qCZmkFHLUf857OjXaZMI8p56dz6o9QWNIVI75uh0lzv92wuJLIXjo8TFxBaVcCsoXwFUl9nu2J3
	x6XZ8N6C9cCccjYHbLl21RF/fCehIRZayYu0TvGjLRV8Ia/gdnlZkJ+TNMm9q3iNkChGcLJQuTo
	3lPy7Lxt8iJ+C5PKqkBsWngnM0xgEar8x2Nub
X-Received: by 2002:a17:903:184b:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f5212d3cbcmr12787825ad.18.1797403860469;
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm33339885ad.45.2026.12.15.22.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:51:00 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v6 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 16 Dec 2026 14:50:47 +0800
Message-Id: <20261216065049.2006988-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225101_933757_1A93BE98 
X-CRM114-Status: GOOD (  16.30  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the PDMA controller driver and DT binding for the
Nuvoton MA35D1 SoC.

The driver supports memory-to-memory, slave scatter-gather and cyclic
transfers.

Tested on the MA35D1 SOM board with Linux v7.4-rc7:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v6:
 - Address comments from Frank Li:
   - Allocate one dma_pool entry per hardware SG entry, linked by the
     next pointer, instead of a fixed-size block per descriptor.
 - Address comments from Markus Elfring:
   - Use guard() in the interrupt handler.
   - Use enums for the global register offsets.
 - binding: put clocks before interrupts in the example.

Changes in v5:
 - Address comments from Frank Li and Markus Elfring:
   - Validate bus widths in device_config().
   - Use a dma_pool for the hardware descriptors.
   - Drop the length checks expected to be done by the dmaengine core.
   - Use guard(), reduce the scope of locals, and use an enum for the
     descriptor register offsets.
 - Address issues identified by Sashiko AI review:
   - Take irq_lock in issue_pending().
   - Clear PDMA_INTEN and synchronize the IRQ in terminate_all().
   - Disable the hardware and kill the tasklets after unregistering the
     DMA device.
   - Disable the channel when a cyclic transfer is aborted.

Changes in v4:
 - Address issues identified by Sashiko AI review:
   - Call vchan_synchronize() in free_chan_resources() before freeing
     descriptors.
   - Add irq_lock to serialize the interrupt handler against
     terminate_all(), avoiding a stale status completing a new
     descriptor. Rename the register lock to reg_lock.
   - Use devm actions for hardware disable and tasklet_kill in probe.

Changes in v3:
 - Use dma_alloc_coherent() for the hardware SG table instead of
   kzalloc() + dma_map_single(); defer descriptor free in terminate_all().
 - Rename ma35d1_desc_submit() to ma35d1_desc_prep_done(); prep() only
   prepares the descriptor.
 - Rewrite the IRQ handler: read and ack TDSTS/ABTSTS once, then iterate
   the set bits.
 - Address issue identified by Sashiko AI review:
   - Terminate the descriptor with vchan_terminate_vdesc() when a cyclic
     transfer is aborted, avoiding a use-after-free in vchan_complete().
 - Request the IRQ after the DMA device is registered.
 - Use devm_of_dma_controller_register() and
   dmaenginem_async_device_register(), and drop remove(); a devm action
   stops the hardware and kills the tasklets.

Changes in v2:
 - Address issues identified by Sashiko AI review:
   - Program registers on descriptor start instead of prep.
   - Fix interrupt completion handling and return IRQ_NONE when idle.
   - Set PDMA_TBINTDIS on intermediate memcpy chunks.
   - Validate scatter-gather lengths and bus width alignment.
   - Fix channel request assignment in of_xlate().
   - Safe controller teardown order in remove().
   - Drop peripheral timeout support to simplify driver.
 - binding: describe the hardware in the description, and drop
   dma-channels and the dt-bindings header.
 - Use a fixed number of 10 channels and trim the includes.

Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>

Shan-Chun Hung (2):
  dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
  dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     |  71 ++
 drivers/dma/Kconfig                           |  12 +
 drivers/dma/Makefile                          |   1 +
 drivers/dma/ma35d1-pdma.c                     | 659 ++++++++++++++++++
 4 files changed, 743 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1


