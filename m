Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55F0606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 00:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Exzs/Bhu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=te2aaB8P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=; b=Exzs/Bhu8y+BxDVlKtOrwLum+8
	enSD3xFUI1c/JxfZevkCBBUqxbLwWeX+oDXSbUgDrW9Sqv1EQXi55pQTV7P9ETQ7T3ZHqbnAKM1yM
	bRBR/XtE4ky5iWGypGkETmNgsb+GwVbqs/OuAoyyLZsZ9lh8UnQDB56CGSOEDGFzFxXf4ywdW7Def
	53d5kDsUoT9JezO41I95i3r6guvN8NsFV2vV9uvpStiUHZ8rp+9aF5+dfh7Mp+r7wkddmV4CzX+/I
	zF2azjZxqCWgKXcfsAMnqAwT3hPfW3n4ImWdj+w8OwW+eJueCBZb6WVHV8YGU5Y654wop+YrSghyw
	KxeYyr9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRdZ-0000000DTPI-3zFr;
	Thu, 10 Dec 2026 00:03:53 +0000
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRdX-0000000DTOx-2q0q
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 00:03:52 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so891166b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 16:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861030; x=1797465830; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=te2aaB8PrVlluIppOpCeCpA8gJXK/UIRC8LggLSRq18ZpbkM8WH0eDx+rq5BlN+3I7
         rZdv1XfqXNdeuTRmGygoDN+nDaJouXBKoOwpXI10BNf2bpBIpsgwF5hszzLNEEa77riE
         5BZeNxgfvHuFJppoSmu38dDBxMwlETuHmBBSQ/knXqLKeE7BL3KFCbmnaqzz8dfz4uDI
         2AtbRiLCfBbYU6m4glUOs/17IRkf/3QOm/kCWJra34nGdWuZGCK10WgHullF0TaD5Vva
         79IhlIoi+3j/kZkNvlO4ymfqUqnckUodB88JjIaf0A/ispLHnBeqjvJBjrsXwLD/ajoG
         Psqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861030; x=1797465830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDHVmMe6C2QSJ7Ksu7Sft6iVPMFwbiEhP5PlR7viJiM=;
        b=IJTRDe+biLR9GqHfNGeUBwNONZM8wc1aBF/l7wq7qO/KE8upzt+/dUJE7yO4iRdm2/
         p/mXObdvr493J9LUUaXNWNzcbiwsr4VAMouUbn2M3jVqlg/wz0diW7L9k//Nw+/H3Y08
         hsslDx5Nu2HKfBN2KTnp1hL/JY0ZHQFN0vN+f2X5yoeXuUmwLZVLehKYjsv27nyA6O0g
         s1LhtS3BTUVlqIsXVgfHy5Mz9H3+84UngI8fJr/rvwrB789zuExPwZVgLRQKR7A7i/DM
         RRWWN6bEBU2wNuLvpggcJLqRpMaMcBvGb3ed/7N96qyEbUKkqVPnJhN3hDk2HCitMAhE
         508Q==
X-Forwarded-Encrypted: i=1; AL+hErEFyPeCyuD6uvqMt9vD8lEk/p+B14DTTnwPfTEaAehjobpW6rEY+PyI35fs9rptSbDl+OuMa0xQShdtY1RGgc/A@lists.infradead.org
X-Gm-Message-State: AB4q+uE3TA63+pe+KhB+nOY/kv7JfcdKdCdm6vu/3hox/xOIYDVpjvcP
	PEOM7BilirPrP426y5AFWV975C152X4bPv+WcmhNaa86qvQLAjG+zQv7
X-Gm-Gg: AZFdTZefgHPhkPJXYbmAk3PlCBvfBL6vgwe9wN61q7eQxxwXlgdgeKdAUxgGxTKCJFC
	sJ9m37PL/9lttubnpeJCtSVnVHqfcCllU4oFcAYPRdyrtSi/2PoeiTGiGrNWLkLn/uqa4/zeIFC
	DJQyfxAj0aeL/ojw3jdpSaS6zyUWI78HFTKuJnINvIH2FQHRT6bup9XIleSfglecXSjEXEiBnAo
	zTbHUuhUmf8YoKTv2aTnNw5GONPWtBvLGpWKpUK+I9ennITdltrdwa1A6wW1IHvmQRW5NrMguDe
	MtXRtrwasWVeEGM/xetF2XxQ7SG9V/YzFVBhXRYDcTLCnJxXOxEQhbUH/nT8kcDdeuvnLQ5tPgq
	Jl81SUVxeXHgupjkv17expLn142F+LEET+m6rJvsqBl7LaryWtoUsQvs/HgMgeK3RcQotEQdD3V
	ThknZ4trFDYvh8fhCJgWvHqV9f0zn3sU4nPkcy2RBtlZxxxoanHISkC4LjERFnRIUp95zErnCxV
	kTG4vkKvLg9Kekgl48aRfkwmeDbBRG51Ucc/YD7N/l4VQVTdfVM4vFHLab1yEhaJ3wETKxu4i+r
	LcXGJ7wkz8YVqmmjLNBSmAvSqCseJdqvIR8wc+w7xwdyHQIbj+05z75a5kqq8JoWUtmNgchM3rm
	xHbcHUURu5aDViT0=
X-Received: by 2002:a05:6a00:94d3:b0:89a:19ae:10e9 with SMTP id d2e1a72fcca58-8e5000a73a9mr4422483b3a.38.1796861029755;
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e63e9cb7ecsm845569b3a.57.2026.12.09.16.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:03:49 -0800 (PST)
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
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>
Subject: [PATCH v4 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Thu, 10 Dec 2026 08:03:40 +0800
Message-Id: <20261210000342.1841100-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_160351_737556_071D5874 
X-CRM114-Status: GOOD (  13.24  )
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

Tested on the MA35D1 SOM board with Linux v7.4-rc3:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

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
 drivers/dma/ma35d1-pdma.c                     | 685 ++++++++++++++++++
 4 files changed, 769 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1


