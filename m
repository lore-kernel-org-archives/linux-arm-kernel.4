Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC02606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vGSWHa0K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HHdj5+Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=; b=vGSWHa0KaEsjow
	reQ/gLdvX+FoWVSIF2yKbLCG4+l0HjLzTja9AlfWoG2tqTHyE66lF7Ygz7Jbq3v4ObbhHEE769YCz
	VCbvihw+mmli6vKcD0gNs+6vmSlXhOJqjdHoiRymFxtlqEiwbb6qYiFJgZPV3I8avhobTq4GVPxBu
	z5iLrIjMyp6IsoCBUYSjDRbIYnz16ZojwIOwqWx8bu8+axs/VIwURLIeyVkqMhv4i1PsNqu7D95GG
	gEEI4IA4lXYTiI8CrYHcB8B+dZDsSY6muHU6UM3RArlGboyXzmbd1QAiS1vl+5mdTIeSjnQRNw8Ou
	skBO+1l0FFGIJ22klf1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWf-0000000HXMR-3Pu5;
	Fri, 04 Dec 2026 10:28:25 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWY-0000000HXDT-1Pfx
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:28:19 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4893115e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380096; x=1796984896; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=;
        b=0HHdj5+ZyKCrj6EaG4k/SO1oMi46x0Y5shcpuL1x2+6v5aU+iwb92aLzI4+kEoiIqO
         6CnXvnQoqNZZs4Spti3cmP5eQ5k3u+3+fTQWbtTqWPen7J2CL04Wqlm1Q6uOxY0EYlgi
         pUb2O0AKmcsQf9GL4lpm06XZYPI5GTHmi1kWwkFlJvz/lninZNnqo5oBZEKkvFfT8o7G
         GqMREEYOIbsR8r++JXmJDqEZ3vzbfUFbsc7IZt2PUb4HQmVjF4tEG7pYx1uZdDJJra6D
         AyO/wo1skExM+3GpCA1yf+RJgP1kJ6pCBh6r/r9RnOfdvy32stLwdwFcqL+voOnQ66RT
         ZFKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380096; x=1796984896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s3DDp37ACVyZrqZArjBDJO1FV/TkF6+w+0R1EYBFMdE=;
        b=Y/eBclQ7etwLC478DDn98+nDD+mAACh/NNeX4hTS8De8Cf/1mUgVCJ+8OqCio5k4Ov
         YOxIoz3WOk9OjSQqoFyeizxTaUldboBXwrCz+yCi5bCe/IEUy19h1RfL0Ex8lHJ30pdQ
         OERPfZb+Sg+aid3LZabRrGrTkaJaE6NBMM7gL9Q6O+/hhw94zM+w+XrDpHH2uLFXLpWG
         Xaj/cy72/46T/nao52bAupry5LxzftliJIUaT1d3aaYMWaYGKwkd4DGIDiFupCdrlZOf
         6/Rol2jC8HDFo0VXQql2CH7aQNbyhgkQgCbI23qyrz+bKQ7Vle2zt6DTgq6rIGhJcswb
         5JOA==
X-Forwarded-Encrypted: i=1; AL+hErGWRgeFRjxtXtPRLrbI4rZGNBfX6tKYSiO+3CmqYem4CBg+Xk81FYD+cRTrJR+O3kK7+uiDvbJjw1CDdzTlXxu5@lists.infradead.org
X-Gm-Message-State: APuU4Z9MDMYKSQSieoLuy9HRKn4iPpPaFIzxhYEkux4wbo5F3159OAp5
	r911LuZj/EscAkb8pf34i4PQ99y3ip8cRDwbYgixbF4Izwa7bC8Xt0I=
