Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD798606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W3bfTQR/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePFB6ZQp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=; b=W3bfTQR/AkFKhJZ+hOPZX1x6tf
	sRpujIGUPV+lHS5TzT8pC4Juu+dy8Stn4J/Wvpenu4F8Ry/UZ27htPvpMvdIa41FSECvra0QB3zPE
	555rQ63tVbqtxrnwzfpLE3x8k0qbmwh7qEgLCVSNUTkHPKAcOZlHkpL+/3fwmEn7L82RZnfcTcf7K
	4cjhK2UyAKnZuwpi6GcXVHgdw36tolreW4nozc3PnmEd0GSIgabsM4uTT5fuOOOi/hihJSG702Mln
	N3xgnYiTYaxZ+Z6YmoN1RQlF18sIvfF7Jw+mjDFQOAbN62iLb4WAtlfV8foAlZaokkzZ6hLg4HIMS
	LzuOjtRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiP9s-00000003Q13-3VnE;
	Tue, 29 Dec 2026 04:50:00 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiP9q-00000003Q0R-23YE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:49:59 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3125562a12.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519797; x=1799124597; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=ePFB6ZQpM8gWybKMnS17PDk8qSlj1Rtm+gPKA7wHgOut1zJgqHqr61mFKc7Zc/9sWM
         p6vyKFnzRfOIWpnI4yiKd6oM1XnRiSPocAyLUxcMpL2gMyuP8hw8xK45LNj7zdMTGnTA
         o2X5f3RJtJhiYHOP/yxwRIyLcuUwtHpUmpkqWm1kcK8Pa4qQ6ZPqCZYrJFSxzhR67SYo
         PgarIFzgKZ3tDn6i/lz3qEMuz1ZXFJDSz+T7sq+D1TSD5kvQyDK2bv4tsmsSaZxuzLPi
         u+64h3Vg8jXFN8SMrgV4q4nsiuue57vf3HNwcuFGJHC+nqUW7nvK3IOim0jfDW7XfzWo
         WcFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519797; x=1799124597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPTrokyrO1vJ299Gn3wzYKh8nFtgXtN1gxTiRS2/hrA=;
        b=Y3FW4EJXMXfZQv+ese1n3nfVLh1cp0QNUyvb5V3C9A106pXDaFlYBV78qUoxvOkkwO
         n5L7oaPOw7DfVUD9EK17yV5Y84uM92uJrwI7xal0a9GmB98rriumgYH2zBOK2XzRusY1
         UeptvvvAx17tQtJqf6FXg26F8vK9ZdUkT2SXWKVf0vddkMYZ6MM5pg1HIQ1EIE+gmhTZ
         T5Bso4ZO4mKJK9u7rEQxf6yQAuMenDs8zVsV71Ky4JIowWhnkSRnbR8PnpLMB3jXQgs+
         nZHAC1ABwSsuwJNtSGhr2vW7lzJtqUdVAigdKVtd87AwBlZ3abdUCKjLHEySnMbXQj/a
         qhUA==
X-Forwarded-Encrypted: i=1; AL+hErG3vb5g1/qdmisNQtPu0UUOS91SepzQZuthF0Kx6kYvw1M1kbCIw+1sMSTsdU9ChyMjcZVsZsNCrNYnVUithkZj@lists.infradead.org
X-Gm-Message-State: AB4q+uH13vqjzeA6ge88tb8Rb6pEexReeK1IzuKQKUqMVdhVWjHAOSXc
	W6c6g/QYG0EqUR1FAddk4OGBBDvyWCO6fb5y1cOLOWxGYXGCWPkSkapY
