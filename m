Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4728C606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iqqctevB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGhpUg3F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=; b=iqqctevBYUCLTW
	mHrfwAYLnt0c2nvMw3/T9zlA4Ttn74wZk31GDqhRqrcNvCfR/jrDfL0W2EiwzLoX+z1t2HLG5kCTp
	JEN9vpDjktcr1ZFF/g71AUhnYYioPeCyXi7WlD0i59gqBXZHzQKxhz6YH9jaq9kk7okESHfFAMvos
	jxNO8tt57wRgXmTDXCBQKMTb7vUUvktBoaAVzl+I9EdQKCDS5B6DC3VGqHz2qn/baJ7/VdMfeVhTb
	X4jL9phK8htJ6QPVjGWS69Fao9QDd4/+SS8ZNu6M7JI4eSqMb9m3RPkUh9Bh+bo8ON/uzx39GWLM1
	g/7gG+2Wa2ZyiCJcBOkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Au-0000000An2J-0xtP;
	Tue, 22 Dec 2026 13:45:08 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AU-0000000AmYr-0nrQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:45 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso642864f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947080; x=1798551880; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=;
        b=WGhpUg3FJ4FhK5cmKhnzFnl5vjiy18pPkHO4AcBDSqikfQs6Tbp3k8UppPUZ1pZ7XJ
         2LygFszcgI8oZmwgL+OysCj3tOAg6KnOppBcaVAkuPnNS4MwJwSryXtbXBfxWAldLosg
         K3RFIiJGPdm8eTVheaItOl3KOsJ/J/imBs/arfXa7qpAX9mwg0zN91WijzbJUTKBe/uC
         v8E7KxZU1lsaZMqiAhWrXSyBNlQ7kWJ2SMeZypwRxH3fTdB33fiXH3TRgMp3i1kP/lGi
         jgw82Sa5qN2AgUd/05b9cawHzgjUf5iI+ZmU1snx4Nh6xazJrixE2W4nqthuflzJEgE5
         SoKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947080; x=1798551880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vK/xi9sBmmj7yw0Asg3KH50QtnJKo1GM2u2ChT7frRM=;
        b=roRLxryoh+MPx8PMW4k7pL4OOPBK4CNgQrZnAmnWBwN+vyJjxowJAhqtr5OVS7DGCv
         Zi5sQn/pM1fBdtiTxd1Vl1geEs/SGLowfr0ll3IokArSvDVKNswv41sJS0gDH33Hn3iZ
         dIjwKbl0OfuIV2UlT/cKSc2E81eO3SIFFiFTVu/rXj8PbKdpSQ14GKKoun1qQB81g5ZF
         zK7d/alyd4FcGkbkvCGE8E5L6H6tMBxUcgO8tQD3VDWU1BzRWwQUEnyquj2dEV3ZYXMY
         4Oy3QuKhGJq4OKJ7jgotSX7CMfWHL3TcXP3qpNx6Wmm4XEPzl5SACWZbXZLigHHGKJ61
         GAEA==
X-Forwarded-Encrypted: i=1; AL+hErHlV/zHL8SqhglKX7su9a0k2e3v2DoJCx4+916IcyFIXZr+fcxBYHjlzG+0SbryS7HxiFLP3Wi+16paqmiK31Us@lists.infradead.org
X-Gm-Message-State: AB4q+uFDVWsSf/SWkd+xQmQjK9BTR0Asab8W9y/fRCpc5y+lrTyBKQQQ
	QVubY6FSEb6KbHwFG/96ND6bZ/UbeM8pcct+iSirFf4CUKmX+tNjIZz/
X-Gm-Gg: AZFdTZdQ/7HSqyd8hcEIFfu2EHT9Oqwoblg0uBHHtJB4WpdyxxtPjLBCjS/szluZ1wY
	35GNTVRnkmDBz9fw/FsxUyEL86UyYeL6q8YKl/kQRFeepk04DRpEYfL/PSJS22Q3v4DlzFP+XIJ
	bmix3HWctVeIyHr/qzLs0RSJAiUh8gpvhXqooOLyH2Jan4SFRVgJ8dde3I28GLmVNAHuFvMQIwr
	NwF2dDYUihohGK2dbCxh9v7to49vOhIt1Qlnwt0VYUy4zHKD21K9RRMyEhr8o10LUeKccFMOmGQ
	TMA/BbG2VX1FqPkqpJeOCl1vqhs+8AqLGMk8kG9pSF2wXZBSH6h10HEfkKXDetLS9fpo/rco+je
	CQTdvueXg744aS6V0IL13YZV6GO1MiHLHlhFfFNwvaHhnHWqkU2iEW/fStpyeYxMg61SW8fL2GP
	syHlYakSEhdoLLorUuVZyiIiIM0aX8c757GVEKM/7FK256PHBMc5Wwn6fFsK2Wp/Er70ZVJyCaM
	7KVNKDx90Ftnv+rjgHkJImWVJy+TcEjtKDzPdNgsSNZCNfRzKA2wDbZYo70+bdHZ335QECbRlr7
	RWT/rTJP/cEIy73REOumjue523q22VS9Ghew796ImBph5bmERjBWHlVn9kNlL7aKT5JHazI10bT
	vrOPkoaaxPiyFUvm+wY4r
