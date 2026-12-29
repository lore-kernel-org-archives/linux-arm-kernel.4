Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCA2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 16:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b/BD/qGL;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=RE4OqIxH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=; b=b/BD/qGLMz4/F6
	5LQai9bGDt6xK+TgqCNDqiBqbIwuxpP1a+sHpQZwODvtGUBKgQzA7OirwZ1AYltmXAnQSAB7A/GYM
	XsTjvgeM2WocxDacbSkk+0QD/xOoPZ+2+FRG1X7f8M+TqCeZL3iZLDX6RXY/9NIdp+L6nk2d3yt5V
	XbfsyuP27QYK/UzIPSURIRdI4imxg6S7jBteI1mO/jLCexFJECueO4Rn5ux33pgpeHNtOeOkXVIIv
	my/I/v3ShGYLPs7rSrP9DIXYIKAnyYWS/fAYCsKvRR5JucY+5rjlrNad+nMklHOPoOX83i0K4SOwW
	8OXN5cFjdz6qFZlLLUgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiaAL-00000004HAw-3uS9;
	Tue, 29 Dec 2026 16:35:13 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xia9w-00000004Gsx-15oV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 16:34:49 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bd84544573so42588695e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 08:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798562086; x=1799166886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=RE4OqIxHqtIOHYKXO+l1YerUkZK/OXhkP3iJPtfp/nQ0XxmSTCIrIk5XFn5H+VXsLS
         5KL4sBIlc6xElUlFI9kCYFSRCbmOUvpV6eLUpMVnGsj/cKfbWpHJ/9pZj4DetF8mmueB
         XbW1dAXXiQ8D3wuFAfAvYZkbIZtS4WtPvsXoM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562086; x=1799166886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rDCd0S8GCaCGAr27bUUj/EHkYcrrgUxfLH1v742ACcE=;
        b=JO98xm9sL688aG5XG4hS6GBuQKqMki3rvDm8tXfaYwVn4TE0f86zLYXX8wZDL+BzaW
         jGbk1O0JYt5X6veRi0XlzTAt2nmj7LzGeZkOU2oCLcKZAZJaxPNJUH1W4C8WLAa/JGWx
         OdBfFeJXwl9eILXZQkHeWnnIp4ZQeVrpEb6xHaeAtadMTilHjwR3HaKIYNIgrr7lmqG2
         tq0wnBQcS94tXesKLI7fyFUrUIsWYvIWJJPbM45hwTItdAspzjgi5vzV7ms1min71WVm
         AbM7ZTXNtSAlM55QNf5uyXjrLeLbTMzagz+K/cgsppJK3TqMzEta2vao6dI5TkCgE8d6
         VqZA==
X-Forwarded-Encrypted: i=1; AL+hErGy/m9eVBXIuzkVFgPPvAflULGpsORLpcPwHIlO3f6h5K/7UHyZP6QRIscLCxp2Eyb54q/cCTvypokgN47p0FXa@lists.infradead.org
X-Gm-Message-State: AB4q+uGXKSsBKCfMzYqYmI9cdr92upg8ItKHQyqPRINWXDgcDvTuwtx+
	SPFlXPagVqP/SA1UueejY+YzXt4nZEnR6dxqsZ0z78007WEUg3uSDFOm+cEDJd0RqMI=
X-Gm-Gg: AZFdTZcFzYHEBw0SClevUF07jM3uEHlAJkULaWATyiuN2UiraEjnl519uo0U9feB7Cm
	Pn16iOM4REw6nh5Nlq1RAAH6RmrT4jlUro1Q7H9wl2t+jIe6AW9Wywo2rD2PbBs/C9IgxHJ1q7f
	Vi8cMT0PwTODqt+QXjSS+wDrkF7Q9wtmn48sOwMfi8C3EjTZ9cv47vlAuZ1WNMbgoYMMksipsVt
	ixgWlGYgTwEtcPXp4m+kVEe7gynK0RPi9ih1r5ekLIGy8yI7swPUs6Kq9bl70C4QAgxGH+u2Wom
	lOZcEAuH1MlmgKmsj1ws3v5vIrYlgeW0iKJ/dIs7glXpyiFf5kPQ148u0U07dveawPmcjOT97Vb
	F0m9L9d1+CTD1MJpYtI+932rtAccPj9ajKEcYOl4SaFgmWbizr3D2q77Tsv/aLaFwA124RX6qe+
	BRpaBLbEfexLN/3bQPcb9SmSXHJD5Pq7YF7I6xseEfBcBBCh9mRbMO0wsbxTw2ys3+n9VHgGMWE
	INe5lfr5NSbxxqut64URjJvg9935nR+9a+hl6vGC2JQRZuKr9wKByWXBf83hTd/6oasvbGT/f/l
	LO5PF5qpKDX1OQevu1W4VbOXqVFU+u79qm19fT26a9zozKJB3tImlxwKhq+1EXcvjZg9QZ3E3Di
	ThMa94Ban6/2CCLNtx/mGzHD01wzU4H4BgE6P2dCI2picYdH8u4eXcGttGuMFhjHJZk1gPamUlc
	p8u4QI1ZLMpeUM9Xm0Ui6HySpUWR/wA4i4XDrEesIBIMfe
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr345888625e9.11.1798562086535;
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:34:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Marek Vasut <marex@denx.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Simona Vetter <simona@ffwll.ch>,
	Stefan Agner <stefan@agner.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 6/6] drm/lcdif: Skip the modeset for an equivalent mode
