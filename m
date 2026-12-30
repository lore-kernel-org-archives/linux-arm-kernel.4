Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188F4606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 06:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sjC6tAFJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ33ydIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=; b=sjC6tAFJ6QM8PSXHEqhNpeHSdl
	M5tSCV8REG5TETfhKrdk+B7z0lZD82n9UlefLwI+bqMAuS5U3ckYYGHsfHFJ74QK0dIIBZZDEEp2Y
	17GAek2aR7HfZ/LsthaQ/CZu/tC82mvFsBsrhZ8F5FrPK9Tuc6KXW3nAoho9GTNkhH3s1+eeX7TwH
	QdM+7uqaY1Y7aJdx+qf2/itVvf6yzWJn7O80aGnak7zGw0PF7YOgMyZ+wHdTVNGz9mLEYFANt0GWv
	fS/D5FLVWFEs49jjgOugzvTwWJeAu58Id7QojiiCtObbajAdgHrKHRZhv7ym4Rw3zDplSFk9YpaFy
	4xRwKGqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinQo-000000057WA-3afJ;
	Wed, 30 Dec 2026 06:45:06 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xinQm-000000057VA-0FiM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 06:45:05 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f776e574d7so67273185ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 22:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613102; x=1799217902; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=sZ33ydIyyY5Wj6RZRH64sqHjne0DKxjytwDjjghtOawMtZu1/W+LZWL6Xvl0/We1Nm
         oMqw/82mLRYGUNImS/SfhEUBlmNIelHoXzQLPlBWfT5cn8QVcrUrfe1EDFVswM4Wo4a0
         3n22xC2hh2kkM/f2+DZ3IT6Yqk8UzRP1kx7DIXhf//x8vkb+gP4FmUA3pzZBqNfNIzNp
         C/Vtv/RxTDa0qljSpI+c3PGAu8dEEoMtzn9JsOKPdl0hZ/R1BxuFxsZNqd1igg/uB3bi
         jdcy8hpfSVEn6iWQkD8hjF0FOFIKZur+J4qP7XXx7LXKud6f0ZPS9QEpxBw7YpuOEgju
         u9Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613102; x=1799217902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmCkYFM8VF9dVRCzWfmuTyVFjIFfGFgDfKaH/14xQck=;
        b=fzm26W0UsJl7jGUkO91tCRTd9bgxdvAQpfzLZU1RNPXsqkJXVXDK2tdwOEhBaj23dx
         0mtehG7ncIWlOsFjAd1TWir8zJxlbSxwuuXmO+XtUYUQYm+EoYc8H65P7vqrecAAOA5r
         mkIAuc6NL2hJA4kaofXHBBO4HRaOwAkmcTCuJilNEavRYs5FuY1gkFl7DSm98ahhapaI
         mpn6Cms5nK9Vp8CA8DSzPnf5rFUcseZMA7Ulq6/Ys/aG2LbtAtGR/XUzt2pBeyfzTleh
         QQrh+ntjIOXPQZIv68bQC6lyMhOoUrty4NcDvN+Tn2oH48w8wqnDpDUEXlurXTzxIvEi
         cEsQ==
X-Forwarded-Encrypted: i=1; AL+hErHtQ5VYHE+BzeurnvkrsIoxMsXauQdMJ8sxucS4ZY0K5OictNbqTgRPr3AZUnRanNSBBCJn8mR8XDyoEr5qU0Ym@lists.infradead.org
X-Gm-Message-State: AB4q+uHzlQzs8eL7j6o46U/X499pvrATBbJkMDCvsfk3/0pIZLQiN2kP
	mtogqDzQNeLL0AFMGmwrzX384b3Eo2Tj9kR7dhUvwwQktY4Hw1y+UJwvnf26Gc0UGTpL1A==
