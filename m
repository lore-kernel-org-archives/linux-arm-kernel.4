Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1014B606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rg2V8xA1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJ8FVo/u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=; b=rg2V8xA17zXQBU
	fapnH30+1lplqI/tZnM7sATnblJtZ18iDsuCZP4pM8kxJmHXAZy3AhZeDrWetYcxXIaOPr1jKM3oI
	T3cPJolDL1scWwQUraTyB7w34o5SNQLvZON9Se8DftcqQL/bTLHwYZN4yRzbk0cBT29cPenK/1Of6
	hu8z7r4yGbBPKwOPWio4ua8Fahz7j0rDamzBNNn1gCK2xDto2ttv3d88wtzdpwpVAURlOxZNoE8q8
	ozOblRTIGEUZ5YawURKxAldZZPaHkbeFjZUMtqOgXPZXjWLOHAvE8dZdksP/3YXyUtGtnT/NErNrj
	6WdTZup610LfYCYKXEQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4A-0000000AdZJ-4Ata;
	Tue, 22 Dec 2026 12:34:06 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3q-0000000AdEU-2FhK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:47 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so499210f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942825; x=1798547625; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=GJ8FVo/uatsr94U0hKHHg87IZE93bEFXlzCP59SLjsu8Ck7tLpuOVefI3GHZlyA/Ll
         P7ewLV678SIcM5yur27fT4OIl4Y+PE5vIZ6nYVAcY2Q1Jd1DoXPgu8GU2wMOx9EI08Bh
         djVyq4qdp/m4Js+0Fii/rREsxzlCw03TGWDAO1f6YrI7JBRp8GBt4lKyDIYWu1VuccVK
         9sZ2dsoumcJfMHQjvfE/0f/4jy15xtO+zjDuUvvJ3/FyRZfWdMYdaxc7OydvYuZoxJmK
         XPp5mzzm4BiFYlGrMWVtHtdCvCTkpq0RQkDdGY/aUqcn2eyYeGVi5yuUbwU22MjnpnpP
         lOHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942825; x=1798547625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uzD21CSPx6gjjeqFYBqy0lE5bHsgNXfU0+D+TP1dd7k=;
        b=zwU5A+X6s6huL9Qt3ggPTv+cEEFSpt3G5jsdp6zp/GI46gfkBxoJqDf3aifAJQhHcC
         OTEhbJfxNyv9eWyrk8FmFKrUdqaPBqDO8EOyB/FEUB4ODdOTo+oT6b7QwfJCeBKaz296
         eaiXD+q4Tvw+YPV3E68hu/GxDyUJNdIPy63ufU6ITN1/5HrQzVUF8rZNoFAueSYPEHHr
         g25p1gYyooyAxFFQ2KsFA/Agt0P6ti8iWl9W10jFmskk5VTBJXE4qfBTYZ6vd9vTiZYl
         65pU81R9KerPpqQ5MYEF2tZym70zwbk2SbbnCvJvNeQxxKm2aReLwgRT4pHel9EvUOiR
         u6qw==
X-Forwarded-Encrypted: i=1; AL+hErH1R5CYJLHzlLVkDClpf0O7sNUB5KO2zId4Klp021snLxul5gYp+zHZ6KtFIHx0+BETCcUPC97aFT6tZ6abVFLu@lists.infradead.org
X-Gm-Message-State: AB4q+uH62p1eJmU6a04Pv4bVDq7WdIZwIXi9StNqp6gqtPh02DtSqN6Y
	AWD7w+8E5sjg6IZkIU58Ca7Al8z690UPf9OjN45MDMzBN8r+9sXzAwzv
