Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70EA2606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SZ4YTnPM;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SpfppQOy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=; b=SZ4YTnPMtqKt0c
	KZ6VItw/0rwnAyAaKMxIbZ5XJzZDXghIwmmPW+6hDMR5aYjZF754/5JBSm883QkqiCL7ZMLIcMFkj
	DmdLKLid/sDnYXWMeXpCzOr0GVb+c2QfxxQcpI5CbgSEGyW5M+ifF00kmnjtnr0YVvzf02+Dknr5W
	hEuLBhoL2m3G3BoomHETUhvojucc8ICaD/xrenaZeUoEF270qVLMdduQrbK2iCL1BpZh9Vpf9HYFB
	lJHVhUf4cEJi+ATuESGM1oExJc1wb0Nuzej7jaQrjhD5FCVe1eO+oJYq4X+Knu8UdhnQh0tcHIY8a
	a6ZsHs17RRaVK0TjNLmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg69A-0000000BRKo-1HI7;
	Tue, 22 Dec 2026 20:07:44 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68F-0000000BQb2-1AfP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:49 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so815791f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970006; x=1798574806; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=SpfppQOyPuuwezaefhdm6R8Q7uHOWBEhW0CbUuZZyP78N7jHM7bdtRMTk9gFo6T9sU
         /w4ONFjxENAkw+zz75oZu01N4QX+ZYOJIiujmQEi0hfULQ7TISeBy1VastEPtxCk0HOB
         a3t4mXGzsIGO9jG4c9djMJGaK3KGFx4lsaXr7v4Im/Mkc0YcZKCHbkFdBtvx7P60E1O1
         cEnDjMUH6ZjF7TzUeLvRCXBfRHuP+ZOGLSr3dbRsRKWn/2LJw99vwbML5YWMiLGEyp+E
         eC7GJilpK15wr2nkamoHLAKPp57ZQtu+G69Tym4DWiedAdofjcyjhxz3vmqjJKlxHSB3
         DyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970006; x=1798574806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wg4mCJn+Yd9GDxaxkrTFs8hynsrltNrLzkK2dGAX4Es=;
        b=xXzwUm5dRWEfPjiszjYewUYcgbYMuGYg1fpbwvWSN4l1RZmzMwO2TVYi7NR0dm9CbL
         9cgFlVKYtK+oF1vLlHAz3u9fNd/HUx/kSG99JRPeig3Y+RJhXDa3sq0fJKtEH+8mntP4
         8KXeIy6GW1/m0A52oiPLo0kVq8Hh3uwhYt/mm9gL/i3BLqJrqT9VfHPm7QnAL1gECztv
         mlaR4ImEx5eb6LhCVE0kIeI0iWt4IOh2wAIbDor8STXSxvftVyQRGdx1avbM8QrpZDPE
         /5wMcbpv7dp14zCcwnN+Pn97CM7dcvAHBUnb9Z+l4umoEdIqOV8BYydqpnX0QvyrN07A
         MgWA==
X-Forwarded-Encrypted: i=1; AL+hErG6NIpsyGHcBbGsSnxKyQ5NLZaS29wIqr6LY57JqFaoBcUTFipLMIlW1EZMw8iF36N05qQhivInhv/3WL/FuHuk@lists.infradead.org
X-Gm-Message-State: AB4q+uE8JJv7uPKsflpiwA6EJFeKyfLU0WcKuFkIPFcQp1jf/qhOOVf7
	vF4mDlHX03LqhadKARTM97VQt6LwY79f49Jt92EWaAdkaNt6+k27tE4OW5IPL366YIM=
