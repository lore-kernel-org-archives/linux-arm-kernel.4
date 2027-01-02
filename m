Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415E9606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 17:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C8TiNlmE;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TaMU0xTa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YwjLmQE8Z0QhIcY/plvHqWGaCzuDu7eyzYzZ0srFXjs=; b=C8TiNlmESfm2FeMb91fLUV8U/c
	dihGt2XQeUYWKwbF1n52GL7nGBisxgclNmjyJRu12/ibDP0S6FspJ1o9ykdeIV/UXmsBLes24qs3i
	5RZZ/FzlIFDvKBI2PoyC5SMM7mdRvnObRFb11CjLTXW0TA/nWjMwT28ZcNpkCjdDslW7bEo9uSxHj
	Siuh7L/BEeXFafExykjKZhx2g+fC7Sf0QyK28roW3LfB3E9cxWAfDqq3m9qzZNWKUD5o31bjNTcUo
	4OswPQETHVf9tZ/eCKJ8KkX+17PZTeLb4AISI2WliRS7YNx2rXzGRdkFKdQF0T5dj4jE7lBFH4NF9
	8pCR1Viw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2kB-00000002kDU-2vay;
	Sat, 02 Jan 2027 17:18:15 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk2k8-00000002kD0-1KLu;
	Sat, 02 Jan 2027 17:18:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Yw
	jLmQE8Z0QhIcY/plvHqWGaCzuDu7eyzYzZ0srFXjs=; b=TaMU0xTaABRUmhacB3
	IdyLTndkR6FDEJqyGoAZ7CQwD1djyTPW+nniq56MHJCfRJzgHTJmjp1oQatj5+kF
	UQQoP+PH9W0lUUED0b81beuK9TMnq8bJYItSKrMSQh4oqHFg/fKs1HPntP9zhWNe
	m6UOhVKFEANj8qmzzyq98GMEo=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnwyA_MTlr1IDXSw--.36120S2;
	Sun, 03 Jan 2027 01:17:52 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jacopo.mondi@ideasonboard.com
Cc: kernel-list@raspberrypi.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] media: raspberrypi: check PiSP plane size arithmetic
Date: Sat,  2 Jan 2027 17:17:51 +0000
Message-Id: <20270102171751.991862-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnwyA_MTlr1IDXSw--.36120S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw1kKF4ktw17AF48Ar1kKrg_yoWxAr4kpr
	4Yy3Z0kF4UJF4Ygr4kta95CFsI9ws3trW2grW7W3yIy3s0kryxAF4kGrySyr95Gr98Wr15
	AFWkKa45Aw1UJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbManUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gCFk2s5MUDzXgAA3q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_091812_806354_540ACAD1 