X-Gm-Gg: AZFdTZftCzpsVC/djVE7F9kvpX069zsl9JeEIiMA33czq3PunOIZSbvD+u/gtyoVlX9
	dFUHjaNLl8WWrbP7T0R1Y2k2+uTa2UPV4/baQn/vL3kjBZp3DPdDPcTrIksCR70mk3+XqBz7Yfw
	CSF8+Ry9qkKv4bCOiXJZ9YunXJxiXhbrHwDabTs54mMQyHa9rT8r94EeGC+B3/5qvrAiQIVZEuB
	2a0OYWzChwoSGUbAJcB1rO8nicsAXxmTSNFNCCXxLU4n4OUhj89eVwFt5A7YV6ZHb9gonR7T5fz
	119Mc6PywudyjPLGQKJXja+SCEhyMSjfAy4s4p0aCQAkcVL8LiMq8OxBrZDETJlVQzO3HRCOc90
	mIXMHW/uEHKo/0Xu/PoccBimKqrKUQfgYkHR/PPwvJeW8oxdkgL51A9AcTf/EoQmR3Wgf9wuciy
	LIEybvLz/SmH+jDxAD2u4Jrku7AdNFwGq75rPXxIIVnF2tnoSnbh3zIj1D419l6tAlVZ8YQHnYr
	g7stJYMITwUG3gRS+WWDWI0IEw0I6raDGhfLqrMT+bmpGqmYCx2e456s7Oyc7fr5MEAbSb13q43
	I+yLsBihpedjCx4024fn8h2nce2cvn3QP59hjYwjWnewsYj9fc92yk64A3L9ozBAbUcLXnzqrlD
	O5K3XS4vNG861/Ja8
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr27137665e9.2.1796380096339;
        Fri, 04 Dec 2026 02:28:16 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:15 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 11:27:53 +0100
