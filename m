Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC52E606B7CB
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnV8FYfC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G0c9oOTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ju+NezVXs7z49SwW5KLWVFLIjxcttdfS+ez+U+up5gg=; b=cnV8FYfCkxAIuS
	PRCZR445f9haBvH7089SXak9EaPkrP5Wlo02ccOcwKSYclxDsN39LoVnRp5oJUoJncColTmq8ApWh
	YaegbNNGSgKotKnagFVy5o/ni5AaKnN8OjbChiRfHfe3wS7m5rLo40zOZ5h07a/vCm8T7h1rwgZ6H
	VTZ7jryTjJ/IXiH/1+XdwRjcAX0nZMbXaGgMztnZZvvQUts0oQYWrJs4mwWtdmgLFpTJtpwwZMHBA
	lpjkt83DhlAJVdsy7VElbvHSnR6EyQqJzcfH8os3T9r/vy52sjSKhGy+rnm4ppgKJqNnrwBGtjwpy
	nryezosGeOkzZsFS0mUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDxs-0000000HILj-07W9;
	Thu, 17 Dec 2026 16:04:20 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDxA-0000000HHi8-1a48
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:03:37 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6ECBB143D;
	Thu, 17 Dec 2026 08:03:32 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 489643F628;
	Thu, 17 Dec 2026 08:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523415; bh=b/25j4p/xHVP+bxUnPYKrg0B1MtgwrlFodekLXSy1hQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G0c9oOTxO1NbjVpG2aYLIs2AT1DqyyMyASLrlyIggyo5G3T+0qmZovsmBg9C3av2H
	 YKRjEgM9s1PG0CPWZg7XmQFyuqkxcNKj93LFfD2QY7IzhuHwjjxgpkLAERlupNmi9g
	 JjpxHnES7XU/rH+ztAcOCVuhYDWrzZAoWEeiMkQI=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:58 +0000
