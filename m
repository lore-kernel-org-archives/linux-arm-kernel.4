Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A38C606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r3D4YRp7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Saglid2u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=; b=r3D4YRp7uZrroS
	PWHi6ThS+GgRz9nNl7iHT+c4HGYyHKJoJZKw7r0N1uij5/Kcwyosnqo068tT7F963qBw4JItXHbxj
	uezhD16MaYyQsbfSJ0Nd7Y/GchtLF5eMi44fp3f9d5bb7VHo9GSAl6O4rjza/eUAvmtGUoogAwLEJ
	3sZluZuhb+ZitrIIrb3PpA/7AMhSlXhljmtiJX8Y6mgBs0tcf5eNWTyDMdrVPNnrUWcywtAbBbTSF
	3w6iapUDd7VqXxtYb6AtEkxrnFMQKXxSAO36ojUIe58ssW+QNckKoxMWujgucHflo543IrvbH+Tmy
	Eg2YALD6Y1BIJOOS8+rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJu-00000006OqX-1JIr;
	Mon, 07 Dec 2026 16:12:06 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJf-00000006OMu-0O72
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:59 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso35922465e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=Saglid2uZcTqVHWAt8RsaV8mjpu3u3LrUtjkdKPC97K1VnX4BIXsRMXV08sjYCfA3O
         lh6YDcBfaUl9Hmp0pQKO2Ylqy/VG/X1/nD1v1ezSvgzvaCkz25W18E1J3FGd11sUa7QM
         9zY+RuuYEHRwkPM+7OIhg9ypdS9YA/utu/VEBIEJb+Aad1qvbX3o6iP16i160elPu+it
         b7cdDsIdNn3VK0bpRKkHWCB0J1VEkkbSvbFbKn6cNZHOyIjMsPaRFl9wppSoer/B8CHt
         dIQul1jg24i5QkiwwfThyGnr408sj10YD1lWdgNDd5egpSC4tfjsMqxjpsK+xZa1k0sB
         qgxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6xFtZVO4uJw/SAo7PiL2YIOxM2d2Bps7aCrIUympPc=;
        b=L9y2RSH6Z2w/oNmVmJoq/vf3kUfbX32NCA3DxkxP5M0CHVMmH60LEvmpDmizmVOa8i
         zRGWhBL2Wp82850W51m3kF9aEY9l9B4MvijRvPHcS4+BadMI9lPXLV+IVEPUtFdR+78Y
         kTQo+D/iFIfPhImXC8neWD/gxFwiYCPUl/r5qamkMrcIK/JE3tdyHw1BwJ+NqEflQoFW
         oiPNgIzDig3HKOmfbc+P/uUBP2NNEmUf333XZASY+94bInMiLEVBBSJfcX+anU8I4NMb
         McM44OAdGZOpOoGC8W/VgXklURLXzJgMWjwsCAC89qwaSvWPyXc9wdL9fgqx/mPP6q4h
         sVtA==
X-Forwarded-Encrypted: i=1; AL+hErHp0PqNfIs9uqLIobr4SaJCE4fMXTBrOdeyDSONRKf3DuIW4KC1ul0TjzDlXGsIufIxeitVwr6qDahFkoLmlkDX@lists.infradead.org
X-Gm-Message-State: APuU4Z8np6g26r9ojnzq5xVpdgQHIMTL4xLhd+JG4N0KwEluPEWJH5CG
	1S5E/Zjsz2wg3fwEQtYNIVtJvPgvzdaj18f/r3XK9DqT0crA1MMdVCWcs9hKe/z2o38=
X-Gm-Gg: AZFdTZfey6miHrPJ/UbKEgKd/bO39fzLEP36teRreXh0LhWEx+sKvkTf/CT1yUeoHS1
	/Eeij/FyMDOw0IQQjy12YBPmuAji5kz695kytkkN5EWxS8OuuIk02plxsyiyYvMEaCXK523vZcc
	WRYFFWz91to4kF3zbfQBW/ZE6j5hTKWMOe3CE6YyT1eDCD0kaE+n3Js1Gu27k0iuuLmOLX3LysY
	RTeSx2h5kA43SB19Niwu9V/q5ZCF0Bcaw8fgVVtC+nctLLn59s5d9clTN/FQTEJNItC8P0aZ+k4
	bO9X//kfzaTtWVysO2+aaWngl/pMfNnTxHW93aG7Txe7mEBPtOSyENylJbkf1NLzN/5TKzWNSGo
	aP8dIvYe5MPRoM5u598HaseNqv9fVa4bk1ushYHhTDAVqjSeAhf21bj6KTkb5YFv/782R3nFFWb
	mnhU7x9eo7LlPc87LjB4yqQu7OqP67uPxzyAmfObveJzn7rhfkiJtLn4JWj1TSXylfoQOJ82x12
	4jAV87wlfetU2NN/419JpDUx1QHR0MyFlCdeMm+Vl1824G218b03ACXLKyJ05LJTDwb6u4BUbve
	kZRWcj42RROpauTCfvBi3cmTvCyobCpSWQNxs92rRj6jKMyRcBA=
X-Received: by 2002:a05:600c:3b24:b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bbeb879732mr240280485e9.8.1796659908653;
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:48 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:48 +0100
Subject: [PATCH v5 04/11] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-4-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=3454;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=CSk6fkUMQbzZ+tyHMEaxDS4cwS6wCf8N/BsIr7ZcG/g=;
 b=6cUDwx0M2GMqiepfHlAnOgW6+LDW1JRQbWh6kqdc3FWozi3Flom3Bw+QEBE42wgznrHo2JDRo
 ZTlhdjMPSieBe3NhwlaRfYL3Nyn682PXh5w8XqRgOsevhX/8MuJqK84
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081151_204186_60DD2EEB 
X-CRM114-Status: GOOD (  10.87  )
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


