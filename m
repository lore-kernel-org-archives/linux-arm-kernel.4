Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E9C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vz7OszOC;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GUuDS1mP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vrLqYx+iYidaW7eqJ6WJ7aMAqz2dXaheRH/MEpYu16k=; b=Vz7OszOCobCBa9
	U+bNeAqw60Jd5tvLPvs56j/Efc4FwlghSKCGoKD3ayES4g0z0Mcjy5rVgdSJ4pYEiFAn81onIlVQJ
	n1WQKOXU/gMCPkr+ozjgMAvL5hQUXmjFG3bQ+CVRybrJ9vwKH6emRHyEx/VHEp91pyaeY2emkKplm
	yeJJmr6ZfCCMd9ku3x6DMPmXDRY68cKBn+Ei6Fz/GCc2YKvM4v5zUpYLqwsKxkFK/obQIa3HZYpEP
	9byvpSJZ7YbiRjdPiEdOjgnpjpgP8xL4rBspB76gOZVi/em7LqNgPOoeiyJQy81Vouc4Q5E+Pg4u3
	xPCFfcHe14iNtYvKM3CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Rr-0000000AMLr-3TL4;
	Tue, 08 Dec 2026 21:10:07 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Qt-0000000ALxk-2C3r;
	Tue, 08 Dec 2026 21:09:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764145;
	bh=vv4YBH2zyWwm31ib4nho0xeEiQLxc3GXsXg0bYIDH3M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GUuDS1mPN26r2jwO9uH9mtTzQK1i8KCFB2PeF3myJh57qYzT+AlFf+SZEwxYeUeRI
	 PU1acMFajfTYDQXt7qFpqYZSvPhm4GRNsoCy8pe41wF0u/TDSYlWsNXz1qU9esDFPk
	 jB8v1BfbzNE78jcSS7m5YqFnNfa9FOfapHxHvidP2H+XlrdeIdyAgZIJR9VJtbPe1k
	 MWlILTOSvSg9zhdM3pmhZNlncT4kKhY3GvpQpmg48e0m0FeuA00pzpH5fKGSEZgel0
	 Degg87cUO4RDzF1x8367TVA8AajCz8U2qIZEBKHNLNzYNHwRs+mTTL81zVqMNHZ1Ud
	 sKeAEMtpKvfKw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9740717E1286;
	Tue, 08 Dec 2026 22:09:03 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:37 -0500
Subject: [PATCH v5 5/8] media: v4l2-ctrls: Trace stateless controls when
 they are set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-ftrace-v5-5-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
In-Reply-To: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_130907_927964_4ADCFB20 
X-CRM114-Status: GOOD (  23.26  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a trace operation to struct v4l2_ctrl_type_ops. The standard
implementation, v4l2_ctrl_type_op_trace(), fires the v4l2_controls trace
events matching the stateless codec control type.

Call it from try_set_ext_ctrls_common() once the controls have been
successfully set or stored in a request. Each control set by userspace
is traced from its p_new value, along with the client_id of the file
handle that set it. Drivers that provide their own type_ops need to
implement the trace operation to get the events.

Only the active entries of the arrays embedded in the controls are
traced: the H.264 reference lists up to their active count, for the
slice types that use them, the valid H.264 DPB entries and the active
HEVC DPB entries.

Also remove the traces from visl, as the generic v4l2_controls traces
now cover it.

This allows all stateless drivers to inherit traceability, with just a
small overhead when the events are disabled.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/test-drivers/visl/visl-dec.c |  73 ---------------
 drivers/media/v4l2-core/v4l2-ctrls-api.c   |  15 +++
 drivers/media/v4l2-core/v4l2-ctrls-core.c  | 143 +++++++++++++++++++++++++++++
 include/media/v4l2-ctrls.h                 |  15 +++
 4 files changed, 173 insertions(+), 73 deletions(-)

diff --git a/drivers/media/test-drivers/visl/visl-dec.c b/drivers/media/test-drivers/visl/visl-dec.c
index 8c3fb397fef6..9517830fb3e8 100644
--- a/drivers/media/test-drivers/visl/visl-dec.c
+++ b/drivers/media/test-drivers/visl/visl-dec.c
@@ -12,7 +12,6 @@
 #include <linux/workqueue.h>
 #include <media/v4l2-mem2mem.h>
 #include <media/tpg/v4l2-tpg.h>
-#include <trace/events/v4l2_controls.h>
 
 #define LAST_BUF_IDX (V4L2_AV1_REF_LAST_FRAME - V4L2_AV1_REF_LAST_FRAME)
 #define LAST2_BUF_IDX (V4L2_AV1_REF_LAST2_FRAME - V4L2_AV1_REF_LAST_FRAME)
@@ -486,77 +485,6 @@ static void visl_tpg_fill(struct visl_ctx *ctx, struct visl_run *run)
 	}
 }
 
