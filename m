Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C909606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p5nHHaRw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=JMFv+Ntb;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ASE8OHoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=; b=p5nHHaRw2T95U6
	SGhfZ+5kquDpWelx341iD4YpoV8hA9fA1Ep9Yo/rWl71Jki3MrYIRfsxXOuBs/jHdmVzbvTLc65PY
	mKznl8139BMhCAIqHxQEkkxHjvTxiOGIwwEeHShE7C+BZmtyGZnr83r7jX/KQ3DXjyiT+hDA0Crbp
	4Y6EQ76bPDWtCKDBHClAaF0vzPBin+fZZUxElOQkCKXwDLKGv7og35nNp+tFIdxtsbv9cslhl9Fcl
	BKBmI3NhjlGZ6sR0E3c7NP2eNOfWaainxSYCc9uAgJEQ9rbVXi0YtmLSIverUo0W6RrwTvy+95UXj
	rAsiykJSo/petPjDjCUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOK-0000000H3SY-1kKF;
	Fri, 04 Dec 2026 08:11:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONu-0000000H3G9-3xVo
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:11:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=; b=JMFv+NtbukLP5r//7Ie5HejXi4
	IlrPVV8uUNFO6lvszrixB3PlJr3GBFOc6+rsQdqLw/AgU4CWRFP9Ad3CAVBqs9uUPB76nNbxP7ale
	0CP58VmVNObPdBGNnIE98x+XehHgU57ceIGKJelwbGraN2k1XGY9pK4dEQdHgOqD6SS62CR1qLvZb
	Y6h1pe8hWz5740tOksPzm4wbsUs2hjlJHnhbBvOEpX5klmNf9b6Qe4fFeEBRf0hBKhqUTO2mH5dFo
	lL557rOxafKF03MG1KR0CwXBY1vqI2PpN8+I/W/Ithxlep/XAn7ogl6phGcN0OHLrvOpKNcBCpidC
	Y1z8xteA==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONr-0000000E9OU-3vFU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:13 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-492690dd5daso495333f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371869; x=1796976669; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=ASE8OHoLvXc/kPcopK66mZzOOR+sh5prXcjy/E8VjBfkoeDq5BGCAzhN7kdn8VdbZP
         67ZMP5GZQ0it86q5yKs6WHqXzBMXCYi188tDxpBfndEz0P7PxpheozTyxUrytfx6XHV6
         J2E9srFJXBcUV0oc0JL9E0E8K/1LX0bHVLrwhg4JFDgUy3F+Vv7kaRWJRit36C93YOgm
         5TPfTdRX2qQY7CppUp7gwqHyRZ2hZTzkJ7nF1tlssbEu2mDQMI3uvCjST2BsWpp7HWNA
         lVZd/2zgcs+NgIROrpKlu8Ec/2glM43aSkBzJpOGxpAH/s4AfOk6NXUAqJhbF44Xult4
         U+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371869; x=1796976669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Xd4fQvSga4/DbC87tLnppfp4teZwlUDOfHv9OpUU+M=;
        b=r/ibi+T8q2hk2tZ8zmGpDsqVALMWd8G8d+P7+N3nIBvixL6KEf8tvFM1hrE4xi+4kh
         v0igqJR71kndRfKPERj0oPYVOpnGMgHPzVZaS82JXt867yjgdzMdEffPX65MfyoMrZ27
         zIUx4aiz/Qw3uOTWbBGD3MtVULts08uEFsL7BaSDqy2HkE7e0QFRyIjgfHwnZOrF7VbI
         n6v1uvKjc3QuDGMGHbuQ/NaY1eKkdBdpV5T3T3wHo57NJX6N5fx/85OWJg/IK6GjMVMP
         +iqG7qP9wWy7JptdkeWHRj8Gg60XaZpoEWQ2bq/PfK1Qf2VEedK97mE4PE+D1srr/Djn
         dbPw==
X-Forwarded-Encrypted: i=1; AL+hErFi+DPdd93ywAc2F9ZhCOmFcw6pl581A7Jes++bhcYjxJ5wbXSYdHgWJOIL5IOxoloRA618/sJcj0fFFJHUkPgj@lists.infradead.org
X-Gm-Message-State: APuU4Z9zlKckJgWhKXtZknBIIJXwHlQM5TugLxJIyspeMjdITffzF3ho
	kiWdDsyhjXn0T0QDP7hxm13KRId9AIaZV6EQF7klncCAzfYlQ6Rzu2eCJcDtQ/i5im0=
X-Gm-Gg: AZFdTZcjFK/ecwKME2+NRuddmZrVXHUydQZjJeGa0YywcYB+zbXN9svm6AI15zrYJRY
	oTgg51KLtqXnboYxhOHH31x0KK3tjIBP4Z5mCdqZE1akzJogHb7t9oBP7pH4eXYGPbDtSlYJREn
	7J5TjPGg5izvdYpD22AiHjUp/8ZXV8KiRNIyMc+TPWJE+LCWh1eSpivEndA9z5Nh537LrHoaKMI
	H6Vbx/J3IeBd9I/c70XBKEMDCXAArG+zfgEvS7SIk8nMQXOhnQZyCI+bP+uFPYzvMcO8OkgmK3G
	zou82tjibbnw07NI/P2ZBHlcgLAWQ0TZvFQNFQJm/y27zqIVuXvwgY43Vgj6W+6G9BickKfRhtF
	862w1DoRA+4T2xrCe+5aNamXf6Q1H85adEzuS1g3mJyHmzGovtp3rQ5VLOnSlbWJvxsK+FKYSyo
	B79mHZz+O7/+ByenXISq2RFP/rY662yW6DAtYZs/w+0GYlD1+VXebisFPYyN18cIpSgYEwvypuF
	I0E/LV8+CLwkUmwsKyFXJxs7JAQmGSxhFk8tTDEFIyphCO2B6Whe0NyPwDDfxadBL0bTUeNRV2w
	pVsmxja+ooD1BsVtpx36VR8sl3pOoYSa/nn07dXQDt+NkX8USmk=
X-Received: by 2002:adf:e013:0:20b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4d1e8fa5e76mr1784897f8f.15.1796371869110;
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:08 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:08 +0100
Subject: [PATCH v4 7/9] drm/meson: serialize OSD state updates with the IRQ
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-7-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4291;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=OkbhxHlf+Jp8Kqct4lS5d8MBTAj4TJfp5cI39TCVA8I=;
 b=VRL4kev5CCgVrl1zi8Rao/sjXq5cjjv2M6BoHHYNPHlgT3meQiJThdAhF+wY48wst3LXsWA8P
 AhB/dHL+2d+BlPVvNPkwaJzVSCbRvMSR+eq8oUfGEorSNb/Kl6ZwBR6
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_081112_028676_33A32143 
X-CRM114-Status: GOOD (  14.32  )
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

Use event_lock when the IRQ consumes the cached OSD state and when atomic
flush publishes the commit flags, matching the lock held by plane update.

Clear the cached enable state under the same lock before disabling the
primary hardware. This prevents the IRQ from programming it during
teardown and prepares the shared state handling for a second OSD.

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
index 7e8b87382fff..2a45f5653f48 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -425,6 +425,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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
@@ -438,9 +444,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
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


