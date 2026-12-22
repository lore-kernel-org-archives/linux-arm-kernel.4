Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tG3ZXPf4;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jdNf28zT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=; b=tG3ZXPf40d0lsh
	UU6J9OAuYJfuIuCZUjgDBn8pDerOq69W+E9+/BMwFcqU4lFbuHgBmqqG9+SjFRKIqbaDKoqutmTDc
	LZQisTlW7UwxSExj01WI3QFLJhzgBY+k4lvn8EixuP1D3eh0NljZcbt8P0IW69uMx0kwS9JTkFoK2
	C0TgDFdm6iyT8StJiTOzwhV7vQSTRekV2ZQ3SDAqJgFSJJukHJ3KoRYmCOjs3FuQcEupZqeMT5PQA
	m0E0ctZr/ISSJXcCLScXRdWC5iJ5ivJ1kD5uPe7zIrz5cPpSziWAXK1DbYvh8T+34uyw+WEPCpG++
	rBFa7qVgZaa73XKrpMrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68p-0000000BR1g-3pAl;
	Tue, 22 Dec 2026 20:07:23 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68D-0000000BQYJ-3U7K
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:47 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so675268f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970004; x=1798574804; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=jdNf28zTXsxl6TNyhCmAuyGLUarIiqiXF5GDb6sV6XZPcwbIlHNdl8sDdA0HnheT8P
         hNMoChFpjcB1elSdipsKsG3pAbqSKJFGoL3l5v6bdul4IUgPHEyHbmlOMTfCiUb94Cai
         WnwluZToAKN80imxKPvtitWy/mD8HG9Csd5PSB8zYn6z8oXfN4AXGSQZW9vR8I4OUv8S
         bcuPxB38lMSCZvrO94OoYLQJ4iNEDu6hvhmw5uuvYDPbou51Kw62fLlAHsRPq4QXoyLh
         eAhfy4LZg8fytn9tuC/hgr0rza+HYPnZEp1K3M3MRBIwAtAXFzG7Y/AOsO1J+MYvpTNu
         hnkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970004; x=1798574804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0gxND4NbPNMVOq9peGmt33OYj4Z1C+2mA74UYaZrDw=;
        b=GrJVbOdGOSirVdIKUDMhTQTOupDc38PZ7G6j1+C8o9FB5YuJqoM9vGwi9hJZPFcZOE
         mFv+7KyD12EFlza0GhGArcAHFZBwA7shic4IAxV4vUDWiuc2wse4If7+cuf7i80pLKDd
         zqAjXRCt5frjgLOv+qZlEdPnN8mnWfOx5PTxL/WPf0mEbFjvYku+HCsMGLXaH/tp1GRf
         sLRvICL+UJUA5Loa6gAp7o9M+xFcjddIcRjf7YoKph8vpf55sJYoiiJ+X2lJjZ/T2Zz+
         erslTYgWBlCqLYXFXs9sQucI2c/FDo7gb7rSR9n9ahQfluavASVDWDyVNO/81IPAnPJB
         qVBQ==
X-Forwarded-Encrypted: i=1; AL+hErEJjGoDLeBNlAE7RIm24/TA31KsfW/HaZNl+88QizXFwiHmbiknOhzzwmT8iA/Mg0aFp+ZeuXdMFSvWMRsoVPjg@lists.infradead.org
X-Gm-Message-State: AB4q+uGUxD4UtAmvDVBLTA1zv0oF3JCjGabMJJ+ZJ26XsauHfLPXfer7
	XNYXrY+EhxCoQspocco1cwlezMUoGAoOJay4gkkoubiUMCvH08dcpmwA5hXa9mO7WKc=
