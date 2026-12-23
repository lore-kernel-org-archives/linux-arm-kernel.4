Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531A4606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tbj3Jt5T;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LmYsrxCf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+41OF74iia6cGGa8LYJBrWZVjCBy7S3sYn2ZqQRS5Uo=; b=tbj3Jt5TKYCy6F
	z8neuO0fDJZjfSeIKfiVtJCH5kKpywIuKosNjcyduaH/oo5Bgex9j5X2/amFT51PZ5DTPqXOS6V4Z
	N3hOIIuWvCgnetwKGokPe4Upy5xE1i134WAjgymxD/U660JzjTXg5m35O7wB3hk5WxiuVUA3e0X9C
	jPMGqyae+UaOdj1aVAUIUxqO8LfXvAjf8rWe4+vBF3Avh5jBW8OGeIA/81+3TYtNVyWVgkuKuayBD
	I2Ji4ycSfd4ooc9O/yaWbqcgI/Loh3xxNcJZpuPInoq8vfd+8QqMkxsNCpCGthKdksHRuiL6o9Vyw
	22ECkJMAbXO3h9n56Z0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMX0-0000000DWnM-1ZO9;
	Wed, 23 Dec 2026 13:37:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWu-0000000DWj5-0uau
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:21 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A7DC71477;
	Wed, 23 Dec 2026 05:37:16 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7DA7E3F85F;
	Wed, 23 Dec 2026 05:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033039; bh=E4K4h40g8rKTwRXNlqqb7CKo1GvCht7IIPojub1uZhI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=LmYsrxCfIiNzGjmKgofum1ivECHbPZpI1oAL8rVxbBmQkgOkK/RXkHD52mAKTX6Kd
	 B+JCu7MRzA8pYyPzAAmY0Mc/I5ihksm6BvkCvfllllMYrgEylobMK1PJOghiHrUPkG
	 i5lesYi/gltC4jDRQRe/6i75aI7sDCNFpsAI1USk=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:51 +0000
Subject: [PATCH v4 07/20] coresight: trbe: Validate perf handle before
 using sink data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-7-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2645;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=E4K4h40g8rKTwRXNlqqb7CKo1GvCht7IIPojub1uZhI=;
 b=ku8aSUlxrgD3XbKw4wyiAW4ijD9igN1JkN1yqIMsyh/mf1TnoS2eZDvmerPpiJicrj+stZT5I
 UOGA7Mjv7ujCo0czb925B4sTzwbbSokVHXKn3J5FyKQbRCUbyRmcGmM
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053720_375641_4EA4E9FC 
X-CRM114-Status: GOOD (  13.26  )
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

The TRBE IRQ handler looks up the sink configuration before checking
the per-CPU perf handle and its AUX transaction. This can lead to a
NULL handle dereference in perf_get_aux() or a NULL buffer dereference
after the AUX transaction has ended.

Check the handle and AUX transaction before looking up the sink
configuration. Validate the buffer's CPU association before using it
to drain and disable TRBE.

The per-CPU perf handle belongs to etm-perf and can be reused across
trace sessions. Clear TRBE's handle pointer in arm_trbe_disable() so
a late interrupt cannot access sink data from a subsequent session.
A NULL handle is expected after disable, so return IRQ_NONE without
warning.

Fixes: ac0ba2100298 ("coresight: trbe: Work around the ignored system register writes")
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 1eb5a35a1f058b8fbd7fd83d5800acb8ffc50e77..1383fd127fdb6cf7581995db287e70d98bf66d99 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -1075,6 +1075,7 @@ static int arm_trbe_disable(struct coresight_device *csdev)
 	clr_trbe_status();
 	isb();
 
+	*this_cpu_ptr(drvdata->handle) = NULL;
 	buf->cpudata = NULL;
 	cpudata->buf = NULL;
 	cpudata->mode = CS_MODE_DISABLED;
@@ -1172,12 +1173,18 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 {
 	struct perf_output_handle **handle_ptr = dev;
 	struct perf_output_handle *handle = *handle_ptr;
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	struct trbe_buf *buf;
 	enum trbe_fault_action act;
 	u64 status;
 	bool truncated = false;
 	u64 trfcr;
 
+	if (!handle || !perf_get_aux(handle))
+		return IRQ_NONE;
+
+	if (!is_perf_trbe(handle))
+		return IRQ_NONE;
+
 	/* Reads to TRBSR_EL1 is fine when TRBE is active */
 	status = read_sysreg_s(SYS_TRBSR_EL1);
 	/*
@@ -1193,16 +1200,11 @@ static irqreturn_t arm_trbe_irq_handler(int irq, void *dev)
 	 * Ensure the trace is visible to the CPUs and
 	 * any external aborts have been resolved.
 	 */
+	buf = etm_perf_sink_config(handle);
 	trbe_drain_and_disable_local(buf->cpudata);
 	clr_trbe_irq();
 	isb();
 
-	if (WARN_ON_ONCE(!handle) || !perf_get_aux(handle))
-		return IRQ_NONE;
-
-	if (!is_perf_trbe(handle))
-		return IRQ_NONE;
-
 	act = trbe_get_fault_act(handle, status);
 	switch (act) {
 	case TRBE_FAULT_ACT_WRAP:

-- 
2.34.1


