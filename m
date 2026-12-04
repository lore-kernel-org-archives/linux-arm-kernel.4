Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C57E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zAtvawrl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cIsZfHz7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=; b=zAtvawrlBperLZ
	z1Pq+f/pd0qGXygtoZzliUn5djw9EpZPGVtu6L+rjKukRiTLGZFAx7dTavOZDsX/FAhPsKNCJ//oY
	ovyHls8yiEdq+34V3EIrMYPovr7TfAzMiPYqWTchResHixMNdlDj4MbyT5e84gMIgxKPS/bHG8XCi
	EkLD4vQU8aX+ghorZFW3LYv/cFOr8kJfJqT1xu/c0X3goOtKUarqcVD4slFoGeqt5zhqmxH+83rDi
	FBwFveSRJdmXSflETYtNZjwteeI2l8cwPfXUyYu7d0Ng5n6WEUNlA8pq9FA4VaLDlO9f4Ol0OkkC8
	S5dve8ZheOS/BCvWlfQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOp-0000000H3le-09lX;
	Fri, 04 Dec 2026 08:12:11 +0000
Received: from mail-wr1-f44.google.com ([209.85.221.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOOT-0000000H3Ok-3nMS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:12:09 +0000
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490d59c3edaso393341f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371870; x=1796976670; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
        b=cIsZfHz7NyJeSG/YGE2/z+neVitcFL2e+qI9QfT2emQVoWRuwEL7MNDJ4AIHVQ8yAE
         6IuYx+AxZWBfQvJPHmjXHb3Nk/VJhMASfPHFBKev7ut457utkP7f62TID7nnFhV4X473
         XD+nfp5s9+L+ldm7PfQDxuMEXFe2cRRAIbRjCFErRQEyAFEhVzA/k56OE/loxqt6ybrW
         YFKL3SfPbv4AOdiySaeN4TEGe5c8zSoUJF5x+j/F75yoKcC4hExlNOjARlfbRbeaKCLo
         o2JEDGlg9wcBA4PJvIxYcraPEqy6SxrNdot1SX+DlTnO3tzY5DYjolaYR2FGMOOvkXY5
         qUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371870; x=1796976670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgljJlON4X8udBo5qQ5mH8uIc+jLIazzC+CjfgoIp1A=;
        b=yonPAZvmyMeNpkhbzbejKOd9VSGmzG7tDrKME0ZGUTdKQfrzqYKWeneypMSDXJa4yV
         SOZbEMbNULyWCZrxiEVluc6/BakYEMfVK+9knf2LDtmCy35mFWl7bOv2cEiI5lrRIQD4
         w9I7gq1Jnw7P/JbAwos0bRd3BDw6KrfEO+5mZd3SqBnvo+J2ivPaQvOomvgPVusxWF93
         kVwCbh+rSGlmJ97oxY9NXQ/zJrXx7/kPW8qxUaLrYwMvJKjbw2Ve+J+7yaGgAP9Skcgr
         siFCuNCXbIWOLR5KKejABqpfje1KGgr/rA341sn9KF5KOp/72pn3hChPoz2zfQI2MbY9
         1mFw==
X-Forwarded-Encrypted: i=1; AL+hErHPb1pY2Q24d2YD4X7iQ6Wg+tMu19s4jQPZknGX3Fy/jVRNUlon9EQkcGyoV63OpWu/lPgt3lch2hLIZxLwJrq2@lists.infradead.org
X-Gm-Message-State: APuU4Z/h8alIUoNtOoetlDh3qDhZmoV9Xffz9JCDWKuen23vLuRDGdvD
	cZWJXGFjucqZwaEOxsMk7PxgaM6X79mazVYT7P38CMpCbqbBOD9b9VAOGiv0gW6cUVk=
X-Gm-Gg: AZFdTZdKO5q+7HqXkINMBVEdErctfsAQmSAD6iiniI6TGuMwa3PYogLETcl1XQTlcgU
	aGrfoX/QBJuHbiwpda/2904NmQ1PukLEdcnEAfyekzY0HeyM1ygEQ129b+Pq7y9a5GzoYR4n9mf
	k3KstoZwHps6jWw/LenESBE3swdA9wUhafvNrVebB8W+jmoycid1Gnkv9L5Lq2EGXfMju4YT/8f
	+hYBIDNoQCnX8Yq06hzzkUOxN8hu+kjixesQuMj0XKHUyJ2EEzaae03bN1QA8Q1JH4i9hwiQ0ZY
	Q+HiAcEs0MCdBouZ6OgzRtN/9W3kzAf60tiUhwEnzy4W/YgFaluXWJoNkEW8OyGRx1M9Xzf+dTd
	mWoAAMse0GBHP2I2OzrzGup7FSXR8qqtH3seUgcIhc+4NJOB+OHVBc6DHikfgYlPuYmAoGFqHkF
	SNihwncpWW6qa8ykAEgOf1IMt3ydLJ8wVPxKkH3YScEP3Dgjv7UkNhGPz96ppPbC6LYZcZpY14P
	Tpbhfs/H94LaBGK1AigwV2rQg1ea3KBIiWnpZgIRRH77kCDpsGQNnuHmNfbmRiHID/UthleZStr
	AmrqDAyGY197J+Akn33SH2GIgO3WsPtRWYJmBi+WO3NKqV8f9aHULJZN20CJV1kxlgHvbgrk
X-Received: by 2002:a05:6000:27c9:10b0:491:cd7:e96b with SMTP id ffacd0b85a97d-4cf498bbb1dmr6779648f8f.15.1796371869888;
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:09 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:09 +0100
Subject: [PATCH v4 8/9] drm/meson: publish pending OSD updates with the
 flip event
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-meson-g12a-osd2-v4-8-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=4705;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=zxopF4ffN/KXbc2T+gkwxEKZPAtYCpPg0kfm8pzekG4=;
 b=LhayPKykLAJ39lnVCopl0GgFmKQdjAjArpZwSHqYIu62eS1ni/2iDveBW0nilTuiWfG9Sw7gt
 JP6LsWqWjqpBhXtDFINeEqhhrFJ7A2Xpz33bLCcmUL2YdDxHTA2smJL
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001208_348275_2B508A7D 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

atomic_begin exposes the flip event before atomic_flush publishes the
plane updates. An IRQ can complete the commit early and leave a pending
OSD1 update behind while the plane is disabled.

Publish the event and pending updates together under event_lock. Take
the matching event when the IRQ consumes the register cache, so an event
published later waits for the next IRQ. Clear the primary pending flag
on disable and leave it clear while the plane is disabled.

Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c  | 38 ++++++++++++++++---------------------
 drivers/gpu/drm/meson/meson_plane.c |  1 +
 2 files changed, 17 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 70acb034b812..6fefae538766 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -224,44 +224,33 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
 	}
 }
 
