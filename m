Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FF4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 02:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HePhGVee;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Y3hraZN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oe0IPfergo28wwCI+t1i7LJd8CVburteSwIdpGJMgoE=; b=HePhGVeet+3OMOBUSHG3+WyLDP
	WsGQywBfoYYygS3Oiy2E9/AxXiuCi2mprRrxtADfqVWSuXJQqgqrrW7lgtUz6KK23Nrn0yFxPI/Fx
	Xl3IViZtiHEydMj5FVxjq6G1XVdRwsdWwq2tienkFqEtJssiTqi+EsKgGGuF2jPcqA7rtSHSBHP5x
	5wVvqvgjSFReu778FqqVaNoygHZeoYI5ktCprS2eVuXONrkz7Az04CF/H5w5YP8k0tJ52rhA1RBKQ
	hr9Jrm40VwRRE4r0lHqRVV+Z3ES3qekfWhWnIDBtbC4CPBT8Cu3pDU4Wh0XsE0vb7ZVmbP8EjtOc/
	sa2GDljw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZME-00000003tHC-008k;
	Sun, 13 Dec 2026 02:30:38 +0000
Received: from m16.mail.163.com ([220.197.31.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcZMA-00000003tFu-0SvW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 02:30:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=oe
	0IPfergo28wwCI+t1i7LJd8CVburteSwIdpGJMgoE=; b=Y3hraZN1Ad1k6pFxP9
	6QrzJ4w+boT1JUzGnNFOF4Vse3veApxu9sKmtSdo7ADaEjKZqSK4x7KfiHstavJL
	5inAAtwYCugxNBmBE/dIjBywWL3CEIidNOcxpg4Y8SOSUHa1v2/W09BjkTc6MGyO
	KRG2nHwMlp4KxRgtxbO7U4LOQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f+Y1Ax5rUzVDNw--.52309S2;
	Sun, 13 Dec 2026 10:30:14 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Sun, 13 Dec 2026 10:30:13 +0800
Message-ID: <20261213023013.36-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3f+Y1Ax5rUzVDNw--.52309S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw4xtFWDZrWxXr4rWw4rKrg_yoWrGr17pa
	1fKF9IgF4DW3yIvrsrXw47XFWYgr95JFW0gFWxCa42kFW5ury0yryjga4DuF4DG39YyF4F
	vr10kryUCa4DZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0zuAUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hYwbmseAzYNsAAA3b
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_183035_158429_EAAE669F 
X-CRM114-Status: GOOD (  18.91  )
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

exynos3250_jpeg_try_downscale() divides the source size by the width and
height of the rectangle it is given:

	w_ratio = ctx->out_q.w / r->width;
	h_ratio = ctx->out_q.h / r->height;

It has two callers on Exynos3250/compatible (hw3250_compat, which also
covers Exynos5420) decoders, and both can hand it a zero dimension.

VIDIOC_S_SELECTION(V4L2_SEL_TGT_COMPOSE) passes the userspace rectangle
unchecked, so a zero width or height divides by zero.

s5p_jpeg_s_fmt() on the CAPTURE queue with V4L2_PIX_FMT_YUV420 and
ctx->scale_factor > 2 builds a rectangle of out_q.w/2 x out_q.h/2.
out_q.w/h are zero until a JPEG header has been parsed (the context is
zero-allocated and scale_factor starts at 8), and the header parser
accepts a width or height of 0 or 1.  A plain S_FMT(YUV420) right after
open() therefore reaches the same zero division without any S_SELECTION
call.

Reject a zero-sized rectangle with -ERANGE at the top of
exynos3250_jpeg_try_downscale(), before any context state is modified.
This is the error returned for an invalid VIDIOC_S_SELECTION rectangle.

In s5p_jpeg_s_fmt(), do not fail the ioctl after it has already updated
the queue state.  When out_q is not known yet, cap scale_factor at 2,
which is the limit this block exists to enforce.  Otherwise the helper is
called with a non-zero rectangle and cannot fail.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Fixes: 5a71671af372 ("[media] s5p-jpeg: Prevent erroneous downscaling for Exynos3250 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Also cover the internal call from s5p_jpeg_s_fmt(), which can pass a
   zero-sized rectangle before the JPEG header is parsed (Andrzej).
 - Keep S_FMT successful in that case and cap the scale factor instead
   of returning -ERANGE after the queue state has already changed.
v2:
 - Return -ERANGE instead of -EINVAL (Andrzej).
---
 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 27 ++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..18dcfbd 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1657,9 +1657,22 @@ static int s5p_jpeg_s_fmt(struct s5p_jpeg_ctx *ct, struct v4l2_format *f)
 	    ct->jpeg->variant->hw3250_compat &&
 	    pix->pixelformat == V4L2_PIX_FMT_YUV420 &&
 	    ct->scale_factor > 2) {
-		scale_rect.width = ct->out_q.w / 2;
-		scale_rect.height = ct->out_q.h / 2;
-		exynos3250_jpeg_try_downscale(ct, &scale_rect);
+		if (ct->out_q.w < 2 || ct->out_q.h < 2) {
+			/*
+			 * The JPEG header has not been parsed yet (or it
+			 * describes a degenerate 1-pixel image), so there is
+			 * no source size to derive a compose rectangle from.
+			 * Just cap the ratio; the downscale helper would
+			 * otherwise be handed a zero-sized rectangle.
+			 */
+			ct->scale_factor = 2;
+		} else {
+			scale_rect.width = ct->out_q.w / 2;
+			scale_rect.height = ct->out_q.h / 2;
+			/* Cannot fail: both dimensions are at least 1. */
+			WARN_ON_ONCE(exynos3250_jpeg_try_downscale(ct,
+								   &scale_rect));
+		}
 	}
 
 	return 0;
@@ -1703,6 +1716,14 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	/*
+	 * r comes straight from userspace via VIDIOC_S_SELECTION.  Reject a
+	 * zero-sized rectangle before dividing by it and before touching any
+	 * context state.
+	 */
+	if (!r->width || !r->height)
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0


