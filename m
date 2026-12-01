Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E9D606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MV8cpGzQ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=dLoQezXC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RvI6PUn01DsFVT7AfZ3zKv2MG+GPEfDg1dxk9ajuNYk=; b=MV8cpGzQXeiDWk
	dGNNAnyd+p5rvqMG1wnI4s3o736VQJSF8VobmSr3pHloQLJM5o4+Sk5ZiM6jeDQTHFl5t8OQz3ubR
	t8ZB6AnA1pt6xWg3r+ejkze8ja6O327ekgX2g9IhlQ59Gme2+0JObgyDOJpePSwSDMpXHBq1QRGwJ
	Vx/x0znqzcwsGsTiZRRDEIazx5aIcXWAyW+FqMQq0+sWUN5tgtQiGC0n0jFI7h6WRXa+xNbYZSHnT
	EEZHH/0jnKXbEVKGTmzA1eybNvr+2aAcq86Eufl/PiwRiFw1367HWr1zGDKjMq5RLO6rqPYIyBSVY
	BgA6+Dv25NkZlk5PTnNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR83-00000008nx9-1uwh;
	Tue, 01 Dec 2026 16:54:55 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR7z-00000008nrT-2wIj;
	Tue, 01 Dec 2026 16:54:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796144089;
	bh=CjEB0sUp+qSSqUnfq1FR3uRkHgz+31Fja48NaK3RINE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dLoQezXCl6Lab2OLXaIjRbrQ/aRwrkkINf+l636Bv/EcgPA31vYvmK9Bxk0IwwzGI
	 5SQ96bctRnBFdO0V47AGjFz13QJgkOR8piKLefoiGp4KxIVVN6u8y10jDro9l1CBKD
	 ececcXDmn/cETjd5ogR3M3nL2qmwQd31f0P0p+vCdlK3ZLzvEe6SuknW46q3uJSU6+
	 TzqH6QXTxI8TK6CHCEPyGWQjpsETsvfpFzffRJeG40K1B+25i8zy4YQHT4ATuhtBBL
	 4KJpaX5WEpeKnVC3v+j8Lp3ALkglJxEEfmurxkt5QRoawINXDV0wY4majGr7ZfxF2e
	 pA4Lox9qjg04g==
