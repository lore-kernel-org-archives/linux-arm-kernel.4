Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB6DE606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 11:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B9bdNF9X;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KR7hUG1C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=; b=B9bdNF9XFs4UlV
	greM0on0C4+rTCSz88xG8p/trhOEIkiVP6H9K5Q6IRW9ZG0yuubYqYgAumX/lAtDDom1nnzHAjFbW
	Ldwp7ZiMowTv63m1UI+N6TTnggD/+WitdWmIvFjLtq6bV7XjEsk0MZ+6lDVKhER8bL2GTv+95BnII
	h0EOEsHLaUK+YMQgux3iIwuPsIFONX1Q/6M84gkpEny0l4zwmpBJizp0hk3ZfRh5V0WreTG8Ms3+P
	yAfssJZEoH+SmGzxWzPWBLCBGx3SU9ArcBzNOjV/uAvGo8i5M95Ex2yBqY4KbXFCf2nUuRxcCU7uG
	NQi9zYINBEdYLFfPsBwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xis0P-00000005Wfs-2mdF;
	Wed, 30 Dec 2026 11:38:09 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirzX-00000005W4W-3vWn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 11:37:17 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so17670185e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 03:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630634; x=1799235434; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=KR7hUG1Ctcqu1Q78YJ6YEW+vPYtukYpsCiDtkYtCroF/rQ3AaBQuSvcNFmnaja3vVl
         CpVIbGfcCbR8He490/f6RfDjc3xOBvyMgnfgK8bQdKqjPEQlHLh92BMRJ3mq3+W5tHwk
         87mC8tIL2KjHXNNmUjHmh1fr8vQILh1zkqOOqVVWILN3oZD8BTf3YzOSNc33iM8qCBrA
         lRrwxf0+N6yXO9Iei+aeYXdEz7Kfn3BZ/CXGaqspkPKQGzJirP1pSZhwh+46Zwckzllv
         z8dROmlZbPncidPwlDMHUb5RaIJYzi5BP/u64iu26FtbzUd1CDKyxj6Tw/TIhB4JF+0l
         xrCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630634; x=1799235434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMyVwx5e7XmAY4Qk5+xyox6EJwXghSI2uU1Ck05wMG8=;
        b=BTx1d29e5RvlFaRF3lr946K5lVhsfQTVizCa3g2cFnonSThFNHv4tpKgNHQzS8OjH/
         QLIsaVciYljRLq3DcMWxSwbcEpFTVQJa29ePI969EV4JU71RS9Sdn4VZdE7OAyDBYFJk
         5FBCAX+3YPrCBiNc7cqFt4Yp53n8pnzNQbxPEwyc+IiqrfyixaRzAhyWJLBr3lXRIYzt
         hk/jHfNFLbEr2158Myb9swBatAaCcK9fCL93q6xCmtef0n9aHAwkqVOlbtdbJJb7joWg
         q5s99aFu+Dv2VTye3rj9/F4KcHROU1dqvkVC/2YCeb5ATNJ+ecoF8ggzce7e/gpoC+w/
         YR/Q==
X-Forwarded-Encrypted: i=1; AL+hErENT2J5BoV+I8G10SKT/iF9FDoNqxtDaakSSMfiy5/s48x8raZlCagqw2or5qfEcbguXim1UFC5AIZOHs+qDvQ9@lists.infradead.org
X-Gm-Message-State: AB4q+uFSAexpf9g7Vv9J7KS+Zl9Mz1aTwTG92BhdyDUJ4v4x1huvygrw
	jy3TNc8Hc1lEVsiDpYss0BrRhvprIsz2wAjTn5y3uypo5EIU3IR5YFfw
X-Gm-Gg: AZFdTZey7iRGLeT6X2CLrn25B/G2RVRQydSHgiXn3kEJ62R3uVB4YlSOUvigpGI3/L8
	Y4G6sAYR6a/8zEy8viFNLqLNLwdPrihg2wpA4GvY+mhRMhwt0tNlXYttbiCYJcKsB24wNyo6YBz
	LIR5OB+WWguGS0RZEXaWx7Z033xHkynyJkqvfhNknvwkwJeLNN+6YogHKmFLXoCAX0tiCpiOccz
	eZhzC6EA7jD1LMWx+O8gwq+zaSB9Sql/NjeazGGS/nj6TfTvJ0qFOuSp7YRb9+RtnvnKHSNZvF5
	bSMHC8+oNXR7z++AAo/6J1tzpBFbIYh2geZ8jW2ZLRj2QS6+ZbF+VE4CcJiurVZEod6qpUkIDj+
	wyCIkbanrwc8ro5lIo1phmvBLZ/QX+USRI728QwLVE7McXeFaPSFMCfgMSw+46BRhLqRwDDWwgY
	NoTaQVMJbbewqN0BhqTb2Z60YkhtzHWUTti9qB6uQ3VLyts2xAjlDwJnsTFdAl6UByJU2HOysM1
	GY/BRGPDu+L7EyXapclA3GA3zGpv/CT/HxEWb84Z1lnpqI2cj9bPmOXAsD0fE4Gew/rndKZ0gOU
	N6Q1Z5fTIEzkb60/MswX9WqbpvGNDJQy0H+v4ozJ9P5gkwsYNspILjHfZ7sux72tSRJ7KbVkJo7
	tqNtL1x/gjemBq06SFV4ycsr6Hk1nf47ElaX3zudNZJqMJVi6g8/kuioYGQ3lpUAr7nL8xtdO
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr397728315e9.14.1798630633890;
        Wed, 30 Dec 2026 03:37:13 -0800 (PST)
