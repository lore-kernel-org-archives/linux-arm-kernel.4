Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A135606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s1Lg6HsL;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nPFFpzoC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=s1Lg6HsLLEn1G6
	UCbTmRYEQmtHM6ivj3hV4L9YnrM93UMnl1s8xT/Y7yGumEOlugNZND35eKxqQa15lu1nW+UW+TRXA
	GRF+s/EgTAUOO4K/dJpna/GmLBj7oEWgDt9HsujQKnTjO+Yt/Rd90DlHwmrQTcoRE6+fHLOMd9Cq0
	gHxgXqj5aaK/edR5RdMH6uVYfDAOtCApZuKLLe2qrkjhIDiDhLY3U8szLshWiQ74D9zgIi2p8uQYO
	+id5uLDSAg+wuso9g4237bo/eZGwA9fHN8Y2FBFjPocxd3LsLZVZY8jKzbJmZXKv6LxIFTEpS3vlf
	HTaasP47JwIYjFHY6+ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCxB-0000000FsgK-0h4D;
	Thu, 03 Dec 2026 19:58:53 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwv-0000000FsRm-3b8Q
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:40 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so1326165e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327916; x=1796932716; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=nPFFpzoC0ao9ZvV1E4eh1NwwSPEYmSFpShfFkafHK7w7t+LSmlMBfE0vw/8Z/FpnT1
         ey4yBUQF9KZE4cipRRuTU8L51b00+V3uObwf8M2pw6EY5CHhvxqpKS67LUqDjSc0qXUb
         E1fKxbIXzivk1OgIbG1evRF5bLnUXqMn7fC0VS2WHun8+2dev5COz1ixaWxWVdP6li9b
         O96oo6MHV2feJi/lEn0N/lZNETYP5n4maFhrpHD4p82IhmnHryYta0PE53hrwYjjO1zh
         zUkZ0vAE1TrawHu5jQUI2PLX0NAuCpUva2/kT04PlqNWbInh5D40s1t9n5E2GQ5Tafz3
         EVKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327916; x=1796932716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=xsjbr3wu1b0mYQHePMiEL0U+mhISYOkTiMSjnXDp29LZiAb428naUX7uyHmVDRI3ZA
         rWueHFxlbTwxspZ+4eoDHm0JNu5Lpc+t5cVDL1juAwDyjO32m0yVTHAbK7Mypjwp5cEw
         q1rBE+WwnJiiDvomHKQ4pUVtvrbAFDjkoFO5740gJE4lD4HPS7NaMqhY8biQppOxSvQy
         YtzhY9tzL95rpuitfquj+d5NoB38yTx1kWBBhtclzorgYwFZHXjnTDl+PWS+5juw8AgZ
         ENB43U1wlvHdAQtmbPpx+RVs0990CTUDMTBOWAqzLA6OEtB2HtgNGpKlef1UOVPnmE1r
         FgKg==
X-Forwarded-Encrypted: i=1; AL+hErHr2wqrq1f5rdSVx5zLkEzXerlRp2qJ7GK7H/qU+Q3m+hCC7MDUIVWSSNpysdIdZhn2crxvvyJFWWdyGW9RtmkL@lists.infradead.org
X-Gm-Message-State: APuU4Z9xIH2JqFiZxnX/GhX2C29Z+XCz4mmPx3NXN5VowA3l41qLdFzU
	FnDvMAkyUbX+MGF4FJD0Seg6aeUUl/benmvEX70OfPYtAnAZPG4/JJiBdFCN4W+Nz74=
X-Gm-Gg: AZFdTZf8NX61vbnHbj2JuYEpWw6S4y9ndJfLJ9FPtwZT6x4YlcciVxCHkr+lqSztT/X
	HV9+SO8hXFWfpjnbaGdD0RQpgIbSpt7w51C0fruNnbqOUDRAGSDCNrZGiHGemWvmHsOd3qkFvV1
	nhGftzbWvH3IHR7ouVFQ+g5lhDxDQcfY7tg4fPldO3w8P9Yk+mMFOYWvfzr9y9YIpK6Dbcd67Qw
	2sfaNVHurUBDFt4tKIL9iaX2BnXvDrlRkBcax8B8M6PQPlfTxzwO8u7vWfUluAZ+zNyelRM/BeF
	c7gnbmdZLf5AYi2rPpbSFhfSD8cVLl9wADkPxmcN7xNp+riCc22U/4EK+Gbw5CI3v9BGMMNVGkt
	K71TrGu/FYixriQ07HBab/SYrQmKtGgHVd3xY9ebDgoBEu9PF/8cnUjOkscc2Wgcb5JHFckutiz
	olQPNnJDYAN8VKZBB5L5tJWHwYcezoHaGFwSeb9PBC7LnXj528U4Fx9KuBHpJP5LW2wlmgBnYnP
	atAL9WCOQOY4EJca7gqljoXWbdQBnI4ESjR9nnWeES0QDuTUriHHDIYpCM0Lkx4K3U2/NkLFojC
	SV7oankT4In9ijkFIhp1r9L9CNxYqdm8UEpT5794gLzOOTPOYXc=
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr906166535e9.24.1796327916287;
        Thu, 03 Dec 2026 11:58:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:35 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:52 +0100
Subject: [PATCH v3 4/9] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-4-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=mKsMMeItudcj1GkT74sJnL7vIYkzmEbCGbrl9m33he76dbWatXea526BLd2iYsRZb8wuCcxUk
 0WkFf+AkxhTCjSrsrFfrJU/6s7ymFYWR+RffOaTtPn5cYcknnyyk71d
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115837_941843_8AC06B04 
X-CRM114-Status: GOOD (  11.08  )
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


