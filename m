Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B8F606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sbSk0u52;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XSwp+nU5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=; b=sbSk0u52IJUM1L0X9kaus1SaFV
	l2s2VCTklvmwKopIttGOIuaJXsbYfNbzzQ7dB43ZQszxhOOKRrUV8joISWuIfgxwWroLwImy4A7jo
	J8gtuT0F2YgAqrj+6dxDTDFZXu9P3t6SSbOCxb47n+s7k3I9rHNrVp+/l1lQet/g3Fq5WfPGgL1L7
	JkS3DPltO0Aq5eXJRkZOrrhUvObw1x3FkSmqKszk29MpJtg39Bj6iF9j1CmXPlf1lkyV6m1Gb1wDv
	vp08wSbjUHCXbb6Hl/GASIrJyKgYGBnFSavAVY+Q1TuoatByEjW6vhI0HdErPhEVDqGCrgbvf74no
	6DHwjBGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuOx-00000003LPD-0YsX;
	Mon, 30 Nov 2026 05:58:11 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuOu-00000003LOF-1hVu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 05:58:10 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-14394530ec6so4749084c88.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 21:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796018285; x=1796623085; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=XSwp+nU5OgqUd9ziNVT8wGtohct4imTxtjS34iFkp47Gnq+mupdIwM7MEAackOxdwO
         bZJW2qQdTwqBs9pwI+XhScvB3A6vv0s/k9s6EVDj8j1M5wPYSSpntrA2DxbzyCeqIUNx
         nOB/JUgbgFPGqzDUszY64firc9Gk7lS/vz/eM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018285; x=1796623085;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xISW1uKQ3nUffwxXmd4ab/EIcXQydW6ZBa3XnzXlSVA=;
        b=y1hHcBCSK1MYJlyzhW1qt8ZBpzKPbR7wZPwkSixX6NrE/PwaUJ7jKSWCSyPtH8JaVz
         dkts1YAtDQvBCGZctfvA8I/7BXijuFpVWzklW/dEB5xeFv+6q3IlhQWT82FMjLxiRkIp
         hHhJFDS5zlOYiwhzPFcmWj4CfpSmxUoBY+7y0kT5tBgrn9GRz3EpOt1sUUloA0USZ6xF
         RHFGENSkX4/u88nQSl8Oezli7lZjQib+o7oxiEmSUu1KhpUNKNiPFNwSA1WziygL0FSK
         BmLKszH8vtjURtUAQeAaO0AojR3XYbsOlfeXoqhtB1Xs9Y8jVXRGW/WJnTIfe3kMewt3
         mVVw==
X-Forwarded-Encrypted: i=1; AL+hErHjuw06HspC4DgzQvrIuheyIt6J3DLJW0ez1R5Zi8mUODLBkvGSJIJOHNPaBHBIapTdJMxqElOKFX6gCY8QwSfH@lists.infradead.org
X-Gm-Message-State: APuU4Z/32mQjI6fxclvG+LuwxVe8GQ8BvjanCEAHbfDM4GsSlByonjmx
	Y8CIDhOPfDtynj+H3XOZffqQOr3Gco2XdZiFF67JvfVWM+qDpfjXArq2mQN5mEG1Jg==
X-Gm-Gg: AZFdTZe6WRG/kM+V3aXT0MuXnfUCKuaoh36K6b1mxmX+wdEZPhhXB1R28cixdFxad4P
	VGROr5p2+iuI25J89ij5pLVJ61xC/ckss3nwWm9vUx0BfiK/PeswUlZYhFOajFdspkyU+pbGI/3
	kvH2AqHPLY/JrZ2Q0+Za2+daYkZkGIzJ6Vr2J9X3Vk6OHv/oDtVNKfDtP8fN8j1QERKfmts2u4q
	MeT+WlAiftuOJ/idGYC9UB5jgnv4Bz3KQaX06cakXuBXctZd1FHpVwRrKqtQh8rxJ6ThqKsKNPp
	mml+/WdVkxM57UzPT/RMVsTge/dS5eq1ByxnQBdAR7iJLTAWoyPxds1Hk26zdvT+JlzVI8t6tB7
	QMs11+ATK0NS7le5zg6eJZlBiXQkiuVm5tQJDM36IbdQWSLBqWGkda1WK5mCsZBv+lpdspwFmtT
	940cAwsxALBS3GVCwNd1zim2RDCo1Ni4RR2P1QyWfnzU8jFt7hFSntcLh5KNoUok9zZCI8cm4k0
	zkSlywI1bVjxrzmiy5zdFCjnPitnHXdA6sEL2GYq64vP6tNUj7LNy6WJqbgM0DbkZRmgMlwTk6P
	Giqf0CSfc9Xf/o40IpYiqO1O/8sgpqtynJfe0DJMjrH8HpEGJ83+0ocdgVRA3zKcgq2oZV512Rc
	DmbPtD6+CTysdwo2TPWHB7OhS5Sh942Qr6RMHQKPO2mQ=
