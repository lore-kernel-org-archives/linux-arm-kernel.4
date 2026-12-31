Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C805A606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 20:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SqZFYobn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wucRtNgE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=; b=SqZFYobnL0UBRS2eykVCjrzXGn
	XqLAx4g5AT0PwfxIvIvFSTX8n0sJAJmHFnXoRsar01SG7Wq7EUg/TJhmMGauSSZsIdXIXFa/XBuUc
	bPPetFEvZR31X7Ff5NQteftfxprSkbAqaMHv2Rn3/Gr9P1+w8JYukU7cuDSXeQ7B5Vy+yFR3kx9vg
	sO+QLvssSurWBhN5/RDRzlguoiXVRxTxRw789xYQsji2FXmYC653MHK2O5hr9FFXaqgGMwy7cGDeM
	XAwdcYfOSgcl+0IByyPyoik5LotxpILrCtqrz8jEP/orv8uzxKtx24DNbzR+pf4//9FTpyo1wo1iX
	aA61Lg0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMmK-00000000VQO-2vpp;
	Thu, 31 Dec 2026 20:29:40 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjMmI-00000000VQ3-40Lj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 20:29:40 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38431138772so9890710eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 12:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748978; x=1799353778; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=wucRtNgE5ouXI8M5RbpOLC7cPVyHMEJzsGdfHDRNmY9GrhxGLgsoNFkRXDNIw8+kKu
         Rvd9moLgZU0xRm3d8JWVx9x8+ZLL4h/xtTkay3EOeZWsp6Bv35PkETaqTawzPV9zoNl3
         Bbw5Ykl7x0dAlhUh25fEv61vDsbQHf7N/p/zRilvYAogSCparuQTSoiIe/qsyvY27tgi
         f7p3AzG++jLXOsM7X8J4Fvuik7ym65Vi0HIrH2mC9twyh+WAe7PiHLUOyJat0cunm1ah
         9Gz959V0UX6yBQMKrQiY+POEIB9BqgbSz+U4XZS/PEY6Y1bxs0kA7RBdIsX3pGxGy/st
         0mbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748978; x=1799353778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=G+qznoKehKcwvGdLahpVTVVKxO1rkVTOWCckROtEVicHqgUGoq+2oTCh942zBwlvNH
         Ziqywz9VQqZs1hISWYuiFsxxd01PnDwr3DKWcMozQmttfrUWIN/L9CPLFen1ACUChqIs
         nb6hm1vZ4g8VLdA6VH1CFcqtwtLe0VrA+y7VJl3lrjI45OVn/AU1SudUWR8Wf2W/thp6
         bOt/UiL7haDxkN/san3swDts3Ci/TuJ3OyEKsUTE/FW+EmN0qYssC/EwIjoigla2ttw0
         FNApMCjenS6NajJQIp08J+E2UXjgGRqnjZpS7So7oFZ9kEbaTErt5INjWOyiCi8/U7bp
         e/hA==
X-Forwarded-Encrypted: i=1; AL+hErFGmvThwYsE7Augu08KJidpCUOOjN3m+awJFs135MOlQXbGoYdHJANSs78SsEdkVZnrJLR+X1gkbyM2f5CgMtRC@lists.infradead.org
X-Gm-Message-State: AB4q+uE1DbvssIim7P17ddUnDWbYtmjatm8bH6U7bdt4piHDSOmOGbvR
	l4TOzUUCdjN5TvjYpCzVBQ62DuBaFvgfNGUB/CJCr3yQ6MjQGoKAZp84
X-Gm-Gg: AZFdTZeJ5XSr4dn38doXAH5RKvGGLxfCGHqXfVeXVKmLWdJ+iXmvz/eCF2KMZrpwDyx
	H64B2+xH3ZvEykiP33yl5szmJlwEZwkb11hhAPcVq4hb3HYoLginNpBT/etAJawLF/kU5FsWhV7
	IqPaHB8Xjbsd2+IUOLpXG47bZKmb6xnlNQzcLAAv1mwraLS9HfFea6dIDfpMpj4Z5MuOU27QXJY
	iuhEpxj8V1A+EhYXPApxuxkfbcOAH/AnHHgYx2v5i6FShVvFLYwpMb17QnFwsxhTRGif8VUPlZO
	KCOau54Xr4fPGLZB6bXMtuKaa+tNLXmWeINhnxMC5rU/z6ScosL2UQSUSygQzyHizC2LiwHt1ln
	odMVBhvtY7ZPLwursZRDurhJAl5Syw6G3MPoFEw+nLz1rFsaqtWCZqQwis8/phZ7SQoofU9+KVY
	BlreUf84y4AELabQiUX4QWIHJQmJn22VEZ6JB0dM5UfLTHiG3u2MSmibwStMRLY1xaGpSCpdgco
	41p6nvL6Mqh/7WDWI1nWk9nvT+RmOibMm903f8JGadAHExGACZUX5Gy0eiJBg3BLakvwBTTUnwx
	Gjyo5TDryrvqFzk0AKswTQSyJdBgGaatnI8=
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr47584861eec.8.1798748977806;
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106315425c88.3.2026.12.31.12.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 04:29:31 +0800
Message-ID: <20261231202931.3226161-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_122938_998052_DDB3F855 
X-CRM114-Status: GOOD (  12.85  )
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

g2d_remove() frees the G2D cmdlist DMA allocation through
g2d->drm_dev, but the component master may already have been unbound and
freed the drm_device.  Free the cmdlist in g2d_unbind() while the DRM
device is still alive, and clear g2d->drm_dev afterwards.

The G2D IRQ is devm-managed and therefore stays active until after
g2d_remove() returns, while g2d_remove() destroys the workqueue that the
IRQ handler uses.  Free the IRQ before destroying the workqueue.

Also register the DMA device before allocating the cmdlist so the
allocation and free use the same device.

Fixes: d7f1642c90ab ("drm/exynos: add G2D driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dab63a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1407,17 +1407,17 @@ static int g2d_bind(struct device *dev, struct device *master, void *data)
 
 	g2d->drm_dev = drm_dev;
 
-	/* allocate dma-aware cmdlist buffer. */
-	ret = g2d_init_cmdlist(g2d);
+	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
 	if (ret < 0) {
-		dev_err(dev, "cmdlist init failed\n");
+		dev_err(dev, "failed to enable iommu.\n");
 		return ret;
 	}
 
-	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
+	/* allocate dma-aware cmdlist buffer. */
+	ret = g2d_init_cmdlist(g2d);
 	if (ret < 0) {
-		dev_err(dev, "failed to enable iommu.\n");
-		g2d_fini_cmdlist(g2d);
+		dev_err(dev, "cmdlist init failed\n");
+		exynos_drm_unregister_dma(drm_dev, dev, &g2d->dma_priv);
 		return ret;
 	}
 	priv->g2d_dev = dev;
@@ -1440,6 +1440,8 @@ static void g2d_unbind(struct device *dev, struct device *master, void *data)
 
 	cancel_work_sync(&g2d->runqueue_work);
 	exynos_drm_unregister_dma(g2d->drm_dev, dev, &g2d->dma_priv);
+	g2d_fini_cmdlist(g2d);
+	g2d->drm_dev = NULL;
 }
 
 static const struct component_ops g2d_component_ops = {
@@ -1543,7 +1545,7 @@ static void g2d_remove(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 
-	g2d_fini_cmdlist(g2d);
+	devm_free_irq(&pdev->dev, g2d->irq, g2d);
 	destroy_workqueue(g2d->g2d_workq);
 	kmem_cache_destroy(g2d->runqueue_slab);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


