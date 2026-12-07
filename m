Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C216C606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ByGCfFPz;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=RsBwQrow
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=S2N7/zfsMjDNMPHgPOD51ZXVeYL/zO0n739jRTmPcds=; b=ByGCfFPzT1wLAw
	voLv3g1AF/A1wuFg8S6olztVJ1bdC7lqxBPt4ZZoCl7ndUl8rn+A3DxVnXROWzQchabZ7OqW4Op7N
	yY+Z1SwwG1Jfr4QbgRcT5ch5YtIfFsvs47MwnFVaOvCwNoFi1C/GmcmqNIFCkAGJO86YGoVUnQRkO
	a+ztNYw71L2ivMFO6za6s7QKycicT7LpfanTHY6YJZnIZZkRicDRF9VvTbrP/HQzORmb8gy+PLGCY
	Ja6y0J923YHTqeQ6kx2jlsWo8nZpJtzzKkicSJ+1tENjM1zxY+qf7170p9x2FQyro0zCAn/byy8qn
	EvKekXppKPNkIQ8vtdPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNj-00000005uCJ-1WXG;
	Mon, 07 Dec 2026 14:07:55 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZNg-00000005uAC-1WE6;
	Mon, 07 Dec 2026 14:07:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796652470;
	bh=4gtkhPzwBDly1mNhFUBziTyKpcrAlNkz9h6B/EINL7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RsBwQrowNFbXl4OFtHQ19is0bsi+51bf+qy4f/HJfYA4mD0k5dgvvIjMry/238BIe
	 MNr+IjHmwSEeVWxtYSiBK98+W4n8AyLyroqkoBIjnJGkrYwofYjxjEgUHb04YBF5k3
	 sXKtwc11zeIRXMmUEv3V2rcCEzqYYtDeoQ8dmdux4ZPLiu8elY2HI7UyrvH2BeuXhI
	 x+OCVOo8eWt/OrFZny1+sQyJwABMcZcGNO0IqnfMRJsIpoOTfxBI7mQ2Gb3U2RUzfe
	 DnsNk6P+uLSW8pq++eh4FVwHOGGwPe+0o5Upw0EEb2uob164ugqgG3kYUv9tR59EAu
	 P8p8Ikmq1RXYw==
Received: from benjamin-XPS-13-9310 (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 1044E17E0BDC;
	Mon, 07 Dec 2026 15:07:50 +0100 (CET)
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
To: nicolas.dufresne@collabora.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	heiko@sntech.de
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@collabora.com,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>
Subject: [PATCH v4 1/4] media: verisilicon: Use hantro_decoded_buffer struct to store all buffer addresses
Date: Mon,  7 Dec 2026 15:07:40 +0100
Message-ID: <20261207140744.63544-2-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
References: <20261207140744.63544-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_060752_718415_C4D4EC8E 
X-CRM114-Status: GOOD (  20.08  )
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

Use hantro_decoded_buffer structure to store all the buffers addresses like
luma, chroma, motion vectors and reference frame compression.
This avoid to compute offsets each time a reference frame is used.
Next it will allow to split motion vector allocation from frame allocation.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h   |  4 +-
 .../media/platform/verisilicon/hantro_drv.c   | 10 ++--
 .../verisilicon/hantro_g1_mpeg2_dec.c         | 22 ++++---
 .../platform/verisilicon/hantro_g1_vp8_dec.c  | 34 ++++++-----
 .../platform/verisilicon/hantro_g2_hevc_dec.c | 58 +++++++++----------
 .../media/platform/verisilicon/hantro_h264.c  | 13 ++---
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c  | 22 ++++---
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c    | 34 +++++++----
 8 files changed, 112 insertions(+), 85 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 08c85053cebe9..fab28f9aff637 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -331,6 +331,8 @@ struct hantro_decoded_buffer {
 	dma_addr_t luma_addr;
 	dma_addr_t chroma_addr;
 	dma_addr_t mv_addr;
+	dma_addr_t rfc_luma_addr;
+	dma_addr_t rfc_chroma_addr;
 	int bit_depth;
 };
 
@@ -446,7 +448,7 @@ static __always_inline void hantro_reg_write_relaxed(struct hantro_dev *vpu,
 }
 
 void *hantro_get_ctrl(struct hantro_ctx *ctx, u32 id);
-dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts);
+struct hantro_decoded_buffer *hantro_get_ref(struct hantro_ctx *ctx, u64 ts);
 
 static inline struct vb2_v4l2_buffer *
 hantro_get_src_buf(struct hantro_ctx *ctx)
diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5e..d6097b7ddd353 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -44,15 +44,15 @@ void *hantro_get_ctrl(struct hantro_ctx *ctx, u32 id)
 	return ctrl ? ctrl->p_cur.p : NULL;
 }
 
-dma_addr_t hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
+struct hantro_decoded_buffer *hantro_get_ref(struct hantro_ctx *ctx, u64 ts)
 {
 	struct vb2_queue *q = v4l2_m2m_get_dst_vq(ctx->fh.m2m_ctx);
-	struct vb2_buffer *buf;
+	struct vb2_buffer *buf = vb2_find_buffer(q, ts);
 
-	buf = vb2_find_buffer(q, ts);
 	if (!buf)
-		return 0;
-	return hantro_get_dec_buf_addr(ctx, buf);
+		return NULL;
+
+	return vb2_to_hantro_decoded_buf(buf);
 }
 
 static const struct v4l2_event hantro_eos_event = {
diff --git a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
index 5f1ce21fa6e3c..cddb8dbee1762 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_mpeg2_dec.c
@@ -96,17 +96,22 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 				const struct v4l2_ctrl_mpeg2_picture *pic)
 {
 	dma_addr_t forward_addr = 0, backward_addr = 0;
-	dma_addr_t current_addr, addr;
+	struct hantro_decoded_buffer *ref;
+	dma_addr_t addr;
 	bool second_field;
 
 	second_field = hantro_mpeg2_dec_second_field(ctx, pic, src_buf->timestamp);
 
 	switch (pic->picture_coding_type) {
 	case V4L2_MPEG2_PIC_CODING_TYPE_B:
-		backward_addr = hantro_get_ref(ctx, pic->backward_ref_ts);
+		ref = hantro_get_ref(ctx, pic->backward_ref_ts);
+		if (ref)
+			backward_addr = ref->luma_addr;
 		fallthrough;
 	case V4L2_MPEG2_PIC_CODING_TYPE_P:
-		forward_addr = hantro_get_ref(ctx, pic->forward_ref_ts);
+		ref = hantro_get_ref(ctx, pic->forward_ref_ts);
+		if (ref)
+			forward_addr = ref->luma_addr;
 	}
 
 	/* Source bitstream buffer */
@@ -115,16 +120,17 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 
 	/* Destination frame buffer */
 	addr = hantro_get_dec_buf_addr(ctx, dst_buf);
-	current_addr = addr;
+	ref = vb2_to_hantro_decoded_buf(dst_buf);
+	ref->luma_addr = addr;
 
 	if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD)
 		addr += ALIGN(ctx->dst_fmt.width, 16);
 	vdpu_write_relaxed(vpu, addr, G1_REG_DEC_OUT_BASE);
 
 	if (!forward_addr)
-		forward_addr = current_addr;
+		forward_addr = ref->luma_addr;
 	if (!backward_addr)
-		backward_addr = current_addr;
+		backward_addr = ref->luma_addr;
 
 	/* Set forward ref frame (top/bottom field) */
 	if (pic->picture_structure == V4L2_MPEG2_PIC_FRAME ||
@@ -134,9 +140,9 @@ hantro_g1_mpeg2_dec_set_buffers(struct hantro_dev *vpu, struct hantro_ctx *ctx,
 		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER1_BASE);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD) {
 		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER0_BASE);
