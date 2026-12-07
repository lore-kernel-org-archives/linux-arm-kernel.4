Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9129606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mi3kUUJt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=CsobFYik;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g8zaX9Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=; b=Mi3kUUJtAN7+hq
	IKya2U+7ip2LHdahh+4jiojz8sb1M8eWg79c2ixZaIt/z6YIhEkT6pAetqevntpfdt8/BHbfIFUpd
	aTeWJg6Trglj2cFcWT0arqpF5V0DB6MhPR9QHZR5lf6S9orDvp/lY4EG5Phs9zu+d+tS9vFPPMUkX
	SUSxnRlYFxeKDEUtonXeiA6BZoO8E5Ac6QKmuD8iEXQWrsEOPlOwM9wr/GbXQxaLzRhkqViHRaGvR
	6/FI7xykOy/6cOafQc++f5BtREBQ+XY3wy57WigsCc3+YZkGHD/Jb2VQ4ADiYPMLzLdfZv0xWTcKU
	afmRFAzbDaBQ8773mJVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabKF-00000006PXX-2p5H;
	Mon, 07 Dec 2026 16:12:27 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJt-00000006OnZ-2x3g
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:12:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=; b=CsobFYiklmmzlsnGq1MqZQYN3P
	SZapuezqBxlxp1t6iTs6PDk5rdJAtUZMzqCnndIhufLAgJXyssFlO1kdRl96NaxxT+MzIpm/V4bIf
	kox4XrUUwTGbSU9CWwLBJYG57X01OKesO6acaVae8YFFyDUEyBrr15hew262rRzJtCtUg8UYzDtjK
	hYEz2PZeoz3LmBPKugN8zjrZHkYgH3VebCTSm56AmfiviCQV53H+u10RKr6/pYvZojQIQKBgXAblr
	E0thme1mTRDBbyGdxBf409eu6YbQiZytps0ygARh7dVmYDd4L5OLlOUNQh2QhDShTr4t2VB4WKw9E
	780mg/2A==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJn-000000016hL-3D8g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:12:04 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so32032955e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659916; x=1797264716; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=g8zaX9CpzjXFRsCQKHNpej3Iz/ceidD614XE/zIJQAKh0GSVBU5r+ZQR2UcsGd7j4o
         WOZWR0s84YRQ0YF+WYMaoJkB0M7clcHRGX1WAtw92qtenoEAvvxRcf2FOZte8Gte0QwH
         xFXWGtPZOb5kjxizeMmgUL/AnzdpwlLoWy2Cm85yZH1CXNb4xf0fhMSAwqwKBArPvxfc
         daIbRcybWnNcVc8bQ2dYAu9G9TeRI1bA1rushVTvYRDj+8jiS/F3jr8G5zuqkA/c0VuD
         U68T2PaG2hm2x8ozJBV1p32uqr1H0ftV9NCWqQhExbhwA5RldIQZNnHKrviTwp3k7VTw
         eusQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659916; x=1797264716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=MChBiU/vdL2NOWoIarpqUOkoUGMlDJ+tONX08j5IY+IMy3+hid1jQpys/2TSYilzHs
         qyCF1wRe5xqJgbUNNmdQdIcGxeVbN7HKCtARaPy6NhJqVXnQoluBq7rRBmiwgGAYKeaN
         rkQXnocwqVF5Uo5wcFvcG9zx64nms9IVQPiPPE8lpxVPh+Eni1q/HxsGr02OOrpcuzxu
         sQ8mv1Fekpb+A4+MEjHCZJAIOaEHHOl+tBgKiFXS3FIJPIkWhAr5WB3YEmK6k1YO15Ml
         +JfwmzJ38pxJ8s9O225Hr/tLRuoPuGAOePIy5BDhs0J90+mUMVVoQcYIIyFA5SlyLY4j
         NkmQ==
X-Forwarded-Encrypted: i=1; AL+hErE1F9cvOVBCLuvQvHqDNRwTZcWk+WFc9/O5qGeyNICBk7iEeuBt6XT3qMZe2h6w0Oe9EIaaqqWbv3kZ669uqEyy@lists.infradead.org
X-Gm-Message-State: APuU4Z8tBtowc9crKxtFS7+ZucOSqMLMKNraRw7imRzbe2Jwu63s/HAY
	FJIOfhShMW3sSPxSzunOfMK5dO6VRtFC1U9TSC8f3jODnI/dhNQoFcFviErdZZMQP9RlylPfgS7
	XJ7wn
