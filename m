Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A99606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4AB+Haf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hplWJHUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qZ47WqS94wpuZBbVLVBiFmTdp2Spr/NkJFqV4lKSjHM=; b=D4AB+HafZkfdtV
	QWUvt9PLfen4k2jc4I30/kY43Cwm70jhhyENM8tI0OjlNCuapuG2zgrw2PxptAyCgEM4MMZa+KlGC
	u5USFM3C0oRpZBOhHR6BSOkhjCKWe7iLmLygYbq1E18vZqGTn4H8JZOIe7bRUFg6y2vKB7piynR8P
	m4i8rWrKoySrfBbeiE9cDUF7u+0GalJwX1P8IBKM4qHCMZGwbUZH23+/rMBABCTfOGjgLZxF4Y5IW
	wzcQVzn4VWpncleZhV0xM7RwWQZzcL5VC3XWB8827R8REcrab8VYOnBE4xQp4Pns/j+7bIwxSebbk
	4GAuOJ8JtLzigr2NeaSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWz-0000000DWlq-3Fgj;
	Wed, 23 Dec 2026 13:37:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWn-0000000DWg4-2EYE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:14 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0AC18152B;
	Wed, 23 Dec 2026 05:37:10 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D3BF73F85F;
	Wed, 23 Dec 2026 05:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033032; bh=C+BWppngxRGc3NkLGhLM9EdsODLY9v+DDDX6cT0KcO8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hplWJHUozoJraHKlLSFxLBmMFJu2rEGgAm1LSt99VRhggLYcCzCqtWB6v3rl4P/Zo
	 RTCYvI3tu/65Qfk2fxeZScSCbhKENidwgWpZoWEZxLLQivIMgC/8La0Gyy6gwbKytU
	 JUGDHGS2UiqDAwGTmPN3d4c7Jn0QFrzqymf7mGaA=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:48 +0000
Subject: [PATCH v4 04/20] coresight: trbe: Clear buffer status on CPU
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-4-584bcc1bd974@arm.com>
References: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
In-Reply-To: <20261223-trbe_enable_disable_irq_handle_refactor-v4-0-584bcc1bd974@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=4538;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=C+BWppngxRGc3NkLGhLM9EdsODLY9v+DDDX6cT0KcO8=;
 b=bDi9SttjgQrD5etXnhABP7p80PGOHVgzb4jyutpuYaQS/wApr4rOekauknPGYiIwtPHG4/gt/
 BhF0ixM/CzzDaQxTc3unGrAnLM9Sg2ZA9Q1zh7zt6PhisXS5cRqT/dy
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053713_684782_A6DDBDE0 
X-CRM114-Status: GOOD (  16.44  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Returning from CPU powerdown involves a Cold reset, which leaves
TRBSR_EL1.IRQ architecturally UNKNOWN.

Without an active trace path, CoreSight skips restoring the TRBE
registers. If TRBSR_EL1.IRQ is set, the CPU can take a spurious
interrupt when local interrupts are unmasked.

Add a pm_reset() callback for the per-CPU sink and use it to clear
TRBSR_EL1 on CPU_PM_EXIT, even when no trace path is active. Run it
before restoring the path so that arm_trbe_restore() reinstates any
pending interrupt saved before powerdown.

Serialize the callback with updates to the per-CPU sink pointer and
clear the pointer before unregistering the sink.

Fixes: da06d6eb523b ("coresight: trbe: Save and restore state across CPU low power state")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-core.c | 15 +++++++++++++++
 drivers/hwtracing/coresight/coresight-trbe.c | 13 ++++++++++++-
 include/linux/coresight.h                    |  1 +
 3 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783fb0b499f4d9ad0c635725ed20f4d..5629e9731f26b762a2d3f77380a2f570d2febe7a 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -95,6 +95,7 @@ EXPORT_SYMBOL_GPL(coresight_remove_cti_ops);
 
 void coresight_set_percpu_sink(int cpu, struct coresight_device *csdev)
 {
+	guard(raw_spinlock_irqsave)(&coresight_dev_lock);
 	per_cpu(csdev_sink, cpu) = csdev;
 }
 EXPORT_SYMBOL_GPL(coresight_set_percpu_sink);
@@ -2004,6 +2005,17 @@ static void coresight_pm_restore(struct coresight_path *path)
 	this_cpu_write(percpu_pm_failed, true);
 }
 
