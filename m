Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B105B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CnU+S5Qs;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jfhXAfif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6OgMSPs5c45HPsX41oLFf6J+49IUm4T7loDCNJ76TP0=; b=CnU+S5Qs+tZofR
	8iQV9lXVGWrrBa2nRXtxCZC6lU/ZOpyDFdKJSh1wUv+33rAyL6RMAN/ivqG2JSp74MFxRGRyS9x+5
	kenPFLNbGXxi81q0bIIw7AT9EKz70bbC8l+llM7w+OoCHFmgQ4wjNRPN9Ie0HXkpKf5vmBe2AnEfn
	n7letB2b+lZE+PT7s2tKAjTXAbdplHTPjT8lgV2I4+vpjao80knLvdR2Cb6wVUVLOs8/1YmwP5iWk
	SbpZgmVzM/aQ8a7lDtt+kDJ2FzmVEXYgHq7qIXpw8TbjbeOtVd9g4JUBKc1s3qOEEDO/yP1roqEKA
	qMfo27CZJcsHJWEsOk9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMYC-0000000DXeL-2Sqm;
	Wed, 23 Dec 2026 13:38:40 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXK-0000000DXBe-1B9l
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B63E61575;
	Wed, 23 Dec 2026 05:37:42 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8B60C3FB90;
	Wed, 23 Dec 2026 05:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033065; bh=31VXj5fNGlUqRb+UYm7q5y5Ppac3xqiBjDtGPihLBLk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jfhXAfifN1m8pncCPr52ANbRBGwCh2Bw/MjYfKsDpU3IkEDvYNfvQyViuRctPi6tN
	 lBL9EBDHOkcPCnZVouLj8P0GJz6uKSQtZJ7oxDNqibzSAPAA8ww5CvRpQSCA5EUZYO
	 JH6jIqAvbFSVn4jCeWydxelx2fu3UPKcx1wx9kLY=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:03 +0000
Subject: [PATCH v4 19/20] coresight: trbe: Keep the perf handle in per-CPU
 data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-19-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=6425;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=31VXj5fNGlUqRb+UYm7q5y5Ppac3xqiBjDtGPihLBLk=;
 b=LC4jr5NdKPeYVP9JOZb3I7OPjjwsdThFTScov9V29ChBRA2vYZrpeGwtPZiDgfcA3V9j1quj7
 0qTyl4dHoqVDzL0ZRC92wDhzCoE6mdShBjypCza9yoVC8ezrg1RiEWq
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053746_405698_AFB7D4F5 
X-CRM114-Status: GOOD (  19.46  )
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
index 9d49cc945a42b15357aa7652c5bd95e85276d697..ac5ee7fdedf88cde8674597e65fc320c7915fd13 100644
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
@@ -1130,8 +1131,8 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 	clr_trbe_status();
 	isb();
 
-	*this_cpu_ptr(drvdata->handle) = NULL;
 	buf->cpudata = NULL;
+	cpudata->handle = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
 	return 0;
@@ -1221,9 +1222,8 @@ static u64 cpu_prohibit_trace(void)
 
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
@@ -1250,8 +1250,7 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
-	buf = etm_perf_sink_config(handle);
-	trbe_drain_and_disable_local(buf->cpudata);
+	trbe_drain_and_disable_local(cpudata);
 	clr_trbe_irq();
 	isb();
 
@@ -1532,14 +1531,10 @@ static void arm_trbe_remove_coresight_cpu(struct trbe_drvdata *drvdata, int cpu)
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
@@ -1549,10 +1544,9 @@ static int arm_trbe_probe_coresight(struct trbe_drvdata *drvdata)
 		if (cpumask_test_cpu(cpu, &drvdata->supported_cpus))
 			smp_call_function_single(cpu, arm_trbe_enable_cpu, drvdata, 1);
 	}
-	return 0;
 }
 
-static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
+static void arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 {
 	int cpu;
 
@@ -1560,8 +1554,6 @@ static int arm_trbe_remove_coresight(struct trbe_drvdata *drvdata)
 		smp_call_function_single(cpu, arm_trbe_disable_cpu, drvdata, 1);
 		arm_trbe_remove_coresight_cpu(drvdata, cpu);
 	}
-	free_percpu(drvdata->cpudata);
-	return 0;
 }
 
 static void arm_trbe_probe_hotplugged_cpu(struct trbe_drvdata *drvdata)
@@ -1647,14 +1639,14 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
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
@@ -1662,8 +1654,8 @@ static int arm_trbe_probe_irq(struct platform_device *pdev,
 
 static void arm_trbe_remove_irq(struct trbe_drvdata *drvdata)
 {
-	free_percpu_irq(drvdata->irq, drvdata->handle);
-	free_percpu(drvdata->handle);
+	free_percpu_irq(drvdata->irq, drvdata->cpudata);
+	free_percpu(drvdata->cpudata);
 }
 
 static int arm_trbe_device_probe(struct platform_device *pdev)
@@ -1688,19 +1680,14 @@ static int arm_trbe_device_probe(struct platform_device *pdev)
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


