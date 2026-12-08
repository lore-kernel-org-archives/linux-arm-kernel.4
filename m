Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3A8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3tSUnD7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=V9P1aN49;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ExW36Swz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/8/tceT06q/odpMoFWs4WE3dUgTPUBPF4ie24b0noSI=; b=v3tSUnD7bdgE+g
	yjSWe/CsDhc/UQr0jiTMh19zErsgSXDhwnmQPmMR8bcA2c/0gFXDfvyhm0ojU4szlryP44QAn1uLY
	4UlIr/7AECkm35Dqpn7zl3ZuyvU4TIM2pH77rvok3sc66Ok4QEkF/n/tpiYEqK11726dFXuKL0tFG
	aB880FwJXjGqtVtGwRibrdoQyjOobaoDqgdoo9ntk1yNupCj7erhWWCRtcXqC9c3t4NNZTxyWuBt9
	sH6yojHjN/67pGw1ZOx1Jppk/EGWmoL9VntmV21ABGezeuodd+FGATKQS4Crz3Tf5+MGcHx2zecE4
	8Wbbj+7fo1+QmFSvhkqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Ev-0000000AKJD-3Q17;
	Tue, 08 Dec 2026 20:56:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2EQ-0000000AK3i-0njQ;
	Tue, 08 Dec 2026 20:56:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=/8/tceT06q/odpMoFWs4WE3dUgTPUBPF4ie24b0noSI=; b=V9P1aN49NV8QvkfpDxTZexYUSU
	lqk5LyDO8MI6HuqLoNWCJ+LePQbI6m2JeoyqQA4NC+IYK3Cldog7r3G5uo/laHrrNPGAXDepPvPVn
	QqmyiiXavfYUZtABPFjQBLRPgY+00kSMqbt8KtA//fgf0JF8V/mwX3uTThcaUS7pzb23kr+ll8ME9
	JoyirDx3hvZeRfwg/JldFIN5yeAel2uvNOjd0OuPF/XGXpye74ma5EZ8lGbyMoMXHP94pUvwBD6/0
	UXGVniFbI0bEY5EJoPDeUnw68H/4jo2ZqiAlev/PRMpjshq3clNrtDGd6ds4oiVKbxkQE7CCCvDCq
	h8btJb5w==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2EK-00000000B1B-0kp9;
	Tue, 08 Dec 2026 20:56:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763357;
	bh=9blP/apr3kHoaoYPaRIipxbPoTBEAzXx0O9H58Z7dCM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ExW36SwzqA2HIzJA/toG9U2loI50CouJY+HC/DRnlMF8GdKsAiJZlZ4deGNSfcZGV
	 hWTO2jo1e4NtJjRnTIruUjEAogFE0YBgO3ImweMsWgfPXlEMLyWw8W4gSM1kaDa5pQ
	 ToWTkrOcVX/CPvbCEd5QOZF4V0PgfVP8ewAvv5QcAGu9js6if2twGytKtSyHRYfpD2
	 5msEfKmmk8yvg9pZcQK3jG8FYVs16QwPqlKPJCDhTA7GcLdw5wzVaU/W7ezf12HkM9
	 cp4LXFqeQYJ0mOG/3pmB+b9UTyofhonxUwEfrdX/LJGv0VxfV77pnX0R3244iIYcu6
	 CrZHdQd24wQsQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 96FAE17E1311;
	Tue, 08 Dec 2026 21:55:55 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:34 -0500
