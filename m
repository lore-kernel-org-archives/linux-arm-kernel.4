Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E99606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jrNqU/hb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QO+xMr5H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sFQE111k+hcPnBlhfyzlmLtyDZ77KJ1Cab2XcT39Wg0=; b=jrNqU/hbgq5RSqpZUgGX75PptX
	qmnfZTP+WW6VOgDAQFZsIDriYhfcutCte5LcJtqiqjz9B/N2bYiXyAxnfLLCBDXrnswF+WWMwT3WU
	KScwcvgEAQsXJtKE2GVcA9+L6raXMaeim7EYmOD8w+k7zJURnWHWYCGIGq8nfAf3+8Ow4UfF8Hwtz
	JURYsKwGXn6rDB31CCbd+HTtgSB83lYm1d1ObLK5ZjFZnOD6Js5T6v3js9d0/qL2Czc5h70LA4gKm
	iv126m22OmK2P2wnxFXP/P2wnESYr4wseu4r2TOTClsPekXSUPm09SfpeHD8yaxZKuPMpXuXcHSx6
	9RApmL3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmra-00000005OgR-46BN;
	Sun, 13 Dec 2026 16:55:55 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmrZ-00000005Og9-3H8Q;
	Sun, 13 Dec 2026 16:55:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1660961334;
	Sun, 13 Dec 2026 16:55:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47F8B1F01562;
	Sun, 13 Dec 2026 16:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180952;
	bh=sFQE111k+hcPnBlhfyzlmLtyDZ77KJ1Cab2XcT39Wg0=;
	h=From:To:Cc:Subject:Date;
	b=QO+xMr5HiCnaveH6dI5bg3vNF00W0EbsoRikzTe0mY9UPvDD2RU74yyLpzmQoe52y
	 LM6XD//qoRS84b8Cf6QFjgt+4Uv1DYMPpjD2Zn9n6O3WE4k5xSRKGpJbHKDeC0Mnw6
	 +48fjtH4OgqF30jCBxZ5+Tv66yQ6GbkZHx/TKXYjzAsXtfj+1IkzNGXeP5N2hxfW6J
	 xM17ug7/GTvuDYyLsYM3pTTcK7FwEKFihuccEtEi8vmQpzgj8eqAo3x99nHyjy2Bjl
	 QADYyN2oXsA8tRx7adVE68AuHUVdUHmup/JoRFa8vpcfDOJtW+Lvm7QRms0xyCx6gA
	 Jv2fJfLdvB8kA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Akinobu Mita <akinobu.mita@gmail.com>,
	Alex Smith <alex@alex-smith.me.uk>,
	Andrey Volkov <avolkov@varma-el.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Colin Ian King <colin.i.king@gmail.com>,
	Dale Farnsworth <dfarnsworth@mvista.com>,
	dmaengine@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Gary R Hook <gary.hook@amd.com>,
	Grant Likely <grant.likely@secretlab.ca>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Joachim Eastwood <manabian@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mips@vger.kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Peter Pearse <peter.pearse@arm.com>,
	Philipp Stanner <pstanner@redhat.com>,
	Raju Rangoju <Raju.Rangoju@amd.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Sylvain Munaut <tnt@246tNt.com>,
	Vinod Koul <vkoul@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: [PATCH v3 0/9] dmaengine: Fix locking, lifetime, init ordering, and underflow bugs
Date: Sun, 13 Dec 2026 16:54:40 +0000
Message-ID: <20261213165545.3432049-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
dmaengine drivers, rebased onto linux-next.  The fixes cover OF DMA
controller registration ordering in pl08x, pending work shutdown in
ae4dma, vc.lock protection in ptdma and arm-dma350, workqueue teardown
ordering in amlogic-dma, publication ordering and rh_create() error
checking in bestcomm, descriptor cleanup in jz4780, and unsigned
underflow in dmatest.

v2 => v3:
 - Rebase onto latest linux-next
 - Drop ae4dma unregister and ptdma unmap patches after static-analysis
   review flagged additional ordering issues
 - pl08x (patch 1): guard pl08x_of_register() with
   !dev_get_platdata(&adev->dev) && np to preserve OF_DEV_AUXDATA
   platforms
 - bestcomm (patch 6): disable COMM bus prefetch directly via eng->regs
   before smp_store_release(&bcom_eng, eng) and pair with
   smp_load_acquire(&bcom_eng) in bcom_task_alloc(); drop v2 Reviewed-by
   following the code change

v1 => v2:
 - Rebase onto latest linux-next and fold v1 review tags

Cc: Akinobu Mita <akinobu.mita@gmail.com>
Cc: Alex Smith <alex@alex-smith.me.uk>
Cc: Andrey Volkov <avolkov@varma-el.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Cc: Colin Ian King <colin.i.king@gmail.com>
Cc: Dale Farnsworth <dfarnsworth@mvista.com>
Cc: dmaengine@vger.kernel.org
Cc: Frank Li <Frank.Li@kernel.org>
Cc: Gary R Hook <gary.hook@amd.com>
Cc: Grant Likely <grant.likely@secretlab.ca>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Joachim Eastwood <manabian@gmail.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-amlogic@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mips@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Peter Pearse <peter.pearse@arm.com>
Cc: Philipp Stanner <pstanner@redhat.com>
Cc: Raju Rangoju <Raju.Rangoju@amd.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Sanjay R Mehta <sanju.mehta@amd.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Sylvain Munaut <tnt@246tNt.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>

Lee Jones (9):
  dmaengine: pl08x: Defer OF DMA controller registration until slave
    setup
  dmaengine: ae4dma: Let the pending work exit before cancelling it
  dmaengine: ptdma: Remove completed descriptor under vc.lock in
    pt_cmd_callback_work()
  dmaengine: amlogic: Destroy free_wq after devres DMA device
    unregistration
  dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in
    d350_tx_status()
  dmaengine: bestcomm: Defer publishing bcom_eng until initialisation
    completes
  dmaengine: bestcomm: Check rh_create() return value in
    bcom_sram_init()
  dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
  dmaengine: dmatest: Avoid unsigned underflow in min_odd()

 drivers/dma/amba-pl08x.c                | 23 +++++++
 drivers/dma/amd/ae4dma/ae4dma-dev.c     |  8 +++
 drivers/dma/amd/ae4dma/ae4dma.h         |  1 +
 drivers/dma/amd/ptdma/ptdma-dmaengine.c |  2 +-
 drivers/dma/amlogic-dma.c               |  3 +-
 drivers/dma/arm-dma350.c                |  3 +-
 drivers/dma/bestcomm/bestcomm.c         | 91 ++++++++++++++-----------
 drivers/dma/bestcomm/sram.c             |  6 ++
 drivers/dma/dma-jz4780.c                |  5 +-
 drivers/dma/dmatest.c                   |  6 ++
 10 files changed, 101 insertions(+), 47 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