+static void coresight_pm_reset(void)
+{
+	struct coresight_device *csdev;
+
+	guard(raw_spinlock)(&coresight_dev_lock);
+
+	csdev = this_cpu_read(csdev_sink);
+	if (csdev && coresight_ops(csdev)->pm_reset)
+		coresight_ops(csdev)->pm_reset(csdev);
+}
+
 static int coresight_cpu_pm_notify(struct notifier_block *nb, unsigned long cmd,
 				   void *v)
 {
@@ -2011,6 +2023,9 @@ static int coresight_cpu_pm_notify(struct notifier_block *nb, unsigned long cmd,
 		coresight_cpu_get_active_path(CS_MODE_SYSFS | CS_MODE_PERF);
 	int ret;
 
+	if (cmd == CPU_PM_EXIT)
+		coresight_pm_reset();
+
 	ret = coresight_pm_is_needed(path);
 	if (ret <= 0)
 		return ret ? NOTIFY_BAD : NOTIFY_DONE;
diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 088ee15bfa4cc5dd938bba908ac28c69badc5ded..969860c06faa180750839a473b1af321f23620a1 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1217,6 +1217,16 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	return IRQ_HANDLED;
 }
 
+static void arm_trbe_pm_reset(__maybe_unused struct coresight_device *csdev)
+{
+	/*
+	 * TRBSR_EL1 status fields are architecturally UNKNOWN after
+	 * a Cold reset.
+	 */
+	write_sysreg_s(0, SYS_TRBSR_EL1);
+	isb();
+}
+
 static int arm_trbe_save(struct coresight_device *csdev)
 {
 	struct trbe_cpudata *cpudata = dev_get_drvdata(&csdev->dev);
@@ -1266,6 +1276,7 @@ static const struct coresight_ops_sink arm_trbe_sink_ops = {
 };
 
 static const struct coresight_ops arm_trbe_cs_ops = {
+	.pm_reset		= arm_trbe_pm_reset,
 	.pm_save_disable	= arm_trbe_save,
 	.pm_restore_enable	= arm_trbe_restore,
 	.sink_ops		= &arm_trbe_sink_ops,
@@ -1449,8 +1460,8 @@ static void arm_trbe_remove_coresight_cpu(struct trbe_drvdata *drvdata, int cpu)
 	struct coresight_device *trbe_csdev = coresight_get_percpu_sink(cpu);
 
 	if (trbe_csdev) {
-		coresight_unregister(trbe_csdev);
 		coresight_set_percpu_sink(cpu, NULL);
+		coresight_unregister(trbe_csdev);
 	}
 }
 
diff --git a/include/linux/coresight.h b/include/linux/coresight.h
index 50ad4a7c3ac10e192e4fe03c7740bea7624077de..d0a8ca3f80356a5795d16d4a1d9462c69cd1c53f 100644
--- a/include/linux/coresight.h
+++ b/include/linux/coresight.h
@@ -444,6 +444,7 @@ struct coresight_ops_panic {
 struct coresight_ops {
 	int (*trace_id)(struct coresight_device *csdev, enum cs_mode mode,
 			struct coresight_device *sink);
+	void (*pm_reset)(struct coresight_device *csdev);
 	int (*pm_save_disable)(struct coresight_device *csdev);
 	void (*pm_restore_enable)(struct coresight_device *csdev);
 	const struct coresight_ops_sink *sink_ops;

-- 
2.34.1


