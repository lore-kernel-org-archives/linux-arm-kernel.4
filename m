Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCFE606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gyxg/NhW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j4HM/SMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=; b=gyxg/NhWIL8Nk3
	f5p6fb5Dgrcpv64lCq8zaTKhdKsBlY+J96DwbP+Xb6a+gplpcs0NvD506HCwUlCzzJa/8jUrVyBka
	qqD+QUmN8W/zBbX1VvBA5hrVER2bf5i8ATLutknKYLbkMHHQovKDTWMe0NJ5h3ewpjt+1Puz+TcAv
	kkNyDaTchkbGGQNMgm7G0vt3sjg16RTkUZhcec1Dd4DrLdFg3uP7jqQKOrMGLU9tGT+ruhMt3vzCl
	y+yt+Y3ER77lj4ZL7JOHCj36kCThCXucqw2HWNkYa+YREAcqv/N9ZTvxQzOOxXPCb6eApwhJBVmR5
	npqaYdfbBtvD8C2WH/8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzr-00000005WKc-0kQR;
	Wed, 30 Dec 2026 11:37:35 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzW-00000005W0W-059Q
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:15 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f154008758so3504739f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630632; x=1799235432; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=j4HM/SMgq1q9BSzu1WZ5+T6KcFB0OS0yKn3D8EXiZrQoYK6u40viB6LMVYJWE8tPKE
         fMc0zzQnJYsd0vynPiTuxDUaIoagBWtCvbI7VukRt9lzBV8orp7xmg3uUTl0Kpj0h6s5
         zDn3RPLUBD2a2VLHqMsJRAf8kNRJj39F6JQU9OhbgOXr9z1Eiqyg8QdQw5p/G2NkQx8/
         cgFdoGXu6jOgY0WJey48hE6aK2j4bjUv0rZCw1nUHHz/4ZrW3xLnXxB0w74i22mIdd3j
         mLxbXKE+BwIrWJb2wv5CqbqWAM+RYrP1JFiiOOvoZ7P0DdSrFil7lRgpnVjbqmXMSZPt
         mJpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630632; x=1799235432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PZKQVCV7yjhEwE3l+F+hGjVlGFiaJbUNkJxvVyqsLvY=;
        b=iosamRn8QLZe9rZjIW8/2UZsRO+kB5JxWwZYjwj7+ZZ4BoTnM7avHrdcyhqs1AzVSk
         GMvwEdqs2H7X5hSamauYB0mtbkIhrfx1cBfl6+tzae+cHv7SC5xH8MASvkTL8E0XO3s7
         gZU0/a9vRfLhr6gHoqMxxaYa2fiWde5RYJNAPO2VMnhyt88O+VeqcWyT4RfK+YaVi6y8
         SgR8otMPvyUWe4C+STwKbiDExlVg3u0rAQ2N/08kem0gjkgHpLZa6Xr79wG9hJ6BQr51
         Z8O0HX/DFY2zotSXYw1V4QB6mwMKLgxMgZXBYBBUQaKUCpAfSKvcwkkDVyYujWxqCiJs
         jZNg==
X-Forwarded-Encrypted: i=1; AL+hErEtv21nvoEKaT5ZUYQE8cbKKctsBPMX9xACs7B61YJpCUUrfJx59+eZTT3PvJrIz1t1FpRw3Me1YySb7aiJNgrF@lists.infradead.org
X-Gm-Message-State: AB4q+uH/6NVhLogFMQwumkBqylzm467l3r7F/fEes0EJAZaMT8JaFFsM
	HHRVhLKUjadZzuV2YCQaicu6tNtNm0us0Mb/vmoutxlkwU1oMpZiPZ2d
