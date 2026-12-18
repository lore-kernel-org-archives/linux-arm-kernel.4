Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECA6606A697
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YsplkgNm;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=nM+BE4X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sINmgOjPxczdxvBj3GkPyC30vgl70ZAgZbfjTk+dHk8=; b=YsplkgNmChS8PR
	vQAgXs7XjVFLVfuv3zqfiPck4Iklws8k9iJ1udmFWTtm7jhSisCXbZYGWEfbW+0N8Z3XvWTyMOhk0
	2RcpH9xBZS1Oj0ok1DR++EFQwji/1wIEfE1s4HdqvHLV++geNgbvVNCUIukx1m0++IPal0zGbSj0x
	5nWl9viPzBiV1BIPD/ZWxYtaNiF9g7/nQMFoxGkELkYTTclhNh+pdEiuTtaponhpIkhFdR8rWfW7h
	s8o2uWZeF5rphCSi8VoxJhmTvjrdV/RE+2Cj7uGXOzInMD9yJJXZU16x0165+BbJHZGWk9Sgaypd0
	ZDRYItACWQDZk0Od34Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUF3-00000001ndT-3S1I;
	Fri, 18 Dec 2026 09:27:09 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEo-00000001nNF-3hci;
	Fri, 18 Dec 2026 09:26:59 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 641A51F2B;
	Fri, 18 Dec 2026 10:23:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585837;
	bh=A88qgjdol58IDdRHUHc5ABMVq39+uR95/n8GF3V3nFs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=nM+BE4X4Pp2bMEIPZqt3lg8SKjjhhhEe6q+MdorRkxt57bSlZIqWA5lJtJ2HAQfKu
	 WoUm0TvLmhqb6R3vBTUjpj/y6VifMEQSFJ8nv6W9LWsYtQ8k2Qn71vjNOQfzTafdpg
	 5g3q/guc0rxEkOQdNLLujp/vzfVId4zQWQoskLq0=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:22 +0000
Subject: [PATCH v2 5/7] media: v4l2-isp: Add
 v4l2_isp_params_for_each_block()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-v4l2-isp-resume-v2-5-f0b5fb6c22ca@ideasonboard.com>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
In-Reply-To: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7341;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=A88qgjdol58IDdRHUHc5ABMVq39+uR95/n8GF3V3nFs=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxSYfsbUJrzW3BZ9TwKI/PbDARd7mri/zaoM
 A3wI7PbdlqJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8UgAKCRDISVd6bEV1
 MlKhD/9bolqlqyX/b387IBpotYJZYykDPXvy/wB2G+0okes5z3GtIav1E+yvcib9RZc0va0itg0
 uvXkIJw3sYt4yLiKUFu3/6hmSxpUFmR5pzbMKQdVqYCIxSK+SWpO760XZ2p9IvMCoUrtkj2JYOE
 admfHmHL56oy+nBM6sY88PdeGQ3K8RqT52mgYhPfYt1LmvKbEG8HnVP/XMzESSg9nYVYVA5eZmW
 GyLdzZuZmV/zM65CbFTSAPTZA57f4/TXlfMqiCUXXzQK4EAxIERysn7vDbcG5/kF2QqNi11oLId
 rc5p64nrR+fEa2L2AkAdBAz08Bp3dUWUxnpOm0zB5N9ZpqZyKLhMYOpK1x7JBUQpKXawzquw4dk
 fNm5dz5+HK3l9g4tBBEgRw3Aq+ZBByndhcHvaLqfej17ygPV0AhDgLj3s6LtIGkzLrEu+mchTgK
 BA8hfvCIIlZRqvcvLhxd4h4ab16uhcNEufHW7Sx24BbTeTKH1CTit/g/1NU3Eo7A4i8LwAYlQ4M
 cGB4gcp6ojtjq/bZLsM4lyK+yWtpQKHGy5XgLGTdhujkMgMGKAJg4ITY1KIJZyrL5mfT1UVmeno
 m4PWyHbK6nPvVXGQImtkZ4/K/AwQszCJjBUg6+Nxq3AFU5Q1gRazhJWrpSgXo3r2RFhsN8oPFLl
 xdvjTmOBaeHFYGw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012655_443431_3D9F3C8B 
