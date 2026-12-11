Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B560606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W1Syb3f5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMwVHlje
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dLO0yerDbN5VwvG5tL8+k2zlgW9DpwHKXAIm519k788=; b=W1Syb3f5l9qnr3mpcQomH+CJS4
	zT089KkYi1cFuxHilXxbPZplVcgeR/bU0T24rrmNTnzZ26EBQZ3umCA8Npxxsju1OxbUZdTFHDzBE
	Lpw3EsOulkx4EbscqdMReiGRj6aIuNBPe1sHi0kMixSHlNuiMGkMukcozztGCZUZ+g+Vco+j8hq/r
	W5ZprVPCi0K7C/3Y8335gGZj2KMa7PXjYzcGY39QmsOx1mCRV8aXA73vyTjdYc3nPtBM6ie6jYU+G
	lCq/HVtXlxP4Z4DM6yT8nSGMm3kXtG4leKyLHM8yfIo3H9by/1gxfpWsR7c7/uvUMfP8AZuy8AgHE
	zuo1aeOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzI-00000000aSj-1XZV;
	Fri, 11 Dec 2026 11:40:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzD-00000000aPt-2pk5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F16A442E73;
	Fri, 11 Dec 2026 11:40:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FBAC1F0092B;
	Fri, 11 Dec 2026 11:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989226;
	bh=dLO0yerDbN5VwvG5tL8+k2zlgW9DpwHKXAIm519k788=;
	h=From:To:Cc:Subject:Date;
	b=WMwVHljegQnouDi8ZKYogVt4ajn/jCTufIAaCITeuSGrVOzdcpieveCgevE47CAoU
	 ZaWX2atYk3pfGssX4Rxjci1HcOQ2w3wh6fetXB6v2++pLI56xAkPx7dmkAINvgqVmE
	 X92fKlhgnuxvu2sI/TGPqJfxgwJdAZRR7XdMA7kRMV3npxRSk4/Wb/bfQJBWrC0D5z
	 DhYHJDUS4ECsStiml57EJUS3FTbx3hvF1+tJPutOEwFrvO0AaA8nvdUw8j57XIO/+e
	 JGkdxeGoUHpsjNQ5gCndOLJIlqbn2zRGrim6T3BGJBYiSxxu5h0JbgcSBI+/Y2/Is9
	 gxjds/m8Udx7g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Grant R. Guenther" <grant@torque.net>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	ATI Inc <hyu@ati.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Hannes Reinecke <hare@kernel.org>,
	Jeff Garzik <jgarzik@pobox.com>,
	Jens Axboe <axboe@kernel.dk>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org,
	Mans Rullgard <mans@mansr.com>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Niklas Cassel <cassel@kernel.org>,
	Ondrej Zary <linux@zary.sk>,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Stefan Roese <sr@denx.de>,
	Tejun Heo <tj@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: [PATCH 0/9] ata: Fix probe unwind, DMA, and lifecycle issues
Date: Fri, 11 Dec 2026 11:40:11 +0000
Message-ID: <20261211114020.3542807-1-lee@kernel.org>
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

This series fixes nine probe-unwind, DMA-mapping, error-handling, and
lifecycle bugs across libata and ATA controller drivers.

Cc: "Grant R. Guenther" <grant@torque.net>
Cc: "Martin K. Petersen" <mkp@kernel.org>
Cc: Alexandre Torgue <alexandre.torgue@st.com>
Cc: ATI Inc <hyu@ati.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Francesco Virlinzi <francesco.virlinzi@st.com>
Cc: Hannes Reinecke <hare@kernel.org>
Cc: Jeff Garzik <jgarzik@pobox.com>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-ide@vger.kernel.org
Cc: Mans Rullgard <mans@mansr.com>
Cc: Mark Miesfeld <mmiesfeld@amcc.com>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Ondrej Zary <linux@zary.sk>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Tejun Heo <tj@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>

Lee Jones (9):
  ata: pata_arasan_cf: Use host->private_data in remove, suspend, and
    resume
  ata: pata_arasan_cf: Reinitialise completions and terminate DMA
    synchronously
  ata: sata_dwc_460ex: Release old DMA resources on probe failure
  ata: sata_dwc_460ex: Do not call phy_exit() when phy_init() fails
  ata: libata-sff: Flush dcache page after ATAPI PIO reads
  ata: pata_atiixp: Compare PIO mode index against wanted_pio
  ata: pata_parport: Suppress sysfs bind and unbind attributes
  ata: ahci_st: Resume host if asserting power-down fails during suspend
  ata: libata-core: Iterate all matching libata.force entries per device

 drivers/ata/ahci_st.c                   |  4 ++-
 drivers/ata/libata-core.c               | 41 +++++++++++++++----------
 drivers/ata/libata-sff.c                |  3 ++
 drivers/ata/pata_arasan_cf.c            | 21 ++++++-------
 drivers/ata/pata_atiixp.c               |  2 +-
 drivers/ata/pata_parport/pata_parport.c |  1 +
 drivers/ata/sata_dwc_460ex.c            | 12 ++++++--
 7 files changed, 51 insertions(+), 33 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