Message-ID: <20261204102757.47697-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022818_427410_56863D00 
X-CRM114-Status: GOOD (  26.90  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver attaches the VOPs to its own IOMMU domain. A framebuffer
left scanning out by the bootloader has no mapping there, and the VOP
faults on it until the first new frame is latched.

Collect the reserved regions of each VOP at bind. Before any VOP is
attached, merge overlapping regions, keep the result out of the drm_mm,
rounded out to whole IOMMU pages, so that no GEM object gets those
addresses, and map the direct ones 1:1 in the DRM domain, with the same
rounding as the iommu core.

A direct region outside the aperture, or overlapping one with a
different prot, is not mapped, with a warning. The mappings stay until
the domain is freed, because the driver does not know when the old
buffer is read for the last time.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 227 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   6 +
 2 files changed, 233 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..95eebd2d3e060 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/of_graph.h>
 #include <linux/of_platform.h>
+#include <linux/overflow.h>
 #include <linux/component.h>
 #include <linux/console.h>
 #include <linux/iommu.h>
@@ -88,6 +89,224 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	u64 start;
+	u64 length;
+	int prot;
+	bool direct;
+};
+
+/* A merged range, kept out of the drm_mm or mapped 1:1 */
+struct rockchip_drm_range {
+	struct list_head list;
+	struct drm_mm_node node;
+	u64 start;
+	u64 end;
+	int prot;
+	bool mapped;
+};
+
+static void rockchip_drm_collect_resv_regions(struct drm_device *drm_dev,
+					      struct device *dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_resv_region *region;
+	struct rockchip_drm_resv *resv;
+	LIST_HEAD(regions);
+
+	iommu_get_resv_regions(dev, &regions);
+
+	list_for_each_entry(region, &regions, list) {
+		if (region->type != IOMMU_RESV_DIRECT &&
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE &&
+		    region->type != IOMMU_RESV_RESERVED)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv) {
+			drm_warn(drm_dev, "cannot record the reserved regions of %s\n",
+				 dev_name(dev));
+			break;
+		}
+
+		resv->start = region->start;
+		resv->length = region->length;
+		resv->prot = region->prot;
+		resv->direct = region->type != IOMMU_RESV_RESERVED;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+/*
+ * The range kept out of the drm_mm is rounded out, so that no partly
+ * reserved page is handed out. The range mapped for a direct region is
+ * rounded like iommu_create_device_direct_mappings() does, so that it gets
+ * the same mapping as in the default domain; it may be empty.
+ */
+static int rockchip_drm_resv_range(const struct rockchip_drm_resv *resv,
+				   u64 pgsz, u64 *start, u64 *end,
+				   u64 *map_start)
+{
+	u64 end_excl;
+
+	if (check_add_overflow(resv->start, resv->length, &end_excl))
+		return -EOVERFLOW;
+
+	*start = ALIGN_DOWN(resv->start, pgsz);
+	*end = ALIGN(end_excl, pgsz);
+	if (*end < end_excl)
+		return -EOVERFLOW;
+	if (*start >= *end)
+		return -EINVAL;
+
+	*map_start = ALIGN(resv->start, pgsz);
+
+	return 0;
+}
+
+/*
+ * Add [start, end) to a sorted list of disjoint ranges, merging it with the
+ * ranges of the same prot that it overlaps or touches. An overlap with a
+ * range of another prot is refused.
+ */
+static int rockchip_drm_add_range(struct list_head *head, u64 start, u64 end,
+				  int prot)
+{
+	struct rockchip_drm_range *range, *tmp, *new;
+	struct list_head *pos = head;
+
+	list_for_each_entry(range, head, list)
+		if (range->prot != prot && range->start < end &&
+		    start < range->end)
+			return -EBUSY;
+
+	new = kzalloc_obj(*new);
+	if (!new)
+		return -ENOMEM;
+
+	list_for_each_entry_safe(range, tmp, head, list) {
+		if (range->end < start ||
+		    (range->end == start && range->prot != prot)) {
+			pos = &range->list;
+			continue;
+		}
+		if (range->start > end ||
+		    (range->start == end && range->prot != prot))
+			break;
+
+		start = min(start, range->start);
+		end = max(end, range->end);
+		list_del(&range->list);
+		kfree(range);
+	}
+
+	new->start = start;
+	new->end = end;
+	new->prot = prot;
+	list_add(&new->list, pos);
+
+	return 0;
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_range *range, *tmp;
+
+	list_for_each_entry_safe(range, tmp, &private->resv_maps, list) {
+		if (range->mapped)
+			iommu_unmap(private->domain, range->start,
+				    range->end - range->start);
+		list_del(&range->list);
+		kfree(range);
+	}
+
+	list_for_each_entry_safe(range, tmp, &private->resv_holes, list) {
+		if (drm_mm_node_allocated(&range->node))
+			drm_mm_remove_node(&range->node);
+		list_del(&range->list);
+		kfree(range);
+	}
+}
+
+/*
+ * Keep the reserved regions of the VOPs out of the drm_mm, and map the
+ * direct ones 1:1, for as long as the domain exists.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	u64 pgsz = 1ULL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_range *range;
+	struct rockchip_drm_resv *resv;
+	u64 start, end, map_start;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		ret = rockchip_drm_resv_range(resv, pgsz, &start, &end,
+					      &map_start);
+		if (!ret)
+			ret = rockchip_drm_add_range(&private->resv_holes,
+						     start, end, 0);
+		if (ret) {
+			drm_warn(drm_dev, "ignoring reserved region %#llx+%#llx: %d\n",
+				 resv->start, resv->length, ret);
+			continue;
+		}
+
+		if (!resv->direct || map_start >= end)
+			continue;
+
+		ret = rockchip_drm_add_range(&private->resv_maps, map_start,
+					     end, resv->prot);
+		if (ret)
+			drm_warn(drm_dev, "reserved region %#llx+%#llx not mapped: %d\n",
+				 resv->start, resv->length, ret);
+	}
+
+	list_for_each_entry(range, &private->resv_holes, list) {
+		start = max(range->start, geometry->aperture_start);
+		end = min(range->end - 1, geometry->aperture_end);
+		if (start > end)
+			continue;
+
+		range->node.start = start;
+		range->node.size = end - start + 1;
+		ret = drm_mm_reserve_node(&private->mm, &range->node);
+		if (ret)
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end, ret);
+	}
+
+	list_for_each_entry(range, &private->resv_maps, list) {
+		start = range->start;
+		end = range->end;
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+		if (end - start > SIZE_MAX) {
+			drm_warn(drm_dev, "reserved region [%#llx-%#llx] is too large to map\n",
+				 start, end - 1);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				range->prot, GFP_KERNEL);
+		if (ret)
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+		else
+			range->mapped = true;
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +319,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +349,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +361,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +394,9 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
+	INIT_LIST_HEAD(&private->resv_holes);
+	INIT_LIST_HEAD(&private->resv_maps);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..42e0c0de93006 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,18 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, as reported by the IOMMU.
+ * @resv_holes: merged reserved ranges, kept out of @mm.
+ * @resv_maps: merged direct ranges, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
+	struct list_head resv_holes;
+	struct list_head resv_maps;
 };
 
 struct rockchip_encoder {
-- 
2.54.0