X-CRM114-Status: GOOD (  14.75  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PiSP BE config validator multiplies userspace-provided output stride and
height in 32 bits before comparing the result with the negotiated plane size.
A large height can wrap below `sizeimage` and let a config with a larger
output span pass validation. Keep the products in `u64` before comparing
them.

The V4L2 format path can also overflow while computing the required plane
size and then store the truncated result in the 32-bit `sizeimage` field.
Calculate the plane size in `u64` and reject values the V4L2 format cannot
represent.

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: `W=1` build of `drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`,
        checked C arithmetic model, `git apply --check`, strict checkpatch.
Reproduction material: https://gist.github.com/shaos26/fac35835f0c385a0378555acdeaf86d2

 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 51 ++++++++++++----------
 1 file changed, 29 insertions(+), 22 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb723029977..e4ae033941fa 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -686,7 +686,8 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	u32 rgb_enables = config->config.global.rgb_enables;
 	struct device *dev = pispbe->dev;
 	struct v4l2_format *fmt;
-	unsigned int bpl, size;
+	unsigned int bpl;
+	u64 size;
 
 	if (!(bayer_enables & PISP_BE_BAYER_ENABLE_INPUT) ==
 	    !(rgb_enables & PISP_BE_RGB_ENABLE_INPUT)) {
@@ -705,7 +706,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	fmt = &pispbe->node[TDN_OUTPUT_NODE].format;
 	if (bayer_enables & PISP_BE_BAYER_ENABLE_TDN_OUTPUT) {
 		bpl = config->config.tdn_output_format.stride;
-		size = bpl * config->config.tdn_output_format.height;
+		size = (u64)bpl * config->config.tdn_output_format.height;
 
 		if (fmt->fmt.pix_mp.plane_fmt[0].bytesperline < bpl) {
 			dev_dbg(dev, "%s: bpl mismatch on tdn_output\n",
@@ -723,7 +724,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 	fmt = &pispbe->node[STITCH_OUTPUT_NODE].format;
 	if (bayer_enables & PISP_BE_BAYER_ENABLE_STITCH_OUTPUT) {
 		bpl = config->config.stitch_output_format.stride;
-		size = bpl * config->config.stitch_output_format.height;
+		size = (u64)bpl * config->config.stitch_output_format.height;
 
 		if (fmt->fmt.pix_mp.plane_fmt[0].bytesperline < bpl) {
 			dev_dbg(dev, "%s: bpl mismatch on stitch_output\n",
@@ -750,7 +751,7 @@ static int pisp_be_validate_config(struct pispbe_dev *pispbe,
 		for (unsigned int i = 0; i < fmt->fmt.pix_mp.num_planes; i++) {
 			bpl = !i ? config->config.output_format[j].image.stride
 			    : config->config.output_format[j].image.stride2;
-			size = bpl * config->config.output_format[j].image.height;
+			size = (u64)bpl * config->config.output_format[j].image.height;
 
 			if (config->config.output_format[j].image.format &
 						PISP_IMAGE_FORMAT_SAMPLING_420)
@@ -1059,8 +1060,8 @@ static const struct pisp_be_format *pispbe_find_fmt(unsigned int fourcc)
 	return NULL;
 }
 
-static void pispbe_set_plane_params(struct v4l2_format *f,
-				    const struct pisp_be_format *fmt)
+static int pispbe_set_plane_params(struct v4l2_format *f,
+				   const struct pisp_be_format *fmt)
 {
 	unsigned int nplanes = f->fmt.pix_mp.num_planes;
 	unsigned int total_plane_factor = 0;
@@ -1070,25 +1071,32 @@ static void pispbe_set_plane_params(struct v4l2_format *f,
 
 	for (unsigned int i = 0; i < nplanes; i++) {
 		struct v4l2_plane_pix_format *p = &f->fmt.pix_mp.plane_fmt[i];
-		unsigned int bpl, plane_size;
+		u64 bpl, plane_size;
 
-		bpl = (f->fmt.pix_mp.width * fmt->bit_depth) >> 3;
-		bpl = ALIGN(max(p->bytesperline, bpl), fmt->align);
+		bpl = ((u64)f->fmt.pix_mp.width * fmt->bit_depth) >> 3;
+		bpl = ALIGN(max_t(u64, p->bytesperline, bpl), (u64)fmt->align);
+		if (bpl > UINT_MAX)
+			return -EINVAL;
 
 		plane_size = bpl * f->fmt.pix_mp.height *
-		      (nplanes > 1 ? fmt->plane_factor[i] : total_plane_factor);
+			(nplanes > 1 ? fmt->plane_factor[i] : total_plane_factor);
 		/*
 		 * The shift is to divide out the plane_factor fixed point
 		 * scaling of 8.
 		 */
-		plane_size = max(p->sizeimage, plane_size >> 3);
+		plane_size >>= 3;
+		if (plane_size > UINT_MAX)
+			return -EINVAL;
+		plane_size = max_t(u64, p->sizeimage, plane_size);
 
-		p->bytesperline = bpl;
-		p->sizeimage = plane_size;
+		p->bytesperline = (unsigned int)bpl;
+		p->sizeimage = (unsigned int)plane_size;
 	}
+
+	return 0;
 }
 
-static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
+static int pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 {
 	struct pispbe_dev *pispbe = node->pispbe;
 	u32 pixfmt = f->fmt.pix_mp.pixelformat;
@@ -1140,7 +1148,8 @@ static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 					      f->fmt.pix_mp.ycbcr_enc);
 
 	/* Set plane size and bytes/line for each plane. */
-	pispbe_set_plane_params(f, fmt);
+	if (pispbe_set_plane_params(f, fmt))
+		return -EINVAL;
 
 	for (unsigned int i = 0; i < f->fmt.pix_mp.num_planes; i++) {
 		dev_dbg(pispbe->dev,
@@ -1150,6 +1159,8 @@ static void pispbe_try_format(struct v4l2_format *f, struct pispbe_node *node)
 			f->fmt.pix_mp.plane_fmt[i].bytesperline,
 			f->fmt.pix_mp.plane_fmt[i].sizeimage);
 	}
+
+	return 0;
 }
 
 static int pispbe_node_try_fmt_vid_cap(struct file *file, void *priv,
@@ -1165,9 +1176,7 @@ static int pispbe_node_try_fmt_vid_cap(struct file *file, void *priv,
 		return -EINVAL;
 	}
 
-	pispbe_try_format(f, node);
-
-	return 0;
+	return pispbe_try_format(f, node);
 }
 
 static int pispbe_node_try_fmt_vid_out(struct file *file, void *priv,
@@ -1183,9 +1192,7 @@ static int pispbe_node_try_fmt_vid_out(struct file *file, void *priv,
 		return -EINVAL;
 	}
 
-	pispbe_try_format(f, node);
-
-	return 0;
+	return pispbe_try_format(f, node);
 }
 
 static int pispbe_node_try_fmt_meta_out(struct file *file, void *priv,
@@ -1380,7 +1387,7 @@ static void pispbe_node_def_fmt(struct pispbe_node *node)
 			.fmt.pix_mp.height = 1080,
 			.type = node->buf_type,
 		};
-		pispbe_try_format(&f, node);
+		WARN_ON(pispbe_try_format(&f, node));
 		node->format = f;
 	}
 


