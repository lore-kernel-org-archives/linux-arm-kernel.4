Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF00E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kWA2gPZV;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=aWRG73nN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=; b=kWA2gPZV94Zw2oL/ythBHtUn/U
	Fmy1GpOTHQh1baJfHS4FJVz/Q9Bcdms1urBnSN4hBf6aHAr7tU24N23zg2n1TotnxpePRcGzdzwxA
	pvdVQ1IoBZ96chidkIjVxn9LEn0INPGGOpUDQPsZHXa6fFRIsQwfW7oYZ2PyOljjfPQ2Caf0kUl5w
	l4jjsd1wV4p8fLIZoQGuC7edACourHpYkCHNOioKgUwKXbFs8icex7W+P4+bUNwxiJ1mYXS/W0Vz6
	g+rpTUUQQfDnyzXmNhRscBR/VmobQOnlEZrQA+dthKjSNuUQLBFNmiYrcoloI7EOG4hnfYwi8fRmo
	dZe6WIbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDyy-0000000BNq2-2fNu;
	Wed, 09 Dec 2026 09:29:04 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDy4-0000000BNUM-0A6j
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:28:29 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso434726a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 01:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796808469; x=1797413269; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=aWRG73nNXPL8PtQmt3IVWnABOKZG4sx6/G7cQewHS8sKUZEGcdtOb+KSqCDYoPkXo1
         lEaXGkaREfZmTpSLojcoFwz42D+dF7ohkTGs0yeyt0j+3TBCTqmmZuo3bqrLzpD96Stm
         sepk2HPC+xKfWHwMkzggLBOjSoRoKUtR68tmg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808469; x=1797413269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
        b=f6CMlm+njwudS3q7CZyebQwpY5r3XXl/zOT6u9OFXKflOwhPrN9CxqWmfEwkUXy1g1
         W9HqstSUjqqy2YchHAajMiD/lr3gehEbFsTgJ4nssXotkmrC+ORqAHNc8Nfl7B2flK4/
         nJKqOJ3ja51Yl3HcGl0I6uLDrZ3BPhl2/XzteL6u0iHL+miNi1iOMLarhhXVEMnr/frQ
         h2eAWXMnUQbYrMMZcuvXP0ypt8PIs9Is9EyDhkSf2Mh9elnEsMaGfbZ6cuz8nZ8Q3Omz
         /TvReVjLy2uKWRJNqJpSDp9zC9ocXQQfNgpW9lDk2jmZIlOCkwN6InADY0D90uIO7QPZ
         mZ2w==
X-Forwarded-Encrypted: i=1; AL+hErFnHRvXXBckEc1X/uzfQ7p0xr9TRBMl8fkXqpzhx55XYYKcGEIF0A/6MjzH5oyEULaTyFbYlRUZIy25H2osFYq5@lists.infradead.org
X-Gm-Message-State: APuU4Z8PBR4taTpY8aXDE60qH/pArVJQJ2rgUUq4zNI1EOBbRh2tOP0M
	rvWLhnvLyP0Z4CcAKZR7VegI9PkbQ8sLqxFtHgQPn8AdZCnhcc85i/UXDDhRxRu/Lg==