Received: from benjamin-XPS-13-9310.home (unknown [100.64.1.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: benjamin.gaignard)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D45EE17E0390;
	Tue, 01 Dec 2026 17:54:48 +0100 (CET)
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
Subject: [PATCH v1 2/2] media: verisilicon: Get ride of hantro_vp9_decoded_buffer_info structure
Date: Tue,  1 Dec 2026 17:54:42 +0100
Message-ID: <20261201165442.235578-3-benjamin.gaignard@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
References: <20261201165442.235578-1-benjamin.gaignard@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_085451_963539_AE8FFC62 
X-CRM114-Status: GOOD (  13.13  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Remove hantro_vp9_decoded_buffer_info structure to simplify driver code.
Only compute once luma, chroma and motion vectors buffer addresses.

Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h   | 15 +----
 .../platform/verisilicon/hantro_g2_vp9_dec.c  | 63 ++++++++-----------
 2 files changed, 29 insertions(+), 49 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index bf99187ba7c6..08c85053cebe 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -323,24 +323,15 @@ struct hantro_postproc_regs {
 	struct hantro_reg input_height_ext;
 };
 
-struct hantro_vp9_decoded_buffer_info {
-	/* Info needed when the decoded frame serves as a reference frame. */
-	unsigned short width;
-	unsigned short height;
-	size_t chroma_offset;
-	size_t mv_offset;
-	u32 bit_depth : 4;
-};
-
 struct hantro_decoded_buffer {
 	/* Must be the first field in this struct. */
 	struct v4l2_m2m_buffer base;
+	unsigned short width;
+	unsigned short height;
 	dma_addr_t luma_addr;
 	dma_addr_t chroma_addr;
 	dma_addr_t mv_addr;
-	union {
-		struct hantro_vp9_decoded_buffer_info vp9;
-	};
+	int bit_depth;
 };
 
 /* Logging helpers */
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e85..8de51e94997b 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -109,9 +109,9 @@ get_ref_buf(struct hantro_ctx *ctx, struct vb2_v4l2_buffer *dst, u64 timestamp)
 static void update_dec_buf_info(struct hantro_decoded_buffer *buf,
 				const struct v4l2_ctrl_vp9_frame *dec_params)
 {
-	buf->vp9.width = dec_params->frame_width_minus_1 + 1;
-	buf->vp9.height = dec_params->frame_height_minus_1 + 1;
-	buf->vp9.bit_depth = dec_params->bit_depth;
+	buf->width = dec_params->frame_width_minus_1 + 1;
+	buf->height = dec_params->frame_height_minus_1 + 1;
+	buf->bit_depth = dec_params->bit_depth;
 }
 
 static void update_ctx_cur_info(struct hantro_vp9_dec_hw_ctx *vp9_ctx,
@@ -129,22 +129,18 @@ static void config_output(struct hantro_ctx *ctx,
 			  struct hantro_decoded_buffer *dst,
 			  const struct v4l2_ctrl_vp9_frame *dec_params)
 {
-	dma_addr_t luma_addr, chroma_addr, mv_addr;
-
 	hantro_reg_write(ctx->dev, &g2_out_dis, 0);
 	if (!ctx->dev->variant->legacy_regs)
 		hantro_reg_write(ctx->dev, &g2_output_format, 0);
 
-	luma_addr = hantro_get_dec_buf_addr(ctx, &dst->base.vb.vb2_buf);
-	hantro_write_addr(ctx->dev, G2_OUT_LUMA_ADDR, luma_addr);
+	dst->luma_addr = hantro_get_dec_buf_addr(ctx, &dst->base.vb.vb2_buf);
+	hantro_write_addr(ctx->dev, G2_OUT_LUMA_ADDR, dst->luma_addr);
 
-	chroma_addr = luma_addr + hantro_g2_chroma_offset(ctx);
-	hantro_write_addr(ctx->dev, G2_OUT_CHROMA_ADDR, chroma_addr);
-	dst->vp9.chroma_offset = hantro_g2_chroma_offset(ctx);
+	dst->chroma_addr = dst->luma_addr + hantro_g2_chroma_offset(ctx);
+	hantro_write_addr(ctx->dev, G2_OUT_CHROMA_ADDR, dst->chroma_addr);
 
-	mv_addr = luma_addr + hantro_g2_motion_vectors_offset(ctx);
-	hantro_write_addr(ctx->dev, G2_OUT_MV_ADDR, mv_addr);
-	dst->vp9.mv_offset = hantro_g2_motion_vectors_offset(ctx);
+	dst->mv_addr = dst->luma_addr + hantro_g2_motion_vectors_offset(ctx);
+	hantro_write_addr(ctx->dev, G2_OUT_MV_ADDR, dst->mv_addr);
 }
 
 struct hantro_vp9_ref_reg {
@@ -163,24 +159,20 @@ static void config_ref(struct hantro_ctx *ctx,
 		       u64 ref_ts)
 {
 	struct hantro_decoded_buffer *buf;
-	dma_addr_t luma_addr, chroma_addr;
 	u32 refw, refh;
 
 	buf = get_ref_buf(ctx, &dst->base.vb, ref_ts);
-	refw = buf->vp9.width;
-	refh = buf->vp9.height;
+	refw = buf->width;
+	refh = buf->height;
 
 	hantro_reg_write(ctx->dev, &ref_reg->width, refw);
 	hantro_reg_write(ctx->dev, &ref_reg->height, refh);
 
-	hantro_reg_write(ctx->dev, &ref_reg->hor_scale, (refw << 14) / dst->vp9.width);
-	hantro_reg_write(ctx->dev, &ref_reg->ver_scale, (refh << 14) / dst->vp9.height);
-
-	luma_addr = hantro_get_dec_buf_addr(ctx, &buf->base.vb.vb2_buf);
-	hantro_write_addr(ctx->dev, ref_reg->y_base, luma_addr);
+	hantro_reg_write(ctx->dev, &ref_reg->hor_scale, (refw << 14) / dst->width);
+	hantro_reg_write(ctx->dev, &ref_reg->ver_scale, (refh << 14) / dst->height);
 
-	chroma_addr = luma_addr + buf->vp9.chroma_offset;
-	hantro_write_addr(ctx->dev, ref_reg->c_base, chroma_addr);
+	hantro_write_addr(ctx->dev, ref_reg->y_base, buf->luma_addr);
+	hantro_write_addr(ctx->dev, ref_reg->c_base, buf->chroma_addr);
 }
 
 static void config_ref_registers(struct hantro_ctx *ctx,
@@ -215,15 +207,12 @@ static void config_ref_registers(struct hantro_ctx *ctx,
 			.c_base = G2_REF_CHROMA_ADDR(5),
 		},
 	};
-	dma_addr_t mv_addr;
 
 	config_ref(ctx, dst, &ref_regs[0], dec_params, dec_params->last_frame_ts);
 	config_ref(ctx, dst, &ref_regs[1], dec_params, dec_params->golden_frame_ts);
 	config_ref(ctx, dst, &ref_regs[2], dec_params, dec_params->alt_frame_ts);
 
-	mv_addr = hantro_get_dec_buf_addr(ctx, &mv_ref->base.vb.vb2_buf) +
-		  mv_ref->vp9.mv_offset;
-	hantro_write_addr(ctx->dev, G2_REF_MV_ADDR(0), mv_addr);
+	hantro_write_addr(ctx->dev, G2_REF_MV_ADDR(0), mv_ref->mv_addr);
 
 	hantro_reg_write(ctx->dev, &vp9_last_sign_bias,
 			 dec_params->ref_frame_sign_bias & V4L2_VP9_SIGN_BIAS_LAST ? 1 : 0);
@@ -321,8 +310,8 @@ config_tiles(struct hantro_ctx *ctx,
 	if (dec_params->tile_cols_log2 || dec_params->tile_rows_log2) {
 		unsigned int tile_r = (1 << dec_params->tile_rows_log2);
 		unsigned int tile_c = (1 << dec_params->tile_cols_log2);
-		unsigned int sbs_r = hantro_vp9_num_sbs(dst->vp9.height);
-		unsigned int sbs_c = hantro_vp9_num_sbs(dst->vp9.width);
+		unsigned int sbs_r = hantro_vp9_num_sbs(dst->height);
+		unsigned int sbs_c = hantro_vp9_num_sbs(dst->width);
 
 		if (tile_r != vp9_ctx->last_tile_r || tile_c != vp9_ctx->last_tile_c ||
 		    sbs_r != vp9_ctx->last_sbs_r || sbs_c != vp9_ctx->last_sbs_c)
@@ -334,8 +323,8 @@ config_tiles(struct hantro_ctx *ctx,
 		rows = tile_r;
 		hantro_reg_write(ctx->dev, &g2_tile_e, 1);
 	} else {
-		tile_mem[0] = hantro_vp9_num_sbs(dst->vp9.width);
-		tile_mem[1] = hantro_vp9_num_sbs(dst->vp9.height);
+		tile_mem[0] = hantro_vp9_num_sbs(dst->width);
+		tile_mem[1] = hantro_vp9_num_sbs(dst->height);
 
 		cols = 1;
 		rows = 1;
@@ -487,10 +476,10 @@ static void config_picture_dimensions(struct hantro_ctx *ctx, struct hantro_deco
 {
 	u32 pic_w_4x4, pic_h_4x4;
 
-	hantro_reg_write(ctx->dev, &g2_pic_width_in_cbs, (dst->vp9.width + 7) / 8);
-	hantro_reg_write(ctx->dev, &g2_pic_height_in_cbs, (dst->vp9.height + 7) / 8);
-	pic_w_4x4 = roundup(dst->vp9.width, 8) >> 2;
-	pic_h_4x4 = roundup(dst->vp9.height, 8) >> 2;
+	hantro_reg_write(ctx->dev, &g2_pic_width_in_cbs, (dst->width + 7) / 8);
+	hantro_reg_write(ctx->dev, &g2_pic_height_in_cbs, (dst->height + 7) / 8);
+	pic_w_4x4 = roundup(dst->width, 8) >> 2;
+	pic_h_4x4 = roundup(dst->height, 8) >> 2;
 	hantro_reg_write(ctx->dev, &g2_pic_width_4x4, pic_w_4x4);
 	hantro_reg_write(ctx->dev, &g2_pic_height_4x4, pic_h_4x4);
 }
@@ -837,8 +826,8 @@ config_registers(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_frame *dec_p
 	else
 		mv_ref = dst;
 
-	resolution_change = dst->vp9.width != last->vp9.width ||
-			    dst->vp9.height != last->vp9.height;
+	resolution_change = dst->width != last->width ||
+			    dst->height != last->height;
 
 	/* configure basic registers */
 	hantro_reg_write(ctx->dev, &g2_mode, VP9_DEC_MODE);
-- 
2.53.0


