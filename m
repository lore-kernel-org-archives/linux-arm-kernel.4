Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42BD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gzzx3GaO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BPCZoPO9AKM4Hwqgz4/Bs5PjIGRBYHGdA2xN3Ek6v9Y=; b=gzzx3GaOqn7gPrxHPZi3FXRKUz
	djqNnWRaCD1z3FZo/LnO+Vi4v+Fe24vKuJIZQr+XXt05QxTvYcwM34d/i+2WLfeO8YI7sTYePmnqb
	hdiEBV/k/C1A8U2Y5tuquD/lGU+sv0tnIiubFuz1nWc8fv9hMrOWn645/CAe29LFrsKFgdga388Iz
	riz/m18KlqCQpxcKthFyJwwkGrJlqb7MpyJjZ7l7WDENqiTeDIB0Fws8Bh+mtfdg1HYQtF15NgOax
	CN48BOTVYKXeQmcEfjM3Eap0CP1/mL7pNIHKIBcbBvGP0jX6x3R4GGOVBRNwKrh8J4S5kyQLpU6eq
	p44swhJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUel-0000000B2Da-1uo8;
	Tue, 15 Dec 2026 15:41:35 +0000
Received: from air.basealt.ru ([193.43.8.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUeh-0000000B2Cc-2pHi;
	Tue, 15 Dec 2026 15:41:33 +0000
Received: from Dragon.ipa.basealt.ru (unknown [193.43.11.2])
	(Authenticated sender: dovydenkovas)
	by air.basealt.ru (Postfix) with ESMTPSA id 288E8233AC;
	Tue, 15 Dec 2026 18:41:20 +0300 (MSK)
From: Aleksandr Dovydenkov <asd@altlinux.org>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Kees Cook <kees+treewide@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Yifeng Zhao <yifeng.zhao@rock-chips.com>,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	asd@altlinux.org
Subject: [PATCH] mtd: rawnand: rockchip: write nfc->page_buf in raw page write
Date: Tue, 15 Dec 2026 18:41:19 +0300
Message-ID: <20261215154119.1005865-1-asd@altlinux.org>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam: Yes
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074131_884575_50DA399F 
X-CRM114-Status: GOOD (  12.98  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In rk_nfc_write_page_raw(), the driver prepares the page in the
controller layout: data, system data and ECC bytes for each step in
nfc->page_buf, but then passes the original 'buf' to rk_nfc_write_buf()
instead of nfc->page_buf.

This leads to:
1. The page being written to the flash in a wrong layout, so a raw
   write followed by a raw read does not round-trip.
2. An out-of-bounds read: 'buf' is only guaranteed to hold
   mtd->writesize bytes, while rk_nfc_write_buf() sends
   mtd->writesize + mtd->oobsize bytes. This may happen when the NAND
   core passes the caller's buffer directly.

Pass nfc->page_buf instead, matching rk_nfc_read_page_raw(). Also clear
nfc->page_buf unconditionally, so that bytes not covered by the ECC
steps do not carry stale data to the flash.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 058e0e847d54 ("mtd: rawnand: rockchip: NFC driver for RK3308, RK2928 and others")
Cc: stable@vger.kernel.org
Signed-off-by: Aleksandr Dovydenkov <asd@altlinux.org>
---
 drivers/mtd/nand/raw/rockchip-nand-controller.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/rockchip-nand-controller.c b/drivers/mtd/nand/raw/rockchip-nand-controller.c
index dbc195db9ef0..abca227b323e 100644
--- a/drivers/mtd/nand/raw/rockchip-nand-controller.c
+++ b/drivers/mtd/nand/raw/rockchip-nand-controller.c
@@ -523,8 +523,8 @@ static int rk_nfc_write_page_raw(struct nand_chip *chip, const u8 *buf,
 		return -EIO;
 	}
 
-	if (!buf)
-		memset(nfc->page_buf, 0xff, mtd->writesize + mtd->oobsize);
+	/* Bytes not covered by the ECC steps below must not leak stale data. */
+	memset(nfc->page_buf, 0xff, mtd->writesize + mtd->oobsize);
 
 	for (i = 0; i < ecc->steps; i++) {
 		/* Copy data to the NFC buffer. */
@@ -581,7 +581,7 @@ static int rk_nfc_write_page_raw(struct nand_chip *chip, const u8 *buf,
 	}
 
 	nand_prog_page_begin_op(chip, page, 0, NULL, 0);
-	rk_nfc_write_buf(nfc, buf, mtd->writesize + mtd->oobsize);
+	rk_nfc_write_buf(nfc, nfc->page_buf, mtd->writesize + mtd->oobsize);
 	return nand_prog_page_end_op(chip);
 }
 
-- 
2.50.1