Subject: [PATCH v6 5/6] media: hantro: Add per-context fdinfo usage metrics
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-fdinfo-v6-5-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_205608_916951_0ED92FF2 
X-CRM114-Status: GOOD (  22.11  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Healy <healych@amazon.com>

Add VPU981 hardware utilization metrics to the Hantro VPU stateless
codec driver, exposed via v4l2_metrics.

Update the v4l2_metrics instance each time a job completes with the
time it took in ns and the nuber of cycles reported by the hardware.

This enables userspace monitoring tools to compute per-process decoder
and encoder utilization. The current and max frequency keys report the
same value today since the driver lacks devfreq support, but will
diverge once DVFS is added, allowing userspace to approximate true
capacity utilization without any fdinfo code changes.

Signed-off-by: Christopher Healy <healych@amazon.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h        |  7 ++++
 drivers/media/platform/verisilicon/hantro_drv.c    | 43 +++++++++++++++++++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |  1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |  8 +++-
 5 files changed, 57 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 0353de154a1e..faffcd780d89 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -16,6 +16,7 @@
 #include <linux/videodev2.h>
 #include <linux/wait.h>
 #include <linux/clk.h>
+#include <linux/ktime.h>
 #include <linux/reset.h>
 
 #include <media/v4l2-ctrls.h>
@@ -72,6 +73,7 @@ struct hantro_irq {
  * @num_irqs:			number of irqs in the array
  * @clk_names:			array of clock names
  * @num_clocks:			number of clocks in the array
+ * @enc_clk_idx:		index in @clk_names of the encoder core clock
  * @reg_names:			array of register range names
  * @num_regs:			number of register range names in the array
  * @double_buffer:		core needs double buffering
@@ -97,6 +99,7 @@ struct hantro_variant {
 	int num_irqs;
 	const char * const *clk_names;
 	int num_clocks;
+	unsigned int enc_clk_idx;
 	const char * const *reg_names;
 	int num_regs;
 	unsigned int double_buffer : 1;
@@ -236,6 +239,8 @@ struct hantro_dev {
  * @bit_depth:		Bit depth of current frame
  * @need_postproc:	Set to true if the bitstream features require to
  *			use the post-processor.
+ * @start_time:		The time at which the hardware started processing the
+ *			running job.
  *
  * @codec_ops:		Set of operations related to codec mode.
  * @postproc:		Post-processing context.
@@ -268,6 +273,8 @@ struct hantro_ctx {
 	struct hantro_postproc_ctx postproc;
 	bool need_postproc;
 
+	ktime_t start_time;
+
 	/* Specific for particular codec modes. */
 	union {
 		struct hantro_h264_dec_hw_ctx h264_dec;
diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 3734ea701145..03b3e41add5d 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -21,6 +21,7 @@
 #include <linux/videodev2.h>
 #include <linux/workqueue.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-metrics.h>
 #include <media/v4l2-mem2mem.h>
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
@@ -94,8 +95,15 @@ static void hantro_job_finish(struct hantro_ctx *ctx,
 	hantro_job_finish_no_pm(ctx, result);
 }
 
-void hantro_irq_done(struct hantro_dev *vpu,
-		     enum vb2_buffer_state result)
+static void hantro_update_hw_time(struct hantro_ctx *ctx)
+{
+	v4l2_metrics_update_hw_time(&ctx->fh.metrics,
+				    ktime_to_ns(ktime_sub(ktime_get(), ctx->start_time)),
+				    0);
+}
+
+void hantro_irq_done_cycles(struct hantro_dev *vpu,
+			    enum vb2_buffer_state result, u32 cycles)
 {
 	struct hantro_ctx *ctx =
 		v4l2_m2m_get_curr_priv(vpu->m2m_dev);
@@ -106,12 +114,22 @@ void hantro_irq_done(struct hantro_dev *vpu,
 	 * and will take care of finishing the job.
 	 */
 	if (cancel_delayed_work(&vpu->watchdog_work)) {
+		hantro_update_hw_time(ctx);
+		if (cycles)
+			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
+						      cycles, 0);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
 	}
 }
 
+void hantro_irq_done(struct hantro_dev *vpu,
+		     enum vb2_buffer_state result)
+{
+	hantro_irq_done_cycles(vpu, result, 0);
+}
+
 void hantro_watchdog(struct work_struct *work)
 {
 	struct hantro_dev *vpu;
@@ -121,6 +139,7 @@ void hantro_watchdog(struct work_struct *work)
 			   struct hantro_dev, watchdog_work);
 	ctx = v4l2_m2m_get_curr_priv(vpu->m2m_dev);
 	if (ctx) {
+		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
@@ -162,6 +181,9 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
+
+	/* The caller starts the hardware right after this. */
+	ctx->start_time = ktime_get();
 }
 
 static void device_run(void *priv)
@@ -656,6 +678,9 @@ static int hantro_open(struct file *filp)
 
 	v4l2_fh_init(&ctx->fh, vdev);
 	v4l2_fh_add(&ctx->fh, filp);
+	v4l2_metrics_set_driver_type(&ctx->fh.metrics,
+				     ctx->is_encoder ? V4L2_DRIVER_TYPE_STATELESS_ENCODER
+						     : V4L2_DRIVER_TYPE_STATELESS_DECODER);
 
 	hantro_reset_fmts(ctx);
 
@@ -693,10 +718,24 @@ static int hantro_release(struct file *filp)
 	return 0;
 }
 
+static void hantro_show_fdinfo(struct seq_file *m, struct file *f)
+{
+	struct hantro_ctx *ctx = file_to_ctx(f);
+	struct hantro_dev *vpu = ctx->dev;
+	unsigned int clk_idx = ctx->is_encoder ? vpu->variant->enc_clk_idx : 0;
+	unsigned long rate = clk_get_rate(vpu->clocks[clk_idx].clk);
+
+	v4l2_metrics_show(&ctx->fh.metrics, m);
+
+	// Clocks are not dynamic, so we can show the current and max frequency as the same value.
+	v4l2_metrics_show_cur_max_freq(m, rate, rate, 0);
+}
+
 static const struct v4l2_file_operations hantro_fops = {
 	.owner = THIS_MODULE,
 	.open = hantro_open,
 	.release = hantro_release,
+	.show_fdinfo = hantro_show_fdinfo,
 	.poll = v4l2_m2m_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = v4l2_m2m_fop_mmap,
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 13e573f1f19d..921823d49168 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -429,6 +429,8 @@ extern const u32 hantro_vp8_dec_mc_filter[8][6];
 void hantro_watchdog(struct work_struct *work);
 void hantro_irq_done(struct hantro_dev *vpu,
 		     enum vb2_buffer_state result);
+void hantro_irq_done_cycles(struct hantro_dev *vpu,
+			    enum vb2_buffer_state result, u32 cycles);
 void hantro_start_prepare_run(struct hantro_ctx *ctx);
 void hantro_end_prepare_run(struct hantro_ctx *ctx);
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h b/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
index e4008da64f19..5a1d1e1e941e 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
@@ -451,6 +451,7 @@
 #define av1_pp0_dup_ver			AV1_DEC_REG(394, 16, 0xff)
 #define av1_pp0_dup_hor			AV1_DEC_REG(394, 24, 0xff)
 
+#define AV1_CYCLE_COUNT                 (AV1_SWREG(63))
 #define AV1_TILE_OUT_LU			(AV1_SWREG(65))
 #define AV1_REFERENCE_Y(i)		(AV1_SWREG(67) + ((i) * 0x8))
 #define AV1_SEGMENTATION		(AV1_SWREG(81))
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 02673be9878e..eec03740c046 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -425,15 +425,18 @@ static irqreturn_t rk3588_vpu981_irq(int irq, void *dev_id)
 	struct hantro_dev *vpu = dev_id;
 	enum vb2_buffer_state state;
 	u32 status;
+	u32 cycles;
 
 	status = vdpu_read(vpu, AV1_REG_INTERRUPT);
 	state = (status & AV1_REG_INTERRUPT_DEC_RDY_INT) ?
 		VB2_BUF_STATE_DONE : VB2_BUF_STATE_ERROR;
 
+	cycles = vdpu_read(vpu, AV1_CYCLE_COUNT);
+
 	vdpu_write(vpu, 0, AV1_REG_INTERRUPT);
 	vdpu_write(vpu, AV1_REG_CONFIG_DEC_CLK_GATE_E, AV1_REG_CONFIG);
 
-	hantro_irq_done(vpu, state);
+	hantro_irq_done_cycles(vpu, state, cycles);
 
 	return IRQ_HANDLED;
 }
@@ -697,7 +700,8 @@ const struct hantro_variant rk3066_vpu_variant = {
 	.num_irqs = ARRAY_SIZE(rockchip_vpu1_irqs),
 	.init = rk3066_vpu_hw_init,
 	.clk_names = rk3066_vpu_clk_names,
-	.num_clocks = ARRAY_SIZE(rk3066_vpu_clk_names)
+	.num_clocks = ARRAY_SIZE(rk3066_vpu_clk_names),
+	.enc_clk_idx = 2,
 };
 
 const struct hantro_variant rk3288_vpu_variant = {

-- 
2.56.1