-static void visl_trace_ctrls(struct visl_ctx *ctx, struct visl_run *run)
-{
-	int i;
-	struct v4l2_fh *fh = &ctx->fh;
-
-	switch (ctx->current_codec) {
-	default:
-	case VISL_CODEC_NONE:
-		break;
-	case VISL_CODEC_FWHT:
-		trace_v4l2_ctrl_fwht_params(fh->client_id, run->fwht.params);
-		break;
-	case VISL_CODEC_MPEG2:
-		trace_v4l2_ctrl_mpeg2_sequence(fh->client_id, run->mpeg2.seq);
-		trace_v4l2_ctrl_mpeg2_picture(fh->client_id, run->mpeg2.pic);
-		trace_v4l2_ctrl_mpeg2_quantisation(fh->client_id, run->mpeg2.quant);
-		break;
-	case VISL_CODEC_VP8:
-		trace_v4l2_ctrl_vp8_frame(fh->client_id, run->vp8.frame);
-		trace_v4l2_ctrl_vp8_entropy(fh->client_id, run->vp8.frame);
-		break;
-	case VISL_CODEC_VP9:
-		trace_v4l2_ctrl_vp9_frame(fh->client_id, run->vp9.frame);
-		trace_v4l2_ctrl_vp9_compressed_hdr(fh->client_id, run->vp9.probs);
-		trace_v4l2_ctrl_vp9_compressed_coeff(fh->client_id, run->vp9.probs);
-		trace_v4l2_vp9_mv_probs(fh->client_id, &run->vp9.probs->mv);
-		break;
-	case VISL_CODEC_H264:
-		trace_v4l2_ctrl_h264_sps(fh->client_id, run->h264.sps);
-		trace_v4l2_ctrl_h264_pps(fh->client_id, run->h264.pps);
-		trace_v4l2_ctrl_h264_scaling_matrix(fh->client_id, run->h264.sm);
-		trace_v4l2_ctrl_h264_slice_params(fh->client_id, run->h264.spram);
-
-		for (i = 0; i < ARRAY_SIZE(run->h264.spram->ref_pic_list0); i++)
-			trace_v4l2_h264_ref_pic_list0(fh->client_id,
-						      &run->h264.spram->ref_pic_list0[i], i);
-		for (i = 0; i < ARRAY_SIZE(run->h264.spram->ref_pic_list0); i++)
-			trace_v4l2_h264_ref_pic_list1(fh->client_id,
-						      &run->h264.spram->ref_pic_list1[i], i);
-
-		trace_v4l2_ctrl_h264_decode_params(fh->client_id, run->h264.dpram);
-
-		for (i = 0; i < ARRAY_SIZE(run->h264.dpram->dpb); i++)
-			trace_v4l2_h264_dpb_entry(fh->client_id, &run->h264.dpram->dpb[i], i);
-
-		trace_v4l2_ctrl_h264_pred_weights(fh->client_id, run->h264.pwht);
-		break;
-	case VISL_CODEC_HEVC:
-		trace_v4l2_ctrl_hevc_sps(fh->client_id, run->hevc.sps);
-		trace_v4l2_ctrl_hevc_pps(fh->client_id, run->hevc.pps);
-		trace_v4l2_ctrl_hevc_slice_params(fh->client_id, run->hevc.spram);
-		trace_v4l2_ctrl_hevc_scaling_matrix(fh->client_id, run->hevc.sm);
-		trace_v4l2_ctrl_hevc_decode_params(fh->client_id, run->hevc.dpram);
-
-		for (i = 0; i < ARRAY_SIZE(run->hevc.dpram->dpb); i++)
-			trace_v4l2_hevc_dpb_entry(fh->client_id, &run->hevc.dpram->dpb[i], i);
-
-		trace_v4l2_hevc_pred_weight_table(fh->client_id,
-						  &run->hevc.spram->pred_weight_table);
-		trace_v4l2_ctrl_hevc_ext_sps_lt_rps(fh->client_id, run->hevc.rps_lt);
-		trace_v4l2_ctrl_hevc_ext_sps_st_rps(fh->client_id, run->hevc.rps_st);
-		break;
-	case VISL_CODEC_AV1:
-		trace_v4l2_ctrl_av1_sequence(fh->client_id, run->av1.seq);
-		trace_v4l2_ctrl_av1_frame(fh->client_id, run->av1.frame);
-		trace_v4l2_ctrl_av1_film_grain(fh->client_id, run->av1.grain);
-		trace_v4l2_ctrl_av1_tile_group_entry(fh->client_id, run->av1.tge);
-		break;
-	}
-}
-
 void visl_device_run(void *priv)
 {
 	struct visl_ctx *ctx = priv;
@@ -633,7 +561,6 @@ void visl_device_run(void *priv)
 		      run.dst->sequence, run.dst->vb2_buf.timestamp);
 
 	visl_tpg_fill(ctx, &run);