X-Gm-Gg: AZFdTZeuvOPhFPdgtgYYGjq0pwlVQyp0Msn4+HppXfLbETLjAcP3TOndmdjhV5N7unc
	5NfBsYjGTp71okh122hL+kDtIfDzywWIFISTCVWGjMtvJpil+EZi0I5XyTmhtzL9i4b2eANpKnN
	A+pNOq4SyXYmxXFtW5LypQ4IJAsllK+bbzbeK9f7P7r1zrZXD5em+0BoxPOdt5kmkN+nOOir07T
	sVjNSw2ytehlsFew4SGJk+dG4AsEL2mBc2k+r57JHhlLdRZQBjNCykb72pbDiI2rv95wVKm7H3O
	1BiiX/CGWrGt2zxSvjgyMUi2qOwHUc+hvHomNDuGbGcjnFC0lnGr/Bnw5aN/oTsk0/tO7ytybiY
	B19YWSU+zN5vQ75jJzJq7BpX11He3zH7kRUoHCpV8wjUzZ7ZuSOvFvl+O09lPo1KvVdwlO3ICxl
	BrX+X7AEYzc1FRQ5nzXCstUDRWEacH5Fd2dET6TFlqUny12CYN7sWnJbDx7lW43BcdTZPXTcDbW
	G0fyEZzs8Po+CMl4njPLha8minx3jPq/SWasO+DOOAVI+0Ca+ZryP+l6Jt8UjbEMO6JKwSZoWUB
	V4b6F2Xq5TUbet70T90UXdmsMBkLZNlPJZhjayxdnmHnfmMbqAR23FzG8FJShJSrp6XNzTVghg=
	=
X-Received: by 2002:a05:6a21:e082:b0:424:5f63:c634 with SMTP id adf61e73a8af0-430dce39937mr19981654637.34.1798519797081;
        Mon, 28 Dec 2026 20:49:57 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0a998f2sm1033250a12.16.2026.12.28.20.49.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:49:56 -0800 (PST)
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
Subject: [PATCH] media: atmel-isi: stop streaming and free IRQ before freeing DMA descriptors
Date: Tue, 29 Dec 2026 12:49:47 +0800
Message-ID: <20261229044947.2618850-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_204958_538692_F16B7175 
X-CRM114-Status: GOOD (  13.52  )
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
down. In atmel_isi_remove(), unregister the V4L2 async notifier and
video/v4l2 devices, disable runtime PM, and free the IRQ before calling
dma_free_coherent(). Also free the requested IRQ before
dma_free_coherent() if isi_graph_init() fails in atmel_isi_probe().

This does not cover a file descriptor opened before unbind and closed
after remove returns: isi is devm-allocated, so isi_release() can still
access freed driver state. Fixing that requires a reference-counted
V4L2 device lifetime.

Fixes: c52c0cbfa70c ("[media] v4l: atmel-isi: Use devm_* managed allocators")
Fixes: d12c9088c0b2 ("[media] atmel-isi: remove dependency of the soc-camera framework")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/atmel/atmel-isi.o`
  (0 warnings). Reproduced the use-after-free in an x86_64 KASAN QEMU
  guest using an out-of-tree DT overlay test module with a mock sensor,
  and verified 10/10 iterations pass cleanly with this patch applied. Not
  tested on physical Atmel ISI hardware.

 drivers/media/platform/atmel/atmel-isi.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/media/platform/atmel/atmel-isi.c b/drivers/media/platform/atmel/atmel-isi.c
index 08c65f68c..1be0139b4 100644
--- a/drivers/media/platform/atmel/atmel-isi.c
+++ b/drivers/media/platform/atmel/atmel-isi.c
@@ -1126,7 +1126,7 @@ static void isi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
 
 	dev_dbg(isi->dev, "Removing %s\n", video_device_node_name(isi->vdev));
 
-	video_unregister_device(isi->vdev);
+	vb2_video_unregister_device(isi->vdev);
 	isi->vdev = NULL;
 }
 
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
+	devm_free_irq(&pdev->dev, isi->irq, isi);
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
+	devm_free_irq(&pdev->dev, isi->irq, isi);
+	dma_free_coherent(&pdev->dev,
+			  sizeof(struct fbd) * VIDEO_MAX_FRAME,
+			  isi->p_fb_descriptors,
+			  isi->fb_descriptors_phys);
 }
 
 #ifdef CONFIG_PM

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0


