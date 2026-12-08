Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE55606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 12:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iApSKwfi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNS03FRW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=; b=iApSKwfiBdUVOaLWFoldgKyg7V
	12dKebAHIDKqzZX2b1xk8daXr/pcRcSRFQ0E7ejoqoz+HRid1PQhOKSJ/EoCHLxnlHBHDYx9M8YXd
	jn3tBx2YGZjdeTTrSAOOys/OidNyYRlImdsFrygwA2hHOvXPHvPsBvFx8s73PXubQY+c3pykO5KnZ
	TDS8d5va9dZYlcv3evXXZ5H/g7vlQVdGxuBRkCD9ve+n2COgHgAFi7DAlwvqh6sSAoJ0GJFFLzCrx
	+f8Fr8OG2Z6G+mkh45TojSjsdR6ycVL4Aue50ZVDSF1eBP0/JSe0FvDZBlM9OWc6L9vk4ACt507Fv
	9I/DYVyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauVk-00000008yqm-3vyi;
	Tue, 08 Dec 2026 12:41:36 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauVh-00000008yq2-2qQJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 12:41:35 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-15ea896ddc8so5821194c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 04:41:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733690; x=1797338490; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=;
        b=DNS03FRWfs2clznEeNug1hHyDiSROINSTbb9m1fSLyssIuiKgSZ6hnG07XPCABh9wO
         eQULMBAtG5DhN//w7jUPZ98Ni2OzP2w/4VmnJEnLkP/wnMXi9/d5CG52c7Yidqq6YNNP
         p8GT8qWUNBYkVRicXAVEg2adEs87M2atbH/zyUIpkGQo/Y+DKmZ0AvDxbp/fC2T4M/q0
         R1OwpG9yqsmQwr8q5uVF6Mcr3c0diusc0QRrNruFNrFcu+gQ6t0QO3bbgYmPVNoHJ/Sx
         Sj133F4jRlqKPESUB8WMsl4eWxBLH6H2RFn/d/hlCiX/Ir6OwU2M3x6ZrE9xyDoUT65J
         VsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733690; x=1797338490;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YhOh8uwTeIvmhnwb/txhDmRglELTGdUkqtgcq+kj/NQ=;
        b=OLkfRZoDiU9TSWwNqFxZsJf7GoBmF7SYdh5Cu99OytDptknsrtYMNdeWR5T0j405b8
         4+a8LpIahx3lallVsDqVwPb5pCB0DR5mrCSjCcnzP3mhGuWrpyGw3uPJkbIl5C0ipixK
         RPSRYGvwSObL4GVrmunMklsb3BQqGZES/kwdrIp7pSgi2iWaLXQBQ1SPGmcN7GZbBjvl
         BZDmw9UicuzLpJTA7Mf8d1aZlxnXoOfJ8ZD4DOks0YhiW7vOR9gIGOfLZ9AiXcfF4pfS
         6GfuHouNTcBb9Fii9+h40VsWUobu9uDd3/QyzLg4JzgvheAwshzl+OBhQq7keJFXeDHC
         naoA==
X-Forwarded-Encrypted: i=1; AL+hErGRjxNrUxDkqgFK3k1zjYOSb+/57mzBzlZu75GjHHPhKNxhj5yJsmXRlzHkJTgXRoEPq09FJDSrcrmdf7R0MY2E@lists.infradead.org
X-Gm-Message-State: AB4q+uGabsVyVWGqr6+ukGIGp7s/SElHKdS/wlJ+odYZRE/c20jOSIQN
	EKCwvya+LI8W3yREqrdSs8bm77ofVTOX83hwogHP+3HPEXuXeaTbtkpzvQXTBeQ2nt0=