X-Gm-Gg: AZFdTZfxpwlA5d/CoHFz7M0uMyRvdueA9MgWKOixFiSQOLqJwIH7WOX5ocuuDfXkv+7
	HXLAgrY/oCjBdZetuxcg4sRmKcyelivH83e0wUdyK1Zye4cl29w4EzIoAqh8WEkBMFPO4rSsY/C
	rjAjhpeeQVjWDp/5WSd35LsyEAjMSDgpo/zDptvi65k9lo2zE7gtJdR+x55CPXydDVcT7OqnxCb
	+d+DltGYcbsbImZ50KflDMTnRYQWJvFTZTZkUW5MvNUBTvsckPRlvdkW/O3ggHEU2NamhhVgLU7
	Ph2B7mQn7zXWOPJwkVOFQuOypE4rehfxfxnsDjapXLSwQIhXfwGVgZgdZT5E0/Fzf7Z26kXFiZN
	JQs5ySYtEqKSnQ6CnBypJokFkd6NArbZ7zQcP3jBmX5PXzS+OC1M+k3B0mMarpU8iQ5tUUTZxM+
	KR7cQh9JpxujdwTV5kAtqmv0r8hGG8Fh0F8/UEUjYvw75Xw0sUhnNF8UApqGlgJ5ugKi9oDRSxK
	Uz6mtixEZIVuhdLjQsvMvjG7GEJBzwiMg3BpWZCfoLdZkeEVMevfK4ot8i++/tRX2DuxC+LGyiO
	Jq5MKAuzaZuq8/duj70PKqzHoCVwed5mIcy1
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr230099065e9.2.1796659915622;
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:54 +0100
Subject: [PATCH v5 10/11] drm/rect: avoid overflow when clipping distant
 rectangles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-10-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=5475;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=un0yF3Qvdkrra/T+Og68sLxSMCTrLQbsLJFfldffoBQ=;
 b=RDv92EYPPID7S5wmA9LiFbh3dMRALhrI//9w+GvdJ7wD2dU3mlwySqn7lgEG9kpnbbwiOAwKk
 hSbtq4z4jD+DvFheCPPnSomeb4Inkp9sE8amb4oVwbKPiigbxagpCE5
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161159_848127_E24C4304 
X-CRM114-Status: GOOD (  15.37  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CRTC_X and CRTC_Y can be INT_MIN. Subtracting that coordinate from
the viewport origin overflows an int and can leave a fully off-screen
plane visible. Compute the distance in 64 bits before limiting it to
the destination width or height. Clamp the distance even on an empty
axis so its extent stays zero.

Fixes: 3512f976d252 ("drm: Add struct drm_rect and assorted utility functions")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/drm_rect.c            | 19 +++++++++----------
 drivers/gpu/drm/tests/drm_rect_test.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_rect.c b/drivers/gpu/drm/drm_rect.c
index 492acce0516f..bd20a7535620 100644
--- a/drivers/gpu/drm/drm_rect.c
+++ b/drivers/gpu/drm/drm_rect.c
@@ -52,15 +52,14 @@ bool drm_rect_intersect(struct drm_rect *r1, const struct drm_rect *r2)
 }
 EXPORT_SYMBOL(drm_rect_intersect);
 
-static u32 clip_scaled(int src, int dst, int *clip)
+static u32 clip_scaled(int src, int dst, s64 *clip)
 {
 	u64 tmp;
 
-	if (dst == 0)
-		return 0;
-
 	/* Only clip what we have. Keeps the result bounded. */
-	*clip = min(*clip, dst);
+	*clip = min_t(s64, *clip, dst);
+	if (!dst)
+		return 0;
 
 	tmp = mul_u32_u32(src, dst - *clip);
 
@@ -91,9 +90,9 @@ static u32 clip_scaled(int src, int dst, int *clip)
 bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 			  const struct drm_rect *clip)
 {
-	int diff;
+	s64 diff;
 
-	diff = clip->x1 - dst->x1;
+	diff = (s64)clip->x1 - dst->x1;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -101,7 +100,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x1 = src->x2 - new_src_w;
 		dst->x1 += diff;
 	}
-	diff = clip->y1 - dst->y1;
+	diff = (s64)clip->y1 - dst->y1;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
@@ -109,7 +108,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->y1 = src->y2 - new_src_h;
 		dst->y1 += diff;
 	}
-	diff = dst->x2 - clip->x2;
+	diff = (s64)dst->x2 - clip->x2;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -117,7 +116,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x2 = src->x1 + new_src_w;
 		dst->x2 -= diff;
 	}
-	diff = dst->y2 - clip->y2;
+	diff = (s64)dst->y2 - clip->y2;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d7d3..a5cccde28fb3 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -39,6 +39,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 
 	drm_rect_init(&src, 0, 0, 0, 0);
 	drm_rect_init(&dst, 3, 3, 0, 0);
@@ -47,6 +49,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 }
 
 static void drm_test_rect_clip_scaled_not_clipped(struct kunit *test)
@@ -210,6 +214,30 @@ static void drm_test_rect_clip_scaled_signed_vs_unsigned(struct kunit *test)
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
 }
 
+static void drm_test_rect_clip_scaled_extreme_coordinates(struct kunit *test)
+{
+	const struct drm_rect clip = DRM_RECT_INIT(0, 0, 32, 32);
+	const struct drm_rect positions[] = {
+		DRM_RECT_INIT(INT_MIN, 0, 32, 32),
+		DRM_RECT_INIT(0, INT_MIN, 32, 32),
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(positions); i++) {
+		struct drm_rect src = DRM_RECT_INIT(0, 0, 32 << 16, 32 << 16);
+		struct drm_rect dst = positions[i];
+
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &clip));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+
+		/* Clip the opposite edge across the same distance. */
+		dst = clip;
+		drm_rect_init(&src, 0, 0, 32 << 16, 32 << 16);
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &positions[i]));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+	}
+}
+
 struct drm_rect_intersect_case {
 	const char *description;
 	struct drm_rect r1, r2;
@@ -545,6 +573,7 @@ static struct kunit_case drm_rect_tests[] = {
 	KUNIT_CASE(drm_test_rect_clip_scaled_not_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_signed_vs_unsigned),
+	KUNIT_CASE(drm_test_rect_clip_scaled_extreme_coordinates),
 	KUNIT_CASE_PARAM(drm_test_rect_intersect, drm_rect_intersect_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_hscale, drm_rect_scale_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_vscale, drm_rect_scale_gen_params),

-- 
2.34.1


