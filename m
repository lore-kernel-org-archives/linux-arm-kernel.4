Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5045A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JiUgOvzD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4HdQYPd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=; b=JiUgOvzDnCNhlb
	EOhElpnzcS2O6hUc1G63CcrcUYVNoEAIEj65ffynFXmQeo6gCqDEFWup1Ihzzk6yeCAL7d6/BuEwe
	9fjZVEU/jRtw/9Mpl1pwaCm0MawK4LuC0iizzTU7h3BP/ZHKoCSnf+ibfVIUnG9k6d1T+Xqra8VnS
	OV04WwueUP4oiYbTtC8H6nxW9ftT13kT4Yz6xpT4gZ0yzYGzOK31Vk5O6l4dT8U0PuCr1/EwflgYP
	RAdc4ERqPrQlNpBd7CVysNfJ7lTw+qF7GkElJ9Jb/JIPuUUlGFDYMhhuZO2NgJ3TuBwcm5MH5ZfLu
	Y7Ybk60b0bA3tlYM8sjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMjh-0000000GnCK-45jO;
	Fri, 04 Dec 2026 06:26:35 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMik-0000000Gmte-2342
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 06:24:49 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so3207105e9.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 22:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365477; x=1796970277; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=T4HdQYPdsUPKA/fCThDI8xZQIEHUWBdtn5F3Z01pO/rODdTU0oHMgReZ9ERJFc0TAY
         Fxs74ULww+s/3FQU1cTsuRJCQh4drLxsbyW1fGV1nWFBneSg1QuP0ejtY2iAeQgn8L0A
         nElLQYuZBtk0ONrvAbNVdoMYf4cs2BiFQIipAECzplOKwygeMiNenXNWurVVwqv7XYGV
         JXVUBqsIgT37DNyjmSuIvEx2Yz2++wZ+tZlI4LC//iEqqzifwCS8emd15Llhcg2j8XKh
         D7UZ6ymAU36JNAoLuQxKYaz1scjprlQzcvc4q4snbwvwLruBLZPMbpSb41w/On9lg9NW
         Xx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365477; x=1796970277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=ptZZvjNYxunZ/ARf/ITK5j7coU1y1LGZsX5SL/JVIS4LGDCTC87agV7hbitLt744xF
         AJBNNDFTcLKoqJIdo5/tMAGxZy9gNY0WqvFPRFFK0NN7KJ0hWvOebTYJRvRohWOLRST3
         K7e0Gjo4AeBVJoEtl5dIlDukSwRJqruAD7X0GruRKcoQxVVWrx+DFod3cJ8Zf07ZtR33
         GBS8AD+oAM7S2jtkuoNBtgDwSH/uKHILUtSO+HLx+aJMasDREIT9651q8SQrB7OFYB/w
         q699fBBPcuI99bSekpTJGNFjihQTWFLDnoWFDDu7wdZMuRPEW75RkjKBVrV02fI4WhsF
         00fg==
X-Forwarded-Encrypted: i=1; AL+hErFnJvGzVkYZ+ntIpBjDwVoCeNZiZl6fjn1tJp7d8MhXkUB6Plj56kI+GVnhQTHrgS9M8QUecAui6qhMuaUwjWIo@lists.infradead.org
X-Gm-Message-State: APuU4Z/P3Zfl+rot6DH6cMRP14VL6jX7LHR6bq0bDCUw/LhIx6wk5yx3
	0w/bp2sCxXMY7A5Ryrr9+doHaOdlcJTltVb8IoC6V3Zq4tU4RGiJ9O0=
