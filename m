Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4C2606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eqqjrwUS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aM1EPjOu;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nQv1g8TW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=; b=eqqjrwUSg7JnX+
	r0ZTtgXEyOMSiJzhkwQBXuKJvw5xPi8OsGWUg+uihCj9k8O5NTaarAA8BiP+Dco69HGAEuxtTpRtm
	/cdhrFaCF4MvvEAL6d0J/ql1Q4eeYZ/DDskO8tRRwPvTCYhnKNTjwwUPUnyXoiWAsHrSeyLeoYgss
	TJsm7V2d8F8Lr6/QmoR3dHruMuNB6oFnr0tm6t8p3dVFDQiLT0yrNW+XoZhaOx1xiTRHeUrJ61EDO
	39IHVMCEc1QT9YP471DdKqFyona119X+aZAIjhdoJ4ph4yS4SvFWUwzqr75ION3TbE5iZrQcO4Zry
	BxnLzxjRY+J9P2+AKNGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJs-00000006OmV-13pU;
	Mon, 07 Dec 2026 16:12:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJm-00000006Ocs-3u6K
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:11:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=; b=aM1EPjOu5c1unFxfK35f+FRQSD
	lDKb70x975IG0fkdyuIv6WHkenXClSgSoNO7jTluDNHirJS+2HuLsl5UjNmvtIxnGTJKuJm7STCVj
	w3durltRvWZ0yNR9Ilfnr45EpOo+FUjsnJp4HJ5w4BkUfZGznye3ezW5w4u3kpqv9Q1JRbJje+pp3
	kd1j6r28fL/NzDFJ/CCLtQhPHE5ikRqKca78cQuj0CPLtkvggiBl53NyIZ5zVCw0Ld4jUuyvowVVI
	lpetpRlq3JuiRfVjlmqYlVnk16DyvRH50rQEpV99LepwPa3DU5l3TaNFXm0q6wVcVFEceoduxOFdE
	HFw42UTw==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJh-0000000GadP-3ZXZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:57 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so25967445e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659912; x=1797264712; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=nQv1g8TW9dxb+F8qfL6GbHAfbFmdFexUGxRq8alC5RtjtKd8upLCUvN02Xbxh27eCl
         gh3QX060cFBFhpsO/M1Ue/E6hvNJke1OvFhHje2r9bLE9EEtGGUMS+s6zRSUIrCRXf+A
         o+rkiwjHd+QvXWdVBGPuAJMC6WwjrZpR8UF3GJMzh/df877kyTORPIXiPxLMjb5POF+s
         qxQcWPDvuvIMIQPoszKhpaDt5tST/94D7t+lCHvQxliNjfO+/T6Df0neEuR4+BuOt/UR
         lDXAnUrOW4y2UViC6DWow3uRUc75oMdaJNvKnCqP80ph5v1Gr1Azjw4DCbvwsxDbwq70
         1uhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659912; x=1797264712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hMtp67ak0oT0eOlxOYA5GgXLIzZlUj2xT5K7ve/rmv0=;
        b=pITgVWJr2A+Y1nJFBWV63stCyoy91VVTpmKXsDBShHwIvh6LOBYlvSIHZYFOZkI018
         tqfe6k69bG8r+bB2LS0tONCTfLFJDRw4Lh2gJDMtDkS+f4lId69B087HhUyx0bS92sWc
         lYNhFoUyiyX2Q1VzGdchfr1XseCDkRaIgdyrQq2bzbRVvXNZbNJ4BEntN/Ht/zyq3V/C
         NNwJRrfraEU7rQ1lyoYLC5gPCYQi/TU3AHvZiwZAN/6EA+/jksIw8kSJAybKZU9vR8Yu
         5MVp84IrGrXz2qtsJXJa3hnqIpC64WJH6nJgLuDnT6lwodYhBehuZoTAzlUhGzTm/lNg
         KtMg==
X-Forwarded-Encrypted: i=1; AL+hErHZO380b2ukjL15xFqvjpKbDT2lHSlLx22TE/9rtaFCUBaBWhzQCaXqmfJQ3uAsnW8d18fWVIJXzuDw5XfkvfuX@lists.infradead.org
X-Gm-Message-State: APuU4Z/pcNKizrXxN8t5ez0YxC/tkqq5Qa5KYeuwVGV5VcxwvCE0/m71
	7p2/JkDGVzD5BwvD8sdnTgL5mRwZ61+cPgsvuYpis+BYOyuPmSe4c7LKM3lenhd4q4o=
