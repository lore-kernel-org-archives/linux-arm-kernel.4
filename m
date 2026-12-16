Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67595606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c2F+8UT0;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=oQfKun9B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZIKwF6S41i6+OSmUX83SPueOsAyr+K/bVB4Nbo0iy3c=; b=c2F+8UT0G4vF58Il9LRLFwc5Z1
	OuMeu2gu+r1Upj5UZFSK4yjrWSVhvTnJlaA9CrkFnMkI7PZypKpHc0P60nKKx6sbR17zMk9M07iWT
	Bx/3zjMCaP75f/Ro6s0MK0XCDdBUNDyrryvQOA+cQQDfH3UKQXOFSb7nxeH/NSlm0lGwlqn8p2+Ez
	CifC3d2UAFrUz3D0SB3EHI/lPUtRvVAZjtV7W/uFXQ1xXX4lQqB57nDeEbMaO9QnluaegtGdO33vw
	NN5vBGu9GeCUnxHMiWo1Fbw+24EXxGwRj/NZnAreUwNZH25mFW2ss3ivbHuizc4Ptcgzzv5O2Nh3k
	rJO63Pyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmf-0000000DGEm-3qQR;
	Wed, 16 Dec 2026 09:58:53 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmc-0000000DGD1-2VvZ;
	Wed, 16 Dec 2026 09:58:52 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9312B4E419E0;
	Wed, 16 Dec 2026 09:58:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4FC5D60887;
	Wed, 16 Dec 2026 09:58:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE336103C1EAA;
	Wed, 16 Dec 2026 10:58:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797415127; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ZIKwF6S41i6+OSmUX83SPueOsAyr+K/bVB4Nbo0iy3c=;
	b=oQfKun9BaoYaqqC+C0fet8apxMg22eZ6bhgV+P4jZkdhsLG/sl04sRMNMku1jQQpO7nFpa
	sjq7BWKjDxzTPQQLP8h+8wk22z4czchi9m5/ixK36i/OSmqbfSv7y4rOa9Nr/T2Qik2jnv
	ELTmTRRrKR44lFoOPk8aXIrm4W8lICynl11AVzdgG+Qs9jF86r97CH+N9A3nwFpjEFfWjj
	zHsMaVyuvjE6H+Q0dGtf+786nk+QMZ+Vu8bxmCXh1O+Ds3lMo0Q7gg2ZfeeveJkgXNISkP
	Z6z4A0OqndCiVz7KYwanYB6eSf2P6un//UcO7rDIiZnC7fkGRubSTz3BEw9lfg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Subject: [PATCH v5 0/5] mtd: rawnand: cadence/nuvoton: Misc fixes
Date: Wed, 16 Dec 2026 10:58:25 +0100
Message-Id: <20261216-perso-upstreaming-rawnand-fixes-v5-0-bf3743f7ce32@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OS24CMQyA4augrJvKzuTRsOo9UBd5DUQqySiZD
 q3Q3L2GTalYwPK3pc8+s55aTp1tN2fW0pJ7roVCvWxYOLiyTzxHaiZAaES0fEqtV/419bkld8x
 lz5s7FVciH/N36nz0ZvBRWR0xMFKmlq4LQnYf1Ifc59p+rgcXvEyftxfkwCFYpSV6pSC8+1rnz
 1xeQz2yi76IG1HIx6IgUdvo0bgIxsd7cfgTBTzx40Dim4xCWw0BDN6L8kZEeCxKEoUUo1fWEGz
 /i+u6/gLPlOOsxgEAAA==
X-Change-ID: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c
To: Richard Weinberger <richard@nod.at>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Niravkumar L Rabara <niravkumarlaxmidas.rabara@altera.com>, 
 Piotr Sroka <piotrs@cadence.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Hui-Ping Chen <hpchen0nvt@gmail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Lee Jones <lee@kernel.org>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015850_792266_03A4481F 
X-CRM114-Status: GOOD (  10.44  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Small series fixing a report dating from September on the Cadence
controller.

Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
Changes in v5:
- Drop the use of a the controller lock to resize the page buffer,
  instead move on to using two loops for the registration (one for the
  scan, one for the registration). This avoids exposing resources too
  early.
- Add the Nuvoton fix (similar problem as in the Cadence driver)
- Link to v4: https://lore.kernel.org/r/20261210-perso-upstreaming-rawnand-fixes-v4-0-242fb5974d29@bootlin.com

Changes in v4:
- Fix the resizing logic.
- Make sure we do not copy stale OOB data.
- Serialize the resize to avoid a possible UAF.
- Link to v3: https://lore.kernel.org/r/20261209-perso-upstreaming-rawnand-fixes-v3-0-84d26960c071@bootlin.com

Changes in v3:
- Drop a patch that has been applied (from Frank Li).
- Rebase on top of nand/next, fixed, conflicts.
- Link to v2: https://lore.kernel.org/r/20261124-perso-upstreaming-rawnand-fixes-v2-0-69db17ad07bd@bootlin.com

Changes in v2:
- Add a patch resizing the bounce buffer before the BBT scan, which
  fixes a potential heap buffer overflow reported by Sashiko.
- Convert the buffer mapping in cadence_nand_slave_dma_transfer()
  to dmaengine_get_dma_device() so both ends of the transfer are mapped
  against the same device, again as suggested by Sashiko.
- Link to v1: https://lore.kernel.org/r/20261119-perso-upstreaming-rawnand-fixes-v1-0-0c95641b550c@bootlin.com

---
Miquel Raynal (5):
      mtd: rawnand: cadence: Fix DMA device dereference when DMA is disabled
      mtd: rawnand: cadence: Only copy the delivered OOB bytes
      mtd: rawnand: cadence: Size the bounce buffer correctly
      mtd: rawnand: cadence: Scan all chips before registering them
      mtd: rawnand: nuvoton: Scan all chips before registering them

 drivers/mtd/nand/raw/cadence-nand-controller.c     | 84 +++++++++++++---------
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 24 ++++---
 2 files changed, 67 insertions(+), 41 deletions(-)
---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261119-perso-upstreaming-rawnand-fixes-fb73bd596d1c

Best regards,
-- 
Miquel Raynal <miquel.raynal@bootlin.com>


