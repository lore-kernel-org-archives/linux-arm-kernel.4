Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916AD606A684
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 13:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4ESLZUlW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rZnbBSAv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hXGqCsemvXP9EaVdmnZO/kt6HwfXU6BCIz5Lg0s4ls0=; b=4ESLZUlWYVVDHw
	RUsp7DrfDQwrTPo0BFqAJKKQlhaKfDKcOP7vIxmc4p4i02UfMsFIYs8cvlAhjkKyC2Qd9Ptu1BIGo
	/0+USVoA4PB5UuDZuRS3UcxcIFVfB03IQy8gFw+FrLPMPMI7S5JM8iG66EY/oE/Sp1VoKNl6DwsRu
	lcL5As7aUSZ2BK0A/yg9v6r1wnNixR6QSjgBUK8i12y6FxJwn7eQGTRUxK7v28gMYLoNpsLhQ0X6X
	t6+9LmJlyj1iTQD4O6KYLWof3kRWvfZVnJeylFiIBx7KWbEZxVjH+5KUYsLWerUrazPOi7n9zeS/w
	o/tPZSefXCxUGAXHoYbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWm-0000000DWfX-1ROp;
	Wed, 23 Dec 2026 13:37:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgMWi-0000000DWdy-3nG9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 13:37:10 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A96FF1575;
	Wed, 23 Dec 2026 05:37:05 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7FD873F85F;
	Wed, 23 Dec 2026 05:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798033028; bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=rZnbBSAvO4i3Ffvezy7NvsFzSO6Iwn+HV3vGhjabVJeIfCKshLiqUlAlb3j4iErOd
	 SrjplaGuQNdhDLkyr9gMTBq5PlNtqsef4PiWN0BIecf7s9WS8Gr3s5XT3sSOvVmN0e
	 +coZk3/+5uecJtBR+VwqqL1+FG4knS6ncZCOmIw8=
From: Leo Yan <leo.yan@arm.com>
Date: Wed, 23 Dec 2026 13:36:46 +0000
Subject: [PATCH v4 02/20] coresight: trbe: Pad snapshot buffers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-trbe_enable_disable_irq_handle_refactor-v4-2-584bcc1bd974@arm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798033021; l=2637;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=mZ/+lZBwwlSmm0zcI+XRh8VlQO+72dnudizMGY8VPyc=;
 b=CCQNN5mF9DY3k2dMVFYJ92BCinWCSQO20MpsBsv4CARtuFBOE14531u/SyttjDGwF0dNLywYV
 KU8wtSFmdDyBi2tyMPnP6yY23I9dwyqd0UViGgavSrpblGDC/Tz4wgP
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_053709_029667_B2F4029B 
X-CRM114-Status: GOOD (  14.83  )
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

Snapshot buffers use the head as the write pointer without checking its
alignment or the space remaining before the limit. After a stop or a
move to another CPU, the head can be misaligned for the current TRBE.
It can also leave too little space for the Fill mode out-of-range
workaround.

Pad the head to the current CPU's alignment. If the remaining buffer
cannot hold the minimum trace region, pad to the end of buffer. Update
the head for setting next write pointer.

Fixes: 3fbf7f011f24 ("coresight: sink: Add TRBE driver")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Leo Yan <leo.yan@arm.com>
---
 drivers/hwtracing/coresight/coresight-trbe.c | 36 ++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-trbe.c b/drivers/hwtracing/coresight/coresight-trbe.c
index 02d12445763a86d58c79bdf5143f761827456bc3..9f4cdb6a208e7970ba8a2fc2ba4a35a7d842ec89 100644
--- a/drivers/hwtracing/coresight/coresight-trbe.c
+++ b/drivers/hwtracing/coresight/coresight-trbe.c
@@ -374,18 +374,6 @@ static void trbe_pad_buf(struct perf_output_handle *handle, int len)
 		perf_aux_output_skip(handle, len);
 }
 
-static unsigned long trbe_snapshot_offset(struct perf_output_handle *handle)
-{
-	struct trbe_buf *buf = etm_perf_sink_config(handle);
-
-	/*
-	 * The ETE trace has alignment synchronization packets allowing
-	 * the decoder to reset in case of an overflow or corruption.
-	 * So we can use the entire buffer for the snapshot mode.
-	 */
-	return buf->nr_pages * PAGE_SIZE;
-}
-
 static u64 trbe_min_trace_buf_size(struct perf_output_handle *handle)
 {
 	u64 size = TRBE_TRACE_MIN_BUF_SIZE;
@@ -405,6 +393,30 @@ static u64 trbe_min_trace_buf_size(struct perf_output_handle *handle)
 	return size;
 }
 
+static unsigned long trbe_snapshot_offset(struct perf_output_handle *handle)
+{
+	struct trbe_buf *buf = etm_perf_sink_config(handle);
+	struct trbe_cpudata *cpudata = buf->cpudata;
+	u64 buf_size = (u64)buf->nr_pages << PAGE_SHIFT;
+	u64 head = PERF_IDX2OFF(handle->head, buf);
+	u64 next = round_up(head, cpudata->trbe_align);
+
+	/*
+	 * A task event may migrate to a CPU with a different alignment or
+	 * errata. Make sure it has enough space, pad up to the alignment
+	 * required by the current TRBE.
+	 */
+	if (buf_size - next < trbe_min_trace_buf_size(handle))
+		next = buf_size;
+
+	if (next != head) {
+		__trbe_pad_buf(buf, head, next - head);
+		handle->head += next - head;
+	}
+
+	return buf_size;
+}
+
 /*
  * TRBE Limit Calculation
  *

-- 
2.34.1