-		vdpu_write_relaxed(vpu, current_addr, G1_REG_REFER1_BASE);
+		vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_REFER1_BASE);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD) {
-		vdpu_write_relaxed(vpu, current_addr, G1_REG_REFER0_BASE);
+		vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_REFER0_BASE);
 		vdpu_write_relaxed(vpu, forward_addr, G1_REG_REFER1_BASE);
 	}
 
diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index e866ff86019a0..2a33aafde2638 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -371,36 +371,43 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		    struct vb2_v4l2_buffer *vb2_dst)
 {
 	struct hantro_dev *vpu = ctx->dev;
-	dma_addr_t ref;
-
+	struct hantro_decoded_buffer *ref;
+	dma_addr_t addr;
 
 	ref = hantro_get_ref(ctx, hdr->last_frame_ts);
 	if (!ref) {
 		vpu_debug(0, "failed to find last frame ts=%llu\n",
 			  hdr->last_frame_ts);
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	} else {
+		addr = ref->luma_addr;
 	}
-	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(0));
+	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(0));
 
 	ref = hantro_get_ref(ctx, hdr->golden_frame_ts);
 	if (!ref && hdr->golden_frame_ts)
 		vpu_debug(0, "failed to find golden frame ts=%llu\n",
 			  hdr->golden_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	else
+		addr = ref->luma_addr;
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN)
-		ref |= G1_REG_ADDR_REF_TOPC_E;
-	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(4));
+		addr |= G1_REG_ADDR_REF_TOPC_E;
+	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(4));
 
 	ref = hantro_get_ref(ctx, hdr->alt_frame_ts);
 	if (!ref && hdr->alt_frame_ts)
 		vpu_debug(0, "failed to find alt frame ts=%llu\n",
 			  hdr->alt_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	else
+		addr = ref->luma_addr;
+
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT)
-		ref |= G1_REG_ADDR_REF_TOPC_E;
-	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(5));
+		addr |= G1_REG_ADDR_REF_TOPC_E;
+	vdpu_write_relaxed(vpu, addr, G1_REG_ADDR_REF(5));
 }
 
 static void cfg_buffers(struct hantro_ctx *ctx,
@@ -409,7 +416,7 @@ static void cfg_buffers(struct hantro_ctx *ctx,
 {
 	const struct v4l2_vp8_segment *seg = &hdr->segment;
 	struct hantro_dev *vpu = ctx->dev;
-	dma_addr_t dst_dma;
+	struct hantro_decoded_buffer *ref;
 	u32 reg;
 
 	/* Set probability table buffer address */
@@ -425,8 +432,9 @@ static void cfg_buffers(struct hantro_ctx *ctx,
 	}
 	vdpu_write_relaxed(vpu, reg, G1_REG_FWD_PIC(0));
 
-	dst_dma = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
-	vdpu_write_relaxed(vpu, dst_dma, G1_REG_ADDR_DST);
+	ref = vb2_to_hantro_decoded_buf(&vb2_dst->vb2_buf);
+	ref->luma_addr = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
+	vdpu_write_relaxed(vpu, ref->luma_addr, G1_REG_ADDR_DST);
 }
 
 int hantro_g1_vp8_dec_run(struct hantro_ctx *ctx)
diff --git a/drivers/media/platform/verisilicon/hantro_g2_hevc_dec.c b/drivers/media/platform/verisilicon/hantro_g2_hevc_dec.c
index eeea285596dca..295bcee3f5d23 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_hevc_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_hevc_dec.c
@@ -379,11 +379,10 @@ static int set_ref(struct hantro_ctx *ctx)
 	const struct v4l2_ctrl_hevc_pps *pps = ctrls->pps;
 	const struct v4l2_ctrl_hevc_decode_params *decode_params = ctrls->decode_params;
 	const struct v4l2_hevc_dpb_entry *dpb = decode_params->dpb;
-	dma_addr_t luma_addr, chroma_addr, mv_addr = 0;
-	dma_addr_t compress_luma_addr, compress_chroma_addr = 0;
+	dma_addr_t luma_addr = 0;
 	struct hantro_dev *vpu = ctx->dev;
+	struct hantro_decoded_buffer *dst, *ref;
 	struct vb2_v4l2_buffer *vb2_dst;
-	struct hantro_decoded_buffer *dst;
 	size_t cr_offset = hantro_g2_chroma_offset(ctx);
 	size_t mv_offset = hantro_g2_motion_vectors_offset(ctx);
 	size_t compress_luma_offset = hantro_g2_luma_compress_offset(ctx);
@@ -452,23 +451,19 @@ static int set_ref(struct hantro_ctx *ctx)
 	dpb_longterm_e = 0;
 	for (i = 0; i < decode_params->num_active_dpb_entries &&
 	     i < (V4L2_HEVC_DPB_ENTRIES_NUM_MAX - 1); i++) {
-		luma_addr = hantro_get_ref(ctx, dpb[i].timestamp);
-		if (!luma_addr)
-			return -ENOMEM;
 
-		chroma_addr = luma_addr + cr_offset;
-		mv_addr = luma_addr + mv_offset;
-		compress_luma_addr = luma_addr + compress_luma_offset;
-		compress_chroma_addr = luma_addr + compress_chroma_offset;
+		ref = hantro_get_ref(ctx, dpb[i].timestamp);
+		if (!ref)
+			return -EINVAL;
 
 		if (dpb[i].flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE)
 			dpb_longterm_e |= BIT(V4L2_HEVC_DPB_ENTRIES_NUM_MAX - 1 - i);
 
-		hantro_write_addr(vpu, G2_REF_LUMA_ADDR(i), luma_addr);
-		hantro_write_addr(vpu, G2_REF_CHROMA_ADDR(i), chroma_addr);
-		hantro_write_addr(vpu, G2_REF_MV_ADDR(i), mv_addr);
-		hantro_write_addr(vpu, G2_REF_COMP_LUMA_ADDR(i), compress_luma_addr);
-		hantro_write_addr(vpu, G2_REF_COMP_CHROMA_ADDR(i), compress_chroma_addr);
+		hantro_write_addr(vpu, G2_REF_LUMA_ADDR(i), ref->luma_addr);
+		hantro_write_addr(vpu, G2_REF_CHROMA_ADDR(i), ref->chroma_addr);
+		hantro_write_addr(vpu, G2_REF_MV_ADDR(i), ref->mv_addr);
+		hantro_write_addr(vpu, G2_REF_COMP_LUMA_ADDR(i), ref->rfc_luma_addr);
+		hantro_write_addr(vpu, G2_REF_COMP_CHROMA_ADDR(i), ref->rfc_chroma_addr);
 	}
 
 	vb2_dst = hantro_get_dst_buf(ctx);
@@ -477,22 +472,23 @@ static int set_ref(struct hantro_ctx *ctx)
 	if (!luma_addr)
 		return -ENOMEM;
 
-	chroma_addr = luma_addr + cr_offset;
-	mv_addr = luma_addr + mv_offset;
-	compress_luma_addr = luma_addr + compress_luma_offset;
-	compress_chroma_addr = luma_addr + compress_chroma_offset;
-
-	hantro_write_addr(vpu, G2_REF_LUMA_ADDR(i), luma_addr);
-	hantro_write_addr(vpu, G2_REF_CHROMA_ADDR(i), chroma_addr);
-	hantro_write_addr(vpu, G2_REF_MV_ADDR(i), mv_addr);
-	hantro_write_addr(vpu, G2_REF_COMP_LUMA_ADDR(i), compress_luma_addr);
-	hantro_write_addr(vpu, G2_REF_COMP_CHROMA_ADDR(i++), compress_chroma_addr);
-
-	hantro_write_addr(vpu, G2_OUT_LUMA_ADDR, luma_addr);
-	hantro_write_addr(vpu, G2_OUT_CHROMA_ADDR, chroma_addr);
-	hantro_write_addr(vpu, G2_OUT_MV_ADDR, mv_addr);
-	hantro_write_addr(vpu, G2_OUT_COMP_LUMA_ADDR, compress_luma_addr);
-	hantro_write_addr(vpu, G2_OUT_COMP_CHROMA_ADDR, compress_chroma_addr);
+	dst->luma_addr = luma_addr;
+	dst->chroma_addr = luma_addr + cr_offset;
+	dst->mv_addr = luma_addr + mv_offset;
+	dst->rfc_luma_addr = luma_addr + compress_luma_offset;
+	dst->rfc_chroma_addr = luma_addr + compress_chroma_offset;
+
+	hantro_write_addr(vpu, G2_REF_LUMA_ADDR(i), dst->luma_addr);
+	hantro_write_addr(vpu, G2_REF_CHROMA_ADDR(i), dst->chroma_addr);
+	hantro_write_addr(vpu, G2_REF_MV_ADDR(i), dst->mv_addr);
+	hantro_write_addr(vpu, G2_REF_COMP_LUMA_ADDR(i), dst->rfc_luma_addr);
+	hantro_write_addr(vpu, G2_REF_COMP_CHROMA_ADDR(i++), dst->rfc_chroma_addr);
+
+	hantro_write_addr(vpu, G2_OUT_LUMA_ADDR, dst->luma_addr);
+	hantro_write_addr(vpu, G2_OUT_CHROMA_ADDR, dst->chroma_addr);
+	hantro_write_addr(vpu, G2_OUT_MV_ADDR, dst->mv_addr);
+	hantro_write_addr(vpu, G2_OUT_COMP_LUMA_ADDR, dst->rfc_luma_addr);
+	hantro_write_addr(vpu, G2_OUT_COMP_CHROMA_ADDR, dst->rfc_chroma_addr);
 
 	for (; i < V4L2_HEVC_DPB_ENTRIES_NUM_MAX; i++) {
 		hantro_write_addr(vpu, G2_REF_LUMA_ADDR(i), 0);
diff --git a/drivers/media/platform/verisilicon/hantro_h264.c b/drivers/media/platform/verisilicon/hantro_h264.c
index 3da3083182fb6..3bb8c8d87e649 100644
--- a/drivers/media/platform/verisilicon/hantro_h264.c
+++ b/drivers/media/platform/verisilicon/hantro_h264.c
@@ -357,24 +357,23 @@ dma_addr_t hantro_h264_get_ref_buf(struct hantro_ctx *ctx,
 				   unsigned int dpb_idx)
 {
 	struct v4l2_h264_dpb_entry *dpb = ctx->h264_dec.dpb;
-	dma_addr_t dma_addr = 0;
+	struct hantro_decoded_buffer *ref;
 	s32 cur_poc = ctx->h264_dec.cur_poc;
 	u32 flags;
 
 	if (dpb[dpb_idx].flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)
-		dma_addr = hantro_get_ref(ctx, dpb[dpb_idx].reference_ts);
+		ref = hantro_get_ref(ctx, dpb[dpb_idx].reference_ts);
 
-	if (!dma_addr) {
+	if (!ref) {
 		struct vb2_v4l2_buffer *dst_buf;
-		struct vb2_buffer *buf;
 
 		/*
 		 * If a DPB entry is unused or invalid, address of current
 		 * destination buffer is returned.
 		 */
 		dst_buf = hantro_get_dst_buf(ctx);
-		buf = &dst_buf->vb2_buf;
-		dma_addr = hantro_get_dec_buf_addr(ctx, buf);
+		ref = vb2_to_hantro_decoded_buf(&dst_buf->vb2_buf);
+		ref->luma_addr = hantro_get_dec_buf_addr(ctx, &dst_buf->vb2_buf);
 	}
 
 	flags = dpb[dpb_idx].flags & V4L2_H264_DPB_ENTRY_FLAG_FIELD ? 0x2 : 0;
@@ -382,7 +381,7 @@ dma_addr_t hantro_h264_get_ref_buf(struct hantro_ctx *ctx,
 		 abs(dpb[dpb_idx].bottom_field_order_cnt - cur_poc) ?
 		 0x1 : 0;
 
-	return dma_addr | flags;
+	return ref->luma_addr | flags;
 }
 
 u16 hantro_h264_get_ref_nbr(struct hantro_ctx *ctx, unsigned int dpb_idx)
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
index 57907dd5ea9c7..d875d33d15a55 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_mpeg2_dec.c
@@ -99,17 +99,22 @@ rockchip_vpu2_mpeg2_dec_set_buffers(struct hantro_dev *vpu,
 				    const struct v4l2_ctrl_mpeg2_picture *pic)
 {
 	dma_addr_t forward_addr = 0, backward_addr = 0;
-	dma_addr_t current_addr, addr;
+	struct hantro_decoded_buffer *ref;
+	dma_addr_t addr;
 	bool second_field;
 
 	second_field = hantro_mpeg2_dec_second_field(ctx, pic, src_buf->timestamp);
 
 	switch (pic->picture_coding_type) {
 	case V4L2_MPEG2_PIC_CODING_TYPE_B:
-		backward_addr = hantro_get_ref(ctx, pic->backward_ref_ts);
+		ref = hantro_get_ref(ctx, pic->backward_ref_ts);
+		if (ref)
+			backward_addr = ref->luma_addr;
 		fallthrough;
 	case V4L2_MPEG2_PIC_CODING_TYPE_P:
-		forward_addr = hantro_get_ref(ctx, pic->forward_ref_ts);
+		ref = hantro_get_ref(ctx, pic->forward_ref_ts);
+		if (ref)
+			forward_addr = ref->luma_addr;
 	}
 
 	/* Source bitstream buffer */
@@ -118,16 +123,17 @@ rockchip_vpu2_mpeg2_dec_set_buffers(struct hantro_dev *vpu,
 
 	/* Destination frame buffer */
 	addr = vb2_dma_contig_plane_dma_addr(dst_buf, 0);
-	current_addr = addr;
+	ref = vb2_to_hantro_decoded_buf(dst_buf);
+	ref->luma_addr = addr;
 
 	if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD)
 		addr += ALIGN(ctx->dst_fmt.width, 16);
 	vdpu_write_relaxed(vpu, addr, VDPU_REG_DEC_OUT_BASE);
 
 	if (!forward_addr)
-		forward_addr = current_addr;
+		forward_addr = ref->luma_addr;
 	if (!backward_addr)
-		backward_addr = current_addr;
+		backward_addr = ref->luma_addr;
 
 	/* Set forward ref frame (top/bottom field) */
 	if (pic->picture_structure == V4L2_MPEG2_PIC_FRAME ||
@@ -137,9 +143,9 @@ rockchip_vpu2_mpeg2_dec_set_buffers(struct hantro_dev *vpu,
 		vdpu_write_relaxed(vpu, forward_addr, VDPU_REG_REFER1_BASE);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_TOP_FIELD) {
 		vdpu_write_relaxed(vpu, forward_addr, VDPU_REG_REFER0_BASE);
-		vdpu_write_relaxed(vpu, current_addr, VDPU_REG_REFER1_BASE);
+		vdpu_write_relaxed(vpu, ref->luma_addr, VDPU_REG_REFER1_BASE);
 	} else if (pic->picture_structure == V4L2_MPEG2_PIC_BOTTOM_FIELD) {
-		vdpu_write_relaxed(vpu, current_addr, VDPU_REG_REFER0_BASE);
+		vdpu_write_relaxed(vpu, ref->luma_addr, VDPU_REG_REFER0_BASE);
 		vdpu_write_relaxed(vpu, forward_addr, VDPU_REG_REFER1_BASE);
 	}
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
index 15f4872dd2bdd..94317c41002b5 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu2_hw_vp8_dec.c
@@ -448,35 +448,44 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		    struct vb2_v4l2_buffer *vb2_dst)
 {
 	struct hantro_dev *vpu = ctx->dev;
-	dma_addr_t ref;
+	struct hantro_decoded_buffer *ref;
+	dma_addr_t addr;
 
 	ref = hantro_get_ref(ctx, hdr->last_frame_ts);
 	if (!ref) {
 		vpu_debug(0, "failed to find last frame ts=%llu\n",
 			  hdr->last_frame_ts);
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	} else {
+		addr = ref->luma_addr;
 	}
-	vdpu_write_relaxed(vpu, ref, VDPU_REG_VP8_ADDR_REF0);
+	vdpu_write_relaxed(vpu, addr, VDPU_REG_VP8_ADDR_REF0);
 
 	ref = hantro_get_ref(ctx, hdr->golden_frame_ts);
 	if (!ref && hdr->golden_frame_ts)
 		vpu_debug(0, "failed to find golden frame ts=%llu\n",
 			  hdr->golden_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	else
+		addr = ref->luma_addr;
+
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN)
-		ref |= VDPU_REG_VP8_GREF_SIGN_BIAS;
-	vdpu_write_relaxed(vpu, ref, VDPU_REG_VP8_ADDR_REF2_5(2));
+		addr |= VDPU_REG_VP8_GREF_SIGN_BIAS;
+	vdpu_write_relaxed(vpu, addr, VDPU_REG_VP8_ADDR_REF2_5(2));
 
 	ref = hantro_get_ref(ctx, hdr->alt_frame_ts);
 	if (!ref && hdr->alt_frame_ts)
 		vpu_debug(0, "failed to find alt frame ts=%llu\n",
 			  hdr->alt_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	else
+		addr = ref->luma_addr;
+
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT)
-		ref |= VDPU_REG_VP8_AREF_SIGN_BIAS;
-	vdpu_write_relaxed(vpu, ref, VDPU_REG_VP8_ADDR_REF2_5(3));
+		addr |= VDPU_REG_VP8_AREF_SIGN_BIAS;
+	vdpu_write_relaxed(vpu, addr, VDPU_REG_VP8_ADDR_REF2_5(3));
 }
 
 static void cfg_buffers(struct hantro_ctx *ctx,
@@ -485,7 +494,7 @@ static void cfg_buffers(struct hantro_ctx *ctx,
 {
 	const struct v4l2_vp8_segment *seg = &hdr->segment;
 	struct hantro_dev *vpu = ctx->dev;
-	dma_addr_t dst_dma;
+	struct hantro_decoded_buffer *ref;
 	u32 reg;
 
 	/* Set probability table buffer address */
@@ -502,8 +511,9 @@ static void cfg_buffers(struct hantro_ctx *ctx,
 	vdpu_write_relaxed(vpu, reg, VDPU_REG_VP8_SEGMENT_VAL);
 
 	/* set output frame buffer address */
-	dst_dma = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
-	vdpu_write_relaxed(vpu, dst_dma, VDPU_REG_ADDR_DST);
+	ref = vb2_to_hantro_decoded_buf(&vb2_dst->vb2_buf);
+	ref->luma_addr = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+	vdpu_write_relaxed(vpu, ref->luma_addr, VDPU_REG_ADDR_DST);
 }
 
 int rockchip_vpu2_vp8_dec_run(struct hantro_ctx *ctx)
-- 
2.53.0


