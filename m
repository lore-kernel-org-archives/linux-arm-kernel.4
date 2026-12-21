Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA35606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O+u/kkpA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPEgpwMj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=; b=O+u/kkpAOvWeWz
	WktsgZcbJUbqMnl5cPwcLIBGxGrgKA8Jhh9OgioNXU7hYLzeLzEiIHfKEbEG16c1XPXl2L4kCohQI
	8zrdKW+LtYVbPXN388Fi+PTWNmONTfascoNAIE7GVN4UmfqbzaDgkZeTyooyJctkQgx0be5p7LuXI
	ijPDA5mKzJDpeV8SF7jTax4dpA8i4S5VXR0bxFIfnF4oVT+xxXY0VpbN/CvT5wIJk4Do0/v6YrKpF
	aM5ebMvkySO+bH6yVgDxN9HrL/nRpqjtSL8ONABgEz6f8JmYaVYRaGRB/vkhoEmDL+26a9ZQaXyag
	hnQ7PrKNrwP/BKD0T6ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1W-00000007tev-1Apo;
	Mon, 21 Dec 2026 11:57:50 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0t-00000007suA-31t8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:14 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so30573555e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854230; x=1798459030; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
        b=mPEgpwMju9D1R5B8MhcGw2nQvUVWz8XU9x8PLhi90pboI3J5/DZlzu26pEyGNIEgXf
         lu9a6SnVN9AOc4FPEfPMItB9wGqcqwDmH2IGoMhfYxICSRZEJR/3+Q4l1EHdkKgx2Ocw
         qll3Qa2ZhUY6aHlEPfSm9Eoa+rOHNkhW9NTHfunqFgVsTcye6fMx4Fu/ES7zVBlP/Nzk
         YHrZzvD2nI9k1WGNPPnrqG5mEMuo4d3qTYdfRa7/qUfkdWPfkyWlxZw97COah0D8uwpr
         cEcpc6Dea/vyRKXV6XdzRe+FLfUkXD1O+kkupVM2Fe80atbErO6KsqnCILJKgmI+0RHK
         /N6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854230; x=1798459030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2XOpbMDeaN4oHOjNMgPKfEySPCpJXONRz+X3zXjrT8=;
        b=pckHZ1KJAaxM6JEt/V9rbcdjIRCVyyx5gp1/0DBZ1Zw1zc87sUXl1orzRZgbrbkSTe
         KSIFF9WIUBW72M4x9DfdCnUNj+xXbXjalax6y+nmu2FYSNT5PzpyccSqkHZ7avSiML9U
         do69joHJLrXDJAV2P+QfNuCdY1z4DHVUSL9GH2fFfaCwbkT1V2cjm7vtiPlaQAtKso4m
         YVddoQWfG+lTHUc9Mdu9hmNzmiwdk9Bnh/pLbl+IPM5xb0iA1FGfXGzYPaivobhARcJU
         rLNzSqwB9iy8OaUmoQ28/97gMqTw8nt57drRiSgd7/P0d9ro9JxFpWHjUrT8Atwhik3q
         wnRQ==
X-Forwarded-Encrypted: i=1; AL+hErFU3jM+M+YW1uWGp7/Xgi0XOJ/Wnwcm8V9rKnstpfz/L3ivCSwaPfRNgq7wca58Ckeb0PuxdsrgTYW8O2ck4/em@lists.infradead.org
X-Gm-Message-State: AB4q+uER4Lbn2gJQwL+LkRhwzJg9s/UupB/VNlNoa28em0hnzU30o8Bk
	7oqsSzw8SCzjRdx06tcs6VNntFE2mOUUikvwucu1W5VzMaBzLPTePyCv
X-Gm-Gg: AZFdTZfk+olpPO3YC4bEGheIscZHPUDPNJVz01ycbxqfuMnxp3ogS3nw/p5k/Lk23AV
	KbTkmIOLhSGeMnNXd4d6QZLtbqWV02+gDRSa/CDBlicgiRFtmKkOXTF176hf39UzV/1JRxp8c76
	X4pCBZst1++9vpe1/Shf23m7xz0hB9ZGiGHaCix0VpkxvGxfH3g0C44x2VX/SA0TXouj/1xyzeH
	BmmvCF4RC+OBF3rCnNA3VtWwf1iMYPn2pzCjbL5xRhN/jKYw2JrXWA7+IWJByesUjTX3vNqdyq9
	c6errijVXc4mj7rOTv13Cym14A0Y+ctDUJGKlTlzpXR7qEg02uboFxVcBeSh7gvJCTwbxNCjzQY
	TZHJF2nDDDvk7lZz+EgCEiriqU68yIjxwJVyzrHzkCuaLqfX4JALhgyWgc9ychmPwvd0Q0hLRgI
	HcxX6gjotcXUgT4SG6xLTmJEBKJFw87c42LIwoBbaiC3pW31oZMYFVSJWR3+10XHEgZgH7xnpwp
	PSoH9MFWYHaGF7zt/lUVBMFvBt6ZoAl0W1S1+ZMBW104yIptYdhRd4gm/SFFP0WUlL5x8wt/2pl
	9oSk4CPJvnyjtylxa920b+JFBlAm5Fg0pYtyz/AGnceauYntEYuV+OcNSqcjipI5oP60NiIbIAY
	qfoRcAwEugj7kgnleiU5sf1pLYJD4iRlKYb5/jwgaZA==
X-Received: by 2002:a05:600c:1d02:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdb2569145mr110524695e9.35.1797854229877;
        Mon, 21 Dec 2026 03:57:09 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:09 -0800 (PST)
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
Subject: [PATCH v11 07/09] accel: rocket: Keep GEM buffer pages below 4 GiB
Date: Mon, 21 Dec 2026 12:57:00 +0100
Message-Id: <20261221115702.99742-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035712_253102_38E18ADD 
X-CRM114-Status: GOOD (  28.72  )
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
@@ -28,7 +29,8 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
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
index 995807250..fc9ac021d 100644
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
@@ -91,12 +108,44 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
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
@@ -107,7 +156,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
 	mutex_lock(&vm->lock);
 	ret = drm_mm_insert_node_generic(&vm->mm, &rkt_obj->mm,
-					 rkt_obj->size, PAGE_SIZE,
+					 args->size, PAGE_SIZE,
 					 0, 0);
 	mutex_unlock(&vm->lock);
 	if (ret)
@@ -124,7 +173,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		for (i = 0; i < rdev->max_cores; i++) {
 			if (atomic_read(&rdev->cores[i].reset.pending)) {
 				ret = -EAGAIN;
-				goto err_remove_node;
+				goto err;
 			}
 		}
 
@@ -137,7 +186,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
 			ret, args->size);
 		ret = -ENOMEM;
-		goto err_remove_node;
+		goto err;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
@@ -147,28 +196,22 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 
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


