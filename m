Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4236A606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MVxNXDg4;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CfIt6/Co
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7p6KSNghaD9/kC9acAXHafNyQY7q7YUIjkGXLrUUSlo=; b=MVxNXDg43UVNsB
	3mz03g3gPGIWN0yPIOyI2PFwTrPEqRYJhXvJRz7Nzejbc6vKoCChongI6jmieI2xU6XqvZ/IzzpLO
	IV6GoPAfXBu4yDblKMWXWZGYtCJVRfddm+dxDMg/TMJa8X/JFp5k9eIORihOTRF2BIX7Lg4co8tWP
	tNKbv3ZDppxwI38aUW7FoFlSpn0g4w3xEtvAtaYcPiXbgIrxgl5KRTLEaFcjq0YsdFQ5Pcv5G9HFv
	sjNK/xMOpd3qF9pEUCnlqUfTf6O08KU+hxKkUydz18UD6uAJ5Q72rSEH9rejwwaIcmHbDUMPxoK7f
	oHX4cR0epNHZkFBDLQow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKsF-0000000Cizs-2Jxc;
	Wed, 09 Dec 2026 16:50:35 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKs9-0000000Cirk-2fWJ;
	Wed, 09 Dec 2026 16:50:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835026;
	bh=VOlJ02f6wqRbTVLpjOb1VQ0H3VuZ+CRvSgjHYyEI/x8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CfIt6/Coim4ZbSvopphRATmMxuYKheEPpiGeA2Crtyq/CY6laL/xAAmDBf/xttFup
	 lIZg/jmwXM58QYQgzwOqzIAJZ4e871VqAPV6THHyLJV2U9RKc8LGHZLORg6J/EA62R
	 3kMcSTh92568UrL2l9hQECFoySwNNmyTSjQAlTsTcG9iQG6QJIkgRSZbku4vwsGb0T
	 lohuAgqxGMEy+Xgy5zkrcJE8cU9C0UyCq9uB0XkOHIKx5DD7SwKjNEOXnw8tVDAjIe
	 +rrJ8AiB1M+u3zCHFUMkpsvBetgiM2mbVDHmy3L8Cqru/2I2BvoEskD0DneygtFgfB
	 voVicpLTyA91Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7397C17E0035;
	Wed, 09 Dec 2026 17:50:25 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:17 -0500
Subject: [PATCH v7 6/6] media: rkvdec: Add per-context fdinfo usage metrics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v4l2-add-fdinfo-v7-6-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_085029_862204_A23886B5 
X-CRM114-Status: GOOD (  17.26  )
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

Add hardware utilization tracking to the rkvdec stateless codec driver,
exposed via v4l2_metrics.

Enable metrics with v4l2_fh_metrics_init() when opening a context,
reporting a single core of the stateless decoder type. As this
allocates the per-core counters, call v4l2_fh_exit() on the open error
paths to release them.

Update the v4l2_metrics instance each time a job completes with the
time it took in ns.

This enables userspace monitoring tools to compute per-process decoder
utilization. The current and max frequency keys report the same value
today since the driver lacks devfreq support, but will diverge once
DVFS is added, allowing userspace to approximate true capacity
utilization without any fdinfo code changes.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 31 +++++++++++++++++++++++--
 drivers/media/platform/rockchip/rkvdec/rkvdec.h |  1 +
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 5250dd59df2e..5b58d72c7495 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -25,6 +25,7 @@
 #include <linux/workqueue.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-mem2mem.h>
+#include <media/v4l2-metrics.h>
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
@@ -1094,6 +1095,10 @@ static void rkvdec_job_finish(struct rkvdec_ctx *ctx,
 {
 	struct rkvdec_dev *rkvdec = ctx->dev;
 
+	v4l2_metrics_update_hw_time(&ctx->fh.metrics,
+				    ktime_to_ns(ktime_sub(ktime_get(), ctx->start_time)),
+				    0);
+
 	pm_runtime_put_autosuspend(rkvdec->dev);
 	rkvdec_job_finish_no_pm(ctx, result);
 }
@@ -1174,6 +1179,8 @@ static void rkvdec_device_run(void *priv)
 		return;
 	}
 
+	ctx->start_time = ktime_get();
+
 	ret = desc->ops->run(ctx);
 	if (ret)
 		rkvdec_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -1291,11 +1298,15 @@ static int rkvdec_open(struct file *filp)
 	rkvdec_reset_decoded_fmt(ctx);
 	v4l2_fh_init(&ctx->fh, video_devdata(filp));
 
+	ret = v4l2_fh_metrics_init(&ctx->fh, V4L2_DRIVER_TYPE_STATELESS_DECODER, 1);
+	if (ret)
+		goto err_fh_exit;
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(rkvdec->m2m_dev, ctx,
 					    rkvdec_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
-		goto err_free_ctx;
+		goto err_fh_exit;
 	}
 
 	ret = rkvdec_init_ctrls(ctx);
@@ -1309,7 +1320,8 @@ static int rkvdec_open(struct file *filp)
 err_cleanup_m2m_ctx:
 	v4l2_m2m_ctx_release(ctx->fh.m2m_ctx);
 
-err_free_ctx:
+err_fh_exit:
+	v4l2_fh_exit(&ctx->fh);
 	kfree(ctx);
 	return ret;
 }
@@ -1327,10 +1339,21 @@ static int rkvdec_release(struct file *filp)
 	return 0;
 }
 
+static void rkvdec_show_fdinfo(struct seq_file *m, struct file *file)
+{
+	struct rkvdec_ctx *ctx = file_to_rkvdec_ctx(file);
+	struct rkvdec_dev *rkvdec = ctx->dev;
+	unsigned long rate = clk_get_rate(rkvdec->axi_clk);
+
+	// The current and max rate are the same as the DT node uses assigned clock rates.
+	v4l2_metrics_show_cur_max_freq(m, rate, rate, 0);
+}
+
 static const struct v4l2_file_operations rkvdec_fops = {
 	.owner = THIS_MODULE,
 	.open = rkvdec_open,
 	.release = rkvdec_release,
+	.show_fdinfo = rkvdec_show_fdinfo,
 	.poll = v4l2_m2m_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = v4l2_m2m_fop_mmap,
@@ -1794,6 +1817,10 @@ static int rkvdec_probe(struct platform_device *pdev)
 
 	rkvdec->num_clocks = ret;
 	rkvdec->axi_clk = devm_clk_get(&pdev->dev, "axi");
+	if (IS_ERR(rkvdec->axi_clk)) {
+		dev_dbg(&pdev->dev, "No axi clock not found\n");
+		rkvdec->axi_clk = NULL;
+	}
 
 	if (rkvdec->variant->has_single_reg_region) {
 		rkvdec->regs = devm_platform_ioremap_resource(pdev, 0);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index a24be6638b6b..590e213bd800 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -157,6 +157,7 @@ struct rkvdec_ctx {
 	void *priv;
 	u8 has_sps_st_rps: 1;
 	u8 has_sps_lt_rps: 1;
+	ktime_t start_time;
 };
 
 static inline struct rkvdec_ctx *file_to_rkvdec_ctx(struct file *filp)

-- 
2.56.1


