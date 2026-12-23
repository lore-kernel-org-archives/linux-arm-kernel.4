Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACC4606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 07:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MDkgu/oC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSyw6IH1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=; b=MDkgu/oCYC8Mokefw062L0hq+v
	hqh0sRZ2RFoZPX1QyEyBXKo1m1iY5nAH0CHgSD8TDYA7+oH1aLVhmjiEb3ga6rfyGYRbc1RfNB04S
	6kzSfU1XMT5Gi6kDYOtkGQpzv+/xQbdzpI2shdwHfi0l9b2uaNm485bZJ2pLmCsnm+S/05V68L0Ld
	ZULUKoIQyqNOHnCfY1SpCtOGuIln6+ROl5dCVUnXvphPIpodVKd3YvS9e6H/aNQkIAPAcPVlfgrHm
	tBfGHdexLOzBLAixb7RcEWfh9Yui0qlooQr69ZyRfhB3GLMBbt3d0ae6MWsOrM+JFKtLGbyZ+xTtM
	6ZXnmHLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGrt-0000000Chmg-1Tvy;
	Wed, 23 Dec 2026 07:34:37 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgGrq-0000000ChmJ-2tuN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 07:34:35 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so826370b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011273; x=1798616073; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=iSyw6IH1OuUqBc66iXGOOSWIGHLrjFZ6j4rzNDHm4YqrWjNZxIatEhypsvd3VjyYyc
         0De1evNAosU435NHHafoztmgCVDV9V82YlDb38EXsaHFDpLy0Sj3O/VIsa/la5/huyhh
         lqMxnfyyUYS1UZS2J8cpmpXcG/Ae/Z/w7AnQtHcIkFDc8TC7pFk4Zufcfje2KdYHohsR
         mTbtp8jWPm/zbDR1mL4rKBNHzaJHllBNHwwIhO66GfjNO3S96KvsJPeDqpIkeZtTynmI
         mmW3FbNvNATDQufX3RgCjMpqQWQZeX1SY/5+ulMeMV68EBA75ZQ39ZVEw3BoGq9/gn7a
         g8Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011273; x=1798616073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGfjhJ89/5RHG3hrzQ+JaChoia876/oP6zeN87ml1iw=;
        b=A7YTu2ItyvEUjWV+c1YQvAq1OTUpjIMX8YxPQO2LvVDITJUw0tG+04euKbN20thB3B
         zD/Ug8kl8y8myAZVK/1QHUKYNePE3bPB2tfxnY74IpTzAooPVjvDQMPDDWZybvFyQ5Zr
         BjCNRNS2GlO6WDPgEq2wbxEhySV/X9Leb9drL6SGG80s0xRp0hyzCc5lQbKxqP6Ggkq9
         7h8wTykdqV5pP7UvtC4R+BBTYw8R3qHhEc8fQJEdpAMKfcp4FRVPNye0cZMwyC+NIgR2
         BLdyYWTLLzZAfadCsQCe0+A0zNulnQpWW5UlBbD7kq5FsTwV6dXUJT43uHlTvxqH9iAp
         QnoQ==
X-Forwarded-Encrypted: i=1; AL+hErEZdNoNOTJfQEY0nr+fPm5xNnaAwk1v+BLmKauCG/KB9YPNOO9fU+0X35J82sb9+KM2kMPgqdPKvcZ899dLxBW+@lists.infradead.org
X-Gm-Message-State: AB4q+uE1TuYkg0SuMpvaRwNx9IrVahOn5tyw1Hm+o07PQ1BrTRn4uuMs
	jYpqSOsv4/PAP6PLfnHb+oKUQn7Jszej+j/KdWP7C0n2qK+/Tm1OgBWC
X-Gm-Gg: AZFdTZfA/t6z9MM6XhE/2SaUre7ww5lJ2FYUTgD8z1u6k8xMqe4ZZIi1h67F/4GiyjI
	xGMNb0A/0D7bltHPb9Cx/FmlR4qacJT2K3inqYNQ2WsleXQLtOt7JiRGxVlYYkHiGcenxvRIX5+
	h1VUo378tk/LgR665cg0l1drDPLDMuFeUNNXRa744BHJWOrkH8ztVzAuaxZ0eaE/bQmHxqCYNq5
	iGKnGkQ98s5V5lmqQwePK6a53I/EgFaUd2/Lqm5E+CCsrR9MyPH2O7lQ4NsMpohKr1IjsNRqT68
	yJFQctdThIXpmISPri0AsFjg9+aZDdoKNj2h0egSs23ZpcUsuQi1W70O3OrF29Ovgfog1c/BeBL
	hsJN/LjYNj6gYEJa5P8JKsjDQVHLgVsanmn1u5lmFLuWPG66ByERP8xHrRFzGJ4HXmZk88sQpgY
	tnU+oVtHnJOxc5DPgnvPoxSHGAIx23t9s0bR0qHbVhZBrv5gb4agEKPCaLHpTPjXSHDsPGp3cs0
	x6K9ZAITKlPgajXcmMLV0zynMCJ75swEeBQ0ElLcl09u6sKiCrFvmpK4X1bn9i8BrW2lmrMEVyk
	cLCHG1L2CGdzDy3m2qekDnNMtw9JEUNln6kouiTW/Smv2ptHPNtJ/+5G/k0Z5wKEpmS+CPEdfaL
	N2sN65irDfM0FwDJ5gNnK7Jl5WPMlV54F7Hr2
X-Received: by 2002:a05:6a00:92a7:b0:8f2:2bfb:dcbb with SMTP id d2e1a72fcca58-8f274d9ea24mr4237100b3a.12.1798011273248;
        Tue, 22 Dec 2026 23:34:33 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:32 -0800 (PST)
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
Subject: [PATCH v7 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Wed, 23 Dec 2026 15:34:25 +0800
Message-Id: <20261223073427.4053504-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_233434_731610_D7A9AD03 
X-CRM114-Status: GOOD (  17.10  )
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

Tested on the MA35D1 SOM board with Linux v7.4:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

Changes in v7:
 - Address issues identified by Sashiko AI review:
   - Disable all channels and interrupts in probe to stop transfers left
     running by the bootloader.
   - Reject address widths above 4 bytes in device_config() before
     they are used as a BIT() shift.
   - Avoid taking irq_lock in issue_pending() when nothing needs to be
     started.
 - Always program the channel in scatter mode and drop the separate
   single-descriptor basic mode path in ma35d1_pdma_start().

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
 drivers/dma/ma35d1-pdma.c                     | 662 ++++++++++++++++++
 4 files changed, 746 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1