-	visl_trace_ctrls(ctx, &run);
 
 	if (bitstream_trace_frame_start > -1 &&
 	    run.dst->sequence >= bitstream_trace_frame_start &&
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-api.c b/drivers/media/v4l2-core/v4l2-ctrls-api.c
index 93d8d4012d0f..cdb6f87e129e 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-api.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-api.c
@@ -523,6 +523,12 @@ int v4l2_g_ext_ctrls(struct v4l2_ctrl_handler *hdl, struct video_device *vdev,
 }
 EXPORT_SYMBOL(v4l2_g_ext_ctrls);
 
+static void trace_ext_ctrl(struct v4l2_fh *fh, const struct v4l2_ctrl *ctrl)
+{
+	if (fh && ctrl->type_ops->trace)
+		ctrl->type_ops->trace(fh, ctrl, ctrl->p_new);
+}
+
 /* Validate a new control */
 static int validate_new(const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr p_new)
 {
@@ -711,6 +717,15 @@ int try_set_ext_ctrls_common(struct v4l2_fh *fh,
 				idx = helpers[idx].next;
 			} while (!ret && idx);
 		}
+
+		if (!ret && set) {
+			idx = i;
+			do {
+				trace_ext_ctrl(fh, helpers[idx].ref->ctrl);
+				idx = helpers[idx].next;
+			} while (idx);
+		}
+
 		v4l2_ctrl_unlock(master);
 	}
 
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index 6e751a043a21..2b5d4e19220b 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -10,8 +10,11 @@
 #include <linux/slab.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-fh.h>
 #include <media/v4l2-fwnode.h>
 
+#include <trace/events/v4l2_controls.h>
+
 #include "v4l2-ctrls-priv.h"
 
 static const union v4l2_ctrl_ptr ptr_null;
@@ -1546,12 +1549,152 @@ int v4l2_ctrl_type_op_validate(const struct v4l2_ctrl *ctrl,
 }
 EXPORT_SYMBOL(v4l2_ctrl_type_op_validate);
 
