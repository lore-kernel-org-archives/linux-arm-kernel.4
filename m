Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B9E606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 11:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sE8TkPLB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=XBYm4jHm;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=FBiI/+JK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dCgKk0lawPi6kt6BvHPbkEjQ7TLiaBRN9UzaNQQbgPo=; b=sE8TkPLBixZilVrHOBIfI8/+vD
	uOiO2T9hDpdMzVZXq99xF8ImTr7/CNdUFUFpaErZvmzbqP5hQshw+M+AZP7U3u75qZtpiAnhvUcsa
	lMJDRcXkrZhX3GYARP6ad7Oymc7VfUUSz5Dgc/DkaRVOY9LF9GzwhPYSc4Y1NXfleylihnZxMZwr+
	5QdDmR65MXnSjRivaqS+wPWjPv84EXsRfD3CbLxy6/4E2ExUfxU834cya5aq8iUzBOuYAXMwaYjyS
	NEf8OLR1IkyjFwgpXaHTJRFQaTJoc5sori0GcJJ8EMQd+zRC1Vy8I2Jd6pV2zcZIB9tPFuGy26dVA
	sU7VMnPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfJ-00000004gHG-2pYj;
	Sat, 19 Dec 2026 11:31:53 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesfD-00000004gFL-2zPB
	for linux-arm-kernel@bombadil.infradead.org;
	Sat, 19 Dec 2026 11:31:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=dCgKk0lawPi6kt6BvHPbkEjQ7TLiaBRN9UzaNQQbgPo=; b=XBYm4jHmI9j734NjEqC1xuIZJF
	XXfcDspa+1x9yx63zxjtbLi4eVlu37kwY2717M1Cdcd2KSwIdpfEdOrY7LuIS7siNkbtq+ywcq2Vm
	e4w7F6s2jlYlVBgfkwZOf57Jr7d08+YwaB5jftcIuc68fpRRwx7o6kGmtCMg0cpqcZXa4uXcuWCU0
	zoODhlHNwMKzIq54+/3/msEG+wFVAPs8d/BE5gOd2yp7TSj386g84SmACE4xPCRqWTi/UCpVz0p1a
	5pYQFNtinInuA+c5ar1ofwTQ6akDHOIzu8XPSUQUAHwEhoA2fDtFRmE4uL7DKb3Qu1/PakcCz30s8
	4/6zT7Mw==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xesf8-0000000ApPx-1nlM
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 11:31:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797679996;
	bh=dCgKk0lawPi6kt6BvHPbkEjQ7TLiaBRN9UzaNQQbgPo=;
	h=From:To:Cc:Subject:Date:From;
	b=FBiI/+JKTUmApOMBALfVKfhEgD85Bj5w+RwRSrp3PbZyKf6vjsTtC7SeROuwaSKHJ
	 J7+9gGuWr3bQq1uQDcX9eeZY6FY1a7sOPXzWA2hsT6tdT8YXjSJBH3XBrWpVhM7oeZ
	 f0lc2W1n3TflBV+nFlhwLyGocTOqEvQ94Uwp7X7pPIQiDPjmqz7pkiD7XRXd+S3bkY
	 NemYXlRbNCKgVGKKjTbR+U0gmGEvSNYha1WPHvJpMsEZKxl6nBGry4ZLAatTB/yxWp
	 jrkjLxbX1i+Tnis6xDRcmK92UghIpmk5dGZFJ5GyECIF25dGa/tuenvVqes8f8hrq1
	 AGYA9LlkdQjJg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 00/15] dmaengine: arm-dma350: Add slave support and Sky1 integration
Date: Sat, 19 Dec 2026 19:30:57 +0800
Message-ID: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_113142_690209_B8D55EAD 
X-CRM114-Status: UNSURE (   7.97  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series adds scatter-gather and cyclic peripheral transfers to the
Arm DMA-350 driver and describes the CIX Sky1 clock/reset integration.
The companion AUDSS v6 interrupt-path series builds on these changes.

Patches 1-7 cover managed registration, trigger selection, DMA masks,
coherency, IRQ/termination and queued-status handling. The queued lookup
is opt-in: existing virt-dma users retain issued-only lookup semantics.
Patches 8-9 isolate include ordering and scoped locking. Patches 10-13
add command storage, peripheral configuration, slave SG and cyclic
transfers. The final two patches describe and handle integration clocks
and the optional reset.

Prepared descriptors retain an embedded configuration snapshot and own
the mapping of the peripheral endpoint selected by the prep direction.
DMA API address translation is retained. Hardware links advance SG
segments, with empty bridge commands distinguishing payload loading
from execution. Only the final payload raises DONE. Residue combines
a unique phase tag, the incrementing memory-side address and cached
suffix lengths, without pausing the channel or reading size counters.
Addresses describe issued bus requests, not completed data accesses;
zero residue alone does not complete a cookie. Peripheral-controlled
lengths are rejected. Cyclic transfers use bounded coherent rings,
honor DMA_PREP_INTERRUPT and require the buffer and its one-past end
to stay in one 4 GiB address window.

Changes since v8:
- Keep vchan_find_desc() issued-only and add an opt-in queued lookup for
  DMA-350, avoiding changes to other drivers' active-hardware assumptions.
- Wait for both ENABLECMD and STOPCMD to clear before reclaiming resources.
  After an initial 10 ms warning threshold, continue sleepable polling;
  an unresponsive channel can block synchronous termination indefinitely.
- Avoid locking quiet shared-IRQ channels and re-read pending status under
  the channel lock. Clear stale status at resource allocation/release.
- Pair command allocation and release, use kzalloc_flex(), bound command
  counts, and move coherent pools to individual channels.
- Embed configuration snapshots and validate/map only the peripheral side
  selected by the prep callback. Report burst and command-count limits.
- Retain hardware SG continuation and max_sg_burst=256. Use empty
  bridge commands and unique low-word phase tags to separate loading
  from execution. Sample memory-side byte progress instead of pairing
  link and size registers; reject peripheral-controlled lengths.
- Keep cyclic length validation in DMA-350: existing BCM2835 SPI clients
  use a zero period without period interrupts, so enforcing these checks
  in the common helper would change their behavior. Honor period interrupt
  flags and derive cyclic position from one memory-side address word
  in a validated 4 GiB window, without a coherent-ring scan, cached
  residue fallback or concurrent result-field writes.
- Collect Frank's include-order review.
- Remove the unrelated blank-line insertions identified in review.

Previous version:
https://lore.kernel.org/all/20261214105632.1938335-1-jelly.jia@cixtech.com/

Jelly Jia (15):
  dmaengine: arm-dma350: Use managed device registration
  dmaengine: arm-dma350: Fix source trigger bit
  dmaengine: arm-dma350: Check DMA mask setup errors
  dmaengine: arm-dma350: Initialize channel coherency
  dmaengine: arm-dma350: Serialize IRQ and termination state
  dmaengine: virt-dma: Add an opt-in queued descriptor lookup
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
 drivers/dma/arm-dma350.c                      | 965 ++++++++++++++++--
 drivers/dma/virt-dma.c                        |  24 +
 drivers/dma/virt-dma.h                        |   2 +
 4 files changed, 921 insertions(+), 100 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.54.0


