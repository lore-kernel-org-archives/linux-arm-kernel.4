Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7792606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bnb05owL;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Tu+AUHb3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MYBzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=; b=bnb05owL6kjjou1PuhhKIwZMbP
	oUvciXdnOAUHruQ7lzjD0dBEs7V8L+1DmT57zpyroLeh4/WfnrXx3tFhbs36HNxflhovCBXFNAAyn
	eclUy55PqHX9Z9dA4YnaKQI8XaKTkUjejFqmPrNtciT1sFH8oLqTcGWb1P2JxGWkjWe+IEXHqR35M
	GvcoytAqJQgMqK7WAUEzc8q4xtxWyt9lU57BiHdqdgyiQu3c1XRHbTHkEdyZ0a7VbPR+yZjRPB2q1
	8soyjZQww9thGUIns47LkR6sLLJ5W1+CqIUP0guBIQ3l+ZF4AxWlpar9bLKFDmSS2mRXf22dOQZpg
	cvTAzA5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgACz-0000000BrDy-43BE;
	Wed, 23 Dec 2026 00:27:57 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgACr-0000000BrCU-1nRH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 00:27:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MY
	BzvIZ+9lMBUrHP6aiIGyuIhQztxfwejHECqmtJhRo=; b=Tu+AUHb3zTU1IlK1n0
	AbVpoXQWPPHZo8ROsx5+qJXc514IcYfzdo+jqHKnljoq5bjjdFEH/77m1uQ0uETU
	7hXSzvmCZtDc8BeKPPqnKgwOEIlkXeQwoXm+CQvjTl3ZiQ0ZsD0njLGywyk3mtGo
	QPz6jbGyFRxUwzg7os7xeJWhM=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDXtCFzFStr1WKEQg--.40947S2;
	Wed, 23 Dec 2026 08:27:32 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cedrus: align linear YUV output stride to 64 bytes
Date: Wed, 23 Dec 2026 08:27:24 +0800
Message-ID: <20261223002724.1901229-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDXtCFzFStr1WKEQg--.40947S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuryDWry3Wr1xCFWxuryUKFg_yoW5Cr1rpr
	4jka1qya9rJa1rK3y7JF18XFy5W34kXFyF93s3A3W7uFyrJF97Xryfta4UArs8u393u342
	yF15Gw1xCw1vyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6GQgUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hQIPGsrFXR7GAAA3M
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_162749_824389_105AD0C0 
X-CRM114-Status: GOOD (  10.52  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On H616, a 720-pixel-wide H.264 stream decodes I-frames correctly but
P/B frames are corrupted with the current 16-byte aligned stride, while
widths that are already 32-byte aligned (704, 736, 768) work.

Align the linear NV12/NV21/YUV420/YVU420 stride to 64 bytes in
cedrus_prepare_format().  cedrus_dst_format_set() now uses the
negotiated bytesperline for the chroma plane size and stride registers,
so the hardware configuration always matches the buffer layout.

Tested on RG35XX-SP (H616): 720x480, 720x540 and 720x544 H.264 P/B now
match software decode 60/60; 640x480, 704x480, 736x480, 768x480 and
1280x720 are unchanged.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
index fd22115..f43dfb2 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_hw.c
@@ -84,8 +84,8 @@ void cedrus_engine_disable(struct cedrus_dev *dev)
 void cedrus_dst_format_set(struct cedrus_dev *dev,
 			   struct v4l2_pix_format *fmt)
 {
-	unsigned int width = fmt->width;
 	unsigned int height = fmt->height;
+	unsigned int stride = fmt->bytesperline;
 	u32 chroma_size;
 	u32 reg;
 
@@ -94,7 +94,7 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		chroma_size = ALIGN(width, 16) * ALIGN(height, 16) / 2;
+		chroma_size = stride * ALIGN(height, 16) / 2;
 
 		switch (fmt->pixelformat) {
 		case V4L2_PIX_FMT_NV12:
@@ -116,8 +116,8 @@ void cedrus_dst_format_set(struct cedrus_dev *dev,
 		reg = chroma_size / 2;
 		cedrus_write(dev, VE_PRIMARY_CHROMA_BUF_LEN, reg);
 
-		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(ALIGN(width, 16)) |
-		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(ALIGN(width, 16) / 2);
+		reg = VE_PRIMARY_FB_LINE_STRIDE_LUMA(stride) |
+		      VE_PRIMARY_FB_LINE_STRIDE_CHROMA(stride / 2);
 		cedrus_write(dev, VE_PRIMARY_FB_LINE_STRIDE, reg);
 
 		break;
diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
index 2521315..e9db601 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
@@ -148,8 +148,12 @@ void cedrus_prepare_format(struct v4l2_pix_format *pix_fmt)
 	case V4L2_PIX_FMT_NV21:
 	case V4L2_PIX_FMT_YUV420:
 	case V4L2_PIX_FMT_YVU420:
-		/* 16-aligned stride. */
-		bytesperline = ALIGN(width, 16);
+		/*
+		 * Use a 64-byte aligned stride.  With the previous 16-byte
+		 * alignment a 720-pixel-wide H.264 stream on H616 decodes
+		 * I-frames but corrupts P/B frames.
+		 */
+		bytesperline = ALIGN(width, 64);
 
 		/* 16-aligned height. */
 		height = ALIGN(height, 16);

-- 
2.56.1


