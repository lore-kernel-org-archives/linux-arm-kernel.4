Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE58606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HCg5SS22;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=K6Age8PS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MlWOim4W/WZvLIaLiHQZ2D0rHelQk5FEvhq1zsLn6FE=; b=HCg5SS22b+AJm7xr3GMjEr4N/2
	qAY6QEOWqCSECERQ/96vZiudhyMEsJ85slp4LidZUh2V2NWTdjImfxFSVfMAGHvFYgMryHNPEUGk8
	zOgPzwjEzRo7MnmsInJqlNCunULj2PdkBrVRA6e9ahD5rhDaDzkl8rYo3GLK6POQ+/7k08xej7fQG
	+CXX+qRYyVcveIj0ET9TkgxTEh2feM7H70Cghg8Kt5PoSvU6Xz2E6W7j8m0V4J7saxzyfBJ6dZ/aZ
	Kn7Dis/bCFpNzfchFFwjwS96BFbtH4oCf0tY555pFLFzGOm4dzdSZsmFCle2LOjLXDWi/vi9NowzE
	kXwZgs6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwP2-000000007MJ-2Vnc;
	Fri, 11 Dec 2026 08:54:57 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwOu-000000007Ju-0luj
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:54:51 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70952b9ac;
	Fri, 11 Dec 2026 16:54:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: atmel: ac97c: request IRQ after chip state initialization
Date: Fri, 11 Dec 2026 16:54:41 +0800
Message-ID: <20261211085442.462684-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2644fd87803a1kunm40c5236ecdf5b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQkgaVhlCTE1OGRlLQktKSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=K6Age8PSEa/l++pvFfKfnMwLww4qdnrXvmHWyBVUlnsjgPIh4BKS8Ku7Q+p+yp9wO3Lv7U6+WK5w9f4a62KEYCH7Rxi5MtwKuu7dNpvbz0XtGwuHTneN9ajlXMey1ZA+Iia1qc9ChCI9Bg20Ab1hg/W1HatbW4Xwg91RrV4+WHU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MlWOim4W/WZvLIaLiHQZ2D0rHelQk5FEvhq1zsLn6FE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005448_982389_2794FFDD 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atmel_ac97c_probe() calls devm_request_irq() before chip->pdev,
chip->card and chip->regs are assigned. devm_request_irq() enables the
interrupt line immediately, and atmel_ac97c_interrupt() starts with
ac97c_readl(chip, SR), so an interrupt delivered in that window
dereferences a NULL chip->regs and oopses in hardirq context.

The peripheral clock is enabled before the request, interrupts are not
masked before it, and the controller reset is only issued after it, so a
pending interrupt left by the firmware or by a previous user of the
controller reaches the handler right away.

Initialize the fields used by the interrupt handler and reset the
controller before publishing the handler.

Fixes: df163587eab1 ("ALSA: snd-atmel-ac97c: enable interrupts to catch events for error reporting")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/atmel/ac97c.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

Tested on v7.3 (KASAN + LOCKDEP) in QEMU. The unmodified driver was built
out-of-tree (its Kconfig symbol depends on ARCH_AT91), bound to a virtual
platform device, and one interrupt was injected in the window after
devm_request_irq(). Before the patch the guest oopses with "BUG: kernel
NULL pointer dereference, address: 0x50" in atmel_ac97c_interrupt()
(3/3 runs); with the patch the same run produces no splat. Builds with
W=1 and default options are warning-free.


diff --git a/sound/atmel/ac97c.c b/sound/atmel/ac97c.c
index 234549e17351..3f660c09472c 100644
--- a/sound/atmel/ac97c.c
+++ b/sound/atmel/ac97c.c
@@ -726,14 +726,6 @@ static int atmel_ac97c_probe(struct platform_device *pdev)
 
 	chip = get_chip(card);
 
-	retval = devm_request_irq(&pdev->dev, irq, atmel_ac97c_interrupt, 0, "AC97C", chip);
-	if (retval)
-		return retval;
-
-	chip->irq = irq;
-
-	spin_lock_init(&chip->lock);
-
 	strscpy(card->driver, "Atmel AC97C");
 	strscpy(card->shortname, "Atmel AC97C");
 	strscpy(card->longname, "Atmel AC97 controller");
@@ -749,6 +741,14 @@ static int atmel_ac97c_probe(struct platform_device *pdev)
 
 	atmel_ac97c_reset(chip);
 
+	retval = devm_request_irq(&pdev->dev, irq, atmel_ac97c_interrupt, 0, "AC97C", chip);
+	if (retval)
+		return retval;
+
+	chip->irq = irq;
+
+	spin_lock_init(&chip->lock);
+
 	/* Enable overrun interrupt from codec channel */
 	ac97c_writel(chip, COMR, AC97C_CSR_OVRUN);
 	ac97c_writel(chip, IER, ac97c_readl(chip, IMR) | AC97C_SR_COEVT);
-- 
2.43.0


