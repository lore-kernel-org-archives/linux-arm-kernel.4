Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 582EF606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uaTQg/hm;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B95RJADl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I2Am8arAv4DYQKtiqePbBeWU9ugwJdgxRS2acUJeyw0=; b=uaTQg/hm2SYuFH0TG0KateR2M9
	76MfWR5C25N/w62l9vHVo3AP+DcvkqyeMgDXlcs6GjdRprKNIBhoOEaIcu0qLvC5q1SbCtTtq4Ip8
	IBAaEhqqDDzPPMx6D39tq/Q2OBX1lCRKdzD0Ks5Wk7DDRO3L3qdFaquMeHTOI9d1PeVWLgBbf/FTz
	/46SH+ZQ9b+TtyaX9SjG1QGZA2mmNGD5FIT0eMU/4FYa0UftLKEAsl6AoKxzut4m5VtN2k2+TOMKw
	XVIUXuad8MyZ86WM/YWld3jpOuekIjpEn8BAOeZWO12i7xdTIrUIu3ogczyIb+BPiv2dPUy4T+k7k
	w2rmT9NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaB-0000000Aauj-3jAB;
	Tue, 22 Dec 2026 12:03:07 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfya8-0000000AatW-39jq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:03:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I2
	Am8arAv4DYQKtiqePbBeWU9ugwJdgxRS2acUJeyw0=; b=B95RJADlDKRn3ehuko
	/mARLbfe3AiTz+5/xrxSy3I4GG5hMoR/yWSWxB9YbOxIqSIWRkNsbWNYOw4VOq/J
	aK9AFBSR7noC+MAFlLJ5bmTPNDwdoYcI1P7XPYuKL4OX7eDxUdExQ/IuNFktdOA4
	dlYGrc/ciKQhwHn/ARaMKyQwA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fyzgZipr5twXQg--.28144S2;
	Tue, 22 Dec 2026 20:02:41 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v4] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Tue, 22 Dec 2026 20:02:40 +0800
Message-ID: <20261222120240.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3fyzgZipr5twXQg--.28144S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw43Wr13JF1fJw1rCw18AFb_yoWruF4kpa
	yfGFnxKF4DX340vrnrXw47XF4F9r95JayUJFWxC34Ika15ur92vrWjga4DuF4DGwn5AF4F
	vw1jqry5C3WDZaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEtkunUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QE3dWsqZuFuTAAA3K
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040305_435435_D633D75E 
X-CRM114-Status: GOOD (  22.18  )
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
ctx->scale_factor is initialized to EXYNOS3250_DEC_SCALE_FACTOR_8_8
(0x0), so it is 0 after open() and the branch is not taken then.  The
branch can still be reached after an earlier parsed header has set a
valid out_q and VIDIOC_S_SELECTION(COMPOSE) has raised scale_factor to 4
or 8, when a later JPEG header reports a width or height of 0 or 1.  The
header parser accepts those values and updates out_q, while scale_factor
stays above 2; a subsequent S_FMT(YUV420) then builds a zero-sized
rectangle.  The v2 helper guard returns -ERANGE for such a rectangle, but
s5p_jpeg_s_fmt() ignored the return and left scale_factor > 2.

Reject a zero-sized rectangle with -ERANGE at the top of
exynos3250_jpeg_try_downscale(), before any context state is modified.
This is the error returned for an invalid VIDIOC_S_SELECTION rectangle.

In s5p_jpeg_s_fmt(), do not fail the ioctl after it has already updated
the queue state.  When out_q.w/h is below 2, cap scale_factor at 2,
which is the limit this block exists to enforce.  Otherwise the helper is
called with a non-zero rectangle and cannot fail.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Fixes: 5a71671af372 ("[media] s5p-jpeg: Prevent erroneous downscaling for Exynos3250 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v4:
 - Correct the commit message: scale_factor starts at 0
   (EXYNOS3250_DEC_SCALE_FACTOR_8_8 is 0x0), not 8; describe the reachable
   path through a previous compose ratio and a later degenerate JPEG header
   (Hyeonjun Hong).
 - Correct comments in s5p_jpeg_s_fmt() and
   exynos3250_jpeg_try_downscale() to describe the reachable state and both
   callers.
v3:
 - Also cover the internal call from s5p_jpeg_s_fmt(), which can pass a
   zero-sized rectangle before the JPEG header is parsed (Andrzej).
 - Keep S_FMT successful in that case and cap the scale factor instead
   of returning -ERANGE after the queue state has already changed.
v2:
 - Return -ERANGE instead of -EINVAL (Andrzej).
---
---
 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..0c3e3e4 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1657,9 +1657,23 @@ static int s5p_jpeg_s_fmt(struct s5p_jpeg_ctx *ct, struct v4l2_format *f)
 	    ct->jpeg->variant->hw3250_compat &&
 	    pix->pixelformat == V4L2_PIX_FMT_YUV420 &&
 	    ct->scale_factor > 2) {
-		scale_rect.width = ct->out_q.w / 2;
-		scale_rect.height = ct->out_q.h / 2;
-		exynos3250_jpeg_try_downscale(ct, &scale_rect);
+		if (ct->out_q.w < 2 || ct->out_q.h < 2) {
+			/*
+			 * out_q is too small to derive a compose rectangle from.
+			 * A previously configured compose ratio can leave
+			 * scale_factor at 4 or 8 when a later JPEG header
+			 * reports a width or height of 0 or 1.  Cap the ratio
+			 * instead of handing the downscale helper a zero-sized
+			 * rectangle.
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
@@ -1703,6 +1717,15 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	/*
+	 * r comes from userspace via VIDIOC_S_SELECTION or is an internally
+	 * derived rectangle from s5p_jpeg_s_fmt().  Reject a zero-sized
+	 * rectangle before dividing by it and before touching any context
+	 * state.
+	 */
+	if (!r->width || !r->height)
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0