X-CRM114-Status: GOOD (  20.58  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ISP drivers using the V4L2 extensible parameters need to iterate
through parameter blocks in a buffer. Currently they all open code
this operation. Add a macro that can be used instead.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  |  9 +++------
 drivers/media/platform/arm/mali-c55/mali-c55-params.c  | 11 +++--------
 drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++------
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  8 +++-----
 include/media/v4l2-isp.h                               | 15 +++++++++++++++
 5 files changed, 28 insertions(+), 25 deletions(-)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
index f0b330520f97ad3bb701de3aed35670158508829..8ef8df7c033219eb11e7e9d8838c37a817153eb6 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
@@ -594,23 +594,20 @@ static_assert(ARRAY_SIZE(c3_isp_params_handlers) ==
 static void c3_isp_params_cfg_blocks(struct c3_isp_params *params)
 {
 	struct c3_isp_params_cfg *config = params->buff->cfg;
-	size_t block_offset = 0;
+	struct v4l2_isp_params_block_header *header;
 
 	if (WARN_ON(!config))
 		return;
 
 	/* Walk the list of parameter blocks and process them */
-	while (block_offset < config->data_size) {
+	v4l2_isp_params_for_each_block(config, header) {
 		const union c3_isp_params_block *block;
 		c3_isp_block_handler block_handler;
 
-		block = (const union c3_isp_params_block *)
-			 &config->data[block_offset];
+		block = (const union c3_isp_params_block *)header;
 
 		block_handler = c3_isp_params_handlers[block->header.type];
 		block_handler(params->isp, block);
-
-		block_offset += block->header.size;
 	}
 }
 
diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
index 07e02ca4daec025fd014d798da2684c729ffc18a..ec366962600749f08f7b89a56c1e9b17c19b443f 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
@@ -821,10 +821,9 @@ static const struct vb2_ops mali_c55_params_vb2_ops = {
 void mali_c55_params_write_config(struct mali_c55 *mali_c55)
 {
 	struct mali_c55_params *params = &mali_c55->params;
+	struct v4l2_isp_params_block_header *header;
 	struct v4l2_isp_params_buffer *config;
 	struct mali_c55_params_buf *buf;
-	size_t block_offset = 0;
-	size_t max_offset;
 
 	spin_lock(&params->buffers.lock);
 
@@ -840,24 +839,20 @@ void mali_c55_params_write_config(struct mali_c55 *mali_c55)
 	buf->vb.sequence = mali_c55->isp.frame_sequence;
 	config = buf->config;
 
-	max_offset = config->data_size;
-
 	/*
 	 * Walk the list of parameter blocks and process them. No validation is
 	 * done here, as the contents of the config buffer are already checked
 	 * when the buffer is queued.
 	 */
-	while (max_offset && block_offset < max_offset) {
+	v4l2_isp_params_for_each_block(config, header) {
 		union mali_c55_params_block block;
 		mali_c55_params_handler handler;
 
-		block.data = &config->data[block_offset];
+		block.header = header;
 
 		/* We checked the array index already in .buf_queue() */
 		handler = mali_c55_params_handlers[block.header->type];
 		handler(mali_c55, block);
-
-		block_offset += block.header->size;
 	}
 
 	vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
index 1e6758462127bfd72b580dc76d2b20cd085d906f..8b4eacf7fcfd3951f6b37b02644db09a1c21fd7d 100644
--- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
+++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
@@ -53,8 +53,8 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 		 rppx1_reg_write write, void *priv)
 {
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
+	struct v4l2_isp_params_block_header *header;
 	struct v4l2_isp_buffer *cfg;
-	size_t block_offset;
 	int ret;
 
 	ret = v4l2_isp_params_validate_buffer_size(&rpp->isp, vb);
@@ -68,14 +68,12 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 		return ret;
 
 	/* Walk the list of parameter blocks and process them. */
-	block_offset = 0;
-	while (block_offset < cfg->data_size) {
-		const union rppx1_params_block *block =
-			(const union rppx1_params_block *)&cfg->data[block_offset];
+	v4l2_isp_params_for_each_block(cfg, header) {
+		const union rppx1_params_block *block;
 		struct rpp_module *module;
 		int ret;
 
-		block_offset += block->header.size;
+		block = (const union rppx1_params_block *)header;
 
 		switch (block->header.type) {
 		case RPPX1_PARAMS_BLOCK_TYPE_BLS_PRE1:
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 8974c520d1879f3f0f642819a41984f6ac3ee01d..178da1f648869b7b963f634f29f5653cfb16dd77 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2291,19 +2291,17 @@ static void rkisp1_ext_params_config(struct rkisp1_params *params,
 				     struct rkisp1_ext_params_cfg *cfg,
 				     u32 block_group_mask)
 {
-	size_t block_offset = 0;
+	struct v4l2_isp_params_block_header *header;
 
 	if (WARN_ON(!cfg))
 		return;
 
 	/* Walk the list of parameter blocks and process them. */
-	while (block_offset < cfg->data_size) {
+	v4l2_isp_params_for_each_block(cfg, header) {
 		const struct rkisp1_ext_params_handler *block_handler;
 		const union rkisp1_ext_params_config *block;
 
-		block = (const union rkisp1_ext_params_config *)
-			&cfg->data[block_offset];
-		block_offset += block->header.size;
+		block = (const union rkisp1_ext_params_config *)header;
 
 		/*
 		 * Make sure the block is supported by the platform and in the
diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
index b758d9b0e7f5c29cd8c4197f4a4a86cf3e5334fc..5f13651b53d3c06fc676b32826daa68ad77b5cf6 100644
--- a/include/media/v4l2-isp.h
+++ b/include/media/v4l2-isp.h
@@ -31,6 +31,21 @@ struct vb2_buffer;
 #define v4l2_isp_buffer_size(max_size)			\
 	(offsetof(struct v4l2_isp_buffer, data) + (max_size))
 
+/**
+ * v4l2_isp_params_for_each_block - Iterate through parameter blocks in a buffer
+ * @buffer: Pointer to the &struct v4l2_isp_buffer to iterate over
+ * @header: Pointer to the &struct v4l2_isp_block_header to store each block in
+ *
+ * Users of the V4L2 extensible parameters will need to iterate over the blocks
+ * within a buffer. Rather than allow each driver to do that in a bespoke manner
+ * this helper should be used to ensure commonality.
+ */
+#define v4l2_isp_params_for_each_block(buffer, header)			\
+	for (size_t offset = 0;						\
+	     offset < (buffer)->data_size &&				\
+	     (header = (void *)&(buffer)->data[offset], true);		\
+	     offset += header->size)					\
+
 /**
  * struct v4l2_isp_params_block_type_info - V4L2 ISP params per-block-type info
  * @size: the block type expected size

-- 
2.43.0