Subject: [PATCH v3 19/20] coresight: trbe: Keep the perf handle in per-CPU
 data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-19-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=6457;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=b/25j4p/xHVP+bxUnPYKrg0B1MtgwrlFodekLXSy1hQ=;
 b=ggryjhk/syidPtwc/uWyWDdBNkSTFeG0qXfAMXiM5b1B2ugtDlKGAb8AK/9xBLuWYhRkUCvzo
 4ZMcImnwQ6yDQGcoupIP9H3hpqEOXpwQWO/rue7V83hc3QJMdhxA8xT
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_080336_515138_D330DC82 
X-CRM114-Status: GOOD (  19.23  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Arm SPE owns a per-CPU perf output handle for the PMU lifetime. TRBE
instead receives a handle from CoreSight when enabling its sink.

Store the session handle in trbe_cpudata and pass the CPU data as the
IRQ context. This removes the separate per-CPU array of handle pointers.
Use the CPU data directly to disable TRBE in the IRQ handler and keep
passing the validated perf handle to the overflow and spurious interrupt
handlers.

Allocate the CPU data before registering the IRQ and free it after
releasing the IRQ, keeping the IRQ context valid throughout registration.

Moving the allocation to arm_trbe_probe_irq() removes the only error
return from arm_trbe_probe_coresight(). Make both the CoreSight probe
and removal helpers return void and simplify the probe error path.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 53 +++++++++++-----------------
 1 file changed, 20 insertions(+), 33 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index dda6b3353df22bfe6bb5b52a34b81332cc3cd62d..615432bc883c6ae8aa39c00c2f5e9164667fda52 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -139,6 +139,7 @@ struct trbe_save_state {
  * @cpu			- CPU this TRBE belongs to.
  * @mode		- Mode of current operation. (perf/disabled)
  * @buf			- Buffer configuration retained for the enabled session.
+ * @handle		- Perf output handle from successful enable until disable.
  * @drvdata		- TRBE specific drvdata
  * @errata		- Bit map for the errata on this TRBE.
  */
@@ -149,6 +150,7 @@ struct trbe_cpudata {
 	int cpu;
 	enum cs_mode mode;
 	struct trbe_buf *buf;
+	struct perf_output_handle *handle;
 	struct trbe_drvdata *drvdata;
 	struct trbe_save_state save_state;
 	DECLARE_BITMAP(errata, TRBE_ERRATA_MAX);
@@ -156,7 +158,6 @@ struct trbe_cpudata {
 
 struct trbe_drvdata {
 	struct trbe_cpudata __percpu *cpudata;
-	struct perf_output_handle * __percpu *handle;
 	struct hlist_node hotplug_node;
 	int irq;
 	cpumask_t supported_cpus;
@@ -1108,7 +1109,7 @@ static int arm_trbe_enable(struct coresight_device *csdev, enum cs_mode mode,
 		return ret;
 	}
 
-	*this_cpu_ptr(drvdata->handle) = handle;
+	cpudata->handle = handle;
 	cpudata->buf = buf;
 	cpudata->mode = mode;
 	return 0;
@@ -1129,8 +1130,8 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 	trbe_drain_and_disable_local(cpudata);
 	clr_trbe_status();
 
-	*this_cpu_ptr(drvdata->handle) = NULL;
 	buf->cpudata = NULL;
+	cpudata->handle = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
 	return 0;
@@ -1220,9 +1221,8 @@ static u64 cpu_prohibit_trace(void)
 
 static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
-	struct perf_output_handle **handle_ptr = dev;
-	struct perf_output_handle *handle = *handle_ptr;
-	struct trbe_buf *buf;
+	struct trbe_cpudata *cpudata = dev;
+	struct perf_output_handle *handle = cpudata->handle;
 	enum trbe_fault_action act;
 	u64 status;
 	bool truncated = false;
@@ -1249,8 +1249,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
-	buf = etm_perf_sink_config(handle);
-	trbe_drain_and_disable_local(buf->cpudata);
+	trbe_drain_and_disable_local(cpudata);
 	clr_trbe_irq();
 	isb();
 
@@ -1520,14 +1519,10 @@ static void arm_trbe_remove_coresight_cpu(struct trbe_drvdata *drvdata, int cpu)
 	}
 }
 
-static int arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
+static void arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
 {
 	int cpu;
 
-	drvdata->cpudata = alloc_percpu(typeof(*drvdata->cpudata));
-	if (!drvdata->cpudata)
-		return -ENOMEM;
-
 	for_each_cpu(cpu, &drvdata->supported_cpus) {
 		/* If we fail to probe the CPU, let us defer it to hotplug callbacks */
 		if (smp_call_function_single(cpu, arm_trbe_probe_cpu, drvdata, 1))
@@ -1537,10 +1532,9 @@ static int arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
 		if (cpumask_test_cpu(cpu, &drvdata->supported_cpus))
 			smp_call_function_single(cpu, arm_trbe_enable_cpu, drvdata, 1);
 	}
-	return 0;
 }
 
-static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
+static void arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 {
 	int cpu;
 
@@ -1548,8 +1542,6 @@ static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 		smp_call_function_single(cpu, arm_trbe_disable_cpu, drvdata, 1);
 		arm_trbe_remove_coresight_cpu(drvdata, cpu);
 	}
-	free_percpu(drvdata->cpudata);
-	return 0;
 }
 
 static void arm_trbe_probe_hotplugged_cpu(struct trbe_drvdata *drvdata)
@@ -1635,14 +1627,14 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
 	cpumask_copy(&drvdata->supported_cpus, affinity);
 
-	drvdata->handle = alloc_percpu(struct perf_output_handle *);
-	if (!drvdata->handle)
+	drvdata->cpudata = alloc_percpu(typeof(*drvdata->cpudata));
+	if (!drvdata->cpudata)
 		return -ENOMEM;
 
 	ret = request_percpu_irq_affinity(drvdata->irq, arm_trbe_irq_handler, DRVNAME,
-					  affinity, drvdata->handle);
+					  affinity, drvdata->cpudata);
 	if (ret) {
-		free_percpu(drvdata->handle);
+		free_percpu(drvdata->cpudata);
 		return ret;
 	}
 	return 0;
@@ -1650,8 +1642,8 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
 static void arm_trbe_remove_irq(struct trbe_drvdata *drvdata)
 {
-	free_percpu_irq(drvdata->irq, drvdata->handle);
-	free_percpu(drvdata->handle);
+	free_percpu_irq(drvdata->irq, drvdata->cpudata);
+	free_percpu(drvdata->cpudata);
 }
 
 static int arm_trbe_device_probe(struct platform_device *pdev)
@@ -1676,19 +1668,14 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	ret = arm_trbe_probe_coresight(drvdata);
-	if (ret)
-		goto probe_failed;
+	arm_trbe_probe_coresight(drvdata);
 
 	ret = arm_trbe_probe_cpuhp(drvdata);
-	if (ret)
-		goto cpuhp_failed;
+	if (ret) {
+		arm_trbe_remove_coresight(drvdata);
+		arm_trbe_remove_irq(drvdata);
+	}
 
-	return 0;
-cpuhp_failed:
-	arm_trbe_remove_coresight(drvdata);
-probe_failed:
-	arm_trbe_remove_irq(drvdata);
 	return ret;
 }
 

-- 
2.34.1