X-Gm-Gg: AZFdTZcDyqC+S5gXyP/Tz9kTB9oKDXiWFWGar+2GOcZ4AdOFzvwMRmJzRlyp4EiCJqL
	uKV+w8EDwmvHXztu7Ej+Lckl2oVSIrk6kvF6GfIAS8RzDZ3nwhQghhuTPNsgp5yu0tbqni2CfSv
	/RwyfjVSyKkqUMqn/q3fPRB+jJyFV7J5SNlxBbiv5EH7zjVhGHtBW7xar+Kvcfp4QenCcefJqIu
	x5q5ZvDtIyQUPpitsf+uJic+DmyZp1QClonvl1gSbm0H1p4k7LHzEzwWWlYuzBswhCsWp7jCBPU
	M2yKTMkcX6DZI4W4E+yWYC4qY3j9ufwDNBsmB5yQfPMAVh2ybM77miSoMxT29qmXinlU7zbECf/
	jBcjypHDZPdLVY/l5UnfFjP4w2xQEmmYDCD6H6rtosnZNAWMbje6wfFwmEzJUBjQzyEahgSP5E8
	mfQDAEbl0T1T2rgtx9FzIwDoGRPxMsQLqPOoYLq77VahYn3zlfig5OH5aCnqo4myXGmFt3NmliM
	Z8h8iA48snI4yl6foPsWzpczDDMobykJGVBEA9F481+z/uNSe3EZYYS9P3WzKYrBuuuhLIwYgtR
	al9q7t9UDsY0wf2yRVEzBiKFtn4TpXw4w58=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id 98e67ed59e1d1-3bbbb44e530mr23271553a91.11.1798613101686;
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm53088514a91.13.2026.12.29.22.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:01 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Wed, 30 Dec 2026 14:44:55 +0800
Message-ID: <20261230064455.1396130-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_224504_110392_49342AAC 
X-CRM114-Status: GOOD (  15.55  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atmel_isi_remove() frees isi->p_fb_descriptors via dma_free_coherent()
before unregistering the V4L2 async notifier and while the devm-managed
IRQ handler is still active. Moreover, isi_graph_notify_unbind() calls
video_unregister_device(), which does not stop active VB2 streaming, so
hardware capture and callbacks can continue accessing the freed
descriptors:

  BUG: KASAN: use-after-free in buffer_prepare
  __buf_prepare
  vb2_core_qbuf
  vb2_qbuf
  vb2_ioctl_qbuf

Use vb2_video_unregister_device() in isi_graph_notify_unbind() so active
streaming is stopped via vb2_queue_release() before the device is torn
down. Switch the IRQ from devm_request_irq() to request_irq() and
explicitly free_irq() before dma_free_coherent() in both
atmel_isi_remove() (after unregistering V4L2 devices and disabling
runtime PM) and the isi_graph_init() error path in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Use request_irq() and free_irq() instead of devm_request_irq() and
  devm_free_irq(), since every exit path now frees the IRQ explicitly
  before dma_free_coherent().
- v1: https://lore.kernel.org/r/20261229044947.2618850-1-0xbeac@gmail.com

Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f6..47cae6c 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
@@ -1284,7 +1284,7 @@ static int atmel_isi_probe(struct platform_device *pdev)
 		goto err_req_irq;
 	}
 
-	ret = devm_request_irq(&pdev->dev, irq, isi_interrupt, 0, "isi", isi);
+	ret = request_irq(irq, isi_interrupt, 0, "isi", isi);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request irq %d\n", irq);
 		goto err_req_irq;
@@ -1293,13 +1293,15 @@ static int atmel_isi_probe(struct platform_device *pdev)
 
 	ret = isi_graph_init(isi);
 	if (ret < 0)
-		goto err_req_irq;
+		goto err_graph_init;
 
 	pm_suspend_ignore_children(&pdev->dev, true);
 	pm_runtime_enable(&pdev->dev);
 	platform_set_drvdata(pdev, isi);
 	return 0;
 
+err_graph_init:
+	free_irq(isi->irq, isi);
 err_req_irq:
 err_ioremap:
 	dma_free_coherent(&pdev->dev,
@@ -1319,16 +1321,17 @@ static void atmel_isi_remove(struct platform_device *pdev)
 {
 	struct atmel_isi *isi = platform_get_drvdata(pdev);
 
-	dma_free_coherent(&pdev->dev,
-			sizeof(struct fbd) * VIDEO_MAX_FRAME,
-			isi->p_fb_descriptors,
-			isi->fb_descriptors_phys);
-	pm_runtime_disable(&pdev->dev);
 	v4l2_async_nf_unregister(&isi->notifier);
 	v4l2_async_nf_cleanup(&isi->notifier);
 	if (isi->vdev)
 		video_device_release(isi->vdev);
 	v4l2_device_unregister(&isi->v4l2_dev);
+	pm_runtime_disable(&pdev->dev);
+	free_irq(isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