Date: Tue, 29 Dec 2026 17:34:13 +0100
Message-ID: <20261229163429.400131-7-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_083448_361721_881BE2F4 
X-CRM114-Status: GOOD (  19.59  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock of a mode read out from the hardware is the one of the
closest standard refresh rate, which may differ by a few kHz from the
one of the panel mode. The first commit of a client is then a full
modeset, although the pixel clock already runs at the rate the panel
mode asks for, and the state read back after it does not match.

Consider two modes equivalent when they have the same timings and the
rate of the pixel clock does not change. Clear mode_changed for such
a mode when the CRTC stays active, and ignore the clock difference in
the state comparison.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/mxsfb/lcdif_kms.c | 43 +++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index d784486848da..ce60c463f51a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -444,12 +444,35 @@ static void lcdif_crtc_mode_set_nofb(struct drm_crtc_state *crtc_state,
 	lcdif_set_mode(lcdif, lcdif_crtc_state->bus_flags);
 }
 
+/*
+ * The clock of a mode read out is the one of a standard refresh rate, so
+ * compare the rates the controller runs at.
+ */
+static bool lcdif_mode_equal(struct lcdif_drm_private *lcdif,
+			     const struct drm_display_mode *cur_mode,
+			     const struct drm_display_mode *new_mode)
+{
+	if (!drm_mode_match(cur_mode, new_mode,
+			    DRM_MODE_MATCH_TIMINGS |
+			    DRM_MODE_MATCH_FLAGS |
+			    DRM_MODE_MATCH_3D_FLAGS |
+			    DRM_MODE_MATCH_ASPECT_RATIO))
+		return false;
+
+	return cur_mode->clock == new_mode->clock ||
+	       clk_round_rate(lcdif->clk, new_mode->clock * 1000) ==
+	       clk_get_rate(lcdif->clk);
+}
+
 static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 				   struct drm_atomic_commit *state)
 {
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	struct drm_device *drm = crtc->dev;
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
+	struct drm_crtc_state *old_crtc_state = drm_atomic_get_old_crtc_state(state,
+									      crtc);
 	struct lcdif_crtc_state *lcdif_crtc_state = to_lcdif_crtc_state(crtc_state);
 	bool has_primary = crtc_state->plane_mask &
 			   drm_plane_mask(crtc->primary);
@@ -461,6 +484,14 @@ static int lcdif_crtc_atomic_check(struct drm_crtc *crtc,
 	bool format_set = false, flags_set = false;
 	int ret, i;
 
+	/* The new mode programs the running controller as the old one. */
+	if (crtc_state->mode_changed && crtc_state->active &&
+	    !crtc_state->active_changed && !crtc_state->connectors_changed &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->mode, &crtc_state->mode) &&
+	    lcdif_mode_equal(lcdif, &old_crtc_state->adjusted_mode,
+			     &crtc_state->adjusted_mode))
+		crtc_state->mode_changed = false;
+
 	/* The primary plane has to be enabled when the CRTC is active. */
 	if (crtc_state->active && !has_primary)
 		return -EINVAL;
@@ -761,9 +792,17 @@ static bool lcdif_crtc_compare_state(struct drm_crtc *crtc,
 {
 	struct lcdif_crtc_state *l_expected = to_lcdif_crtc_state(expected);
 	struct lcdif_crtc_state *l_actual = to_lcdif_crtc_state(actual);
-	bool ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected,
-							actual);
+	struct lcdif_drm_private *lcdif = to_lcdif_drm_private(crtc->dev);
 	u32 bus_flags = l_expected->bus_flags & LCDIF_BUS_FLAGS_MASK;
+	bool ret;
+
+	if (lcdif_mode_equal(lcdif, &actual->mode, &expected->mode))
+		actual->mode.clock = expected->mode.clock;
+	if (lcdif_mode_equal(lcdif, &actual->adjusted_mode,
+			     &expected->adjusted_mode))
+		actual->adjusted_mode.clock = expected->adjusted_mode.clock;
+
+	ret = drm_atomic_helper_crtc_compare_state(crtc, p, expected, actual);
 
 	/* The bus configuration of a disabled CRTC is not read out */
 	if (!expected->active && !actual->active)
-- 
2.43.0


