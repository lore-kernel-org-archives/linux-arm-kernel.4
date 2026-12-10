Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC06B606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C4bMBMLm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL6j/q/y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JpeveMmo77Wx/HaRBc0U6saTUUzr1Fe9nhyuuZjOb+g=; b=C4bMBMLmO14Bq1r0FvAWEMWP/h
	e7z/89i7W+KP3TZx9VMhistTYp8bUE3UJzp805Ig8K7B1CUgsUD5wage9XUyC9kkMdo0Diuu/xbW5
	NACZ1VKiZXdaJ04zVCTVc/O8aNF5AREdl1ShhQJnuJIRAEBydJp6VVOSzyAk6D5rAuqpXN9iIW7J3
	+vTfRgT0YUXWYjpYYJHDRJoAPk8OCkbsDaszVninrX1ISYh4R0/TUXafRj80qsJrlHeP4D6IQziaK
	jPJbkkRyDW0CmhYY3hAQtpr3Q+tl2kxZ1wT+hgBF4yoZ0vWKSyo1r6kLB5ZCYHOPQ3IjpKHcQS/rW
	b73KmrFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1D-0000000FScA-0Iyk;
	Thu, 10 Dec 2026 14:21:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1B-0000000FSbz-1VEk;
	Thu, 10 Dec 2026 14:21:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F8CD44EFA;
	Thu, 10 Dec 2026 14:21:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FC41F00A06;
	Thu, 10 Dec 2026 14:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912469;
	bh=JpeveMmo77Wx/HaRBc0U6saTUUzr1Fe9nhyuuZjOb+g=;
	h=From:To:Cc:Subject:Date;
	b=jL6j/q/yItZiT0+xGUvjm8ZvasXg5YKEvO+anCrR71thngkz6VyEdxGliITEQACi9
	 /mHm9+BuPu9rGk/rTTYdGgCFdRvIDn6epcvgvWTawhVAbH8opkQpt6BLXPtuy8WbXW
	 g6mm/H4XpU1MXkSrRhekQjOIQNuCoekyiWStUNfxLZ6wheGwpN393LKFlbv9Lfh8jX
	 Ija6tC+/fVJztSQ0P4pDL56+ZZ8CfNzIuiQDTQJGLkmpl7K2Wn3glBFVmudPNtoS2X
	 neP8yKhcBTATy5amSZq0mroXs41WXmucKzrAuyZ0bXAFZHO+FSVKrHro08ejD9jYra
	 lTFERJS7OgjLg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Pan Chuang <panchuang@vivo.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH v2 0/9] mailbox: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 14:20:22 +0000
Message-ID: <20261210142101.2525555-1-lee@kernel.org>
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
the mailbox drivers, rebased onto mailbox/for-next.  The fixes cover
Qualcomm IPCC phandle refcounting and IRQ domain teardown, TI Message
Manager xlate unsigned bounds and send error reporting, RISC-V SBI MPXY
shmem bounds validation, Broadcom PDC controller/DMA teardown ordering,
Allwinner sun6i-msgbox IRQ/clock teardown and channel shutdown
synchronisation, and ARM MHU doorbell probe initialisation order.

v1 => v2:
 - Drop v1 patch 03/10 (riscv-sbi-mpxy irqsave) which is already fixed
   in Rahul Pathak's series, and adapt patch 3 cleanly with put_cpu()
   balance on error
 - Collect Reviewed-by tags from Konrad Dybcio (patches 1 and 5),
   Chen-Yu Tsai (patch 6), and Sudeep Holla (patch 8)
 - Flush the posted LOCAL_IRQ_EN_REG write via readl() before
   synchronize_irq() in patch 7 (sun6i-msgbox) and drop v1 Reviewed-by
   on that patch following the code change

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <anup@brainfault.org>
Cc: Beleswar Padhi <b-padhi@ti.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Huang Yiwei <quic_hyiwei@quicinc.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Kumar Gutta <vnkgutta@codeaurora.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Pan Chuang <panchuang@vivo.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Raghavendra Rao Ananta <rananta@codeaurora.org>
Cc: Rahul Pathak <rahul@summations.net>
Cc: Rob Rice <rob.rice@broadcom.com>
Cc: Samuel Holland <samuel@sholland.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Thierry Reding <treding@nvidia.com>

Lee Jones (9):
  mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
  mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
  mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
  mailbox: bcm-pdc: Unregister mailbox controller before destroying DMA
    pools
  mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR
    use-after-free
  mailbox: sun6i-msgbox: Free IRQ before disabling clock on teardown
  mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
  mailbox: arm_mhu_db: Initialise channel registers before controller
    registration
  mailbox: ti-msgmgr: Return -EIO on queue error in
    ti_msgmgr_send_data()

 drivers/mailbox/arm_mhu_db.c          | 19 ++++++++++-----
 drivers/mailbox/bcm-pdc-mailbox.c     |  4 +++-
 drivers/mailbox/qcom-ipcc.c           | 33 +++++++++++++--------------
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++--
 drivers/mailbox/sun6i-msgbox.c        | 26 +++++++++++++++------
 drivers/mailbox/ti-msgmgr.c           |  8 +++----
 6 files changed, 63 insertions(+), 37 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