+void v4l2_ctrl_type_op_trace(const struct v4l2_fh *fh,
+			     const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr)
+{
+	int i;
+
+	switch ((u32)ctrl->type) {
+	case V4L2_CTRL_TYPE_FWHT_PARAMS:
+		trace_v4l2_ctrl_fwht_params(fh->client_id, ptr.p_fwht_params);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_SEQUENCE:
+		trace_v4l2_ctrl_mpeg2_sequence(fh->client_id, ptr.p_mpeg2_sequence);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_PICTURE:
+		trace_v4l2_ctrl_mpeg2_picture(fh->client_id, ptr.p_mpeg2_picture);
+		break;
+	case V4L2_CTRL_TYPE_MPEG2_QUANTISATION:
+		trace_v4l2_ctrl_mpeg2_quantisation(fh->client_id, ptr.p_mpeg2_quantisation);
+		break;
+	case V4L2_CTRL_TYPE_VP8_FRAME:
+		trace_v4l2_ctrl_vp8_frame(fh->client_id, ptr.p_vp8_frame);
+		trace_v4l2_ctrl_vp8_entropy(fh->client_id, ptr.p_vp8_frame);
+		break;
+	case V4L2_CTRL_TYPE_VP9_FRAME:
+		trace_v4l2_ctrl_vp9_frame(fh->client_id, ptr.p_vp9_frame);
+		break;
+	case V4L2_CTRL_TYPE_VP9_COMPRESSED_HDR:
+		trace_v4l2_ctrl_vp9_compressed_hdr(fh->client_id, ptr.p_vp9_compressed_hdr_probs);
+		trace_v4l2_ctrl_vp9_compressed_coeff(fh->client_id,
+						     ptr.p_vp9_compressed_hdr_probs);
+		trace_v4l2_vp9_mv_probs(fh->client_id, &ptr.p_vp9_compressed_hdr_probs->mv);
+		break;
+	case V4L2_CTRL_TYPE_H264_SPS:
+		trace_v4l2_ctrl_h264_sps(fh->client_id, ptr.p_h264_sps);
+		break;
+	case V4L2_CTRL_TYPE_H264_PPS:
+		trace_v4l2_ctrl_h264_pps(fh->client_id, ptr.p_h264_pps);
+		break;
+	case V4L2_CTRL_TYPE_H264_SCALING_MATRIX:
+		trace_v4l2_ctrl_h264_scaling_matrix(fh->client_id, ptr.p_h264_scaling_matrix);
+		break;
+	case V4L2_CTRL_TYPE_H264_SLICE_PARAMS:
+	{
+		struct v4l2_ctrl_h264_slice_params *sp = ptr.p_h264_slice_params;
+		int num_l0 = 0, num_l1 = 0;
+
+		trace_v4l2_ctrl_h264_slice_params(fh->client_id, sp);
+
+		/*
+		 * Active counts are bounded by std_validate_compound(). List 0 is
+		 * only used by P, SP and B slices, list 1 only by B slices.
+		 */
+		if (sp->slice_type != V4L2_H264_SLICE_TYPE_I &&
+		    sp->slice_type != V4L2_H264_SLICE_TYPE_SI)
+			num_l0 = sp->num_ref_idx_l0_active_minus1 + 1;
+		if (sp->slice_type == V4L2_H264_SLICE_TYPE_B)
+			num_l1 = sp->num_ref_idx_l1_active_minus1 + 1;
+
+		for (i = 0; i < num_l0; i++)
+			trace_v4l2_h264_ref_pic_list0(fh->client_id, &sp->ref_pic_list0[i], i);
+		for (i = 0; i < num_l1; i++)
+			trace_v4l2_h264_ref_pic_list1(fh->client_id, &sp->ref_pic_list1[i], i);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_H264_DECODE_PARAMS:
+	{
+		struct v4l2_ctrl_h264_decode_params *dp = ptr.p_h264_decode_params;
+
+		trace_v4l2_ctrl_h264_decode_params(fh->client_id, dp);
+
+		for (i = 0; i < ARRAY_SIZE(dp->dpb); i++) {
+			if (dp->dpb[i].flags & V4L2_H264_DPB_ENTRY_FLAG_VALID)
+				trace_v4l2_h264_dpb_entry(fh->client_id, &dp->dpb[i], i);
+		}
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_H264_PRED_WEIGHTS:
+		trace_v4l2_ctrl_h264_pred_weights(fh->client_id, ptr.p_h264_pred_weights);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_SPS:
+		trace_v4l2_ctrl_hevc_sps(fh->client_id, ptr.p_hevc_sps);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_PPS:
+		trace_v4l2_ctrl_hevc_pps(fh->client_id, ptr.p_hevc_pps);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_SLICE_PARAMS:
+		trace_v4l2_ctrl_hevc_slice_params(fh->client_id, ptr.p_hevc_slice_params);
+		trace_v4l2_hevc_pred_weight_table(fh->client_id,
+						  &ptr.p_hevc_slice_params->pred_weight_table);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_SCALING_MATRIX:
+		trace_v4l2_ctrl_hevc_scaling_matrix(fh->client_id, ptr.p_hevc_scaling_matrix);
+		break;
+	case V4L2_CTRL_TYPE_HEVC_DECODE_PARAMS:
+	{
+		struct v4l2_ctrl_hevc_decode_params *dp = ptr.p_hevc_decode_params;
+
+		trace_v4l2_ctrl_hevc_decode_params(fh->client_id, dp);
+
+		for (i = 0; i < dp->num_active_dpb_entries; i++)
+			trace_v4l2_hevc_dpb_entry(fh->client_id, &dp->dpb[i], i);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_HEVC_EXT_SPS_ST_RPS:
+	{
+		const struct v4l2_ctrl_hevc_ext_sps_st_rps *st = ptr.p_const;
+
+		for (i = 0; i < ctrl->new_elems; i++)
+			trace_v4l2_ctrl_hevc_ext_sps_st_rps(fh->client_id, &st[i]);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_HEVC_EXT_SPS_LT_RPS:
+	{
+		const struct v4l2_ctrl_hevc_ext_sps_lt_rps *lt = ptr.p_const;
+
+		for (i = 0; i < ctrl->new_elems; i++)
+			trace_v4l2_ctrl_hevc_ext_sps_lt_rps(fh->client_id, &lt[i]);
+
+		break;
+	}
+	case V4L2_CTRL_TYPE_AV1_SEQUENCE:
+		trace_v4l2_ctrl_av1_sequence(fh->client_id, ptr.p_av1_sequence);
+		break;
+	case V4L2_CTRL_TYPE_AV1_FRAME:
+		trace_v4l2_ctrl_av1_frame(fh->client_id, ptr.p_av1_frame);
+		break;
+	case V4L2_CTRL_TYPE_AV1_FILM_GRAIN:
+		trace_v4l2_ctrl_av1_film_grain(fh->client_id, ptr.p_av1_film_grain);
+		break;
+	case V4L2_CTRL_TYPE_AV1_TILE_GROUP_ENTRY:
+		trace_v4l2_ctrl_av1_tile_group_entry(fh->client_id, ptr.p_av1_tile_group_entry);
+		break;
+	}
+}
+EXPORT_SYMBOL(v4l2_ctrl_type_op_trace);
+
 static const struct v4l2_ctrl_type_ops std_type_ops = {
 	.equal = v4l2_ctrl_type_op_equal,
 	.init = v4l2_ctrl_type_op_init,
 	.minimum = v4l2_ctrl_type_op_minimum,
 	.maximum = v4l2_ctrl_type_op_maximum,
 	.log = v4l2_ctrl_type_op_log,
+	.trace = v4l2_ctrl_type_op_trace,
 	.validate = v4l2_ctrl_type_op_validate,
 };
 
diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index 6e363262c868..976f9b05af9a 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -140,6 +140,7 @@ struct v4l2_ctrl_ops {
  * @minimum: set the value to the minimum value of the control.
  * @maximum: set the value to the maximum value of the control.
  * @log: log the value.
+ * @trace: trace the value of the control with Ftrace.
  * @validate: validate the value for ctrl->new_elems array elements.
  *	Return 0 on success and a negative value otherwise.
  */
@@ -153,6 +154,8 @@ struct v4l2_ctrl_type_ops {
 	void (*maximum)(const struct v4l2_ctrl *ctrl, u32 idx,
 			union v4l2_ctrl_ptr ptr);
 	void (*log)(const struct v4l2_ctrl *ctrl);
+	void (*trace)(const struct v4l2_fh *fh,
+		      const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
 	int (*validate)(const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
 };
 
@@ -1633,6 +1636,18 @@ void v4l2_ctrl_type_op_init(const struct v4l2_ctrl *ctrl, u32 from_idx,
  */
 void v4l2_ctrl_type_op_log(const struct v4l2_ctrl *ctrl);
 
+/**
+ * v4l2_ctrl_type_op_trace - Default v4l2_ctrl_type_ops trace callback.
+ *
+ * @fh: The v4l2_fh of the current context.
+ * @ctrl: The v4l2_ctrl pointer.
+ * @ptr: The v4l2 control value.
+ *
+ * Return: void
+ */
+void v4l2_ctrl_type_op_trace(const struct v4l2_fh *fh,
+			     const struct v4l2_ctrl *ctrl, union v4l2_ctrl_ptr ptr);
+
 /**
  * v4l2_ctrl_type_op_validate - Default v4l2_ctrl_type_ops validate callback.
  *

-- 
2.56.1


