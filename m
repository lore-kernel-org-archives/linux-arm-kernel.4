Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE61A606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCEZsnBf;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fAQBKKPU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=; b=hCEZsnBf0wht2lFM1YAEumoa/L
	DxNqLoeDCHYYVya4b5yWil8jEXQY+/522EiuIx4H9sqmQhUfLapfien0UwgIMA3ko/JN+LaIaTZCG
	AmVNefH1fyNKYBsdeOYHHqXg0+CjoYaO5z340gUXy4v7vSQGeQz79W1CFJS5jzeNUux4XvZ8YHoSC
	zXANly7b8Vuds/wqBNxWQmXdXkiP27jc2gL7nWLLKIP6y9RRHecWwVjtJthmSZfjftrHsR3R7SHJc
	Gf3fPrS7ux58+CT242rHOOZizRw90s4hJ/LCGKYbDIv9hGTh7Fz2NRED9SOcwVAGHkqbS+yZmb3e6
	na2Z+4aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63e-00000001lgd-3U38;
	Fri, 11 Dec 2026 19:13:30 +0000
Received: from mail-pg1-x548.google.com ([2607:f8b0:4864:20::548])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc63Y-00000001lZa-15di
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:13:25 +0000
Received: by mail-pg1-x548.google.com with SMTP id 41be03b00d2f7-ce16011b004so850265a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016402; x=1797621202; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=;
        b=fAQBKKPUIdpWcLpCUUrJZnr/hJlRvwKCpXJa0F9VoMHLr1j+l/vYzotLSfdqAl0ip1
         InoSC00xlbxaJ6ImtmZq2VZNOK2NIs35OXLg0HlLZ4MaFyeOUdxq7mTysylEIieqlbkk
         MZ9Suyucb3bRphdTPMmtit5zBSu0GDD/K4fYrCCvBNloQrxNKysmhMN1YJBeteY5INMQ
         kGOGc5yerhQxkIa3Cz2NYm4obA40/TBX8/B9DXIhtWIP5Nw7DXg6c5l/MUjoBh0+dV10
         AcKOpNnzNyENBNpFg5R2jAbKzB/TA2ORFBRmpzsKSkeq1X4GEAlXDdD2EyCCun/rmIRh
         yvXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016402; x=1797621202;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLOE/GaQCwlGIk5jE6ZnJit68UcIS1WRT3/cDvU1KKE=;
        b=YshO2di5tpN0dBCh32I/9GdugNVw+G2qmJYAHAcWSL4n5xYJsJUfCNKkNQBmYBovHd
         yykbCenPvUHdgPgR3wY3WKskl8nQ3sDspT35EG2e68/1OV1+l2uwHPHLfn84u4TMWqJ2
         dV/oOKdy7GPg9MLlcfeK5avskIxaWAncHrBJrksxndYOFOBJEYqS7bMZ+yrnLYocGx7O
         lcNGp5LW6vs6RP5xJj2924glXw+XlqHpTJ2CHqIl6y8kbeoIb0POvGpyQxxi/8vJUAvr
         vv1AyW3tVW1cZ7d4P5Y9HqdoSeAHD+i1nlGA45qfHeChHOmZ4bFvC0GZv8xgEpWsSF03
         GrgA==
X-Forwarded-Encrypted: i=1; AL+hErGXhdn6ZKClwld/zYknSsYW7hnXFx1Kq3sMJMDjjpP6hQ1bOkennN/0z/uYxeJ0vXuQC+pJQZMQDn4cY/e4Hiw6@lists.infradead.org
X-Gm-Message-State: APuU4Z+T4cVAGpT35x7AWTGv8eNCK+Rqk9eS48tSAepLa8xAz4vCJ3/w
	ZNsZdEZFUOPiiDH8LD+TqVXSrNGsyspZmycJ12jcYLTPucYhOgMUqcCZyECqNwTSJe4WBWyli49
	s+HDxXxSdc7xTZ84mKGg3Hg==
X-Received: from pgoc8-n2.prod.google.com ([2002:a05:6a02:8c08:20b0:ce1:6784:106e])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:1609:b0:3e2:4845:799a with SMTP id adf61e73a8af0-41fa93fc3edmr1867554637.37.1797016401618;
 Fri, 11 Dec 2026 11:13:21 -0800 (PST)
Date: Fri, 11 Dec 2026 19:13:16 +0000
In-Reply-To: <20261211191316.1122535-1-ericchancf@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191316.1122535-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211191316.1122535-3-ericchancf@google.com>
Subject: [PATCH 2/2] coresight: tmc: Add support for Embedded Trace Streamer (ETS)
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
	Leo Yan <leo.yan@arm.com>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_111324_320596_26511AE1 
X-CRM114-Status: GOOD (  30.51  )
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
- Add ETS enable/disable hardware operations in coresight-tmc-ets.c and
  stop active ETS streams in tmc_shutdown().

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 .../testing/sysfs-bus-coresight-devices-tmc   |   3 +-
 drivers/hwtracing/coresight/Makefile          |   2 +-
 .../hwtracing/coresight/coresight-tmc-core.c  |  41 ++++-
 .../hwtracing/coresight/coresight-tmc-ets.c   | 157 ++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h   |   4 +
 5 files changed, 199 insertions(+), 8 deletions(-)
 create mode 100644 drivers/hwtracing/coresight/coresight-tmc-ets.c

