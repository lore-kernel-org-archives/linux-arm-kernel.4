Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2180606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j+c9hhIE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXFdJ5IB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=; b=j+c9hhIEbQVlAo
	YULQicF9G4CNE0y6rqdSBLzJu12rYN0jyN+fXb9x3KHU69tGXQTjQkSyg8AOR2+uIYePDTONYJRui
	A/TrFXVDdsM1YCJvzDFLO2SiGZCLTAymOMyTMCOLb2wzxZzWMrcPbbB8AJjjMgZBIk03hz3lg/6sI
	YiRJWGi2m5Dl0Oo1vDmC81y6/Ec4nYG/hY//HlLuTjWUzVsn5eMX5x87z2RJttjaGwEsklIxXfN8c
	fZHouWw23FcUK1Z391zjnsluni+SnStAx5fMEqlHTUtqW7WP6kcoDm4loZ5n2rPS2TSWQdn7z2RMK
	qtKdaRUEYknp8X9NSW5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBE-00000002Quw-1ePd;
	Sat, 12 Dec 2026 03:53:52 +0000
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBB-00000002Qte-3Or2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:53:51 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so650886b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047629; x=1797652429; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=FXFdJ5IB4U8y4RzuYITM5ZwMUIZMvmgoGraHeBpx4ZxY4W3IDZJJhJqKd28Ues9QjV
         RXQkUV966OHhp5OKVNzaxwMxif5I2dALcaBLhm9/zQ4zUgISO7jDoPpkFKeTVMDPvHUk
         IUU9SjEUnNjVmc04giLbwLOV6ml+P5zJ+dv55sbTvndzOymILuGuY/OrJebAhYgxnhRR
         Q2EnvU2WMyU4zPK8Cz4ZMinykvYcEki8SFGWUCqqCLADieVZ1wSpBwTzdlUm2sDuTPD9
         Bj7Brp6XIqBhgTKXi/xEjaJ8ZunnBAV4toObSXO5EUI2IGM+RwR6cNvh2LLyuurug21S
         qV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047629; x=1797652429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=qZzBZJmNEk30zOiAdEHlJGJ+sBe4S3+iupj8RiGBcgvyHNsthG+MrsndZ51kPn44o5
         ixacPb4fBQ67F5OQrgoe4HlVbwSlnJiHdteplGMQ8VlG3s4yoESDLbwY+kTDzxOx5saa
         b8hnS5PezofC6r9Frb8cNOr5vuVEiJjtTwsULu8GTv+cYIC48YQ3MWYMrd6gZmMiARiz
         P3B44yasFrI0zZDYMaY73uRPE4DRF7AsgyPYjyEkAVCpOrf9K+uj/mTXBdn85PHqBi8i
         H7RcilpxTEhHjM/jyA0Jcl2W3RHIjsR4MWqVtq/Mo6C2OzDh5CQWBIIwGvaSYGvZGtRy
         B4Og==
X-Forwarded-Encrypted: i=1; AL+hErEL++VCmUv/LDf3xzvIa+tteEHBQLFSka3bUjJhr4GnMhGL+2DlPXvn1ZCYhgQBSsdbjirVd/gFlMn/9A1z7Bar@lists.infradead.org
X-Gm-Message-State: AB4q+uHyCS+3zEo8tTFqt7EiusEpPctLbpepeL2XY7Ryp1v2FCjFvdK5
	IfFTlJJQRnKZG21/AOBchHqDzy6nIw9vrauVpQfioUJyk1vkicCwLtaa
X-Gm-Gg: AZFdTZe1uv2H3JSZtpJQ3CFTvbRDiRLwi+68kUnSREIj/aP4MUydb/fhCCBRSgq1Bfx
	3W3tzSPA4wI1Bt8Yl0v+ckIkSivSb0n2zzdzdIRb/zAsC370+01jVz5pnoUEutbERi/+q6zgz1l
	WmDa1KZj909b5I5EiGyOC+k4erAHeFDx3UY9WOqHgWU9SB9DVjhAt1wHUNU+ui14pRsFuOvzLDO
	5fTQA+zlR4pgavIv5uJs6+kiaWTOlwwzxwMPXPzVWS1ut2YmltG/N1DmaL1bqQVqjJvRFBUJ7lg
	c9RQk5VbvZUu/PbavLQnTu+ET9IuWlkuRdTtwmn9W/kyM6aj1ktsaE6Uo3LxbZkjkqrlGM0lFaV
	liIzP1jBlHThqTy4z1aUAtHrk3hF71Us+EcemRRBLxxrPMKVTs322d8TW5lR72vY2X2zsuC7/58
	i/5ulKUcX2gTTfu8p23uQu31q0K4BJw1vnYYam3udEaipOr0m+R0BBTGdxR7ykWaVuOLfBz3g/e
	q1KWwAqTmzdpZVMxYlW0hndKiVyknxUOj2O7HzEHgGem989y+mJp+5HI/Clhgqj6pVEwbGd+teq
	bw4YcwzQHNQtfXVgHWXufd20bqNtAEqMMplPR/X2nls=
X-Received: by 2002:a17:90b:258f:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8e0624c83mr538792a91.13.1797047628782;
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] media: exynos-gsc: update the frame the selection was validated for
Date: Sat, 12 Dec 2026 12:53:20 +0900
Message-ID: <20261212035339.4046385-2-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195349_883971_3F567EC3 
X-CRM114-Status: GOOD (  16.53  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

gsc_m2m_s_selection() checks the rectangle with gsc_try_selection(),
which bounds it by the frame of the queue in s->type (OUTPUT: source
frame, CAPTURE: destination frame), but then picks the frame to update
by s->target: COMPOSE targets update the source frame and CROP targets
the destination frame.

For OUTPUT + CROP and CAPTURE + COMPOSE, the rectangle that was checked
against one frame is written into the other one. GStreamer's
v4l2convert sets a 1920x1080 crop on the OUTPUT queue for a 1920x1088
NV12 source; it ends up as the crop of a 1280x720 destination, the
scaler accesses memory past the end of the destination buffer and, as
exynos-iommu panics on a fault that no driver handles, the system goes
down:

  exynos-sysmmu 13e90000.sysmmu: 13e10000.video-scaler: [READ] PAGE FAULT occurred at 0x171000
  Kernel panic - not syncing: Unrecoverable System MMU Fault!

Update the frame of s->type, the one gsc_try_selection() checked. The
two other combinations (OUTPUT + COMPOSE, CAPTURE + CROP) already
updated that frame and do not change.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 3c7cc00c9803..e8bd4d82ba3c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -505,19 +505,18 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-		frame = &ctx->s_frame;
-		break;
-
 	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
 	case V4L2_SEL_TGT_CROP_DEFAULT:
-		frame = &ctx->d_frame;
 		break;
 
 	default:
 		return -EINVAL;
 	}
 
+	/* gsc_try_selection() checked the rectangle against this frame */
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
+
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
 		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
-- 
2.47.3