X-Gm-Gg: AZFdTZf+l9V+sLa3D3wcHaLSfoYLK8fm9FBam2vC87F/p0pNGoHBC2xKf4H9MVW0VDv
	d3BVYitv0JSE4PlNZVhdfjQ6CFT7srueyH16D1b79kcdREZnVRnfj6Um0SMzmD3zd0strUmXGtK
	pO72eQhzQMBnxT2dYZC0GxtTrUuRaw33SVLmJzoycwEbNCWAnLfVJYYWIuSJAgSTYfDk+zKKfKc
	4aAaz7Nb0JOgCcXk5ht+iisOMikJXkJ3d2ZpuXpEkfLvY+l5Kki7nCRVEeiHuynkltJpA61VTYa
	iFXLvONWOyIK3uDYaXnEu17qRiA+PT4CPmFb6qoZXND/9sM2QZRhWJhol3tq2UmrHigNeTAPHtH
	bj8APj8Wnoy5SrBa7aC+uVXk7ULBFGXGhCZIgtsoIGHXXefGicde2nrs2Mh2bsyInnv5YiYoLPJ
	U/buP8C86u+uQER3d8gQH64mJOYfW8W1CMT8Hz6kM8wdlKg33zCnZPVUHVQcWHilzoN1zpnWxuZ
	3ocNYqoKydtAJO9DhZoHFnanG0NyGQi25YSQHsdqaRElh8C/hrifIicmQetC4tDR7gSWMsMC64Z
	RJSqohtn9XxqVZBWq3k7/Q5wVHA6VXnA0OYB
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr14620817eec.22.1796733690197;
        Tue, 08 Dec 2026 04:41:30 -0800 (PST)
Received: from [127.0.1.1] ([191.22.30.112])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm56595582eec.11.2026.12.08.04.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:41:29 -0800 (PST)
From: Charles Dias <charles.embedded@gmail.com>
Date: Tue, 08 Dec 2026 09:41:05 -0300
Subject: [PATCH] media: stm32: dcmipp: decimate Bayer frames too wide to
 demosaic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-dcmipp-isp-demosaic-width-v1-1-180b959ff6a2@outlook.com>
X-B4-Tracking: v=1; b=H4sIAOD6F2sC/x3MMQ6DMAxG4asgz7VEAi1tr1IxQOzCPwBRXAES4
 u5EHb/hvYNME9ToXRyUdIVhmTPcraAwdvOgDMkmX/qH82XDEibEyLDIotNiHQJvkN/I4l3f3+v
 X01U15T4m/WL/vz/teV4G1UXaawAAAA==
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, 
 Alain Volmat <alain.volmat@foss.st.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, 
 Charles Dias <charlesdias.cd@outlook.com>
X-Mailer: b4 0.13.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_044134_031073_5576F2EC 
X-CRM114-Status: GOOD (  24.09  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Charles Dias <charlesdias.cd@outlook.com>

The demosaicing line buffers are 2688 pixels wide (RM0457): the pixels
of a wider raw Bayer line are lost, without any error reported.

Limit the compose rectangle of the ISP sink pad wherever it is set, so
that such a frame is decimated on both axes by at least the smallest
power of 2 that makes it fit, and give the source pads the compose
size. A 3840x2160 frame is then composed to 1920x1080.

Signed-off-by: Charles Dias <charlesdias.cd@outlook.com>
---
I found this problem while working on the Zephyr project, with an
STM32N6570-DK board and an IMX219 camera: at 3280x2464 the right part
of the image was corrupted. The fix is merged in the Zephyr driver:
https://github.com/zephyrproject-rtos/zephyr/pull/126033

The DCMIPP of the STM32MP25 has the same 2688-pixel limit (RM0457,
"Sensors over target resolution"). I reproduced the problem on an
STM32MP257F-DK board with an IMX219 camera using the OpenSTLinux
kernel 6.18.37.

An explicit compose request is limited on both axes too: for a
3840x2160 Bayer frame, a request for 1920x2160 gives 1920x1080. I can
keep the requested height instead if you prefer.

Testing:

- STM32MP257F-DK, IMX219 at 3280x2464, OpenSTLinux kernel 6.18.37 with
  the same change in its copy of the driver: the ISP gives 1640x1232
  and the image is correct over its whole width. A 1920x1080 Bayer
  input and a 3280x2464 RGB565 input keep their size.
- Mainline v7.4-rc6: build-tested only (arm64, arm, W=1).

I used an LLM coding assistant to analyse the driver, to write the
first version of the change on the vendor kernel, and to draft the
changelog and these notes. I reviewed them and ran the tests above.
---
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 44 +++++++++++++++++++---
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
index 088301c20547..31553d0b3f84 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-isp.c
@@ -37,6 +37,11 @@
 #define DCMIPP_P1DMCR_TYPE_GBRG		0x2
 #define DCMIPP_P1DMCR_TYPE_BGGR		0x3
 
+/*
+ * The demosaicing line buffers are 2688 pixels wide (RM0457).
+ */
+#define DCMIPP_ISP_DEMOSAIC_MAX_WIDTH	2688
+
 #define ISP_MEDIA_BUS_SINK_FMT_DEFAULT MEDIA_BUS_FMT_RGB565_1X16
 #define ISP_MEDIA_BUS_SRC_FMT_DEFAULT MEDIA_BUS_FMT_RGB888_1X24
 
@@ -73,6 +78,28 @@ static inline unsigned int dcmipp_isp_set_compose(__u32 size, __u32 req)
 	return size;
 }
 