X-Gm-Gg: AZFdTZc6MfxfDX1NLpdN3x6hfol+1pHq3YBWs6heZlp/Ucz3pSO6TVShZ8k2bP/hJwl
	dhziuywyX9LYeDl1nDaT/f+3yr6CFZyP6wLQgH8aRXDcR6mj3T0u7nH4KXtm3WjckFBUd9RS1tX
	4Ltz3rfcyIZ+CeKcl5bexmiWtdyRP8grtvyT9/lVNQA/iy9z3L2zLSiCLY958r77VHxUqr4ivDU
	jy5AbdLKtVvYNC1eujRjpU8FJYKN00OzkiKQbfrVO+FISeNuytaHc5y7zkupUq3rzboC93Ku7fa
	kn+J9cUO6QkfGvZNfVlipFjDs3gB1Tw4yP5aDGcnE2W/YMTk6IjCmp+1yRNNdIxXgX9nUbLQOJV
	WfWmDfnVPcRsyJcFAPH9uWiBBHspKr1H2KFl/pPlOxKRTMv962fD2qvHxsB5XItxGMHVHzlPIGL
	XGtPGlq/o4zGY2GzQ9fLPiJAzeBcTLGXvVqJ9XEJ4DtksahsqQt4KfLc5yjZdJjwK6Q4q7IjYtj
	9brwY89nWjkLWGwzUoMFuPwj73YKg8+CYMdbXpNu2sGvOiUIktmPRWzJxqwzTsnw/7QJwPPv1Qb
	LoDVG8KrwSw5TZvU+BI9aMfUpuGDZbNqOVrmTCNyWVKViL2ZrcFKIUvB9yZJm3Zyqidfger4
X-Received: by 2002:a05:6000:2311:b0:4f1:384d:e03c with SMTP id ffacd0b85a97d-4f1384de2a7mr4189331f8f.18.1797970005623;
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:45 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:52 +0100
Subject: [PATCH 8/8] drm/meson: keep the old buffers on a flip timeout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-8-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=5302;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=IvEM+fHTLfvWzvjK+u3QIVOA5BpnOxfYwXS70OxpZ88=;
 b=F5+XlExFNM8AkQlnYYWcoLAaswlQQgNlrWlQzRyWlfPhym6bwjZ1E/CKdFC3mCzCzALrtE95C
 b2d4doH28UfAAQkl62lWPulAFFR7F5MC54rq5k2pmYYD44JvfP+E7XH
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120647_428098_1E7D9FF3 
X-CRM114-Status: GOOD (  18.54  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I masked VENC_INTCTRL on VIM3 to simulate a lost vsync. The flip
timed out and subsequent flips returned -EBUSY. The VPU may still
be reading the old buffers when the commit tail drops them.

Reprogram the VENC interrupt on timeout. This recovered the flip on
VIM3 but won't help if the encoder has stopped. Keep the old state
until the flip completes or the CRTC is disabled. Drop the reference
from a worker as freeing a framebuffer can sleep.

Fixes: 031cb26cef49 ("drm/meson: publish pending plane updates with the flip event")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_crtc.c | 63 ++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
index 6f2d93332273..39e9cfdd5622 100644
--- a/drivers/gpu/drm/meson/meson_crtc.c
+++ b/drivers/gpu/drm/meson/meson_crtc.c
@@ -11,6 +11,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/interrupt.h>
+#include <linux/workqueue.h>
 #include <linux/soc/amlogic/meson-canvas.h>
 
 #include <drm/drm_atomic.h>
@@ -37,7 +38,9 @@
 struct meson_crtc {
 	struct drm_crtc base;
 	struct drm_pending_vblank_event *event;
-	/* Serialize commit programming with IRQ removal. */
+	struct drm_atomic_commit *stalled;
+	struct work_struct release_work;
+	/* Serialize commit programming and timeout recovery with IRQ removal. */
 	struct mutex hw_lock;
 	struct meson_drm *priv;
 	void (*enable_osd1)(struct meson_drm *priv);
@@ -229,6 +232,53 @@ static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
 			    priv->io_base + _REG(OSD2_BLEND_SRC_CTRL));
 }
 