X-Gm-Gg: AZFdTZfFhObRlqs7TCAdq8Mth7eSazRJx41d6+yOeYv+G+msEOK/252U8pI253+eOcM
	rfZLwsq+L+Wwk9OZft95UTDzEvQzVKb8qCKPdfTlBDJVr3bhumTgL+vvfNEJ63eLJdXohqI2dVH
	/Yq7Nax2Zn+QCUKOdrzBUGJlE9pXlA2lKiChFTDAoSHCwJjJoGpqFetUiuDGHXq+aw9xzPjlTCG
	t9Ja+7dEynC26oeRfmATDNIWychBWomIZ9IHVCkOuiKq56sB7S8fOn3/re/vlcbw8T9eZ4bjrkr
	9sD4dpaZFSFiqVVj0Sm3xDHE63PqE6sXUP/cQqwg9nNql5z1cZYUuZGEnLl17YnYPr3tZ5zeqO9
	bRZ2WGqQvMKXEEAYxZ/KOecHw7CggpIbSVmDNi+tfWWp3QPKw3ppgb05Hp5wCRjAEQ7pWiEEO1j
	EVIhJBZX5fGxNTr7hl04R4PXdUrTPkccdMASUrj0Bwipewy8RI9Co2HBX0z8J20RWO8moHghEey
	YrO5nJEzF/gzdvnIA1omAd7q5cXUpobZ5VvPMdND2RuKMkR/klq8SSvaJ329cHfnaE97AcFcC9h
	KxE8wmuUt3pl5rMuZm+75cxOlUVwMEO7kmo8hGMXQ/9ucFRyAEpltmbSxJ64GAF2fdt2irKv7Re
	PTCSZCw==
X-Received: by 2002:a05:6a21:2d08:b0:41b:597b:1b15 with SMTP id adf61e73a8af0-41c5b3e44c6mr2210470637.45.1796808469273;
        Wed, 09 Dec 2026 01:27:49 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b39e:9926:75b0:82ad])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1747951fasm1150648a12.7.2026.12.09.01.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:27:48 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
Date: Wed,  9 Dec 2026 17:27:40 +0800
Message-ID: <20261209092741.3169037-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012808_129582_F95481FB 
X-CRM114-Status: GOOD (  21.05  )
X-Spam-Score: -2.9 (--)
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

check_fb_gem_memory_type() in exynos_drm_fb.c is dead code: both
exynos_drm_gem_create() and exynos_drm_gem_prime_import_sg_table()
already forbid EXYNOS_BO_NONCONTIG when IOMMU support is unavailable.

With the planes now declaring their supported modifiers during plane
init, drm_gem_fb_create() handles format and modifier validation as well
as framebuffer creation using the same drm_gem_fb_destroy() and
drm_gem_fb_create_handle() callbacks. Switch exynos_drm_mode_config_funcs
to drm_gem_fb_create() and drop the custom framebuffer creation helpers
along with the now-unused IS_NONCONTIG_BUFFER().

This cleanup and commit message were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) after manual verification
of the dead-code check; not runtime-tested on Exynos hardware.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
Hi Inki,

It would be great if you could include this with my other patches. This
makes my planned conversion to GEM DMA cleaner.

Depends on "[PATCH v2] drm/exynos: Set supported modifiers during plane
init":
https://lore.kernel.org/all/20261123072455.2221408-1-wenst@chromium.org/
---
 drivers/gpu/drm/exynos/exynos_drm_fb.c  | 131 +-----------------------
 drivers/gpu/drm/exynos/exynos_drm_gem.h |   2 -
 2 files changed, 3 insertions(+), 130 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/exynos/exynos_drm_fb.c
index 4cff2b2b630f..e73bf05e68a2 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
@@ -8,140 +8,15 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
-#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
-#include <drm/drm_crtc.h>
-#include <drm/drm_framebuffer.h>
+#include <drm/drm_device.h>
 #include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_framebuffer_helper.h>
-#include <drm/drm_print.h>
-#include <drm/drm_probe_helper.h>
-#include <drm/exynos_drm.h>
 
-#include "exynos_drm_crtc.h"
-#include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
-#include "exynos_drm_fbdev.h"
 #include "exynos_drm_gem.h"
 
