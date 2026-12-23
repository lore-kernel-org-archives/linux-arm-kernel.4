Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71C3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYEdM2H1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=u570Yfv1;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZDPj0XEO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=loOoaN3z/cTkDmFFR7WUduTrGu7MeHuo7NX0BVjPc/k=; b=eYEdM2H1yPj6Oi
	G7EpBLgafQRNkSpzTb+CMUNMgXI+tdhgWTiB4BXzyKLPIADge6693W6GK4obtR0BsITwxJDT2HkW+
	4OVceL7W5xJB+LgqhP7Xy6qLKZUcafl+MS1X1OPPKG0RWnocOJDODs1pfGcv7uzoqvA+UBM4hE8ON
	Z12U3zReCa5SQVYlF04Mxik6XZ6DiaoBwyhy+oPYNC/lUBjxZYp/utsTxZbHIIds2/CKkzSYD4aHo
	44u/0ZoRcUKRTQhEkZqGPzbIv4sRHWt3aNkEIiI0raobloVENxkVekk/R4hOSGCbxsvVsY1M5m9D7
	6pGsFyfrSnvRUNauwhvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMYC-0000000DXex-3bHx;
	Wed, 23 Dec 2026 13:38:40 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXL-0000000DXCL-1vIj
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:37:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=loOoaN3z/cTkDmFFR7WUduTrGu7MeHuo7NX0BVjPc/k=; b=u570Yfv1HnEyvT1lGEWhqiXHuc
	kWhg//eyAN/f0PikpK1gPs7QCzeBn3CmRogfvo9x6VpuI0dLpqy+I+dsmUy91naZFwEqDl893Ww2P
	aFCR6CQ8j6n8Ezwthf0hnkFMRa+5vPYinv8MCWI4dPsCshCTwF1iPNiC5qGGANXGRn+TyM6QFip+e
	Ek1xoLJlRs1toQhmKjeh32nlKdlA4tILpsLuyFFoXwU36lrtG8jPxCWTl2gxFinFZ6smQ1OQMJw+c
	+fKlyCGBI/RgknAxgo0XTP2aXCqR22IKfoCl2A8fZQCGp76vIdTAhrPEKQroVYkRp/tfi1zvXYjnG
	NMDEefEA==;
Received: from foss.arm.com ([217.140.110.172])
	by casper.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMXH-00000008N16-3Z6F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:46 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 623621576;
	Wed, 23 Dec 2026 05:37:38 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 377253F85F;
	Wed, 23 Dec 2026 05:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033061; bh=YBPQIiQFsMokYJK1kqFyVKx450s9mOvJjibcqYS5HCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZDPj0XEO/k5lB652TxMK36lWoFmcqPJXdEp+VsZhOHVH0Q/H4skIh30mgtlRSrTH6
	 0g1CEjAZsF4X2YaS5BlqBPm+nrW/xf4vl7+Ti0Hl7fSAD/cFVyAl06XtyOIzsI44Yk
	 KncwspDmQzO0yLOoiemYwqt8YBD00ou5u5I9j1Sk=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:37:01 +0000
Subject: [PATCH v4 17/20] coresight: trbe: Always classify TRBSR when
 updating buffer
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-17-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2892;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=YBPQIiQFsMokYJK1kqFyVKx450s9mOvJjibcqYS5HCo=;
 b=E2GsC0P7dcx4wsD9OpLTPo2tVTV8W4iKB3C3QauD13pM/fHP22Uwhvmlzbyo0d8UkBPp8j+8r
 bXr0Y3NTxmaAqRisCEnaOdW6Q8yRdRzLXH29euuLO/bYj/a6Tbpmy+r
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_133744_148992_8AA04F8A 
X-CRM114-Status: GOOD (  12.96  )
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

arm_trbe_update_buffer() must account trace when perf stops a session,
even if no maintenance interrupt has been handled. Prepare it for
trigger and wrap modes by making the trace-size decision from the
drained TRBSR status rather than gating classification on IRQ.
Acknowledge IRQ only when it is set.

In FILL mode, reaching LIMIT sets WRAP and IRQ and returns TRBPTR to
BASE. Interrupt delivery can be delayed, so update_buffer() may run
before the IRQ handler. The existing IRQ-gated path uses WRAP to size
through LIMIT in that case; preserve this while also classifying
updates without a pending IRQ.

With classification on the no-IRQ path, a normal software stop can
have TRBSR.S clear and an ignored detected trigger can set TRBSR.TRG.
Neither should warn or discard valid trace. Mark fatal status as
truncated and return zero.

Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index e76daa01068bdb2c35853d1906a040e23508f12e..fe2dc7b47495a275c716eb41179e05489e2db461 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -672,8 +672,6 @@ static enum trbe_fault_action trbe_get_fault_act(u64 trbsr)
 	int ec = get_trbe_ec(trbsr);
 	int bsc = get_trbe_bsc(trbsr);
 
-	WARN_ON(is_trbe_running(trbsr));
-
 	if (is_trbe_abort(trbsr)) {
 		err_str = "External abort";
 		goto out_fatal;
@@ -861,7 +859,6 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 	enum trbe_fault_action act;
 	unsigned long size, status;
 	unsigned long flags;
-	bool wrap = false;
 
 	WARN_ON(buf->cpudata != cpudata);
 	WARN_ON(cpudata->cpu != smp_processor_id());
@@ -913,23 +910,20 @@ static unsigned long arm_trbe_update_buffer(struct coresight_device *csdev,
 		 */
 		clr_trbe_irq();
 		isb();
+	}
 
-		act = trbe_get_fault_act(status);
-		/*
-		 * If this was not due to a WRAP event, we have some
-		 * errors and as such buffer is empty.
-		 */
-		if (act != TRBE_FAULT_ACT_WRAP) {
-			perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
-			size = 0;
-			goto done;
-		}
+	act = trbe_get_fault_act(status);
 
+	/* If an error occurred, the buffer may be empty */
+	if (act == TRBE_FAULT_ACT_FATAL) {
+		perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED);
+		size = 0;
+		goto done;
+	} else if (act == TRBE_FAULT_ACT_WRAP) {
 		trbe_report_wrap_event(handle);
-		wrap = true;
 	}
 
-	size = trbe_get_trace_size(handle, buf, wrap);
+	size = trbe_get_trace_size(handle, buf, act == TRBE_FAULT_ACT_WRAP);
 
 done:
 	local_irq_restore(flags);

-- 
2.34.1