+static void meson_crtc_release_work(struct work_struct *work)
+{
+	struct meson_crtc *meson_crtc = container_of(work, struct meson_crtc, release_work);
+	struct drm_crtc *crtc = &meson_crtc->base;
+	struct drm_atomic_commit *state;
+
+	spin_lock_irq(&crtc->dev->event_lock);
+	state = meson_crtc->stalled;
+	if (state && completion_done(&state->crtcs[drm_crtc_index(crtc)].commit->flip_done))
+		meson_crtc->stalled = NULL;
+	else
+		state = NULL;
+	spin_unlock_irq(&crtc->dev->event_lock);
+
+	if (state)
+		drm_atomic_commit_put(state);
+}
+
+static void meson_crtc_wait_for_flip(struct drm_crtc *crtc, struct drm_atomic_commit *state,
+				     struct drm_crtc_commit *commit)
+{
+	struct drm_device *dev = state->dev;
+	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
+	struct drm_atomic_commit *prev = NULL;
+
+	if (!commit || wait_for_completion_timeout(&commit->flip_done, 10 * HZ))
+		return;
+
+	drm_err(dev, "[CRTC:%d:%s] flip_done timed out\n", crtc->base.id, crtc->name);
+
+	mutex_lock(&meson_crtc->hw_lock);
+	spin_lock_irq(&dev->event_lock);
+	if (!meson_crtc->irq_removed && meson_crtc->event &&
+	    meson_crtc->event->base.completion == &commit->flip_done) {
+		/* The previous release work may not have run yet. */
+		prev = meson_crtc->stalled;
+		meson_crtc->stalled = drm_atomic_commit_get(state);
+		if (!READ_ONCE(meson_crtc->vsync_disabled))
+			meson_venc_enable_vsync(meson_crtc->priv);
+	}
+	spin_unlock_irq(&dev->event_lock);
+	mutex_unlock(&meson_crtc->hw_lock);
+
+	if (prev)
+		drm_atomic_commit_put(prev);
+}
+
 static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 {
 	struct drm_crtc *crtc = state->crtc;
@@ -244,7 +294,7 @@ static void meson_crtc_send_state_event(struct drm_crtc_state *state)
 void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 {
 	struct drm_device *dev = state->dev;
-	struct drm_crtc_state *new;
+	struct drm_crtc_state *old, *new;
 	struct drm_crtc *crtc;
 	int i;
 
@@ -268,7 +318,8 @@ void meson_crtc_commit_tail(struct drm_atomic_commit *state)
 
 	drm_atomic_helper_fake_vblank(state);
 	drm_atomic_helper_commit_hw_done(state);
-	drm_atomic_helper_wait_for_flip_done(dev, state);
+	for_each_old_crtc_in_state(state, crtc, old, i)
+		meson_crtc_wait_for_flip(crtc, state, old->commit);
 	drm_atomic_helper_cleanup_planes(dev, state);
 }
 
@@ -284,6 +335,8 @@ static void meson_crtc_send_pending_event(struct drm_crtc *crtc)
 	if (!meson_crtc->event)
 		return;
 
+	if (meson_crtc->stalled)
+		schedule_work(&meson_crtc->release_work);
 	drm_crtc_send_vblank_event(crtc, meson_crtc->event);
 	drm_crtc_vblank_put(crtc);
 	meson_crtc->event = NULL;
@@ -394,6 +447,7 @@ void meson_crtc_free_irq(void *data)
 	meson_crtc_send_pending_event(priv->crtc);
 	spin_unlock_irq(&priv->drm->event_lock);
 	mutex_unlock(&meson_crtc->hw_lock);
+	flush_work(&meson_crtc->release_work);
 }
 
 static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
@@ -890,6 +944,8 @@ void meson_crtc_irq(struct meson_drm *priv)
 
 	spin_lock_irqsave(&priv->drm->event_lock, flags);
 	if (event) {
+		if (meson_crtc->stalled)
+			schedule_work(&meson_crtc->release_work);
 		drm_crtc_send_vblank_event(priv->crtc, event);
 		drm_crtc_vblank_put(priv->crtc);
 	}
@@ -904,6 +960,7 @@ int meson_crtc_alloc(struct meson_drm *priv)
 	if (!meson_crtc)
 		return -ENOMEM;
 
+	INIT_WORK(&meson_crtc->release_work, meson_crtc_release_work);
 	meson_crtc->priv = priv;
 	priv->crtc = &meson_crtc->base;
 

-- 
2.34.1