X-Gm-Gg: AZFdTZdXaPhQ+PwFhyL4d93LrqQ79usUHcgYBwpCWxVjuMUQuVTv85zrw+WcY4ZMpG0
	frP5dWcXU8WxzUNBaJ+9/p692BFSGKWWVF/A21qXOOeSRw52yPUUwPZEFzOyeCAz+GiRtGH6MFH
	h8SHV0Yqt5/h/pBMqRiAad2LVxDX3QUDKbM4bDU4dSd+GyfzDNexT5MFtbx0IWZt7QtZlr+GdNU
	cORK7MXuYHjS4SpGTjhsmgIgEncvPD/LaxbszevqF35yX+3m6kgYeQu2pL1E+Vij78MqJPMiqM6
	X8pAvl13j10CMraa9GQZgT6X2sOdFvRLe3UiSsnbUnTlI39YCMNM2dw5FGKiA9H+l63SCsVGdyo
	pUvCxwsPPG6fwMC56vNMCgRu8mOmkXvWKRuo6jGWsw/KjlL1TWkvSnkfBnUjj+d1jnH6dJANBBG
	rmdfe5xu6nBEK9mF9LMidYPpIcr5kcLcnGQm+9wwLYMH9cS5X5UmOCZKCCu62mL/hbIRPYUuUX7
	PmRXOkO0ZqA/VHiM2ELhiQkwgivxKpg3A5xqoZNDqEC0I2WmvLkaajNoovvKefHDszwX4v4ra/T
	lYFlDBd8923SYV7YgzwKUiWQ3juz9Q11g0vhpeMTdXr8D24Sg2LKhOmwUW/igYPhht/C+xU2CT1
	7VaHtQwrkE1KE273QBP0n
X-Received: by 2002:a5d:59ca:0:b0:4ef:a509:17c9 with SMTP id ffacd0b85a97d-4f00deea072mr2753358f8f.39.1797942824704;
        Tue, 22 Dec 2026 04:33:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:44 -0800 (PST)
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
Subject: [PATCH v12 02/09] accel: rocket: Derive DMA width and core count from match data
Date: Tue, 22 Dec 2026 13:33:34 +0100
Message-Id: <20261222123341.89205-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043346_611724_AFCE922E 
X-CRM114-Status: GOOD (  22.62  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes, and cache it in both the rocket_device and the per-core struct
so later code does not have to re-do the match-data lookup.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has (check against rdev->max_cores, the size of the allocated
cores array), so the array can never be overrun even if core nodes of
different SoCs are mixed in one DT.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c   |  5 -----
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 17 ++++++-----------
 drivers/accel/rocket/rocket_device.h |  4 +++-
 drivers/accel/rocket/rocket_drv.c    | 14 +++++++++++++-
 5 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..1d96db868 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -7,7 +7,6 @@
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
-#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/reset.h>
@@ -22,10 +21,6 @@ int rocket_core_init(struct rocket_core *core)
 	u32 version;
 	int err = 0;
 
-	core->soc_data = of_device_get_match_data(dev);
-	if (!core->soc_data)
-		return dev_err_probe(dev, -EINVAL, "missing SoC match data\n");
-
 	core->resets[0].id = "srst_a";
 	core->resets[1].id = "srst_h";
 	err = devm_reset_control_bulk_get_exclusive(&pdev->dev, ARRAY_SIZE(core->resets),
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 97c028879..2fd114adb 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -14,9 +14,11 @@
 
 /**
  * struct rocket_soc_data - per-SoC configuration data
+ * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
  */
 struct rocket_soc_data {
+	unsigned int num_cores;
 	unsigned int dma_bits;
 };
 
diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec..6753faca9 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,18 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -27,19 +25,16 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
+	rdev->soc_data = soc_data;
+	rdev->max_cores = soc_data->num_cores;
 
-	rdev->max_cores = num_cores;
-
-	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
+	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, soc_data->num_cores);
 	if (!rdev->cores)
 		return ERR_PTR(-ENOMEM);
 
 	dma_set_max_seg_size(dev, UINT_MAX);
 
-	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
+	err = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(soc_data->dma_bits));
 	if (err)
 		return ERR_PTR(err);
 
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701..922d667cb 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -17,13 +17,15 @@ struct rocket_device {
 
 	struct mutex sched_lock;
 
+	const struct rocket_soc_data *soc_data;
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..c2de13f6f 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -174,9 +174,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	const struct rocket_soc_data *soc_data = of_device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!soc_data)
+		return -EINVAL;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +189,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, soc_data);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -199,11 +203,18 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= rdev->max_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			rdev->max_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
 	rdev->cores[core].dev = &pdev->dev;
 	rdev->cores[core].index = index;
+	rdev->cores[core].soc_data = soc_data;
 
 	rdev->num_cores++;
 
@@ -243,6 +254,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5


