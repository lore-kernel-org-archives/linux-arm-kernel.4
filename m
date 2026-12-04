Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA56606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s/EJwy8k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gYM8TzXp;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UppQYvEM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=s/EJwy8kC2PYRO
	Rn6X7JzuYJrUwLktsVzr41DSpF5+5vcGZvasXgfBwq0XyJgPYMtb5Sfe8XVC5r5p8asUAiBV6lRPT
	dyBM1judRM9Kpo5B1SMN9BBjmZ1w+OlNXbcse3a+usip2eQrdQjOxrAw04B3KB9oMUJ4t247VhIp2
	otvmIciJiuv8M2ab1kyRCD61XoPFNjWA6aLUcQza0VNP+t58cokFvXNtUhYrlqmGg6Vh6ooI3ZLk0
	r5O0Ee9Nuya4+8nVt9fYxILh7Gyc89+u3RzAVgwlP7JP7cwoabk4i5mv0GjDuN1dJPHSl7twYnA+g
	z40ukiEW3uNKTelSHXaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOM-0000000H3Va-17jM;
	Fri, 04 Dec 2026 08:11:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOO8-0000000H3Ou-38fT
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:11:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=gYM8TzXpZHAaU3vT3Z5b4jUGqb
	kZG5IhPQTIGSEaWsnGkGeYkOpfyy6NdaHY3PwWO6bkuDBHdr9+AYtc43tLqwT4saARKdUZtKat7KC
	mDj4HYXmA/UNKZBiILAyQP5EYEISbrujJCH9I8FiC1b+/5GruXRDv+Bv2AnZ3c2o7cmflG+q7zyPq
	JvQho+6Iegp2Xkdrce3m5eQkdkXuj/QSMYSni9k4D0mF9INaWdGCHIeM9NGFDaupmfuNQLwT2s0iX
	sA0Cn96Rw4ukjbBDvlQnjF8sPR+xLennWfvP7QvKG7Edeou1lzgmnbCH2rnjOfu1osKW1bGqApgH/
	pc3WTF5g==;
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOO5-0000000E9Ss-3XdK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:27 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so4998625e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371864; x=1796976664; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=UppQYvEMK77qlnkZrD6C2xlSpnsCIPN2UVIPiUxt1EUB8x2JdkPi/lAIajMtIoQNaf
         nPgi/cUpej4WnwI7GwEAx005ALoKNA1XHX7q6z+GsWoSXfKiP25qddoMloDg2bquVOx5
         QkCG/vfSQqjRkNlCkxxNFQiq4NZDLqiG87UHpfe73DCni5w5gZXECLhFbmCf/sA4t9wS
         9xXrEYGc2t+khpyEqOPOVnTtFrMS1xvk8mVF5RRF5shehxFgV8X8Vx3SjsV8jCKvecgC
         ntkR7HhQR2p+0+MPLB29e/VbIh+vsR9S71ZrMygSeqr2BYfSS2uhDbBRsbteJf/lc/+D
         lEbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371864; x=1796976664;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=f3KxUb8gd42ze895VAAnBoUjLqUAzxjfWaqh3yWA6E+Amjf2cOqnG8CvVhNRhxnf6m
         uG4wT830SZ6ENy+n/j0C5EVxq8kREXTGvZxBTewd0mIf0ku3SJVfYkdlbgFN9P5MOYXo
         z+V4W743/dptu+rG1hFsZHRCi5HmlkCwFinvUjmQQ1vzzdXr9gOY6LPUVnKzdcspWC79
         UFl76zdC29pRxLN9M6SGmttFR2bmiB9KLeaPt7VgZ64M2/FTY0jIco5VIsHaF4JJhWkr
         GtNqAwsWYj+zqs97Gr7F9rFmyzBGRM8fTF5Czd7CQVcSUjryRWCzhcsW4WQ+m/0oVHwR
         XClA==
X-Forwarded-Encrypted: i=1; AL+hErFlwomvzmeHjKN9nBSP+RWzgMzghU5BszDWmyXgBmDzili3SzhFAUfpoBt8b4Cd+q0/CLn2yd3zBcuYfV4Jin2y@lists.infradead.org
X-Gm-Message-State: APuU4Z+XRP7KOo2V7XwnMyLLJSlzsu4mafGz6+kJhw0rXcGvAmD3LtTR
	jy0yYcLB/0aRtlmZ9Mu07fYF7LMdwkVM3Sge7UHROefWBmolQDYDGyJU9GW+z4/crJE=
X-Gm-Gg: AZFdTZckwojhIKYmCDj3A2GEcFlvaSelJyIbwLaUsPoZ9J3EHqHlRCGClgcVPqbjm+z
	jNjKIVX8844nBZ0eqdhDvAW5QXvoZFW7KYOie016XVlRO4fimrbsf4V4R9udcxv6qQcU2bOcJb0
	+11VmCn7fRnzNtCrlrrrSQHNDEKWw2ug9U+42ep6vX/YaPNXRnjJxgJN5IyifM3kaUnZn3NQDdf
	btqEsLLraBc/7hzrp5Cgo9TyiBjU9ZAlWVpBCLq8HUZqRniowl+6a3GwtGBIrOp4qp5twUgomW0
	JS7tPBzmPUUyBONTMpnqZJyhTPwIrBK89wPBSil/0DBqEOFzJq9cINL3Ly5zXBp1JgbQ0YD9/9D
	hRdc8ij1OaSwbTiAcFOn+rsZqa5kRaaqJnYsvjWY2+lTHc9b+1t055wSW9T3zQahdvS0fv3qeOK
	mcBd91rc2+bF3juUfyQ83KHhL6YyZGNE+5AmLUavwAHHX+AuJmKk90VfCiOmFZDv4Jn0s6ch6nv
	s6X4SxAwq5B9ABhK1jtvlZRHAG6GZqS5aQQaZ3/mmFTEs8d+kcTfKFhsypWqxRUCfWA7jpeY+z8
	dNYdlT1gK4tLfYVhrNkOYzyWiPQ92u+KeopQ1RFMDp4vkzyeJPo=
X-Received: by 2002:a05:600c:8b4b:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bbeb8bf232mr20493835e9.22.1796371864534;
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:04 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:05 +0100
Subject: [PATCH v4 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-4-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=oAbWnxKPpn75UdC0k5SVBYZMWnYW9MxquXw5ECiUMWhETMRnLYpaQP36F2Xek5uA3gYj9oXdj
 chL9YwR1lRxCf0eDHiexWZy/akKHn5gBi+2QPnkwuKhbynLa6alLOGX
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081125_871765_87CE1D4F 
X-CRM114-Status: GOOD (  11.92  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OSD wrap matrices have the same register layout at different bases.
Select the base by OSD index so both RGB planes can share the CSC setup.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index 2716d970fe8c..f618e6ba4731 100644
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
+	u32 offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 -
+			     VPP_WRAP_OSD1_MATRIX_COEF00_01 : 0;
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