-static void meson_crtc_atomic_begin(struct drm_crtc *crtc,
+static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
 				    struct drm_atomic_commit *state)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct meson_drm *priv = meson_crtc->priv;
 	unsigned long flags;
 
-	if (crtc->state->event) {
+	if (crtc->state->event)
 		WARN_ON(drm_crtc_vblank_get(crtc) != 0);
 
-		spin_lock_irqsave(&crtc->dev->event_lock, flags);
+	spin_lock_irqsave(&priv->drm->event_lock, flags);
+	priv->viu.osd[0].commit = priv->viu.osd[0].enabled;
+	priv->viu.vd1_commit = true;
+	if (crtc->state->event) {
 		meson_crtc->event = crtc->state->event;
-		spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 		crtc->state->event = NULL;
 	}
-}
-
-static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
-				    struct drm_atomic_commit *state)
-{
-	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
-	struct meson_drm *priv = meson_crtc->priv;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	priv->viu.osd[0].commit = true;
-	priv->viu.vd1_commit = true;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
 
 static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_crtc_atomic_enable,
 	.atomic_disable	= meson_crtc_atomic_disable,
 };
 
 static const struct drm_crtc_helper_funcs meson_g12a_crtc_helper_funcs = {
-	.atomic_begin	= meson_crtc_atomic_begin,
 	.atomic_flush	= meson_crtc_atomic_flush,
 	.atomic_enable	= meson_g12a_crtc_atomic_enable,
 	.atomic_disable	= meson_g12a_crtc_atomic_disable,
@@ -340,6 +329,7 @@ static void meson_g12a_crtc_enable_vd1(struct meson_drm *priv)
 void meson_crtc_irq(struct meson_drm *priv)
 {
 	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
+	struct drm_pending_vblank_event *event = NULL;
 	unsigned long flags;
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
@@ -400,8 +390,13 @@ void meson_crtc_irq(struct meson_drm *priv)
 			priv->afbcd.ops->enable(priv);
 			meson_crtc->vsync_forced = true;
 		}
+	}
+	priv->viu.osd[0].commit = false;
 
-		priv->viu.osd[0].commit = false;
+	/* Complete only the event associated with the updates just applied. */
+	if (!meson_crtc->vsync_disabled) {
+		event = meson_crtc->event;
+		meson_crtc->event = NULL;
 	}
 
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
@@ -681,10 +676,9 @@ void meson_crtc_irq(struct meson_drm *priv)
 	drm_crtc_handle_vblank(priv->crtc);
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
-	if (meson_crtc->event) {
-		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
+	if (event) {
+		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
-		meson_crtc->event = NULL;
 	}
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 }
diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 2a45f5653f48..694c54fa52d8 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -430,6 +430,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	meson_plane->enabled = false;
 	priv->viu.osd[meson_plane->index].enabled = false;
+	priv->viu.osd[meson_plane->index].commit = false;
 	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
 
 	if (priv->afbcd.ops) {

-- 
2.34.1


