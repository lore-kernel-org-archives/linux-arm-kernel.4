Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD074606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XfZ8SOaG;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=le3y3aA9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4lByjGfgGJD8TeXXQbaH/P7qjauJAm+FZj1WAAvzD/E=; b=XfZ8SOaGxN1B7b
	qCTZhz2/5L8FsFCOFRlCiOwV0S9h8+YrRIz7Sj6YOA5v/WDnqsvsrUn5wUYKhLUKNayCiqLDKghRv
	8koWB+ELodIRygIP+K2lqG6FBK7yKKJwcmgvLjCl32pEkvvW7IvRBIYF2zbyIqIlcmsqeCrBUgA0k
	yakCNDNaa2kJOIFkZU+ShSU3KQ/xfBHBbkoXKRTjIbospXMMCMWR7BSVnhWCSbIe+v000iT8hxjnp
	eUTPx74aEEZ3gtjqqNCVB27hAafkZK/zd89J5rG2phrGPu1gqBINI2NSoDY7aPGpzno/w4tc+ARDx
	rPYKgkVKL2/3oQFEMBmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9PK-00000005vlw-3hj6;
	Mon, 30 Nov 2026 21:59:34 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Og-00000005vLZ-19zw
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:58:59 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492f0a1b685so7963279f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075932; x=1796680732; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lByjGfgGJD8TeXXQbaH/P7qjauJAm+FZj1WAAvzD/E=;
        b=le3y3aA9kVkjyV9uqXyzhaKo8Fw1t6NSCf4/zow9Np6NzCLDsG3GIqDLy47s/5h7V3
         wztCrz3f1Z4eY+BG7EF+VBjEfgFa9r5Su8nCzWQ+0uggop6yjl33hEmPT62dgORsDQq6
         Vae6r/nmDfc4jozqWcwLkhPhLSzvyHnsRMa7aeC2EO4erFduI9VGMAXuzcKmQmPFgQCD
         jlyQaEvmorO4bfnRum5uNutymhWtpmi0rf2ZN6hUH2U9PScQ7ERd6stYXzEOkt+PumWp
         pONwJHUvzeVeE+kUKwMK7UPyu3LRFbEnTajUkYxK+smSpq0GjsjbnDOyrQ7tEke8mkiI
         zORg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075932; x=1796680732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lByjGfgGJD8TeXXQbaH/P7qjauJAm+FZj1WAAvzD/E=;
        b=Pzc2pK+r5fWvwHh3385ShYqHS8c7NAJIaqSbUzmM+stmcrA/8SSFPQgX5P+tqSa6zi
         D0+DWvoOgkX1t4lmlrYgDy4R4QqAlN6GxptUJ9cT3qIDZCkE4KNxKp0tKCbLUZePqoGp
         ROYpXHY5lG2afCExTSE1PLsE4qcFG5MyOTYZhNXYUwglM7XqkdGVqgBvTPwXQ3q4AYd0
         8p3CurtcPAuJR1pYqDtcoTZsi7sn2kG2GFkWFqDcY3IzGVoj6tuqE+Lc2MmdV4xBwY8/
         gkomaqXrD1nEjLYj58P0PxD/CrImfSq6xa1kQxPiLV0XrY9ewpzLUA4SJrxNIZSAgVzp
         f4iQ==
X-Forwarded-Encrypted: i=1; AL+hErFwklErQ5uvDix4vJ72YRJ5HsYG8o8f+aXtCzGxKnEFqrtqRl4MfJdAxrlHGSH4dorexIbb30OWE3lMwUq6udTj@lists.infradead.org
X-Gm-Message-State: APuU4Z+DG098C+A2bHMa0NxXgiGd6UR1PLebRBcZg7MGu6mVRexvPinT
	CABJULMDVuEZiQGm+0esvlLhScDCdYMxxHTFHGa1CRtacZmkaUEbI6ZDgPA2842g1E+mIExH2vS
	WloJH
X-Gm-Gg: AZFdTZdXZTHJ2XodnJN+OEMy2faBSh8jrS+8gW7ChhpRlODHd5Q/uEJRDTx4YDADI1k
	8OD9yGKUDKH3m8S4iLSJ41g4XXKqlFfMSG+FeAHmTmQs7TO2xVHMzAtRz69Hw90khp3ReeHdFJ4
	5xq7mSDqSpF/dSaz0Ki++4Rh4bOLpGDjMU6UGSpxaZhiomsR0TqYZ/9KPFGwFC6zASx2AiURGsm
	yxio5WqB5hzVy91oRaZ5+02kNBoNHvOLYItpmHyNELLAOQrcIDzFgQiUllpC7GxhOSluHx1+wM2
	5Pis7F92D0CY+vKauX7Oyb2sD7EwqxRC43P9l+tqCg/3XRoFCSmzuMJDIDFEAqn7WQrL/uoUcKO
	qOh8SRR51N4vhHZlZGndqSh1bZuIJzSh2juI52JfdeXqE9wj+429735B+DB0aE5Qn35k1R0m6Zg
	YIn8EV7pezbV+LSTphKjAdfr5kEd55j5QHx5rxbLJuOjwTu0tqUJyJcEODgGvCUQYYkzwznu/AH
	Q9AiaIcoqrurSYuQIMyQn/lWmzAKMq5S/nNe5LiGxmqHaF9lXKMt+3MXhFvmETJ/938esXbTMZD
	+qMq9/s9LrWhQvn7Dq4K3+qEdk4SoVyYZ5nD68yiiQygRI4tyV8=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr792592955e9.8.1796075932490;
        Mon, 30 Nov 2026 13:58:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:53 +0100
Subject: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=3396;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=nP4XiTqkVowSUHM2M9PawbcojuKvnDGv356z1lqm8xY=;
 b=0bOhv6YCmH/SSCSdjmejcUxSrafaOWZzMhn6tAed4loGd8+mGKE78bjPjjcBiZTihxso3FuJf
 nK1ouWTEuqtBGmQvUyVSrqrQseL75XSYG5gJfMIBy/nyNZOWSCTOw4I
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135854_369797_FDB7BEE8 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OSD wrap matrices have the same register layout at different bases.
Select the base by OSD index so both RGB planes can share the CSC setup.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index 2716d970fe8c..eb6a6f44cb2d 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
 	EOTF_COEFF_RIGHTSHIFT /* right shift */
 };
 
-static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
-					   int *m, bool csc_on)
+static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
+					  unsigned int index, int *m)
 {
-	/* VPP WRAP OSD1 matrix */
+	u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
+			      VPP_WRAP_OSD1_MATRIX_COEF00_01);
 	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
 	writel(m[2] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
 	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
 	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
 	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
 	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
 	writel((m[11] & 0x1fff),
-		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
+		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
 
 	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
 	writel(m[20] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
 
-	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0),
+			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
 }
 
 static void meson_viu_set_osd_matrix(struct meson_drm *priv,
@@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
-					       true);
+		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,

-- 
2.34.1


