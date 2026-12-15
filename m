Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4544C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 13:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0f6ABWnG;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PLgRfjFo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wovcZc8Xg1ORay083xlZGy+K6jcC1nxMm25zf7PRfD0=; b=0f6ABWnGrr9I5vhNaji5D0cdaz
	f7wxFZSgh0Lqv/N4RkeYkoPnS/9hBTbwosTZXt/PbwcjcVLHlDPGSlBin+ZFzakF+r3vJ8aumcz1k
	SpXxvJF9N0vA127IkkgUe7JF/RB1ETQvhCuYQTbl7a8+MjiS+mK+oQkPZYlpMjJ/5cmLcBKN6GyPo
	nI4ImhKZsYUF1k8nU4u4zrc3QHG2u8TzxNt6iAHdkQJ4ic/bt1A0n7IWwUGkIVLWjRElfJxB8pGnS
	1v2CQKbDc7Sfuufxb6yMbuzmp5YrnjKyXiMio3xdR/LJ4m67UEs+J5K+JW8xUL4CuftZO6kaNovyM
	+2NqZGMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUP-0000000Ac8u-02P4;
	Tue, 15 Dec 2026 13:22:45 +0000
Received: from mail-pl1-x648.google.com ([2607:f8b0:4864:20::648])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdSUL-0000000Ac6H-4A1j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 13:22:43 +0000
Received: by mail-pl1-x648.google.com with SMTP id d9443c01a7336-2f3fd180b58so12657135ad.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 05:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340960; x=1797945760; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wovcZc8Xg1ORay083xlZGy+K6jcC1nxMm25zf7PRfD0=;
        b=PLgRfjFoxlsBy0FhtekT8L0oPJMjMhwQ63I6KV/juo1pERkMeySxJagqYD9Vl5SUyI
         zFbOlLvcoP0RyECQNPi2qkFGpx3wOiPPbLVdRRZwIhIIa+WbkW8AtbFbgsKC6Q9q3SP9
         Y+AmrXmWoV70Fp0nnUgeu5KWPAAdK79CDdJqgGDHaDGiuT/aha0dd+5yWI1LPa3ZUlfM
         DbWhXk7Zh3r91eztZjsbEFgVfevUdyeVfz6SXVooCASXyrN7nRmNrGBYKxeNx/GVDRQv
         Nvjbz64y/9vtVYKM1MQqNR7tI0b6R+cPLe1nVMhm0yCLnHMgIX76D0iZkQ3ax3fWbV4Z
         fz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340960; x=1797945760;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wovcZc8Xg1ORay083xlZGy+K6jcC1nxMm25zf7PRfD0=;
        b=l0PqBb2WyLj1dXUiEAoXCK1D79kaSwopyFhS9Jz+fgcemOkKdHN7zUy3o8sPpYI1Ox
         PdBM12XXpg3n1OhqLCQg4IVaE6qcjU+K08jFNiPEQb9MtPxGc8UK3Btu2xINBHSxa4Kx
         LL/LrMvCvOJhFNmfAbsPxetKBCm6G13F26T6xAW1lA6dxtMZ8IS2aiIq5Nuwpdof0gE+
         JTO+qHudr1k8CKX3GZ1+ivCiUX/foDUrSEUl7AayXJ50GYiQIv1UsEA8ypGSgFUKncc5
         SUDhKY6Fop9VY5Fd77eVgGMf3IRT0/tIoWtrDnY1crW4W6dsJriWvoOpgy1+Jtgwzp1l
         CQyg==
X-Forwarded-Encrypted: i=1; AL+hErEUKTsJpeuKPxFXLmWzXNC0BO3JQPxcXy/SaFjRwSBrz6ogZbrWpJF0cIB7LhCH3XvEByHqhRGsnXGGQcyuoOSG@lists.infradead.org
X-Gm-Message-State: AB4q+uFa24xUcY3II8Z097DibcUcJdnmVtDLOCsmKV6oJAOJPipBIvtJ
	DpaNlj4DfT8Ts8HaLHVBUKXHDf7WsHl+4hFa3P105iprXdodnGUI4jXqi7Y2Iseb2pXf+hWfN70
	2cULqm2SAH2HflaFou/ADbg==
