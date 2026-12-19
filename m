Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C278E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 09:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F9yp0MoN;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=yhCewX3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=f/gM2j98OuuqcQmVkVmY+RL5GwYJ0zEc9fQib0hXtL8=; b=F9yp0MoNB6CjRXtgZv56mr7R77
	zK2E2QdP2J6leL2HjWs21sCbkFiirX5/fMNlmscF4t8Fo7v6FoOb0Y2nPxgY2tmz6U6Y9aVjQRZER
	ILH61hMdnxnPHq4p0rv7DSWA1Pd73NtH2+Idi53CFSRZGY4PE01lVLj8Y/0ayvDoFNQPoES5z1Wa5
	xeHW+W21FedMS2DkWv5dkHOelxi1fixb0814ZoRZuqwN04shEV8iY8e/SjUdGHfEm5jFD+1YD9pEE
	sn8vcCEh6ItmiBbluB9h+1Kh+OOYyOrMEcWZZOj8Y8c9bl1Ob/Qm+QqMHt5VDY7DVcNMaC5VjDbzT
	Uj1Ypujg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqeg-00000004UE4-2eBS;
	Sat, 19 Dec 2026 09:23:06 +0000
Received: from [113.46.200.221] (helo=canpmsgout06.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqeU-00000004U8s-12lK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 09:22:58 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=f/gM2j98OuuqcQmVkVmY+RL5GwYJ0zEc9fQib0hXtL8=;
	b=yhCewX3SdXV3ilB/9PTC6kuAioixComgek4QMC+vLR34/CmzHLFi7x1jag/EghNMVzFY4v54m
	4sLqlktq1wlb3hqoDkoU52oMp9fOUCSOxyrTm/xQZy70lPI7divR9ySsjz0ToFmiH53Z1JoxAzV
	y4FXPjTFU5MUVHju3euJVD8=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jrzXT4K66zRhRF;
	Sat, 19 Dec 2026 17:20:57 +0800 (CST)
Received: from dggpemr100011.china.huawei.com (unknown [7.185.36.127])
	by mail.maildlp.com (Postfix) with ESMTPS id 75EC14058C;
	Sat, 19 Dec 2026 17:22:32 +0800 (CST)
Received: from kwepemq100009.china.huawei.com (7.202.195.112) by
 dggpemr100011.china.huawei.com (7.185.36.127) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 17:22:32 +0800
Received: from huawei.com (10.50.163.32) by kwepemq100009.china.huawei.com
 (7.202.195.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sat, 19 Dec
 2026 17:22:31 +0800
From: Junjun Mo <mojunjun4@huawei.com>
To: <myungjoo.ham@samsung.com>, <kyungmin.park@samsung.com>,
	<cw00.choi@samsung.com>, <wangyushan12@huawei.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <linux-kernel@vger.kernel.org>,
	<linux-pm@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-perf-users@vger.kernel.org>
CC: <linuxarm@huawei.com>, <zhanjie9@hisilicon.com>,
	<prime.zeng@hisilicon.com>, <wanghuiqiang@huawei.com>, <xuwei5@huawei.com>,
	<zhangpengjie2@huawei.com>, <mojunjun4@huawei.com>
Subject: [PATCH 1/2] drivers/perf: hisi: Allow in-kernel users to look up the L3C PMU type
Date: Sat, 19 Dec 2026 17:22:29 +0800
Message-ID: <20261219092230.1730096-2-mojunjun4@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261219092230.1730096-1-mojunjun4@huawei.com>
References: <20261219092230.1730096-1-mojunjun4@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemq100009.china.huawei.com (7.202.195.112)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_012255_713263_78C517AB 
X-CRM114-Status: GOOD (  26.55  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jie Zhan <zhanjie9@hisilicon.com>

The HiSilicon uncore frequency scaling driver is going to estimate the
uncore load by counting L3C PMU events with in-kernel perf counters.
perf_event_create_kernel_counter() requires perf_event_attr::type, but
the type of a dynamic PMU is only known to its driver after
perf_pmu_register().

Similar to how arm_pmu exposes its PMUs to KVM via kvm_host_pmu_init(),
keep a list of HiSilicon uncore PMUs in the common hisi_uncore_pmu
module and provide hisi_uncore_pmu_get_type() for other drivers to find
the perf type of a PMU by its backing device.

Only the L3C PMU is added to the list for now as it is the only user.
Other HiSilicon uncore PMUs can opt in by calling
hisi_uncore_pmu_list_add() and hisi_uncore_pmu_list_del().

Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
Co-developed-by: Junjun Mo <mojunjun4@huawei.com>
Signed-off-by: Junjun Mo <mojunjun4@huawei.com>
---
 MAINTAINERS                                  |  1 +
 drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c |  6 +-
 drivers/perf/hisilicon/hisi_uncore_pmu.c     | 58 ++++++++++++++++++++
 drivers/perf/hisilicon/hisi_uncore_pmu.h     |  5 ++
 include/linux/perf/hisi_pmu.h                | 24 ++++++++
 5 files changed, 93 insertions(+), 1 deletion(-)
 create mode 100644 include/linux/perf/hisi_pmu.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..4a03ae29668a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12116,6 +12116,7 @@ W:	http://www.hisilicon.com
 F:	Documentation/admin-guide/perf/hisi-pcie-pmu.rst
 F:	Documentation/admin-guide/perf/hisi-pmu.rst
 F:	drivers/perf/hisilicon
+F:	include/linux/perf/hisi_pmu.h
 F:	tools/perf/pmu-events/arch/arm64/hisilicon/
 
 HISILICON PTT DRIVER
diff --git a/drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c b/drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c
index 167e369cf74c..f9a3352358ba 100644
--- a/drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c
+++ b/drivers/perf/hisilicon/hisi_uncore_l3c_pmu.c
@@ -859,15 +859,19 @@ static int hisi_l3c_pmu_probe(struct platform_device *pdev)
 		dev_err(l3c_pmu->dev, "L3C PMU register failed!\n");
 		cpuhp_state_remove_instance_nocalls(
 			hisi_l3c_pmu_cpuhp_state, &l3c_pmu->node);
+		return ret;
 	}
 
-	return ret;
+	hisi_uncore_pmu_list_add(l3c_pmu);
+
+	return 0;
 }
 
 static void hisi_l3c_pmu_remove(struct platform_device *pdev)
 {
 	struct hisi_pmu *l3c_pmu = platform_get_drvdata(pdev);
 
+	hisi_uncore_pmu_list_del(l3c_pmu);
 	perf_pmu_unregister(&l3c_pmu->pmu);
 	cpuhp_state_remove_instance_nocalls(hisi_l3c_pmu_cpuhp_state,
 					    &l3c_pmu->node);
diff --git a/drivers/perf/hisilicon/hisi_uncore_pmu.c b/drivers/perf/hisilicon/hisi_uncore_pmu.c
index 346c87594614..425a43b81c9c 100644
--- a/drivers/perf/hisilicon/hisi_uncore_pmu.c
+++ b/drivers/perf/hisilicon/hisi_uncore_pmu.c
@@ -11,9 +11,12 @@
 #include <linux/bitmap.h>
 #include <linux/bitops.h>
 #include <linux/bug.h>
+#include <linux/cleanup.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/interrupt.h>
+#include <linux/mutex.h>
+#include <linux/perf/hisi_pmu.h>
 #include <linux/property.h>
 
 #include <asm/cputype.h>
@@ -26,6 +29,10 @@
 enum cpuhp_state hisi_uncore_pmu_cpuhp_state;
 EXPORT_SYMBOL_NS_GPL(hisi_uncore_pmu_cpuhp_state, "HISI_PMU");
 
+/* Registered PMUs that in-kernel users can look up */
+static LIST_HEAD(hisi_pmu_list);
+static DEFINE_MUTEX(hisi_pmu_list_lock);
+
 /*
  * PMU event attributes
  */
@@ -643,5 +650,56 @@ static void __exit hisi_uncore_pmu_exit(void)
 }
 module_exit(hisi_uncore_pmu_exit);
 
+/**
+ * hisi_uncore_pmu_list_add - Expose a PMU to in-kernel users
+ * @hisi_pmu: the PMU, already registered with perf_pmu_register()
+ */
+void hisi_uncore_pmu_list_add(struct hisi_pmu *hisi_pmu)
+{
+	guard(mutex)(&hisi_pmu_list_lock);
+	list_add_tail(&hisi_pmu->entry, &hisi_pmu_list);
+}
+EXPORT_SYMBOL_NS_GPL(hisi_uncore_pmu_list_add, "HISI_PMU");
+
+/**
+ * hisi_uncore_pmu_list_del - Hide a PMU from in-kernel users
+ * @hisi_pmu: the PMU, to be unregistered with perf_pmu_unregister()
+ */
+void hisi_uncore_pmu_list_del(struct hisi_pmu *hisi_pmu)
+{
+	guard(mutex)(&hisi_pmu_list_lock);
+	list_del(&hisi_pmu->entry);
+}
+EXPORT_SYMBOL_NS_GPL(hisi_uncore_pmu_list_del, "HISI_PMU");
+
+/**
+ * hisi_uncore_pmu_get_type - Get the perf type of a HiSilicon uncore PMU
+ * @dev: the device backing the PMU, e.g. the L3C PMU platform device
+ *
+ * Allow in-kernel users to fill perf_event_attr::type for
+ * perf_event_create_kernel_counter(). Only PMUs whose driver has called
+ * hisi_uncore_pmu_list_add() can be found.
+ *
+ * The returned type is only a snapshot. The PMU may be unregistered right after
+ * the lookup and its type reused by another PMU. Once a counter has been
+ * created, it holds a reference on the PMU's module, so the PMU cannot be
+ * removed by unloading its driver until the counter is released.
+ *
+ * Return: the perf type of the PMU, or -ENODEV if no such PMU is registered.
+ */
+int hisi_uncore_pmu_get_type(struct device *dev)
+{
+	struct hisi_pmu *hisi_pmu;
+
+	guard(mutex)(&hisi_pmu_list_lock);
+	list_for_each_entry(hisi_pmu, &hisi_pmu_list, entry) {
+		if (hisi_pmu->dev == dev)
+			return hisi_pmu->pmu.type;
+	}
+
+	return -ENODEV;
+}
+EXPORT_SYMBOL_NS_GPL(hisi_uncore_pmu_get_type, "HISI_PMU");
+
 MODULE_DESCRIPTION("HiSilicon SoC uncore Performance Monitor driver framework");
 MODULE_LICENSE("GPL v2");
diff --git a/drivers/perf/hisilicon/hisi_uncore_pmu.h b/drivers/perf/hisilicon/hisi_uncore_pmu.h
index 1a9e73adf543..0abcccf0e917 100644
--- a/drivers/perf/hisilicon/hisi_uncore_pmu.h
+++ b/drivers/perf/hisilicon/hisi_uncore_pmu.h
@@ -15,6 +15,7 @@
 #include <linux/cpumask.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/list.h>
 #include <linux/module.h>
 #include <linux/perf_event.h>
 #include <linux/platform_device.h>
@@ -132,6 +133,8 @@ struct hisi_pmu {
 	int irq;
 	struct device *dev;
 	struct hlist_node node;
+	/* Entry in the list of PMUs exposed to in-kernel users */
+	struct list_head entry;
 	void __iomem *base;
 	int num_counters;
 	int counter_bits;
@@ -173,4 +176,6 @@ void hisi_uncore_pmu_init_topology(struct hisi_pmu *hisi_pmu, struct device *dev
 void hisi_pmu_init(struct hisi_pmu *hisi_pmu, struct module *module);
 
 extern enum cpuhp_state hisi_uncore_pmu_cpuhp_state;
+void hisi_uncore_pmu_list_add(struct hisi_pmu *hisi_pmu);
+void hisi_uncore_pmu_list_del(struct hisi_pmu *hisi_pmu);
 #endif /* __HISI_UNCORE_PMU_H__ */
diff --git a/include/linux/perf/hisi_pmu.h b/include/linux/perf/hisi_pmu.h
new file mode 100644
index 000000000000..7d71c7a0e8de
--- /dev/null
+++ b/include/linux/perf/hisi_pmu.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * HiSilicon SoC uncore PMU interface for in-kernel users
+ *
+ * Copyright (c) 2026 HiSilicon Limited.
+ */
+
+#ifndef __LINUX_PERF_HISI_PMU_H
+#define __LINUX_PERF_HISI_PMU_H
+
+#include <linux/errno.h>
+
+struct device;
+
+#if IS_ENABLED(CONFIG_HISI_PMU)
+int hisi_uncore_pmu_get_type(struct device *dev);
+#else
+static inline int hisi_uncore_pmu_get_type(struct device *dev)
+{
+	return -ENODEV;
+}
+#endif
+
+#endif /* __LINUX_PERF_HISI_PMU_H */
-- 
2.33.0