X-Gm-Gg: AZFdTZe3YsSA6jqqKrXqudWQxmLBbWuXaIwGbeDF9RUtHoXLDWsRtLwov8puL7/Gm2W
	6p+qhJN9KdfqRmuBNgw64GHUyYPHknL/chIPISe7k+l9pxfrb3x0Ktq4NxJtov+Ink63/mrE5bc
	yGE94No2E1A3kx34NpqIHCIhex2mZScJG7Q2q251t8Z623h0hGCgJRjhoO1iC/KH1783vagRYVo
	LEDglERiLAKcwMZD56iGAUaZmrrJrP/T4KWoxn6qouaOcQV2/WBnvONVEItaRQuDZWGFYJeER1y
	+pLvG/HsPI8TK4pf4ZzaRmmQkj6Z6oJxc543yeNYeZ3I5Lu4PecT95Zkncx9IdpeFvAI/70rKNn
	GIN3Gvz2pt8LxQv72T2WvkISMnZPUUK4NqrgB1Ud3w2Eyjyn80stVuxui2Dk2zOuCN0gSgA9DBX
	1/uudPxI3lJO82+QEHyvmdw/TAykggJGylWVA6u55FJXfWGY+ksRGiTllfvIGLy47OclcdzEioV
	h3mjbUUPoY14Jf/C0Cr4IBVIyEJg+i1Rh+vDaT5f3sNVcfeb/GAPy1mcYUuAUg2oXjhpXPMjy/S
	kUFw5yTB5eU4K30GcoN7flfQdliPCJuv2N9etaKBuW6BgisdZgU4hnZazFBynwOAHumlzssr9w8
	54e2zFslD14Bc2YMQTNmo8bEGZ9b4dsOPgQ7S8NhyQ3FxQLthHCg=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr408590795e9.5.1798630631950;
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:11 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] media: rockchip: rkcif: Fix RGB888 capture width and crop on RK3568
Date: Wed, 30 Dec 2026 12:37:08 +0100
Message-ID: <20261230113709.1817123-2-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033714_110620_735B847B 
X-CRM114-Status: GOOD (  20.99  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3568 VICAP expects the RGB888 capture width and horizontal
crop origin in bytes. At 1280x720, programming the width in pixels
leaves the right part of each line unwritten. Programming the
horizontal origin in pixels can start the output inside a pixel.

Convert both horizontal values to bytes and check that they fit the
14-bit fields. At stream start, validate the RGB888 geometry and
program the crop origin under the same state lock. Packed YUV422
uses a different path: it is written in RAW8 mode, with two bytes
per pixel. RGB888 keeps its native write mode and needs separate
checks for the crop origin and the line width.

On an RK3566 with a TC358743 bridge at 1280x720p60, this restores the
full width and positions a 640x720 crop at (160,0).

With the software alignment checks temporarily disabled, a 640x720
crop at x=164 started at the requested pixel. x=165 gave the same
crop as x=164, and x=166 and x=167 started inside a pixel. This is
consistent with the hardware discarding the low two bits of the
byte offset. Require a four-pixel crop origin so that it is both
word-aligned and on a pixel boundary.

At x=160, widths 640 and 648 gave correctly aligned rows. Each
width from 641 through 647 corrupted the line layout with the
packed three-byte stride. Require an eight-pixel width, giving a
stride in multiples of 24 bytes.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../rockchip/rkcif/rkcif-capture-mipi.c       | 43 ++++++++++++++++++-
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index 4e17236..d3e396a 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -29,6 +29,9 @@
 #define RK3568_MIPI_CTRL0_COMPACT_EN  BIT(6)
 #define RK3568_MIPI_CTRL0_CROP_EN     BIT(5)
 #define RK3568_MIPI_CTRL0_WRDDR(type) ((type) << 1)
+/* RGB888 uses 14-bit byte coordinates and 24-byte line alignment. */
+#define RK3568_MIPI_COORD_MAX          GENMASK(13, 0)
+#define RK3568_MIPI_RGB888_WIDTH_ALIGN     8
 
 #define RK3576_MIPI_CTRL0_HIGH_ALIGN  BIT(11)
 #define RK3576_MIPI_CTRL0_WRDDR(type) ((type) << 8)
@@ -897,6 +900,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	const struct rkcif_mipi_match_data *match_data;
 	struct v4l2_subdev_state *state;
 	u32 ctrl0 = 0, ctrl1 = 0, int_temp = 0, int_mask = 0, vlw = 0;
+	u32 crop_start = 0;
 	u16 height, width;
 	int ret = -EINVAL;
 
@@ -912,6 +916,24 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	vlw = stream->pix.plane_fmt[0].bytesperline;
 
 	match_data = stream->rkcif->match_data->mipi;
+	if (match_data == &rkcif_rk3568_vicap_mipi_match_data &&
+	    active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888) {
+		const struct v4l2_rect *crop;
+
+		crop = v4l2_subdev_state_get_crop(state, RKCIF_IF_PAD_SRC,
+						  stream->id);
+		if (!crop || crop->left < 0 || crop->top < 0 ||
+		    crop->left > RK3568_MIPI_COORD_MAX / 3 ||
+		    crop->top > RK3568_MIPI_COORD_MAX ||
+		    width > RK3568_MIPI_COORD_MAX / 3 ||
+		    !IS_ALIGNED(crop->left, 4) ||
+		    !IS_ALIGNED(width, RK3568_MIPI_RGB888_WIDTH_ALIGN))
+			goto out;
+
+		width *= 3;
+		crop_start = RKCIF_XY_COORD(crop->left * 3, crop->top);
+	}
+
 	if (match_data->mipi_ctrl0)
 		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
 
@@ -935,7 +957,7 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_Y, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME0_VLW_UV, vlw);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_FRAME1_VLW_UV, vlw);
-	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, 0x0);
+	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, crop_start);
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_SET_SIZE,
 				RKCIF_XY_COORD(width, height));
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CTRL1, ctrl1);
@@ -989,6 +1011,20 @@ static void rkcif_mipi_set_crop(struct rkcif_stream *stream, u16 left, u16 top)
 	rkcif_mipi_stream_write(stream, RKCIF_MIPI_CROP_START, val);
 }
 
+static void rkcif_rk3568_mipi_set_crop(struct rkcif_stream *stream,
+				       u16 left, u16 top)
+{
+	const struct rkcif_output_fmt *active_out_fmt;
+
+	active_out_fmt = rkcif_stream_find_output_fmt(stream, false,
+						      stream->pix.pixelformat);
+	/* RGB888 crop coordinates are set when this stream starts. */
+	if (active_out_fmt && active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888)
+		return;
+
+	rkcif_mipi_set_crop(stream, left, top);
+}
+
 irqreturn_t rkcif_mipi_isr(int irq, void *ctx)
 {
 	struct device *dev = ctx;
@@ -1039,7 +1075,10 @@ int rkcif_mipi_register(struct rkcif_device *rkcif)
 		interface->type = RKCIF_IF_MIPI;
 		interface->in_fmts = mipi_in_fmts;
 		interface->in_fmts_num = ARRAY_SIZE(mipi_in_fmts);
-		interface->set_crop = rkcif_mipi_set_crop;
+		if (rkcif->match_data->mipi == &rkcif_rk3568_vicap_mipi_match_data)
+			interface->set_crop = rkcif_rk3568_mipi_set_crop;
+		else
+			interface->set_crop = rkcif_mipi_set_crop;
 		interface->streams_num = 0;
 		ret = rkcif_interface_register(rkcif, interface);
 		if (ret)
-- 
2.56.1


