Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8E4606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w9qK7rzC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3JJquSK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=; b=w9qK7rzCQvSIzM
	Lp4DxX32x4n7YVleUDt4C8GI002TkxZIahfhMtzzMR2z56CVDf/eQtw2/1TMC+JW6t2kHcsME5bm+
	vD1umY59hopYimSDuzQy9R4fvHHUGloMDRPmhpl3JBfdIfZeYqD1UrlzRo4EDcLyypdslbwTa/hYh
	N11TcQzWrqNzXb+L6uM+KENSb8ugoQo4E0Zrui5Bfxfl2xxSde1pm9vN1Abhsjke5fkQxmcSH+ZYx
	x64DcE8Q5XKWA7xDPL5Wmj1+LbOobLBRUHWQw7Rfo2+TQVQjvveEd+Tb20nNcRZiyq769ap1ZHV9V
	n1WrDSC5eoAlPJ2LPuMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWq-00000007aOb-0JZO;
	Mon, 21 Dec 2026 09:18:00 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUg-00000007YdY-1Kti
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:02 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso506002f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=b3JJquSKvFdH8rAdI6Klr0WyOpNEDh0yBDsngBrxRGoEseDMEAiYGMW9MPtJdQ1TvA
         vmAT2S2RqhCWndylE1Cggkp8hcwqB1iYOowJeEwWwvPgUTQjh8zn11DE0IOCG43QWJ/r
         5kJwci0vdDkNCPEFEkY3PYhdELkQ/GNXr7W1TOnyhiVne6Al8iP1zIj3PO9Ri2Rb/wih
         Etf+sxUBXFwhzXhZ7pTX6LEkRxl1fyq4cA6coqXNH+57POHt1O+xegq5ZxvC8KFu8iAK
         v7F6ps1DQY36GImUF+ngM7wf6tqwABXxVJzM9bKV0UZp95ICY8y+L3AJo+LwXo30CkMg
         lzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3LmPkauIlL/xbvu2wRrAzJfXmf94vjphxhpkNOSeYw=;
        b=BFB9cuIsxKCMJw7XgkxwpW5GgqjpiKfDZqupv4rZAOaiYb4apzIYofmiLa4dIDnzyK
         wbAj2SzrlEe8Licozig0E035f/p+S0Htr0zH80KVHqKqIZ8ZD5na9QCN1apj2rBgimBZ
         NokJQEn6/6KlKLIlFTpTiSnCpWGLnJC3mCLTINYNL3dD9b58iMqvuz06mGlZuqqzvq4i
         RZC21DZidBvumiEm0MvFBjmdlf11Omw/vzbg8IF34W7SGyeu6AsOhMnIYtR0JtW8Rysw
         iqua/5Pr4weRNaW3XlfIhzNXSbW38FcxuyJO6oGjVJAPc4Re1VwkZ6enYUHURFChT+q4
         1ZrQ==
X-Forwarded-Encrypted: i=1; AL+hErEEdHtfIgDb3Fi+ebGf+VrY8fXNPShnYzK5Tjj1NCPUAVelpFcpPD5cW/Gpw9w/ByoXufuPFu7reEpE9zmE8tvE@lists.infradead.org
X-Gm-Message-State: AB4q+uEhwGYluECcf7kTWjMBR+qwcZ9y+0ml1joBoIDhYJcDn0GRBv9f
	Hs/ShHg3LamIsJV4JRUf5wqPZX9E6ojH1wDyxRtUtRAf7/pw/alaHl25
X-Gm-Gg: AZFdTZepGKXIQRW3MRlrvs9ZdhoL5COdd16a1tseLRdvYa9KF5yx9xua4aa1mYT6lE2
	5fXqqm+JzTZd76D1YdxsNW7+vJG2HC73U/MstMqYkGVhTREPpo6lW+1ZRpZPjQ2DBvmMRILq5ej
	EYvDb7EH0Tp+YpIViMqAXLDQnl0Pmh2H5NVk/hr76L94v2Z5SPSy7Kt/6bZ5vej3y180VKMkwLd
	4fe98ju43ul0JnMtmYPAKTTv8b9mu8b7gxuqWu9a3ovNzjy/Ldfjqbt83U1cwgb0+6tbn31EjKS
	MdofN5K5ZMxy/ugBwGHmGaaVbdDVd4gWdGOqpk7dIvP0nZruPSLU/zhY7Nj/IiXe16K8dwRDVgp
	X2HE2/OkxTq8Qq1JwTOdRtbLbKrV3wf849wYjlfQQHxaC9WYyU53WSz4CIxnW2wOX09sMmBf0dG
	juQZBBSw8U/0+L5Oc5xyfvZUmmhIVxrjsAcqasukJN866ajCH51MaBHDOQjQcAkHCbAwWPY4+Wn
	h9U2wXiOVJauQ8b7PebS0L2fiXCCt+/812AGTen+Rjew6I0BEPeFZPZCC1RX8e+9NVnU64lEvT9
	SvxehMwJO0QmKF0VaQDnOJDt75C/DHSb6REeR73eQcnuuv2fdKrodiGZCaFuntucoc2Y/ksstDE
	RWSqUeRlDDmJt0M9FS8ar
