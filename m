Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37116606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v9oBdV8o;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRLFbmmV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=; b=v9oBdV8ou6gbnCYv3UXauR5Rfh
	0O/8yu+B8OUSzFFkHfb2q1MvxdSqhSKXzPC86Gdxmv8kGHF8w+qdiExUne2W4vOzC0agwuxDxCgty
	7kcVBMzHL6l1te7Al07jxtEYiBF19z6dDpvuK9VNUDGWYdCd7+Gr4j+1qBFCewpm2rtL+pEnuG52r
	8qhjvBw+wfJTVmxhl7EBb/BafXNmYsPmROXc6G3uxwQlPzhA5MzGEf9z2GdXYV+OYeM+gg1u3yqFT
	l8nFkuT3mOp+VdU7YkOAYq3jMHAZav9iXyjmwHulpM5492YDf9oKa2SruM03Ii1icAfpj89aWPAue
	POkEgcLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiq0M-00000005LQL-3XmA;
	Wed, 30 Dec 2026 09:29:58 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiq0K-00000005LPj-1qkN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:29:57 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f79ad9e321so44158755ad.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622995; x=1799227795; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=;
        b=DRLFbmmVyQtYu9oCu4HsgRLdPuVBFn7zpc4CNX8rSTWznc6WA746FNFMhN3RxaTmAZ
         YT7QGbF5QnsJLHuVFRV8cjeadg8rnE6Op34RrltyujTyEvQbbtaJyqWaHL51sRM/CdNY
         q+nSkkMznicUynDgGeKTQ99DSw+J1KlB/eGwZEK9+a5uziVNPjw3yxWya0u0EO4NDyiU
         rMTKJbaby/vY5YRjjFyCjq834dPk2W6YF/SMJU+G0tygZL0B6S3QdOgRH3DE7FDBXrI6
         tS1aQWf64UCNzIZZGdQ5qmmS419RpWn0nm/Zy1Cl6/QDDZjQo6X5VcpGF169NTHaWsKv
         33UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622995; x=1799227795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgWpPt+SnJXOOq5rMGubXJdXI9wOhPaAePJouVFEQxE=;
        b=a/gxG9Z7Xu4mlnh3L1cmQYyjZTnt7nnyQ7lxNx7lgYeSi83v4nEbdgOohXXhNQ1jIu
         iMHO1ewcS83dpQkOqpqSH60I5Hp+RUU48Iyck697RT9ds1g6rvC1MpGXjI+RR2ZGqC/O
         +sNujwLrzBKK7xMqzpq857swP7R0TBYoNI6EDJR307bPNnAbL1z0P4ytY4ZkbWWDsc5e
         0jRKw9zhyVOyiYNevBawEU8iiyEuTlze+mJBfm2m/XbRNHCzTy0FMI1NqIGV7ID0RHqF
         mjQI62zSFGzz/n/fU42rzAcTmAvb2rzJ/wShYwWB/4x9TUODrzXs8JHLi9Mz7XyDAjlC
         WNnQ==
X-Forwarded-Encrypted: i=1; AL+hErEmxUS2yzA5W+iIYHZJRDr7pTDNPD68VjmGe5N6pUU/B5OitkA9jhevAf2KEQLwaDszRhZtRUWknm7yLfZXgYGE@lists.infradead.org
X-Gm-Message-State: AB4q+uFJx7xj4BvO6FpbR/jjCHnha5WMKdh2R+yVFXc6j/OvNaIyOQfw
	DJSoVTso0POW5DGh/cNJaaNLRciV9iIXfSTa+hY3PprLIVv0Y0Drr2pp
X-Gm-Gg: AZFdTZffNS6qfBiE+3c1FHqYeyG7WhgUtjXBLpGBpJg8it0nFXCMHNHtwldwqyygnAu
	kz+oltXYxA7k3CO4HHdTBdwOZcNsQMbsypVBiOGIKJcGqYICOFviW9ItpordPdt/rouDnjO/w5y
	wNES0j43NHJM55zwvSOArQv3JJb3Jkhpsgvi8P7ENp9auTLJC1hlSf2mjVg6USPgdi+fu82Mqpe
	NMzs1Nn8cUZoL77uWQJVAP+OQH6zDUaHU2pCmRh9OnA11aNG6eMkbuxNzhyQSp41JvzcAdtfjTm
	ja5/jLL//cPGXelok+P4HYgSkgiVjimBIzTcMdx4YDeKM1drfo8ArCJu7PVaYZ4DGw/06eFuBKI
	zsfLIfpIm3R/jA740e3QLbav31P3OI2J0KQkVIZi0RYYUx86mgsvHGsItW98YAoEUZAio3yFlkh
	AnaNpbQV2UsTtR9vRRnwsNEH6++H+Alk/cUVjNQwDhCR3fyjLBaFJV6+qub5lx2z7T6B2QcxzOt
	a+QTP/+kXY/Bke+dyF3IqV9dReCNgYAnQoWESoYcXOa7Y0tu8+XK/SufidznMcZeHpg7EgFnePI
	9PBpzjc3L4EBzRP03cpJ/3PmT57SntjlpUE=
