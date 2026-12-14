Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B77606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jO/ZCUJ+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFgvHhaL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=; b=jO/ZCUJ+MLUCk/68SXAaU0JzIR
	Ln2Uwh376NsvlseI3xETcxSaDRzz8dWUskpLxnh5woZ87ryhM06AvqEmYQFRhO8qs0AAIavxQWP/v
	tNBDLOgqoO2LFeA7Z7y1R7Z0fGHGQFyqJOdBTseg5cgLcemgOmR6sR0H9l9+9cr+SIrczG1ffw+Qt
	W/IWGSZO69qp+SlHNQ/wWhawReZVcE75UVkJewlKOP3itIehDmBzo5+qgYRtvl8DZ3OwXD8pqEto3
	9uGmnrAohDdpKuUkLnVfjCiiB+WV1I2E8xYaMshaDrsMQnnK+E+LyKUK3oC7qCYmYISrsEYj5x9Ri
	IE1jtgBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczSv-00000006J8V-0D4x;
	Mon, 14 Dec 2026 06:23:17 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczSs-00000006J89-1zhU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:23:15 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f1a4443407so12709895ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 22:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229393; x=1797834193; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=IFgvHhaLJ+19BOnozAAs+DIb20TEoL604U71BVMUyRkmCr9bZd5ieMB8ho9NJSgF4V
         G2oTPyYdfqTjYT3Km0tJ4M0KCcDvfesKVGHlcsXfSRve7u9DsDSzPAoNnF17w35DcPb2
         kHjlmNC5U8Rh3d05G3mv80FpJdvclR5O51E9o4HjsPRpaQ/qnrs1vF895UyXMBjNZgdQ
         lTHOddpiaInJhrH8Fj+bEBfU5gAXw0sTUXO3sf1QZHpgPrivzr/dP5vItJ3PpUHyrRsf
         stffSi62a0KUrNQT6ILx3ZR/8WrgWawUuNMyOyzgX9FFY3JbbWo9Dwu7dzumVISvz5jz
         S3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229393; x=1797834193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j7Buuq5ip2mUhRxesbuLlyBAAtbv+1p9SRxHRw17ckQ=;
        b=TyENvyYQyNJqiR/2Tf7R0Rila9dXLaotm/9k0wsVKF0geNOeLp7Qw1/v6lA/8DW4KW
         cJ3GUvgNEeCFL3cXzy1opek60RyNLdjYrjK63rtbE/LX/enzUgQKEHRRas5cttf8c6X3
         ocbRRlOTs4eVfriTDlkWTAZVwbHEwVOxSC+ejX4dJEDKF0OoQpOR4kvoncbN2G5iUCe3
         7FPsxrMUE82FRo1xK+72FwI2+7Sfd4xQZzgUtg+wfPYvxUPY2v+nv6Sh1CJxaoJU0iZ3
         nLb1Jho1jNbwloh7Fk+DdjaoD1VOnWoOmi6qtoTmAZCxp82PKfOSYyFn9LvyV256eF+D
         i4QA==
X-Forwarded-Encrypted: i=1; AL+hErHbF4RBX0YgdT0HIMZRKN0u6NhzVeU5BS3OzCZ92Ui12p93NacydK6kewBqOeC3IDAhlNRQYj/X0QbVOuTzC7T5@lists.infradead.org
X-Gm-Message-State: AB4q+uEKG+1tiYIExGD8ZyXh7ABZ3j7UNO6CIbapTGXTmQ7RhCqqNnrD
	VPNDa8Yci3pnITL0PuKAXFXsRMT1Ql3bNMlLchQLe2DuX6VUfwx42Uxk
X-Gm-Gg: AZFdTZcyaTNmvtHC4YlpqDExRQ6UJPTBzKH7tSfWXu6joYzGicOhgokc9Cvb8XSELRR
	7zrcpvKXrb/o4QqG6WH57TkgBa1vwSfOS0/GdsAdSy0f524wNitWYU3MPtZ5gkc6jbDYiFoCe0s
	uIyetbvzAxpnpdOSMHICVTVDj8IN4/lFpNuc37TO0Oa2Use9LNTP1p5EdsDuaK4umKSAjSwfFFv
	wNFlaMA9hsvT/FrVBmm4rn7AjWwTYpgqoAjMnmLQ9QbIIW11rDBDEIy/0wPEiD7LQceOTal1+yk
	ynSwkYh/yXxCZga2+UhP/PftewSq9F46EHaRXd7Tj7XQwuV4beyDFPY7A2SIPsadKmcVl9LPChM
	vyTxtwdM7ycXilV/qhyIL2UdkdeHUJC7niL0OLI87vO4Pu806qozh4cI42cZJc2kz4JQSZBtCSu
	NvWqU8ZA3MgJbsXgC/dydG+97i+jo6ufOe4YzsXL1hBDn4xWK38qf0kb4phwP9qJZ0AUnZ2kKuK
	4zlZtBACMwToMCjhQqlhTKN8N/qfnCyCHGa309EIuuh4PInYMYXdgIDk3pGbc70vaJ5DT2UBYVf
	JPG58R1xq7S9s1OgeIsfHU8LOqsEx+PWnjPReBWFiKG5nEzCt5C+kDRhWN6ffpkoTDQ4PYJu6mG
	Is6rINMK6/beTj4eUFtCfyhcUH8o+vODYL1Ny
X-Received: by 2002:a17:902:ebcb:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f4a920d7cfmr43475495ad.1.1797229393054;
        Sun, 13 Dec 2026 22:23:13 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:12 -0800 (PST)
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
Subject: [PATCH v5 0/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Date: Mon, 14 Dec 2026 14:23:04 +0800
Message-Id: <20261214062306.1936887-1-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_222314_557919_F0A8C515 
X-CRM114-Status: GOOD (  14.78  )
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

Tested on the MA35D1 SOM board with Linux v7.4-rc6:
 - memory-to-memory with dmatest (2000 iterations of 1MB buffers, no failures)
 - slave scatter-gather with a local (not yet submitted) QSPI patch
 - cyclic slave with a local (not yet submitted) I2S patch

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
   - Disable the channel when a cyclic transfer is aborted.
 - binding: put clocks before interrupts in the example.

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
 drivers/dma/ma35d1-pdma.c                     | 663 ++++++++++++++++++
 4 files changed, 747 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
 create mode 100644 drivers/dma/ma35d1-pdma.c

-- 
2.25.1