X-Gm-Gg: AZFdTZcZFgBiu9iloqJSAw9v1C0zWDudgS+s4DwmuJN9fnmQQ37GdqBdnQksClk3QJ8
	TA6dInydllXPVul2ahAtmycgs4B0QFvAGX8hIHU3JdOGGMVufX3FUlD82lM045BikvGU3nYDkq/
	u8lcxW9MMU3Nkv8vaNCVM5zQW4kpxRno7uA23J3jaBkZgpWTm1ajdt/8SeeRlHHbBCZ4kdadUkk
	SgPmMz0coTIn0YGojb8sN4NZUFlJ3VHZsCr8PVq4BYVxoVXK2POIflJNW2N7RmgNch7H+PYNyAS
	PdeKQav9PgtkVcAiOa+LymZatb7N66GGyOzYmR2sjds/t4Yr9BNU3JhrmhnmQh2RhxZw5IcuSN3
	bLiMAE5JBExw6DyD38QEWHahASXnbW42Gp24JoehJoQHveQrzmRlOLKt8KKpBliPmVs0tmdtczs
	GIB+/zyxjFwSsjSXBE85XgP1WOz3E4xWBOTfoLCKQgb76MGCgzNDjynA9yKVmDGl8WG19CQK1su
	QbMoMfJbOC2EQ8XxeN+Elfzgv67ddlGwTzT/oSZSF9/V9+M8c3Gdt+9Y2XeP+pqEz8aoxldmxJO
	PdxrQnynOtJZeGAKINzTd/FlJLBSrlfQWoQn3ep24G8gALfWHhvrlOrSe1LXYqlHfebaR5hJ3A=
	=
X-Received: by 2002:a05:6000:45ca:b0:4ef:d1ec:db47 with SMTP id ffacd0b85a97d-4effbcbfc25mr4477939f8f.13.1797970003894;
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:43 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:50 +0100
Subject: [PATCH 6/8] drm/meson: serialize component unbind with shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-6-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2479;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QvEqtY3Sn+7CHwtzWSvGMCf706bmPZSKOGzUgKajNNc=;
 b=8WuB0sUawEffRu8Nlaj4CWBGv+jRrCxSbWK3UKEk9VTLW29DIpbHo3sY/4qtlI2qkRtRHXrxW
 grxwb6PQVX8DhcYIydi8rtA26RKfsv+nXzm2vtbs2C+nK4znvZRXLjz
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120645_978755_41FDA4FD 
X-CRM114-Status: GOOD (  12.41  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Platform shutdown can read drvdata just before component unbind
drops the DRM device and releases priv. The modeset locks in
drm_atomic_helper_shutdown() cannot protect the earlier lookup.

Hold the same mutex across the lookup and shutdown, and clear
drvdata under that mutex before unbind drops the DRM device.
Set drvdata only after drm_dev_register() succeeds.

Fixes: fa0c16caf3d7 ("drm: meson_drv add shutdown function")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_drv.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index 910dc3b5be46..dbf5c75b5168 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -461,12 +461,11 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 
 	drm_kms_helper_poll_init(drm);
 
-	platform_set_drvdata(pdev, priv);
-
 	ret = drm_dev_register(drm, 0);
 	if (ret)
 		goto uninstall_irq;
 
+	platform_set_drvdata(pdev, priv);
 	drm_client_setup(drm, NULL);
 
 	return 0;
@@ -505,15 +504,21 @@ static int meson_drv_bind(struct device *dev)
 	return meson_drv_bind_master(dev, true);
 }
 
+/* Serialize shutdown with component unbind until drvdata is cleared. */
+static DEFINE_MUTEX(meson_shutdown_lock);
+
 static void meson_drv_unbind(struct device *dev)
 {
 	struct meson_drm *priv = dev_get_drvdata(dev);
 	struct drm_device *drm = priv->drm;
 
+	mutex_lock(&meson_shutdown_lock);
 	drm_dev_unregister(drm);
 	drm_kms_helper_poll_fini(drm);
 	drm_atomic_helper_shutdown(drm);
 	free_irq(priv->vsync_irq, drm);
+	dev_set_drvdata(dev, NULL);
+	mutex_unlock(&meson_shutdown_lock);
 
 	if (priv->canvas) {
 		meson_canvas_free(priv->canvas, priv->canvas_id_osd[0]);
@@ -570,13 +575,15 @@ static int __maybe_unused meson_drv_pm_resume(struct device *dev)
 
 static void meson_drv_shutdown(struct platform_device *pdev)
 {
-	struct meson_drm *priv = dev_get_drvdata(&pdev->dev);
-
-	if (!priv)
-		return;
+	struct meson_drm *priv;
 
-	drm_kms_helper_poll_fini(priv->drm);
-	drm_atomic_helper_shutdown(priv->drm);
+	mutex_lock(&meson_shutdown_lock);
+	priv = platform_get_drvdata(pdev);
+	if (priv) {
+		drm_kms_helper_poll_fini(priv->drm);
+		drm_atomic_helper_shutdown(priv->drm);
+	}
+	mutex_unlock(&meson_shutdown_lock);
 }
 
 /*

-- 
2.34.1


