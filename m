Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C52B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 03:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qnl7zFgt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTvynxn4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=; b=Qnl7zFgtMpoJVW
	ucsESgg6/5NbT9MVT4A+OF5+JwMkrffWwZtL5kxjWII6fYAXAkwhiYQH1vOC0kcIIzxa0fuqzmOdO
	hvbApLz726FnniSAjBwcueVqEEyxUveAe1VrlVAdPbHAkiT6RWbZLBH75Yb7/PshYkUCAwNH6isw7
	HhYvcZsD1uwY+PW9gBrSMS4GdKJNZqziIZjrnhe4h9HLq+SFZxdG8kDcOTd4g73z3zcXqzKIhWigK
	22WDKEFOaGPim/9jLWIPqf2cu3aoLgDkwFjOpO3Hf7qGqVn2y2YRx6X/cBtS4OeOO4Hab3ltZ01+9
	dtHisbuT2/IxVd85lv0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBL-00000002Qxo-05qE;
	Sat, 12 Dec 2026 03:53:59 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEBF-00000002QvY-3QMg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 03:53:55 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f052ae3c86so9497665ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047633; x=1797652433; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=FTvynxn4jccbEYhCxZiFxRCdtddYnIsumNg/lpr90fUfU9nR6Zq/ELrqLxkFS3yysb
         AsZ1DPuvZhtjbq2Nj3kIcw6lL/F1Am2QzPrU/tSkNuzi1FhYxpj3EnGtRp+DlJdwQ+6C
         xn5qn+Sdtb/3yxSq0uUyWFYuDNJDOGH/tbw4CYg5MStNb+UxauCeXxhh/u8cdf4/2nUU
         pVmFVeGR9tRLca8FSc+crUrXXTYOvwO3rYhobpygLceCcRfspEatL1mszS/Fxzm69NYI
         wbbBLvH37TDJ0H2/BjmalvS6LlSOxCCSlteC9g2Gg8uUpO8+kq/8TNP1KvmOFq60SxNy
         Z4Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047633; x=1797652433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=MwH2HrwEgAvOlGvAi6feIENtYY+q+1QxQw+RGvRWgPWklOotMGgNLxDC+sTIGmCJ3D
         P2cAvKTalswCiA4hhyU5TgxAASjwygpt3k/b2tmtj85BxSXR7iWebu46rrfKDd/AGgF3
         ro3+KMSXjh5u+6iCO2zIVYVLqxSgio8a+h/LSzqdcqq2qm2uLTIbarbL5zPEC+FQ13tk
         Rejl4+JeihKnZt9Sv+iIs8zyWQtkd/QmoHir/LbsMMWZzx0MeIv+DIZSlPv8qaVsYMzR
         9KjYkhd+J4h039Y6+g8vUhd8jRZ7V1E5aQmly7ttoEI8y++IalaSJkWGPwhmBDQczAp+
         jL1w==
X-Forwarded-Encrypted: i=1; AL+hErGDqevOBi2AZGBVgb2ftyV03czTopDzdQpKVnefjb5lXM8k+VtUE0Mt+vOPzxIsD8NiZtiPRIlHaVrRyzWzVfby@lists.infradead.org
X-Gm-Message-State: AB4q+uGsaWcWabJiQds65S6ks9p1jVqOn6pZjtPQ/0QZhiqf5Zn9n0gf
	f2qOxN0ocLsY37a8sh9Fe4pZwwCnguyQTioU4y0yXD+qYY5U/90C1eHs
X-Gm-Gg: AZFdTZcr/VrY2r1JUM2hroMXskmEMWEF8D/b8iuo3q+8caWelVBTRvye+IefWiHdWr7
	K/rx/YkSrbS7iajj0JC0sHHEuwmLNroASaxYgvLpjDWElW2aiG07pX9AB+1dWJ3nu66L2RujW/b
	ucFmxDwwmVkNnfrA6PpFZLgyftcWEXHe55vgK/BiYSQGGhwy5tiIdcd78B0xXcEtv2ddDb4iQAX
	vR38tlSJCQKjorny0gYU1W2k0WLkFHh4u5/LHvZd6p4YXOu0eOI3rKSiMtz8DbfXWiXEuLMRr8f
	yyM3W6+RPP69MuczGo1Rt+9T2NQw0FcdPK2SfQpqSufyct216/RRQNSbo0jtHtMlrVMld2k2osZ
	wfCR8QxAsDGYJVn6Hz/7Q+dzs9vwO88v8JIYInq/d+K2usRDYpH+72PyZtOM8UysrENwoQXv+b4
	qLGFbtgHk1GUok8OVncMdhMdqXtoYg4hBWNEoo+y9faxhfa0cAHgqqr7ickXqV8ekx2shzaZwQS
	OulG7JZHTYFllrtJNZV0lKFa7FAx/VwYgGP9FkztjWPAwMkw7g44C1IHd/MKdGgWmjcHvG0mutL
	ico5aP9zPU8301sLViBMKw7ZZ9cWzw1fXmnN5WKcSmx7Loyv1rcMqu/ty0Ra5Z6n
X-Received: by 2002:a17:903:3c2b:b0:2f4:7991:9dbc with SMTP id d9443c01a7336-2f47ba013dfmr41844645ad.42.1797047632713;
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] media: exynos-gsc: use the single-planar selection types
Date: Sat, 12 Dec 2026 12:53:21 +0900
Message-ID: <20261212035339.4046385-3-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_195354_360463_29B94B18 
X-CRM114-Status: GOOD (  13.65  )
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

Since commit eaec420f530d ("[media] v4l2-ioctl/exynos: fix
G/S_SELECTION's type handling"), the selection ioctls pass the
single-planar buffer types to the driver. Two places in gsc-m2m.c
still expect the multi-planar ones:

- gsc_m2m_g_selection() looks the frame up with ctx_get_frame(), which
  only knows the _MPLANE types, so VIDIOC_G_SELECTION always fails with
  -EINVAL and logs "Wrong buffer/video queue type".
- gsc_m2m_s_selection() compares s->type with
  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE to choose the direction of the
  scaler ratio check, so a source crop is checked as if it were the
  destination.

Pick the frame and the direction from the buffer type with
V4L2_TYPE_IS_OUTPUT().

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: eaec420f530d ("[media] v4l2-ioctl/exynos: fix G/S_SELECTION's type handling")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index e8bd4d82ba3c..d873ea53baf5 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -447,9 +447,7 @@ static int gsc_m2m_g_selection(struct file *file, void *fh,
 	    (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT))
 		return -EINVAL;
 
-	frame = ctx_get_frame(ctx, s->type);
-	if (IS_ERR(frame))
-		return PTR_ERR(frame);
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
@@ -519,7 +517,7 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
-		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		if (V4L2_TYPE_IS_OUTPUT(s->type)) {
 			ret = gsc_check_scaler_ratio(variant, sel.r.width,
 				sel.r.height, ctx->d_frame.crop.width,
 				ctx->d_frame.crop.height,
-- 
2.47.3