X-Gm-Gg: AZFdTZf1RsGuYVqevZD9DabYPEy89Q9+M30jfnDLTPysbQQHoGiILWI3M67qiuUz1u6
	M+u+SFiO/EPcFliuKOCkA3POW7WCvZUjZBVZ9ETjbbgPU6EN7Bxe2x29CLssJUrNmFc3aEd4H0d
	3pK4PaySx8ixBgawn7KflFT3Jf4iJSLE5gy/GUvUHE0UG2h8AeCVHC0cgtXAXB2fpxPZ30NNB8y
	S/3+SwpsPsIy2rj3HFTllYt2oocTrJXCjcbKxSwmE9z01r7T+TwJAcIIpigYrk0eHoAPejmLQcy
	xx9q+caEu/AuSdzDO6x8q8X2uWEdNmFDjKpPGoUKVFD83OjxK2QgIHXgAW+92pvvpJrxEBclByk
	0adqR/ovt+wqwQB83We7i2R05WL1I8Hk7qy1WOL9pA8K2kLSY7q/NX3jMctpJE1N5ea+09EHl7o
	5SfZxha5PIZiGV/o8PXwYzdSJvAixct6TlJ6W5JnxU/M6xqoXfx+mzFUmoUaS4CX5v0Fnyes0N5
	HjaApCrUbOBw9p3YwqfM93wfFx2Qc6/IPlU0qrsalzsqxgyViFHr8gpx+KCHjKcQz1aa1TY21s7
	oa3Sf7fYOBPAtkMtPOZR1cmBGhEvv0g4TE0dpVSq9yYco5M0E+3m/iWGvbUpewuD1KCX2XQq7Lq
	P/mo+U4lsJDb4MC+r4M+j8ebKpDgUs48+
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr14793255e9.14.1796365476534;
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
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
Subject: [RFC PATCH 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 07:24:10 +0100
Message-ID: <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_222439_392005_26BDFB8E 
X-CRM114-Status: GOOD (  26.96  )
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

The driver allocates its own IOMMU domain and attaches a VOP to it on
the first CRTC enable. If the bootloader left a window scanning out of
its own framebuffer, that buffer has no mapping in the new domain, and
the VOP reads it until the first new frame is latched. On a ROCK 5B+
started from EDK2, with the buffer mapped in the default domain only,
this shows at the first modeset as

  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and the two "Enable stall request timed out" lines come back later,
when the compositor takes over.

When the devicetree describes the buffer as a reserved region of the
VOP ("memory-region" with "iommu-addresses"), the iommu core maps it
1:1 in the default domain. Collect the direct-mapped regions of every
VOP when it is bound, then give them the same mapping in the DRM domain
before any device is attached, and reserve the range in the drm_mm so
that no GEM object is given those addresses.

A region that does not fit in the aperture of the domain is skipped
with a warning. The mappings are kept until the domain is freed: the
driver does not know when the last read of the old buffer happens.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 121 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   2 +
 2 files changed, 123 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..aed22787c05e2 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -88,6 +88,121 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	struct drm_mm_node node;
+	int prot;
+};
+
+/*
+ * Remember the direct-mapped reserved regions of a VOP. The iommu core maps
+ * them 1:1 in the default domain of the device; rockchip_drm_init_iommu()
+ * gives them the same mapping in the DRM domain.
+ */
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
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv)
+			break;
+
+		resv->node.start = region->start;
+		resv->node.size = region->length;
+		resv->prot = region->prot;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_resv *resv;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		if (!drm_mm_node_allocated(&resv->node))
+			continue;
+
+		iommu_unmap(private->domain, resv->node.start, resv->node.size);
+		drm_mm_remove_node(&resv->node);
+	}
+}
+
+/*
+ * Map the reserved regions of the VOPs 1:1 in the DRM domain and keep their
+ * addresses away from the GEM objects, so that a scanout left running by the
+ * bootloader keeps working when a VOP is moved over to this domain. The VOP
+ * reads the old buffer until the first new frame is latched, so the mappings
+ * stay for as long as the domain does.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	unsigned long pgsz = 1UL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_resv *resv, *other;
+	u64 start, end;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		/* Same rounding as the direct mappings of the iommu core. */
+		start = ALIGN(resv->node.start, pgsz);
+		end = ALIGN(resv->node.start + resv->node.size, pgsz);
+		if (start >= end)
+			continue;
+
+		/* Two VOPs may point at the same region. */
+		ret = 0;
+		list_for_each_entry(other, &private->resv_list, list) {
+			if (other == resv)
+				break;
+			if (drm_mm_node_allocated(&other->node) &&
+			    other->node.start == start &&
+			    other->node.size == end - start)
+				ret = -EEXIST;
+		}
+		if (ret)
+			continue;
+
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+
+		resv->node.start = start;
+		resv->node.size = end - start;
+		ret = drm_mm_reserve_node(&private->mm, &resv->node);
+		if (ret) {
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				resv->prot, GFP_KERNEL);
+		if (ret) {
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			drm_mm_remove_node(&resv->node);
+		}
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +215,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +245,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +257,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +290,7 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..f107342527c6d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,14 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
 };
 
 struct rockchip_encoder {
-- 
2.54.0