X-Received: by 2002:a05:6000:1869:b0:4ef:d1f6:3e95 with SMTP id ffacd0b85a97d-4f00def0dd8mr4246034f8f.37.1797947079996;
        Tue, 22 Dec 2026 05:44:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:39 -0800 (PST)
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
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 06/08] accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
Date: Tue, 22 Dec 2026 14:44:31 +0100
Message-Id: <20261222134433.120031-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054442_358997_A3853DE6 
X-CRM114-Status: GOOD (  26.50  )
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

Fixes (v11, Sidong Yang review): the create_bo error path put the VM and
NULLed bo->vm before drm_gem_object_put(), whose release path
(rocket_gem_bo_free) then dereferenced the NULL vm (oops, and the task died
with reset_lock held).  All error labels now funnel to a single err path
that
only calls drm_gem_object_put(); rocket_gem_bo_free() skips the unmap when
the
map never happened (bo->size is set only after a successful map) and the
drm_mm removal when the node was never inserted.  Also fixes the hunk
header
off-by-one (wrapped drmm_kzalloc line) that made the patch corrupt for git
am.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 102 +++++++++++++++++++++---------
 1 file changed, 73 insertions(+), 29 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 995807250..33142687c 100644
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
@@ -20,18 +23,33 @@ static void rocket_gem_bo_free(struct drm_gem_object *obj)
 
 	drm_WARN_ON(obj->dev, refcount_read(&bo->base.pages_use_count) > 1);
 
-	/* Don't unmap while a core reset is asserting the AHB/AXI lines. */
-	scoped_guard(mutex, &rdev->reset_lock) {
-		unmapped = iommu_unmap(vm->domain, bo->mm.start, bo->size);
-	}
-	drm_WARN_ON(obj->dev, unmapped != bo->size);
+	/*
+	 * create_bo error paths free the object through here with only part
+	 * of the setup done: skip the unmap when the IOMMU map never
+	 * happened (bo->size is only set after a successful map) and the
+	 * drm_mm removal when the node was never inserted.
+	 */
+	if (vm) {
+		if (bo->size) {
+			/* Don't unmap while a core reset is asserting the
+			 * AHB/AXI lines.
+			 */
+			scoped_guard(mutex, &rdev->reset_lock) {
+				unmapped = iommu_unmap(vm->domain, bo->mm.start,
+						       bo->size);
+			}
+			drm_WARN_ON(obj->dev, unmapped != bo->size);
+		}
 
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&bo->mm);
-	mutex_unlock(&vm->lock);
+		if (bo->mm.mm) {
+			mutex_lock(&vm->lock);
+			drm_mm_remove_node(&bo->mm);
+			mutex_unlock(&vm->lock);
+		}
 
-	rocket_vm_put(vm);
-	bo->vm = NULL;
+		rocket_vm_put(vm);
+		bo->vm = NULL;
+	}
 
 	drm_gem_shmem_free(&bo->base);
 }
@@ -91,12 +109,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
 
 	vm = rocket_vm_get(rocket_priv);
 	rkt_obj->vm = vm;
-	rkt_obj->size = args->size;
+	rkt_obj->size = 0; /* set only after a successful IOMMU map */
 	rkt_obj->offset = 0;
 
 	sgt = drm_gem_shmem_get_pages_sgt(shmem_obj);
@@ -107,7 +157,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +174,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +187,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,27 +197,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	ret = drm_gem_handle_create(file, gem_obj, &args->handle);
 	if (ret)
-		goto err_unmap;
+		goto err;
 
 	drm_gem_object_put(gem_obj);
 
 	return 0;
 
-err_unmap:
-	scoped_guard(mutex, &rdev->reset_lock) {
-		iommu_unmap(vm->domain,
-			    rkt_obj->mm.start, rkt_obj->size);
-	}
-
-err_remove_node:
-	mutex_lock(&vm->lock);
-	drm_mm_remove_node(&rkt_obj->mm);
-	mutex_unlock(&vm->lock);
-
 err:
-	rocket_vm_put(rkt_obj->vm);
-	rkt_obj->vm = NULL;
-	drm_gem_shmem_object_free(gem_obj);
+	/*
+	 * Free through the gem release path only: rocket_gem_bo_free()
+	 * undoes the IOMMU map, the drm_mm node and the VM reference, each
+	 * exactly once and only if it actually happened.  Doing any of that
+	 * here as well would double-put the VM and dereference bo->vm after
+	 * NULLing it (NULL pointer dereference in rocket_gem_bo_free).
+	 */
+	drm_gem_object_put(gem_obj);
 
 	return ret;
 }
-- 
2.39.5


