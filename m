Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FD3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3UXzJ323;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ck8QHb6G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QeW6pmcSGRZY6q/YVMTs9sdzIUFXUfqHyAB/DXgcgBM=; b=3UXzJ323PeOX9u
	6YCE2MxVKv+JY+IgvG4YIc1fQHOgWW2SCB3z83Db/zEOyuIn4vrg4YpMA0QqWQcrMqEhUd7Gp3jRh
	tlVkgGwgVcmoiIfB1thxBxwyAFpWwW+UA/2t/63h6kTv+rDpjKA/pnO6g+RnOfaFi7WMGKYx94+Xo
	GhqNA6eOmq8rgy7HTBDiydU+T3rFR9NCJdbn5haT8XSrMdZLWfROdtg1bXAdGQXVQWhysC55FGv8T
	t6ZIO1CEa8qk2H/2LyanXg4tZ7MQY48iNctdrlGP99UPTzGYavA8xTsKK6naKtOgwSBIAWjlAOHEZ
	sBaeLkvjvBTtIhz/uT7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13b-00000000s4k-0VpW;
	Fri, 11 Dec 2026 13:53:07 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc13M-00000000rXb-0wAv;
	Fri, 11 Dec 2026 13:52:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997170;
	bh=Uq517K2gz0Xg5Q39T4SXRLybcYUrUqZhLcXyAaCOqj0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ck8QHb6G6yZi47m5MveR+OLQmY9aqwuEyStHxBXrLEltspqTH42TUr2ld826Pmpje
	 xRe7ly+pyt8E8gtjgZ2AooFvIHPWBz817T+KRUrWN8emLcNvh9pF1n4VDDLnLPoMdC
	 8HlfDuo1axffxjSRfIF2oeGFqFzaellxoB4mjNBRZfn3KfVCCkZ7C58BstNQ4J4f8P
	 Xe1Nms3CdE3uM5H1EPtzo/FdS0eB6kn119frPDa0YKgxq77wdOs4EIqpd8bfffhE6B
	 5IjtVznouTk8SMp5hlLqlAVppUMsutuQGDoxw1TZkyHEL3S3O9P6jxLy+AYx9olEEe
	 EJ5w8SRu1Ggbw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id E97C517E061F;
	Fri, 11 Dec 2026 14:52:47 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:28 -0500
Subject: [PATCH v6 8/8] media: hantro: Add v4l2_hw run/done traces
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-v4l2-add-ftrace-v6-8-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
In-Reply-To: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055252_502970_F3C8AC3C 
X-CRM114-Status: GOOD (  12.23  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the trace calls using the retrieved cycle count in the IRQ.

In case of watchdog timeout, skip the cycle count.

If the VP9 decoder fails to prepare a run, hw_run has already been
traced by hantro_end_prepare_run(), so also trace hw_done, without a
cycle count, to keep the events paired.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c        | 8 ++++++++
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 652a7c1dddba..18990a761ec1 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -26,6 +26,8 @@
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro_v4l2.h"
 #include "hantro.h"
 #include "hantro_hw.h"
@@ -118,6 +120,7 @@ void hantro_irq_done_cycles(struct hantro_dev *vpu,
 		if (cycles)
 			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
 						      cycles, 0);
+		trace_v4l2_hw_done(ctx->fh.client_id, cycles);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
@@ -141,6 +144,9 @@ void hantro_watchdog(struct work_struct *work)
 	if (ctx) {
 		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
+
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
+
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -178,6 +184,8 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_complete(src_buf->vb2_buf.req_obj.req,
 				   &ctx->ctrl_handler);
 
+	trace_v4l2_hw_run(ctx->fh.client_id);
+
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 56c79e339030..c2cf7670f506 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -12,6 +12,8 @@
 #include <media/v4l2-mem2mem.h>
 #include <media/v4l2-vp9.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro.h"
 #include "hantro_vp9.h"
 #include "hantro_g2_regs.h"
@@ -896,6 +898,8 @@ int hantro_g2_vp9_dec_run(struct hantro_ctx *ctx)
 	ret = start_prepare_run(ctx, &decode_params);
 	if (ret) {
 		hantro_end_prepare_run(ctx);
+		/* Nothing was run, but keep the hw_run/hw_done events paired. */
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
 		return ret;
 	}
 

-- 
2.56.1


