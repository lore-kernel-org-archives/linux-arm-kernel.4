Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F28606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0avY9X1B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4T2Tia+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=; b=0avY9X1BnPfpcx
	O+IfBJnJZPJ+Ge2950JrT1fE9kOPHVxol6BM7NKJK9OmCp+DnZ3TyywclAE/NMP+nx3KP9qfA5MU+
	n9r8fLyaZIu728ojbvT8iPhFWJIfURJ6k7aVeGx5VjsbIc5Wey+fjFzhne2heQWWJZKWGoJXB0VLq
	l+MMXk3h1MQFdVfvWMz8tS1o80ZidtdP0oY9mwr/E+ZurWrJnIaR1a0XjaHDyoqN+Bbcq9UvUV6MY
	mHRQ66yjWpCUxLnoIYMFLWaGydLVDcYYhaRHvBOtD3OClqwYouQfMXTRzdCRZxfs0lzM9t0S0OfVb
	02xQblwaHY4jpU3hN0cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWX-0000000HXDf-2XBV;
	Fri, 04 Dec 2026 10:28:17 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWR-0000000HX8o-1I5m
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:28:14 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4957315e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380089; x=1796984889; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
        b=V4T2Tia+eJ44MyykkWvuwl/AgoBIfF93zSkue3KrjGdrWu1gurKQimYxEDLd47h7Ht
         OYWrp9GBGke5ofOsHJ2MwOZ2rxA8mhARdXMDjkUkztDnpUyrwDAiXwNmJb92bzr2qZB2
         k6csQNB1LFIpccFw9HO1+yU0mF2cieeX3NHK2WYsLuVWEl54HJFd2UCWBbpgZVJcS/pr
         QElZdsWXqgAT18+Le2rz0NI+93xFUfv/0d5i6rbOhecImxugibWf7LnqULSUEQKKDYTy
         nHIOwWkdrgI9EvST8+i6X1r9EQUETqehFBjFoGTkoLxcr8/VOjjw6qn6nuSsInuUrxH2
         sKZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380089; x=1796984889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
        b=wgJrcbmbJWvGkIa8hq/PyUQ+wO2HuolA8waYVCeVpnisubpWEGwR7WtrkchiiBWDLH
         ekW/HNUke4IDRLKO77mQTtiB33Cv0tVgVNK1XkhLSNhkt24qEBsf0ilwgzVQatXgQJCv
         11jJeyr7/JOPDz1v435rj/L0bP3iDwLNSnOpnScn52Rxvxum2Xmpu+0pjd0VEPcOwu/d
         72wgyvgbPgHDMucbQPbP4GAAW6DsOIg+9p+3hXpQU33l1LsWXJc+GjBWt4KKXIfswSli
         715Ub3MoAIEMdU6THqqaBMwS7teaXea1Ebwyxs+SpCHQMAIIvibIL4JQ2uQlrPgjFvDQ
         uk3g==
X-Forwarded-Encrypted: i=1; AL+hErGNawjj2K6+GHeSu3Pr8U5MkmW7eeMrMGL3MTHpS2b5rNOWH5QWEFfBjwj63OrQlmXQ7zpUSQ8UBe1btRSUsGfs@lists.infradead.org
X-Gm-Message-State: APuU4Z/xDd6ViUmEwUIueEelJVvzXHLwgg1ktd+reIL2EkiJ3Fi/DJts
	Z8aQ1zbtepfmGhu9KApbq8IfhJHxypPtiH0vfjW7kWUag/wVrol+Wgw=
X-Gm-Gg: AZFdTZf6WiW9BiGWmdNYtnukHh8Alo0dfm9LHdXiwWacuMPymJH/QMnaoO5Jw2ID8ts
	XXgeN4Pyfwb4HiGNCayLJ7c/xqcYMK8WhhFxex0dQq28BPNdsqUQmjW6JsAeEiBAZwx3Gc85Zwo
	QQOJIAItB/Kn9e9f9AFtjlG4GG9dDdzvm7IHotALx0nHiNAPQoEmtjsEi9W6yBGiG9krybNH1yB
	mfrcevFEjWa7AR0LmyWZ8arelmTwlxFt50IKdLy6Fag0Rw+tKA1c99/I1V7+ahosyubdXmcmNYQ
	gvscenrLPo6NliqgoqXYO3DEdvNYvg4dKm/xgY90XncNHZnfZr+aSrULWyYFaImdNvmkgOhNiK7
	CCv3OKr6x3kY7COqUEwuKPqnDF0M692xIjWtdR7MquJb6RHwJeaS6WB3u2o8PXdp5JpHNLieiwE
	kdyVvXbIISiriDm9GdWTKEY7Wx0cX0jVdaRMoja0J/u7itNX/j9SFPzlA+5sCYThTecrA2B0qR1
	hqGQ/fiqXGAmvOKFDzMbHCt3iKZukOVnnHKP4zkXyYBc6ooYjE0VKEfiJanFLinfmvhfQ+QcG01
	0s1btQNI3Yz04u97mKvfEsSbnZWZ5ueCNRJrHgNNLsNpZOCoAQrzfR3UAf8TZzKXhmIfj/dboX9
	9TaIObSPi11GPzjsW
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr22580325e9.30.1796380089370;
        Fri, 04 Dec 2026 02:28:09 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:08 -0800 (PST)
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
Subject: [RFC PATCH v2 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 11:27:51 +0100
Message-ID: <20261204102757.47697-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022811_371728_A7F94D06 
X-CRM114-Status: GOOD (  17.75  )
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

The driver has no .get_resv_regions callback, so the iommu core ignores
a reserved-memory node that lists a device in "iommu-addresses". A
bootloader framebuffer that the VOP still scans out is then not mapped
in the default domain, and the VOP MMU faults on it.

Report the regions with of_iommu_get_resv_regions(). It is called
directly, not through iommu_dma_get_resv_regions(), so that the DRM
driver can read the regions on 32-bit ARM too.

The IOVA space is 32 bits wide and the page table index would wrap a
higher address. So drop a direct region that does not fit, with a
warning, clip a reserved one that crosses 4 GiB and drop one above it.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..2df71a3e62e2e 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1198,12 +1199,43 @@ static int rk_iommu_of_xlate(struct device *dev,
 	return 0;
 }
 
+static void rk_iommu_get_resv_regions(struct device *dev,
+				      struct list_head *head)
+{
+	struct iommu_resv_region *region, *next;
+	LIST_HEAD(regions);
+	LIST_HEAD(drop);
+
+	of_iommu_get_resv_regions(dev, &regions);
+
+	/* The IOVA is 32 bits wide, see rk_iova_dte_index() */
+	list_for_each_entry_safe(region, next, &regions, list) {
+		if (region->start <= DMA_BIT_MASK(32) &&
+		    region->length - 1 <= DMA_BIT_MASK(32) - region->start)
+			continue;
+
+		if (region->type == IOMMU_RESV_RESERVED &&
+		    region->start <= DMA_BIT_MASK(32)) {
+			region->length = DMA_BIT_MASK(32) - region->start + 1;
+			continue;
+		}
+
+		dev_warn_ratelimited(dev, "ignoring reserved region %pa+%#zx beyond 4 GiB\n",
+				     &region->start, region->length);
+		list_move_tail(&region->list, &drop);
+	}
+
+	iommu_put_resv_regions(dev, &drop);
+	list_splice_tail(&regions, head);
+}
+
 static const struct iommu_ops rk_iommu_ops = {
 	.identity_domain = &rk_identity_domain,
 	.domain_alloc_paging = rk_iommu_domain_alloc_paging,
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = rk_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0