X-Received: from plbkd16.prod.google.com ([2002:a17:903:13d0:b0:2f1:6daa:948f])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:32c9:b0:2ef:e1a8:ef1f with SMTP id d9443c01a7336-2f4a91f598amr85564365ad.5.1797340959846;
 Tue, 15 Dec 2026 05:22:39 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:33 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-4-ericchancf@google.com>
Subject: [PATCH v2 3/3] coresight: tmc: Add support for Embedded Trace
 Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_052242_046856_D126CA85 
X-CRM114-Status: GOOD (  30.28  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-28.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the Embedded Trace Streamer (ETS) configuration of the
CoreSight Trace Memory Controller (TMC), identified by DEVID[7:6] = 0b11.

Unlike ETB, ETF, and ETR, ETS has no internal SRAM or system memory
buffer; it formats incoming ATB trace data and streams it directly to an
external output port (for example, a USB trace bridge). Currently
__tmc_probe() rejects ETS devices with -EINVAL.

Register ETS as a CORESIGHT_DEV_SUBTYPE_SINK_PORT sink supporting sysfs
mode:
- Expose trigger_cntr and stop_on_flush via coresight_ets_groups,
  omitting buffer_size.
- Skip misc character device registration and RSZ reads because ETS has
  no readable memory buffer.
- Remove the stale ret = -ENOMEM initialization in __tmc_probe() so the
  no-miscdev path returns 0 on success.
- Add ETS enable/disable hardware operations in coresight-tmc-ets.c
  using tmc_enable_hw_sink(), and stop active ETS streams in
  tmc_shutdown().

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../testing/sysfs-bus-coresight-devices-tmc   |   5 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  49 ++++--
 .../hwtracing/coresight/coresight-tmc-ets.c   | 141 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   5 +
 5 files changed, 187 insertions(+), 15 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
index 55e298b9c4a4..4b7965a8e04a 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
@@ -88,9 +88,10 @@ What:		/sys/bus/coresight/devices/<memory_map>.tmc/buffer_size
 Date:		December 2018
 KernelVersion:	4.19
 Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
-Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
+Description:	(RW) Size of the trace buffer for TMC when used in SYSFS
 		mode. Writable only for TMC-ETR configurations. The value
-		should be aligned to the kernel pagesize.
+		should be aligned to the kernel pagesize. Not available
+		for TMC-ETS configurations.
 
 What:		/sys/bus/coresight/devices/<memory_map>.tmc/buf_modes_available
 Date:		August 2023
diff --git a/drivers/hwtracing/coresight/Makefile b/drivers/hwtracing/coresight/Makefile
index ab16d06783a5..753f55e0bfc2 100644
--- a/drivers/hwtracing/coresight/Makefile
+++ b/drivers/hwtracing/coresight/Makefile
@@ -31,7 +31,7 @@ coresight-y := coresight-core.o  coresight-etm-perf.o coresight-platform.o \
 		coresight-syscfg-configfs.o coresight-trace-id.o
 obj-$(CONFIG_CORESIGHT_LINK_AND_SINK_TMC) += coresight-tmc.o
 coresight-tmc-y := coresight-tmc-core.o coresight-tmc-etf.o \
-		      coresight-tmc-etr.o
+		      coresight-tmc-etr.o coresight-tmc-ets.o
 obj-$(CONFIG_CORESIGHT_SINK_TPIU) += coresight-tpiu.o
 obj-$(CONFIG_CORESIGHT_SINK_ETBV10) += coresight-etb10.o
 obj-$(CONFIG_CORESIGHT_LINKS_AND_SINKS) += coresight-funnel.o \
diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 585a0aaffa9a..c6c281d2db3e 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -307,9 +307,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
 		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
 	case TMC_CONFIG_TYPE_ETR:
 		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
+	default:
+		return -EINVAL;
 	}
-
-	return -EINVAL;
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -579,10 +579,20 @@ static struct attribute *coresight_tmc_attrs[] = {
 	NULL,
 };
 