X-Received: by 2002:a05:6000:290a:b0:4ef:e672:a1b8 with SMTP id ffacd0b85a97d-4efe681e553mr2272546f8f.23.1797844544550;
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Mon, 21 Dec 2026 10:15:36 +0100
Message-Id: <20261221091538.17135-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011548_085733_9633666E 
X-CRM114-Status: GOOD (  21.56  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RK3568 the NPU AXI master is 32-bit: physical addresses above 4 GiB
are truncated when the NPU fetches a buffer through the IOMMU, which
surfaces as DMA read errors and a wedged CNA on boards with more than
4 GiB of RAM. Constrain the shmem page allocation to low memory when
the SoC's dma_bits is 32.

Read dma_bits from the soc_data cached in the DRM device rather than
through the cores array.  The cores array is now drmm-allocated, so it
stays valid for as long as the DRM device (i.e. while any fd is open),
which also makes the reset-pending check in create_bo and the
postclose detach loop safe against unbind.

Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages can
land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when faulting
them in; fall back to GFP_DMA when only ZONE_DMA exists, and fail with
-ENOMEM when the kernel has no low-memory zone at all.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_device.c |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++----
 drivers/accel/rocket/rocket_gem.c    | 37 +++++++++++++++++++++++++++-
 3 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index a678f77da..c7d7389b1 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -2,6 +2,7 @@
 /* Copyright 2024-2025 Tomeu Vizoso <tomeu@tomeuvizoso.net> */
 
 #include <drm/drm_drv.h>
+#include <drm/drm_managed.h>
 #include <linux/array_size.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
@@ -28,7 +29,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	rdev->soc_data = soc_data;
 	rdev->max_cores = soc_data->num_cores;
 
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
+	rdev->cores = drmm_kzalloc(ddev, array_size(soc_data->num_cores,
+					sizeof(*rdev->cores)), GFP_KERNEL);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 64efd74a5..538ccc228 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -247,20 +247,24 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->cores[core].index = index;
 	rdev->cores[core].soc_data = soc_data;
 
-	rdev->num_cores++;
-
+	/*
+	 * Publish num_cores only once the core (and its locks) is fully
+	 * initialized, so the create_bo/postclose loops never see a
+	 * half-initialized core.
+	 */
 	ret = rocket_core_init(&rdev->cores[core]);
 	if (ret) {
-		rdev->num_cores--;
-
 		if (rdev->num_cores == 0) {
 			rocket_device_fini(rdev);
 			rdev = NULL;
 			devres_release_group(&drm_dev->dev, rdev_group);
 		}
+		return ret;
 	}
 
-	return ret;
+	rdev->num_cores++;
+
+	return 0;
 }
 
 static int find_core_for_dev(struct device *dev);
diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..947f092fa 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -6,7 +6,10 @@
 #include <drm/drm_timeout.h>
 #include <drm/rocket_accel.h>
 #include <linux/dma-mapping.h>
+#include <linux/fs.h>
 #include <linux/iommu.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 
 #include "rocket_drv.h"
 #include "rocket_gem.h"
@@ -91,6 +94,38 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (IS_ERR(shmem_obj))
 		return PTR_ERR(shmem_obj);
 
+	/*
+	 * On SoCs whose NPU AXI master is 32-bit (dma_bits <= 32), the
+	 * physical pages backing a GEM buffer must stay below 4 GiB:
+	 * the NPU fetches them through the IOMMU and truncates addresses
+	 * above 4 GiB.  Constrain the shmem allocation before the pages
+	 * are faulted in by drm_gem_shmem_get_pages_sgt() below.  Use the
+	 * soc_data cached in the DRM device (refcounted, alive while any
+	 * fd is open).  The cores array is drmm-allocated for the same reason,
+	 * so the reset-pending check below is also safe against unbind.
+	 * Without CONFIG_ZONE_DMA32, GFP_DMA32 maps to ZONE_NORMAL and pages
+	 * can land above 4 GiB, which drm_gem_get_pages() BUG_ONs on when
+	 * faulting them in; fall back to GFP_DMA when only ZONE_DMA exists,
+	 * and fail with -ENOMEM when there is no low-memory zone at all.
+	 */
+	if (rdev->soc_data->dma_bits <= 32 &&
+	    totalram_pages() > (1ULL << (32 - PAGE_SHIFT))) {
+		struct address_space *mapping = shmem_obj->base.filp->f_mapping;
+		gfp_t mask = mapping_gfp_mask(mapping);
+
+		if (IS_ENABLED(CONFIG_ZONE_DMA32))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA32;
+		else if (IS_ENABLED(CONFIG_ZONE_DMA))
+			mask = (mask & ~(__GFP_DMA | __GFP_DMA32 | __GFP_HIGHMEM)) | GFP_DMA;
+		else {
+			/* No low-memory zone, but RAM can exceed 4 GiB. */
+			drm_gem_object_put(&shmem_obj->base);
+			return -ENOMEM;
+		}
+
+		mapping_set_gfp_mask(mapping, mask);
+	}
+
 	gem_obj = &shmem_obj->base;
 	rkt_obj = to_rocket_bo(gem_obj);
 
@@ -167,7 +202,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 err:
 	rocket_vm_put(rkt_obj->vm);
 	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5