X-Gm-Gg: AZFdTZd6BgKwBkTK4Myg4EtB3DdAYydp3yaHLxRH8/I3n+mkAjhSxFF2wrfa1lL2qMk
	T175TCSx11A6yTxilDR0cOu3LZV2rkE3Q86+wHqD4Q57d7EY+jgF0jxK3jqsIhRl3pvosf+A4+7
	575ql1miUJulI4W0mqL4vUeHD4o8oOA/hjnm0K0aSKOASxLY7dBDfYc5Tx5jiq/S0bjVf8tfSeE
	PHwQgkksClhJ9JfRbmNpyjSiNk9ydD+y8T/SY+m9jp1ZvQS0/4IkTz+JCsDAiuLFvCKjKTwAPkh
	R/VdhQMJf4ewdncbI1qMNCSJn40FaY1nu2O+L/m53b144dpXqTnlDxkuTDMQZMFsLbw+6wACI5W
	yCTJ80KwqCEUxdbwt83y0pdvvOPUQlKr9I56pByY3eiabFi4E+SfNSToa8KaKMfK24iU0hsw+rj
	v157g+Sbd9tqvFD6Gwcy167GXmtrYOLd+XVehcaPn8ndAoM0lVhCrzM1kEQFHpKc21yQJsJNxp7
	jy6+udFz+9u5pRdxuXbUXk1+1thw8KCDZayl7I/iq3JR/4EEv9Wg5SG7zp1J/i+aALZRpp3jmKv
	+ljJvGTm+f1WPo3nc6spwyU1iJCnVyKCPTGjoUzb59YI1+ZSTOX3EzhdrIedNjnH6/xZTmzJ
X-Received: by 2002:a05:600c:4712:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bbeb8bd512mr219739155e9.6.1796659911968;
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:51 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:51 +0100
Subject: [PATCH v5 07/11] drm/meson: serialize OSD state updates with the
 IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-7-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4427;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=MdpSt5kOvYF6Dvs0Dwvt3jSzzEgpBD0pCKQ7vdiwEqA=;
 b=g6nB/XyTY8mM5t3xG29mR56KLxb0I4B7IujYC2+1PAVNfSe6Uy+tka3saB3LlvwTJF3MzD6lr
 9751tkwTMCyDx1sIbgRKGSl7U853tKC/FZnCxBb4HfmEa/KYSQ0ZUG4
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161154_768271_26897568 
X-CRM114-Status: GOOD (  14.33  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
 drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 71efaa58c183..70acb034b812 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	priv->viu.vd1_enabled = false;
 	priv->viu.vd1_commit = false;
@@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
 	DRM_DEBUG_DRIVER("\n");
 
 	drm_crtc_vblank_off(crtc);
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].enabled = false;
 	priv->viu.osd[0].commit = false;
 
@@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
 			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
 			    priv->io_base + _REG(VPP_MISC));
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (crtc->state->event && !crtc->state->active) {
 		spin_lock_irq(&crtc->dev->event_lock);
@@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
 	struct meson_drm *priv = meson_crtc->priv;
+	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	priv->viu.osd[0].commit = true;
 	priv->viu.vd1_commit = true;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
@@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
 	unsigned long flags;
 
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+
 	/* Update the OSD registers */
 	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
 		meson_crtc_flush_osd(priv, 0);
@@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 		priv->viu.osd[0].commit = false;
 	}
 
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
+
 	/* Update the VD1 registers */
 	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
 
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 85490a03d707..ffefe5ee1ecf 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -427,6 +427,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 {
 	struct meson_plane *meson_plane = to_meson_plane(plane);
 	struct meson_drm *priv = meson_plane->priv;
+	unsigned long flags;
+
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	meson_plane->enabled = false;
+	priv->viu.osd[meson_plane->index].enabled = false;
+	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {
 		priv->afbcd.ops->reset(priv);
@@ -440,9 +446,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	else
 		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
 				    priv->io_base + _REG(VPP_MISC));
-
-	meson_plane->enabled = false;
-	priv->viu.osd[meson_plane->index].enabled = false;
 }
 
 static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {

-- 
2.34.1