Received: from citron.bnl.ovh ([2001:861:44c1:870::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm863584605e9.5.2026.12.30.03.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:12 -0800 (PST)
From: Benoit DE RANCOURT <b2rancourt@gmail.com>
To: Michael Riesch <michael.riesch@collabora.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: rockchip: rkcif: Fix RGB888 format mapping on CSI-2
Date: Wed, 30 Dec 2026 12:37:09 +0100
Message-ID: <20261230113709.1817123-3-b2rancourt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230113709.1817123-1-b2rancourt@gmail.com>
References: <20261230113709.1817123-1-b2rancourt@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_033716_062772_6B18F08C 
X-CRM114-Status: GOOD (  17.35  )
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

The MEDIA_BUS_FMT_RGB888_1X24 code describes CSI-2 RGB888, which
sends the blue component first. The CSI-2 capture path preserves
the byte order, but the output format table associates that bus
code with V4L2_PIX_FMT_RGB24, which describes red first in memory.

Use V4L2_PIX_FMT_BGR24 for MEDIA_BUS_FMT_RGB888_1X24 and swap the
reverse association as well, as done in bcm2835-unicam. Warn once
on the old combinations while continuing to accept them, since
applications may already compensate for the component order.

On an RK3566 with a TC358743 bridge at 1280x720p60, enumerating
formats for MEDIA_BUS_FMT_RGB888_1X24 now returns BGR3. With color
bars, the sampled components are in B, G, R order and match the
reference to within one level per component. Selecting the old
RGB3 combination still streams and produces the warning.

Fixes: 1f2353f5a1af ("media: rockchip: rkcif: add support for rk3568 vicap mipi capture")
Signed-off-by: Benoit DE RANCOURT <b2rancourt@gmail.com>
---
 .../platform/rockchip/rkcif/rkcif-capture-mipi.c  |  4 ++--
 .../media/platform/rockchip/rkcif/rkcif-stream.c  | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
index d3e396a..0e0839b 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
@@ -120,7 +120,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 	},
 	/* RGB formats */
 	{
-		.fourcc = V4L2_PIX_FMT_RGB24,
+		.fourcc = V4L2_PIX_FMT_BGR24,
 		.mbus_code = MEDIA_BUS_FMT_RGB888_1X24,
 		.depth = 24,
 		.cplanes = 1,
@@ -130,7 +130,7 @@ static const struct rkcif_output_fmt mipi_out_fmts[] = {
 		},
 	},
 	{
-		.fourcc = V4L2_PIX_FMT_BGR24,
+		.fourcc = V4L2_PIX_FMT_RGB24,
 		.mbus_code = MEDIA_BUS_FMT_BGR888_1X24,
 		.depth = 24,
 		.cplanes = 1,
diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
index b117ba5..b800cae 100644
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -470,6 +470,7 @@ static int rkcif_stream_link_validate(struct media_link *link)
 {
 	struct video_device *vdev =
 		media_entity_to_video_device(link->sink->entity);
+	const struct rkcif_output_fmt *fmt;
 	struct v4l2_mbus_framefmt *source_fmt;
 	struct v4l2_subdev *sd;
 	struct v4l2_subdev_state *state;
@@ -499,6 +500,20 @@ static int rkcif_stream_link_validate(struct media_link *link)
 		goto out;
 	}
 
+	/*
+	 * Accept the old RGB24/BGR24 mappings for applications that already
+	 * account for the component order themselves.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, false, stream->pix.pixelformat);
+	if (stream->interface->type == RKCIF_IF_MIPI && fmt &&
+	    fmt->mipi.type == RKCIF_MIPI_TYPE_RGB888 &&
+	    (source_fmt->code == MEDIA_BUS_FMT_RGB888_1X24 ||
+	     source_fmt->code == MEDIA_BUS_FMT_BGR888_1X24) &&
+	    fmt->mbus_code != source_fmt->code)
+		dev_warn_once(stream->rkcif->dev,
+			      "Incorrect pixel format %p4cc for media bus code 0x%04x\n",
+			      &fmt->fourcc, source_fmt->code);
+
 	ret = 0;
 
 out:
-- 
2.56.1


