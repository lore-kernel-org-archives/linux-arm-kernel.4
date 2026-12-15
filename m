Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDAD606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LBSLXysL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F/CGJV7N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=; b=LBSLXysLEBvgxh
	TNNuf2+G/5dhYbpDXsliKphhsdft7tmuKOODgReaG6d/H2bclp0y6NeYooA7JZUXET2/7sutzyVOb
	jbfTziY+RCWksbxDDmqpy1gaxw/qk5yWBZkAu0kra+rcK+x5NYiFwVHQ78MaHEG1bxR1dUenMbLhb
	UMzD6oKUab0H0hcVMpCOH6XCrrVt42rGHfIASomMkyhRa5/piH6X5KtzRxRVG39mZqmIU2yM4Whpu
	6yKLZTKo+DJpUVoibKSMxd3EkovhcRebbnwLvoMl8C+6yXtiZ46DcQrT/7TUiSm+TMv6bOcNMZnrY
	sHoBADkhgY2WgYedu1Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0b-0000000ACdP-4ADI;
	Tue, 15 Dec 2026 10:43:50 +0000
Received: from mail-lf1-x12f.google.com ([2a00:1450:4864:20::12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0P-0000000ACQ2-1s8u
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:39 +0000
Received: by mail-lf1-x12f.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso366570e87.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331415; x=1797936215; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=F/CGJV7NoTiq/93SqDw0SFTTUsupaBtFB+a4G8Ve2eqW0Cu7pmKgQqrSO/G0X3TXE+
         w8VhrEZasjJHeDVHOFx7VSY7lu1Z3CpHxgEkJdmp7az4XHHzVNK+LM0FIWvc3JrdTodK
         P7CvWtGQQF67Fa2jdWQug+dunALbgJej2n40Iqka3teumwgfO3pW7H/Zw3xfbzyF5p+d
         mts0RB/njq2/yJUtxcCjiusHGGEFgz7z57D8DVnV1oaZBAfvc7KdcfpHrdxMXsnuTZts
         TafnHWSyNKDuLm9E2AXSOYEhKc3WdS/KbgQR5Jjlqe9XbQbrRtU3Am9xxoMcsHuA33Hh
         Fb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331415; x=1797936215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YAUp7vk+RpTieRUwwXL67gs3kvx64MqW0ny9X3RSdRw=;
        b=uBb9Av6ZgWVVy9t2Yo+NaTFcmbpsXgg6iEUAdfCKpQA0SmqtpxV+amLfS55KEmJ/Ib
         JsOgDzQX0xFv7qwY/+7CQxuzNwQzr2UiKI/fksiCLMvsmfNPJg0CEO9wUMukuz5Vbsdi
         a8mQbauJY/n6pZo0HoYX905iY7g9Ecq9oW+Aptvm4iQGK+FvfGZADvFVHv0tc/o5ZWcD
         NUKoeaktxgYvmDgEiTfdbDUYqEhUKo6recM1Y4vHBX/bsuAP0K4aAxHGen1bfsta4vUi
         s871pOuaFS2n7I7jkyDtR4yrqyjBZjJ/eXzFUSO+2BctMmQtrWt/MNgP4HjZ+3xPLmIm
         GGhw==
X-Forwarded-Encrypted: i=1; AL+hErG23FVIT8CxIADohDWQoxRkq6WHFgL3VIOsQGFncjUvKk7dqJWyrnL5Wo9Ft+KwA3yfWj39XSsJi/xfPpCxMPWJ@lists.infradead.org
X-Gm-Message-State: AB4q+uH+iIrnQF4RiJfMMI9/HNojdltTg82wgZakun+JS4NTlHwNiHYj
	tX/MInZtOi0HhzA7C2MRYcvlfRUyEtzSlIuIgBF6nXIB5qL/6QkGL2QG
X-Gm-Gg: AZFdTZen4G6nlhrwzp4EDNvOQiZ5E6+6qbXf5QD31TjeooJNYsqYCmMdkLvQTsmE78o
	qal0kQ7dmi59F5G6dW8in4BObjXYAOr1FqHQGYP3EdsEJEQgU2sAs/i6UlZRE1oM/y98VDslSR9
	pef2mQdG6NvL6Nyx27qYIJoyhXGA+LXumh4DhqN/So4FUVXJsrmsi4U3vTiSiHcLtabnNDx+0ze
	dwdLdZeGoUtdVZujSDmtK1mFUNLGWR08ZQM/7h8dA34R3iSNA8jnj4D50N+U7aX3DeDI9Vax3fp
	w8zq3TMJzLyjwt6EbR6oCgCcQXoBx1DT/l5kiev2/RIOb2q8Iu0NYZ8q2kUcC2hQ0qd/BvftV2O
	hJfIlil3r7dIldOIIvWeAUMBOeHpJovyuPYBovl0KzrJx0EnQOFBS9SXwbAoOIDmQhe1vTM5Ivw
	gdNj8JgJeF/1HyLVDiWROolX8OP9YopGgOMgSQh2P5JJ0Tu3JOLeyii6seRAgyRshlUgLvp4yXG
	mGvBQHZ3m3hIlPGK6x9WkaUVbtrRx551+Qa+an133w7eMvo8U0g3wst3UUyYGC1WLIllOw6+Ohx
	UPphfpZDJSR96FeXHnc0zR9e7+xunSo+jD6kwa4VFFDYTnuKmWqSjJjA11baitD2DBlFL9bFIwE
	=
X-Received: by 2002:ac2:4c4f:0:b0:5c3:80c9:2b91 with SMTP id 2adb3069b0e04-5c51897d3a9mr2529902e87.54.1797331414893;
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:34 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 02/15] accel: rocket: Derive DMA width and core count
Date: Tue, 15 Dec 2026 11:43:19 +0100
Message-Id: <20261215104332.1959585-3-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024337_573529_A041D27A 
X-CRM114-Status: GOOD (  21.10  )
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

From: Midgy BALON <midgy971@gmail.com>

 from match data

The probe already has the per-SoC match data, which now records the core
count and DMA width.  Use it for the cores array allocation and the
device DMA mask instead of re-scanning the device tree for available core
nodes.

While at it, reject a device tree that declares more NPU core nodes than
the SoC has, so the fixed-size cores array can never be overrun.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h   |  2 ++
 drivers/accel/rocket/rocket_device.c | 16 +++++-----------
 drivers/accel/rocket/rocket_device.h |  3 ++-
 drivers/accel/rocket/rocket_drv.c    | 13 ++++++++++++-
 4 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f9939cf24..de71749db 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -16,9 +16,11 @@ struct rocket_core;
 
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
index db137e2ec..bad736a31 100644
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
@@ -27,19 +25,15 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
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
index c62d56701..b8983553a 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -23,7 +23,8 @@ struct rocket_device {
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 const struct rocket_soc_data *soc_data);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 306962f0c..62ca2b209 100644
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
 
@@ -199,6 +203,12 @@ static int rocket_probe(struct platform_device *pdev)
 
 	unsigned int core = rdev->num_cores;
 
+	if (core >= soc_data->num_cores) {
+		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
+			soc_data->num_cores);
+		return -EINVAL;
+	}
+
 	dev_set_drvdata(&pdev->dev, rdev);
 
 	rdev->cores[core].rdev = rdev;
@@ -243,6 +253,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct rocket_soc_data rk3588_soc_data = {
+	.num_cores = 3,
 	.dma_bits = 40,
 };
 
-- 
2.39.5