-static int check_fb_gem_memory_type(struct drm_device *drm_dev,
-				    struct exynos_drm_gem *exynos_gem)
-{
-	unsigned int flags;
-
-	/*
-	 * if exynos drm driver supports iommu then framebuffer can use
-	 * all the buffer types.
-	 */
-	if (is_drm_iommu_supported(drm_dev))
-		return 0;
-
-	flags = exynos_gem->flags;
-
-	/*
-	 * Physically non-contiguous memory type for framebuffer is not
-	 * supported without IOMMU.
-	 */
-	if (IS_NONCONTIG_BUFFER(flags)) {
-		DRM_DEV_ERROR(drm_dev->dev,
-			      "Non-contiguous GEM memory is not supported.\n");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static const struct drm_framebuffer_funcs exynos_drm_fb_funcs = {
-	.destroy	= drm_gem_fb_destroy,
-	.create_handle	= drm_gem_fb_create_handle,
-};
-
-static struct drm_framebuffer *
-exynos_drm_framebuffer_init(struct drm_device *dev,
-			    const struct drm_format_info *info,
-			    const struct drm_mode_fb_cmd2 *mode_cmd,
-			    struct exynos_drm_gem **exynos_gem,
-			    int count)
-{
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	fb = kzalloc_obj(*fb);
-	if (!fb)
-		return ERR_PTR(-ENOMEM);
-
-	for (i = 0; i < count; i++) {
-		ret = check_fb_gem_memory_type(dev, exynos_gem[i]);
-		if (ret < 0)
-			goto err;
-
-		fb->obj[i] = &exynos_gem[i]->base;
-	}
-
-	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
-
-	ret = drm_framebuffer_init(dev, fb, &exynos_drm_fb_funcs);
-	if (ret < 0) {
-		DRM_DEV_ERROR(dev->dev,
-			      "failed to initialize framebuffer\n");
-		goto err;
-	}
-
-	return fb;
-
-err:
-	kfree(fb);
-	return ERR_PTR(ret);
-}
-
-static struct drm_framebuffer *
-exynos_user_fb_create(struct drm_device *dev, struct drm_file *file_priv,
-		      const struct drm_format_info *info,
-		      const struct drm_mode_fb_cmd2 *mode_cmd)
-{
-	struct exynos_drm_gem *exynos_gem[DRM_FORMAT_MAX_PLANES];
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	for (i = 0; i < info->num_planes; i++) {
-		unsigned int height = (i == 0) ? mode_cmd->height :
-				     DIV_ROUND_UP(mode_cmd->height, info->vsub);
-		unsigned long size = height * mode_cmd->pitches[i] +
-				     mode_cmd->offsets[i];
-
-		exynos_gem[i] = exynos_drm_gem_get(file_priv,
-						   mode_cmd->handles[i]);
-		if (!exynos_gem[i]) {
-			DRM_DEV_ERROR(dev->dev,
-				      "failed to lookup gem object\n");
-			ret = -ENOENT;
-			goto err;
-		}
-
-		if (size > exynos_gem[i]->base.size) {
-			i++;
-			ret = -EINVAL;
-			goto err;
-		}
-	}
-
-	fb = exynos_drm_framebuffer_init(dev, info, mode_cmd, exynos_gem, i);
-	if (IS_ERR(fb)) {
-		ret = PTR_ERR(fb);
-		goto err;
-	}
-
-	return fb;
-
-err:
-	while (i--)
-		exynos_drm_gem_put(exynos_gem[i]);
-
-	return ERR_PTR(ret);
-}
-
 dma_addr_t exynos_drm_fb_dma_addr(struct drm_framebuffer *fb, int index)
 {
 	struct exynos_drm_gem *exynos_gem;
@@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_drm_mode_config_helpers = {
 };
 
 static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs = {
-	.fb_create = exynos_user_fb_create,
+	.fb_create = drm_gem_fb_create,
 	.atomic_check = drm_atomic_helper_check,
 	.atomic_commit = drm_atomic_helper_commit,
 };
diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.h b/drivers/gpu/drm/exynos/exynos_drm_gem.h
index 3ff9fa9955ea..c4c6ebb24140 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.h
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.h
@@ -13,8 +13,6 @@
 
 #define to_exynos_gem(x)	container_of(x, struct exynos_drm_gem, base)
 
-#define IS_NONCONTIG_BUFFER(f)		(f & EXYNOS_BO_NONCONTIG)
-
 /*
  * exynos drm buffer structure.
  *
-- 
2.56.1.987.g2ec0ab4260-goog