X-Received: by 2002:a05:7022:45a7:b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b5568c7032mr45583301c88.20.1796018285174;
        Sun, 29 Nov 2026 21:58:05 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (123.142.199.104.bc.googleusercontent.com. [104.199.142.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm111914927c88.14.2026.11.29.21.58.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:58:04 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Mon, 30 Nov 2026 13:57:47 +0800
Subject: [PATCH v4] media: mediatek: vcodec: Validate source buffer vaddr
 in buf_prepare
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-vcodec-null-va-v4-1-7a488076979f@chromium.org>
X-B4-Tracking: v=1; b=H4sIAFoQDWsC/5WPQQ7CIBBFr2JYSzMMLa2uvIdxUelUMFoMtERje
 ndBF02MG5c/+e/NnycL5C0Ftl09madog3VDCuV6xbRphxNx26XMEFAJgTWP2nWk+TBdLjy2XHc
 A0NCmF1KxBN089fb+Fu4Pnxym45n0mC250Xt35aPx1C5iQAl1pUospKpFAxUXvA+mdTttUt1O1
 8L5U6aNDaPzj/feiPnKX4Y8KcoF+/FRlAklLCsU0ChQ+GWY5/kFIZB7PDYBAAA=
X-Change-ID: 20261127-vcodec-null-va-cd0008e9f136
To: Nicolas Dufresne <nicolas@ndufresne.ca>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_215808_620697_7C958F24 
X-CRM114-Status: GOOD (  15.64  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If an OUTPUT buffer has no kernel mapping, vb2_plane_vaddr() returns
NULL. Both the stateful and stateless decoder workers only peek the
source buffer and finish the m2m job without returning it, so the buffer
stays at the head of the ready list and the same job is scheduled again.
In the stateless decoder, the media request is also never completed; in
the stateful decoder, vb2ops_vdec_stateful_buf_queue() also passes the
source address to vdec_if_decode() without a NULL check.

Add a vb2_plane_vaddr() NULL check for OUTPUT buffers in the shared
vb2ops_vdec_buf_prepare() instead, then remove the late checks from both
workers. Unmappable buffers are rejected before entering the queue, and
userspace gets immediate feedback.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Fixes: 7b182b8d9c85 ("media: mediatek: vcodec: Refactor get and put capture buffer flow")
Signed-off-by: Fei Shao <fshao@chromium.org>
---
Changes in v4:
- Return -EINVAL instead of -EFAULT to match the V4L2 spec:
  https://www.kernel.org/doc/html//latest/userspace-api/media/v4l/vidioc-prepare-buf.html#return-value
- Split the OUTPUT check and CAPTURE payload setup into two separate if
  statements using V4L2_TYPE_IS_OUTPUT() and V4L2_TYPE_IS_CAPTURE().
- Link to v3: https://lore.kernel.org/all/20261127-vcodec-null-va-v3-1-e24521086062@chromium.org/

Changes in v3:
- Consolidate into a single patch.
  Validate OUTPUT buffer in shared vb2ops_vdec_buf_prepare() and drop
  the late checks from both workers per suggestion in v2.
- Link to v2: https://lore.kernel.org/all/20261023075642.3671805-1-fshao@chromium.org/

Changes in v2:
- Call media_request_manual_complete() instead of
  mtk_vdec_stateless_cap_to_disp() to avoid dequeuing a capture buffer
  that may be in use by the core workqueue on MediaTek LAT platforms.
- Link to v1: https://lore.kernel.org/all/20261019060825.4163770-1-fshao@chromium.org/
---
 drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c    | 7 ++++++-
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c     | 6 ------
 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c    | 6 ------
 3 files changed, 6 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
index d76e891f784b..45cc73f7bb20 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec.c
@@ -811,7 +811,12 @@ int vb2ops_vdec_buf_prepare(struct vb2_buffer *vb)
 					  i, vb2_plane_size(vb, i), q_data->sizeimage[i]);
 			return -EINVAL;
 		}
-		if (!V4L2_TYPE_IS_OUTPUT(vb->type))
+		if (V4L2_TYPE_IS_OUTPUT(vb->type) && !vb2_plane_vaddr(vb, i)) {
+			mtk_v4l2_vdec_err(ctx, "failed to get vaddr for plane %d", i);
+			return -EINVAL;
+		}
+
+		if (V4L2_TYPE_IS_CAPTURE(vb->type))
 			vb2_set_plane_payload(vb, i, q_data->sizeimage[i]);
 	}
 
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
index aa9bdee7a96c..fbd5791e78c1 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateful.c
@@ -347,12 +347,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	buf.va = vb2_plane_vaddr(&src_buf->vb2_buf, 0);
 	buf.dma_addr = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
 	buf.size = (size_t)src_buf->vb2_buf.planes[0].bytesused;
-	if (!buf.va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d src_addr is NULL!!", ctx->id,
-				  src_buf->vb2_buf.index);
-		return;
-	}
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, buf.va, &buf.dma_addr, buf.size, src_buf);
 	dst_buf->vb2_buf.timestamp = src_buf->vb2_buf.timestamp;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
index ab1894fba0d9..3d5f9e11a49b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_stateless.c
@@ -342,12 +342,6 @@ static void mtk_vdec_worker(struct work_struct *work)
 	bs_src->va = vb2_plane_vaddr(vb2_src, 0);
 	bs_src->dma_addr = vb2_dma_contig_plane_dma_addr(vb2_src, 0);
 	bs_src->size = (size_t)vb2_src->planes[0].bytesused;
-	if (!bs_src->va) {
-		v4l2_m2m_job_finish(dev->m2m_dev_dec, ctx->m2m_ctx);
-		mtk_v4l2_vdec_err(ctx, "[%d] id=%d source buffer is NULL", ctx->id,
-				  vb2_src->index);
-		return;
-	}
 
 	mtk_v4l2_vdec_dbg(3, ctx, "[%d] Bitstream VA=%p DMA=%pad Size=%zx vb=%p",
 			  ctx->id, bs_src->va, &bs_src->dma_addr, bs_src->size, vb2_src);

---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261127-vcodec-null-va-cd0008e9f136