+/*
+ * Limit the compose of a raw Bayer frame so that its lines fit in the
+ * demosaicing line buffers. Both axes are decimated by at least the smallest
+ * power of 2 that makes the width fit, so that the frame keeps its aspect
+ * ratio.
+ */
+static void dcmipp_isp_limit_compose(struct v4l2_rect *compose,
+				     const struct v4l2_rect *crop, u32 code)
+{
+	unsigned int dec = 1;
+
+	if (code < MEDIA_BUS_FMT_SBGGR8_1X8 || code >= MEDIA_BUS_FMT_JPEG_1X8)
+		return;
+
+	/* Maximum decimation factor is 8 */
+	while (crop->width / dec > DCMIPP_ISP_DEMOSAIC_MAX_WIDTH && dec < 8)
+		dec *= 2;
+
+	compose->width = min(compose->width, crop->width / dec);
+	compose->height = min(compose->height, crop->height / dec);
+}
+
 static void dcmipp_isp_adjust_fmt(struct v4l2_mbus_framefmt *fmt, u32 pad)
 {
 	/* Only accept code in the pix map table */
@@ -146,6 +173,8 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 	if (IS_SINK(fmt->pad)) {
 		struct v4l2_mbus_framefmt *src_fmt =
 			v4l2_subdev_state_get_format(state, 1);
+		struct v4l2_rect *compose =
+			v4l2_subdev_state_get_compose(state, 0);
 		struct v4l2_rect r = {
 			.top = 0,
 			.left = 0,
@@ -155,10 +184,13 @@ static int dcmipp_isp_set_fmt(struct v4l2_subdev *sd,
 
 		/* Adjust SINK pad crop/compose */
 		*v4l2_subdev_state_get_crop(state, 0) = r;
-		*v4l2_subdev_state_get_compose(state, 0) = r;
+		*compose = r;
+		dcmipp_isp_limit_compose(compose, &r, fmt->format.code);
 
-		/* Forward format to SRC pads */
+		/* Forward format to SRC pads, with the compose size */
 		*src_fmt = fmt->format;
+		src_fmt->width = compose->width;
+		src_fmt->height = compose->height;
 		src_fmt->code = dcmipp_pixelpipe_src_format(fmt->format.code);
 		*v4l2_subdev_state_get_format(state, 2) = *src_fmt;
 	} else {
@@ -222,16 +254,17 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 	    v4l2_subdev_is_streaming(sd))
 		return -EBUSY;
 
+	sink_fmt = v4l2_subdev_state_get_format(state, s->pad);
 	crop = v4l2_subdev_state_get_crop(state, s->pad);
 	compose = v4l2_subdev_state_get_compose(state, s->pad);
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_CROP:
-		sink_fmt = v4l2_subdev_state_get_format(state, s->pad);
 		dcmipp_isp_adjust_crop(&s->r, sink_fmt);
 
 		*crop = s->r;
 		*compose = s->r;
+		dcmipp_isp_limit_compose(compose, crop, sink_fmt->code);
 
 		dev_dbg(isp->dev, "s_selection: crop (%d,%d)/%ux%u\n",
 			crop->left, crop->top, crop->width, crop->height);
@@ -245,6 +278,7 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 		if (s->r.height < DCMIPP_FRAME_MIN_HEIGHT)
 			s->r.height = DCMIPP_FRAME_MIN_HEIGHT;
 		s->r.height = dcmipp_isp_set_compose(crop->height, s->r.height);
+		dcmipp_isp_limit_compose(&s->r, crop, sink_fmt->code);
 		*compose = s->r;
 
 		dev_dbg(isp->dev, "s_selection: compose (%d,%d)/%ux%u\n",
@@ -258,8 +292,8 @@ static int dcmipp_isp_set_selection(struct v4l2_subdev *sd,
 	/* Update the source pad size */
 	for (pad = 1; pad < sd->entity.num_pads; pad++) {
 		src_fmt = v4l2_subdev_state_get_format(state, pad);
-		src_fmt->width = s->r.width;
-		src_fmt->height = s->r.height;
+		src_fmt->width = compose->width;
+		src_fmt->height = compose->height;
 	}
 
 	return 0;

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-dcmipp-isp-demosaic-width-d21bb5498134

Best regards,
-- 
Charles Dias <charlesdias.cd@outlook.com>


