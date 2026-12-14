Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1124606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NLgf2U23;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FSzLOuYu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kj2q6tPGraYqM+2g6myavdQIjPd2NzY3kNq7iYrKwY8=; b=NLgf2U23aZUYjdbWjOdJawf7dZ
	1hoJ7yDpIJYyi52qkr90xOwag5LBZ8Eorgonm5LQUCk5za5AfhyJExeQWiWuMeZZNr+t9t0f5hEHC
	4AOeUvXCpZlJaFbjR6TR69Hwhe3bgE+11mQn78dMM98gMILINbsOa2V0HLNn7K8gYUKnU3BI08cJR
	zVQh9+A2n+j8dPKXKJDOXbWabiPPOC27USkk6mAxfg+nCC9EPanv9kDgRf5i+XsMyCDGEtNJ2wTLN
	YVnNAkwQepoA0aXwiiMxGDYSkHTFf/3qF3DXsBp+/trhEovP8nRKuROcCyrm2yqs1qaZAsH4AqpKw
	+i32zoOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ju-00000007D1O-3wsW;
	Mon, 14 Dec 2026 10:57:06 +0000
Received: from smtp.cixtech.com ([140.207.15.114])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3ji-00000007Cm1-0gJc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:56:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245911;
	bh=kj2q6tPGraYqM+2g6myavdQIjPd2NzY3kNq7iYrKwY8=;
	h=From:To:Cc:Subject:Date:From;
	b=FSzLOuYuf8x74DjXZFcqWQvRJDlBI615J9eUTV1CQSx/C5QNblWdgaZ2lncwd1+q8
	 IIdkmaWyfZVknzAQgteO4iGzvf1Gjy+RlLRyWcMU+RpZhyL8Bs/i0xNCP8H8vkgkPI
	 qPZW56Rt0XdZ/UfOYkmVYuNEJv2p5QoDML1bCidPRJ/pWsMHat2M4kAcdFuT1IWN9n
	 iFiW+p+uq8dFC0q44C0sFmFyvs0pOITmPJMNILwhqbwB20BzBjikBRob5+7ydEDb3y
	 AgFUeWyFudR+KdPFelVXDQd5mxKDCRtb0v1MCJAprWBM3H8vmyw9UeVduZX+JUyztJ
	 oUT9mZhtT7ocQ==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Mon, 14 Dec 2026 18:56:17 +0800
Message-ID: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_025654_916193_9334EED0 
X-CRM114-Status: UNSURE (   8.44  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jelly Jia <Jelly.Jia@cixtech.com>

Hello,

This series adds scatter-gather and cyclic peripheral transfers to the
Arm DMA-350 driver and describes the CIX Sky1 clock/reset integration.
The companion AUDSS v6 interrupt-path series builds on these changes.

Patch 1 switches to managed registration. Patches 2-6 fix trigger,
DMA mask, coherency, IRQ/termination and queued-status handling, with
the queued-status lookup updated in the shared virt-dma helper.
Patches 7-9 prepare command bookkeeping and isolate mechanical cleanups.
Patches 10-13 add the command pool, peripheral configuration, slave SG
and cyclic transfers. The final two patches describe and handle the
integration clocks and optional reset.

Linked commands use cacheline-aligned coherent DMA pool allocations.
Peripheral resource addresses are mapped during device_config(), and
descriptors retain references to their mapped configuration so that
reconfiguration does not invalidate previously prepared descriptors.
DMA API address translation is retained.

Changes since v7:
- Move managed registration first so it can be picked independently.
- Separate include ordering and guard conversions from functional changes,
  and drop unrelated blank-line changes.
- Search submitted cookies in the shared virt-dma helper instead of a
  driver-private helper.
- Split the former slave/cyclic patch into command-pool infrastructure,
  peripheral configuration, slave SG and cyclic support.
- Cacheline-align coherent command allocations and use a flexible array
  for descriptor metadata, retaining separate DMA-safe command buffers.
- Map peripheral addresses in device_config(). Reference-count mapped
  configurations so prepared descriptors survive reconfiguration.
- Allocate OF slave channels only from the registered channel list.
- Collect Frank's granted reviews and retain existing binding reviews.

Previous version:
https://lore.kernel.org/all/20261117094335.1393735-1-Jelly.Jia@cixtech.com/

Jelly Jia (15):
  dmaengine: arm-dma350: Use managed device registration
  dmaengine: arm-dma350: Fix source trigger bit
  dmaengine: arm-dma350: Check DMA mask setup errors
  dmaengine: arm-dma350: Initialize channel coherency
  dmaengine: arm-dma350: Serialize IRQ and termination state
  dmaengine: virt-dma: Find submitted descriptors by cookie
  dmaengine: arm-dma350: Track descriptor byte lengths explicitly
  dmaengine: arm-dma350: Order includes
  dmaengine: arm-dma350: Use scoped channel locking
  dmaengine: arm-dma350: Add linked-command pool infrastructure
  dmaengine: arm-dma350: Configure peripheral transfers
  dmaengine: arm-dma350: Add slave scatter-gather transfers
  dmaengine: arm-dma350: Add cyclic transfers
  dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration
  dmaengine: arm-dma350: Support integration clocks and resets

 .../devicetree/bindings/dma/arm,dma-350.yaml  |  30 +-
 drivers/dma/arm-dma350.c                      | 939 ++++++++++++++++--
 drivers/dma/virt-dma.c                        |   4 +
 3 files changed, 885 insertions(+), 88 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.54.0


