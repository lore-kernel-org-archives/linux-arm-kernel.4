Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFF5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W16Tzwvk;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=VgEBqYWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u0dL3RBnxVayc0f5pj7Tvvuvg+4z/FiqMq5RtvaBhkA=; b=W16TzwvkjxezvrsJySJQ2ig6cP
	bPfyMOYgUdy8MUBbeFqW2lLfGiX0xHwbkOJvXXo/sHrE1PuQBwIYj4UzKDoVGLyByxMRA4CdaTGn5
	AU29QiHkDqeJAf4oIy0sbTVQJqlSut6xlSjFppFhnhftvEKoYM8atY+2qrZjXat012RQ/+xTPDbw0
	wCRa2JMfvL9AaCaMRmFpLa/yJG9ObUD2xVuZKTyw4jF6UAlNAA1vgMeB2AifjvLruxPC6BcpaZSqM
	stQsrHgi2fDHdJiBba12ynonvPrP1rXSh7qmDaid0M/Y7sb/k43Z35b6viuR+ERUiTHUunNMnolKQ
	w6IPekWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qj-00000006gTi-2Pmi;
	Mon, 14 Dec 2026 08:29:09 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1Qd-00000006gOJ-1nSw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:08 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d3818ba;
	Mon, 14 Dec 2026 16:28:56 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Alexey Charkov <alchark@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Helge Deller <deller@gmx.de>,
	linux-fbdev@vger.kernel.org
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ
Date: Mon, 14 Dec 2026 16:28:56 +0800
Message-ID: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ab50e303a1kunm8d6f18641901f4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGBoeVhhOTU5CGB5OQkMdTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VgEBqYWLpLTulG9jM2X7DaHWUGFHSmBczkvn1dnJIUW3oOjHPIIO5jLAbSPKMSGMONVVKacP6NYqWEa8o3OmyTEb3V+1E4xJMxpWWbN1jO9Hwxxk6rQ+XFxJ9wgnMr9Kp9ZtneowhkE2Lg8rhbcY55GSkAEZ6zEAueX5lUTZ1O0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=u0dL3RBnxVayc0f5pj7Tvvuvg+4z/FiqMq5RtvaBhkA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002904_272852_1C3EC392 
X-CRM114-Status: GOOD (  12.56  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vt8500lcd_probe() requests the LCD interrupt with request_irq() before
init_waitqueue_head() initializes fbi->wait, and probe never masks or
clears the LCDC interrupt status, so an interrupt left pending by the
bootloader reaches vt8500lcd_handle_irq() while the wait queue is
still zeroed.  wake_up_interruptible() then treats head.next == NULL
as a list entry and crashes in hard IRQ context even when no task is
waiting.

Initialize the wait queue before the IRQ is requested; it is embedded
and has nothing to release, so the later error paths need no changes.

Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8500 and WM8505")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested with the ARM cross toolchain (gcc 13,
vt8500_v6_v7_defconfig with fbdev enabled) in default and W=1
configurations; the patched object builds without warnings, and the
patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
VT8500 hardware was not possible.  checkpatch --strict is clean.

 drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt8500lcdfb.c
index 85c7a99a7d64..d83f85504ef8 100644
--- a/drivers/video/fbdev/vt8500lcdfb.c
+++ b/drivers/video/fbdev/vt8500lcdfb.c
@@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
+	init_waitqueue_head(&fbi->wait);
+
 	ret = request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
 	if (ret) {
 		dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
@@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pdev)
 		goto failed_free_palette;
 	}
 
-	init_waitqueue_head(&fbi->wait);
-
 	if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
 		dev_err(&pdev->dev, "Failed to allocate color map\n");
 		ret = -ENOMEM;
-- 
2.43.0