diff --git a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
index 55e298b9c4a4..9b836877ebf6 100644
--- a/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
+++ b/Documentation/ABI/testing/sysfs-bus-coresight-devices-tmc
@@ -90,7 +90,8 @@ KernelVersion:	4.19
 Contact:	Mathieu Poirier <mathieu.poirier@linaro.org>
 Description:	(RW) Size of the trace buffer for TMC-ETR when used in SYSFS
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
index 2e67e4a6d963..f46705c07f9c 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -293,9 +293,9 @@ static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size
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
@@ -565,10 +565,20 @@ static struct attribute *coresight_tmc_attrs[] = {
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
@@ -587,6 +597,12 @@ static const struct attribute_group *coresight_etr_groups[] = {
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
@@ -784,8 +800,6 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (ret)
 		return ret;
 
-	ret = -ENOMEM;
-
 	/* Validity for the resource is already checked by the AMBA core */
 	base = devm_ioremap_resource(dev, res);
 	if (IS_ERR(base)) {
@@ -808,7 +822,8 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR) {
 		drvdata->size = tmc_etr_get_default_buffer_size(dev);
 		drvdata->max_burst_size = tmc_etr_get_max_burst_size(dev);
-	} else {
+	} else if (drvdata->config_type == TMC_CONFIG_TYPE_ETB ||
+		   drvdata->config_type == TMC_CONFIG_TYPE_ETF) {
 		drvdata->size = readl_relaxed(drvdata->base + TMC_RSZ) * 4;
 	}
 
@@ -844,6 +859,13 @@ static int __tmc_probe(struct device *dev, struct resource *res)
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
@@ -871,6 +893,10 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		goto out;
 	}
 
+	/* ETS has no readable memory buffer, so skip miscdev registration */
+	if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		goto out;
+
 	drvdata->miscdev.name = desc.name;
 	drvdata->miscdev.minor = MISC_DYNAMIC_MINOR;
 	drvdata->miscdev.fops = &tmc_fops;
@@ -910,6 +936,8 @@ static void tmc_shutdown(struct amba_device *adev)
 
 	if (drvdata->config_type == TMC_CONFIG_TYPE_ETR)
 		tmc_etr_disable_hw(drvdata);
+	else if (drvdata->config_type == TMC_CONFIG_TYPE_ETS)
+		tmc_ets_disable_hw(drvdata);
 
 	/*
 	 * We do not care about coresight unregister here unlike remove
@@ -929,7 +957,8 @@ static void __tmc_remove(struct device *dev)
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
index 000000000000..8467fdb8f8cb
--- /dev/null
+++ b/drivers/hwtracing/coresight/coresight-tmc-ets.c
@@ -0,0 +1,157 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Google LLC
+ * Author: Eric Chan <ericchancf@google.com>
+ */
+
+#include <linux/coresight.h>
+#include <linux/device.h>
+#include <linux/io.h>
+#include <linux/spinlock.h>
+#include <linux/types.h>
+
+#include "coresight-priv.h"
+#include "coresight-tmc.h"
+
+static int __tmc_ets_enable_hw(struct tmc_drvdata *drvdata)
+{
+	int rc = 0;
+	u32 ffcr;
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
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
+		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
+	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
+	tmc_enable_hw(drvdata);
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
+	int ret = 0;
+	unsigned long flags;
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+
+	/*
+	 * In sysFS mode we can have multiple writers per sink. Since this
+	 * sink is already enabled, the HW need not be touched.
+	 */
+	if (coresight_get_mode(csdev) == CS_MODE_SYSFS) {
+		csdev->refcnt++;
+		goto out;
+	}
+
+	ret = tmc_ets_enable_hw(drvdata);
+	if (!ret) {
+		coresight_set_mode(csdev, CS_MODE_SYSFS);
+		csdev->refcnt++;
+	}
+out:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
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
+	unsigned long flags;
+	struct tmc_drvdata *drvdata = dev_get_drvdata(csdev->dev.parent);
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+
+	csdev->refcnt--;
+	if (csdev->refcnt) {
+		raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+		return -EBUSY;
+	}
+
+	/* Complain if we (somehow) got out of sync */
+	WARN_ON_ONCE(coresight_get_mode(csdev) == CS_MODE_DISABLED);
+	tmc_ets_disable_hw(drvdata);
+	coresight_set_mode(csdev, CS_MODE_DISABLED);
+
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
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
index 319a354ede9f..795efaff5251 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -105,6 +105,7 @@ enum tmc_config_type {
 	TMC_CONFIG_TYPE_ETB,
 	TMC_CONFIG_TYPE_ETR,
 	TMC_CONFIG_TYPE_ETF,
+	TMC_CONFIG_TYPE_ETS,
 };
 
 enum tmc_mode {
@@ -342,6 +343,9 @@ extern const struct coresight_ops tmc_etr_cs_ops;
 ssize_t tmc_etr_get_sysfs_trace(struct tmc_drvdata *drvdata,
 				loff_t pos, size_t len, char **bufpp);
 
+/* ETS functions */
+void tmc_ets_disable_hw(struct tmc_drvdata *drvdata);
+extern const struct coresight_ops tmc_ets_cs_ops;
 
 #define TMC_REG_PAIR(name, lo_off, hi_off)				\
 static inline u64							\
-- 
2.56.1.987.g2ec0ab4260-goog