+static struct attribute *coresight_tmc_ets_attrs[] = {
+	&dev_attr_trigger_cntr.attr,
+	&dev_attr_stop_on_flush.attr,
+	NULL,
+};
+
 static const struct attribute_group coresight_tmc_group = {
 	.attrs = coresight_tmc_attrs,
 };
 
+static const struct attribute_group coresight_tmc_ets_group = {
+	.attrs = coresight_tmc_ets_attrs,
+};
+
 static const struct attribute_group coresight_tmc_mgmt_group = {
 	.attrs = coresight_tmc_mgmt_attrs,
 	.name = "mgmt",
@@ -601,6 +611,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
 	NULL,
 };
 
+static const struct attribute_group *coresight_ets_groups[] = {
+	&coresight_tmc_ets_group,
+	&coresight_tmc_mgmt_group,
+	NULL,
+};
+
 static bool tmc_etr_can_use_sg(struct device *dev)
 {
 	int ret;
@@ -798,8 +814,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
-	ret = -ENOMEM;
-
 	/* Validity for the resource is already checked by the AMBA core */
 	base = devm_ioremap_resource(dev, res);
 	if (IS_ERR(base)) {
@@ -819,19 +833,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	drvdata->pid = -1;
 	drvdata->etr_mode = ETR_MODE_AUTO;
 
-	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
-		drvdata->size = tmc_etr_get_default_buffer_size(dev);
-		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
-		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
-	}
-
 	tmc_get_reserved_region(dev);
 
 	desc.dev = dev;
 
 	switch (drvdata->config_type) {
 	case TMC_CONFIG_TYPE_ETB:
+		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
 		desc.groups = coresight_etf_groups;
 		desc.type = CORESIGHT_DEV_TYPE_SINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
@@ -839,6 +847,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		dev_list = "tmc_etb";
 		break;
 	case TMC_CONFIG_TYPE_ETR:
+		drvdata->size = tmc_etr_get_default_buffer_size(dev);
+		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
 		desc.groups = coresight_etr_groups;
 		desc.type = CORESIGHT_DEV_TYPE_SINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM;
@@ -851,6 +861,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		dev_list = "tmc_etr";
 		break;
 	case TMC_CONFIG_TYPE_ETF:
+		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
 		desc.groups = coresight_etf_groups;
 		desc.type = CORESIGHT_DEV_TYPE_LINKSINK;
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
@@ -858,6 +869,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
 		break;
+	case TMC_CONFIG_TYPE_ETS:
+		desc.groups = coresight_ets_groups;
+		desc.type = CORESIGHT_DEV_TYPE_SINK;
+		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_PORT;
+		desc.ops = &tmc_ets_cs_ops;
+		dev_list = "tmc_ets";
+		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
 		ret = -EINVAL;
@@ -885,6 +903,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		goto out;
 	}
 
+	/* ETS has no readable memory buffer, so skip miscdev registration */
+	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		goto out;
+
 	drvdata->miscdev.name = desc.name;
 	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
 	drvdata->miscdev.fops = &tmc_fops;
@@ -924,6 +946,8 @@ static void tmc_shutdown(struct amba_device *adev)
 
 	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
 		tmc_etr_disable_hw(drvdata);
+	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		tmc_ets_disable_hw(drvdata);
 
 	/*
 	 * We do not care about coresight unregister here unlike remove
@@ -943,7 +967,8 @@ static void __tmc_remove(struct device *dev)
 	 * etb fops in this case, device is there until last file
 	 * handler to this device is closed.
 	 */
-	misc_deregister(&drvdata->miscdev);
+	if (drvdata->miscdev.fops)
+		misc_deregister(&drvdata->miscdev);
 	if (drvdata->crashdev.fops)
 		misc_deregister(&drvdata->crashdev);
 	coresight_unregister(drvdata->csdev);
diff --git a/drivers/hwtracing/coresight/coresight-tmc-ets.c b/drivers/hwtracing/coresight/coresight-tmc-ets.c
new file mode 100644
index 000000000000..40d5f493e4d0
--- /dev/null
+++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
@@ -0,0 +1,141 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Google LLC
+ * Author: Eric Chan <ericchancf@google.com>
+ */
+
+#include <linux/cleanup.h>
+#include <linux/coresight.h>
+#include <linux/device.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include "coresight-priv.h"
+#include "coresight-tmc.h"
+
+static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
+{
+	int rc = 0;
+
+	CS_UNLOCK(drvdata->base);
+
+	/* Wait for TMCSReady bit to be set */
+	rc = tmc_wait_for_tmcready(drvdata);
+	if (rc) {
+		dev_err(&drvdata->csdev->dev,
+			"Failed to enable: TMC not ready\n");
+		CS_LOCK(drvdata->base);
+		return rc;
+	}
+
+	tmc_enable_hw_sink(drvdata);
+
+	CS_LOCK(drvdata->base);
+	return rc;
+}
+
+static int tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
+{
+	int rc = coresight_claim_device(drvdata->csdev);
+
+	if (rc)
+		return rc;
+
+	rc = __tmc_ets_enable_hw(drvdata);
+	if (rc)
+		coresight_disclaim_device(drvdata->csdev);
+
+	return rc;
+}
+
+static void __tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
+{
+	CS_UNLOCK(drvdata->base);
+
+	tmc_flush_and_stop(drvdata);
+
+	tmc_disable_hw(drvdata);
+
+	CS_LOCK(drvdata->base);
+}
+
+void tmc_ets_disable_hw(struct tmc_drvdata *drvdata)
+{
+	__tmc_ets_disable_hw(drvdata);
+	coresight_disclaim_device(drvdata->csdev);
+}
+
+static int tmc_enable_ets_sink_sysfs(struct coresight_device *csdev)
+{
+	int ret;
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
+
+	/*
+	 * In sysFS mode we can have multiple writers per sink. Since this
+	 * sink is already enabled, the HW need not be touched.
+	 */
+	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
+		csdev->refcnt++;
+		return 0;
+	}
+
+	ret = tmc_ets_enable_hw(drvdata);
+	if (!ret) {
+		coresight_set_mode(csdev, CS_MODE_SYSFS);
+		csdev->refcnt++;
+	}
+
+	return ret;
+}
+
+static int tmc_enable_ets_sink(struct coresight_device *csdev,
+			       enum cs_mode mode,
+			       struct coresight_path *path)
+{
+	int ret;
+
+	switch (mode) {
+	case CS_MODE_SYSFS:
+		ret = tmc_enable_ets_sink_sysfs(csdev);
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	if (ret)
+		return ret;
+
+	dev_dbg(&csdev->dev, "TMC-ETS enabled\n");
+	return 0;
+}
+
+static int tmc_disable_ets_sink(struct coresight_device *csdev)
+{
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock) {
+		csdev->refcnt--;
+		if (csdev->refcnt)
+			return -EBUSY;
+
+		/* Complain if we (somehow) got out of sync */
+		WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
+		tmc_ets_disable_hw(drvdata);
+		coresight_set_mode(csdev, CS_MODE_DISABLED);
+	}
+
+	dev_dbg(&csdev->dev, "TMC-ETS disabled\n");
+	return 0;
+}
+
+static const struct coresight_ops_sink tmc_ets_sink_ops = {
+	.enable		= tmc_enable_ets_sink,
+	.disable	= tmc_disable_ets_sink,
+};
+
+const struct coresight_ops tmc_ets_cs_ops = {
+	.sink_ops	= &tmc_ets_sink_ops,
+};
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 1dfed64c92a6..3d62d0d8d326 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -105,6 +105,7 @@ enum tmc_config_type {
 	TMC_CONFIG_TYPE_ETB,
 	TMC_CONFIG_TYPE_ETR,
 	TMC_CONFIG_TYPE_ETF,
+	TMC_CONFIG_TYPE_ETS,
 };
 
 enum tmc_mode {
@@ -343,6 +344,10 @@ extern const struct coresight_ops tmc_etr_cs_ops;
 ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
 				loff_t pos, size_t len, char **bufpp);
 
+/* ETS functions */
+void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
+extern const struct coresight_ops tmc_ets_cs_ops;
+
 
 #define TMC_REG_PAIR(name, lo_off, hi_off)				\
 static inline u64							\
-- 
2.56.1.987.g2ec0ab4260-goog