X-Received: by 2002:a17:903:191:b0:2f7:58be:d905 with SMTP id d9443c01a7336-2f7721483bamr236028375ad.39.1798622995365;
        Wed, 30 Dec 2026 01:29:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm210469695ad.50.2026.12.30.01.29.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:55 -0800 (PST)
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
Subject: [PATCH v3] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Wed, 30 Dec 2026 17:29:48 +0800
Message-ID: <20261230092948.1506875-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_012956_489524_E32BF81C 
X-CRM114-Status: GOOD (  18.69  )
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

stop_streaming(), the start_streaming() error path, and
isi_camera_set_bus_param() drop the runtime PM reference with
pm_runtime_put(), which only schedules an asynchronous idle transition.
When stop_streaming() is invoked from vb2_video_unregister_device()
during unbind (or if a prior put is still pending when remove runs),
pm_runtime_disable() in atmel_isi_remove() cancels that pending
transition through __pm_runtime_barrier(), so
atmel_isi_runtime_suspend() never runs and isi->pclk is left enabled.
Use pm_runtime_put_sync() in those paths so the suspend callback
completes synchronously before returning. When CONFIG_PM is unset,
pm_runtime_put_sync() is a no-op like pm_runtime_put() and the runtime
PM callbacks are not compiled in, preserving existing behavior.

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. vb2_video_unregister_device() also wakes
threads blocked in a blocking VIDIOC_DQBUF, and such a thread
reacquires isi->lock (q->lock) after waking up, which is a
use-after-free if it runs after remove returns. Both are pre-existing
devm lifetime issues that require a reference-counted V4L2 device
lifetime, and are left for a separate patch.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Use pm_runtime_put_sync() instead of pm_runtime_put() in
  stop_streaming(), start_streaming()'s error path, and
  isi_camera_set_bus_param(), so the runtime suspend callback disabling
  isi->pclk runs synchronously before pm_runtime_disable() in
  atmel_isi_remove() can cancel a pending asynchronous suspend.
  Reported by Sashiko.
- Document in the commit message that threads woken from a blocking
  VIDIOC_DQBUF by vb2_video_unregister_device(), as well as
  isi_release() on a file descriptor closed after remove returns, can
  still access the devm-allocated isi (pre-existing devm lifetime
  issue left for a separate patch).
- v2: https://lore.kernel.org/r/20261230064455.1396130-1-0xbeac@gmail.com

Changes in v2:
- Use request_irq() and free_irq() instead of devm_request_irq() and
  devm_free_irq(), since every exit path now frees the IRQ explicitly
  before dma_free_coherent().
- v1: https://lore.kernel.org/r/20261229044947.2618850-1-0xbeac@gmail.com

Notes:
  Compile-tested with W=1 on x86_64 with COMPILE_TEST under both
  CONFIG_PM=y and CONFIG_PM=n (0 warnings), and re-verified under KASAN
  in QEMU with a DT overlay and mock sensor (10/10 iterations, 0 KASAN
  errors). Not tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 25 +++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f6..c111522 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -458,7 +458,7 @@ err_reset:
 	v4l2_subdev_call(isi->entity.subdev, video, s_stream, 0);
 
 err_start_stream:
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 
 	spin_lock_irq(&isi->irqlock);
 	isi->active = NULL;
@@ -515,7 +515,7 @@ static void stop_streaming(struct vb2_queue *vq)
 	if (ret < 0)
 		dev_err(isi->dev, "Disable ISI timed out\n");
 
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 }
 
 static const struct vb2_ops isi_video_qops = {
@@ -815,7 +815,7 @@ static int isi_camera_set_bus_param(struct atmel_isi *isi)
 	isi_writel(isi, ISI_CTRL, ISI_CTRL_DIS);
 	isi_writel(isi, ISI_CFG1, cfg1);
 
-	pm_runtime_put(isi->dev);
+	pm_runtime_put_sync(isi->dev);
 
 	return 0;
 }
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


