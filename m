Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC6C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N9DrXnCt;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Rz5gbBd4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=; b=N9DrXnCtQXxTlr
	r5ic1JIV3+H+MkOPaQS1oGuWOOyq3ESCM9esJCRPs9C9sD1d06CBtn7slV5dQG0uv8OzmyCE2ayIk
	mKpedx1pTFV07x+HqpMq845Jx07RLiJuN2rEgNpu0Utpt7WO04FbgkGLzjklbPh0MFf/C437hOsQJ
	8zdFtWNBDvek9P6pQ7qpQNHu3MOTHsEgjk6FTlBGGS9uaTZHcVfGRDEi5Ta3IhKuVZKPpr0CvzDTR
	uAz6pYtyCqWwDgoM08ZtYcD6SoXbUNt3RulICH27STczs8gLw/GIhX44XSnjdG2/HR1499gOKADaM
	IAwSnohuSulFwQRp6J1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkej-0000000CznX-1Wof;
	Wed, 16 Dec 2026 08:46:37 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkee-0000000CzlR-3vQl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:46:34 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1015354b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410792; x=1798015592; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
        b=Rz5gbBd4LUqKOhmw4dE0e3EJ0qfAezJ9a+g8vBHZKe/eQckTA7yUcE7Y8cxfYskNga
         Rfa8u/MtquXsBXTruFtI/DHtDtnLKVhIW4eEFpCpJUhZZCnPIu3UsFA3quAob0KNfKz7
         GZ8o4oDRdMOIS8UnsZg1VUctUcym/SctpjrZM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410792; x=1798015592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxhHF8Ao8d4RT7xV6EfYZgpeWaaj1dz0hUxYdKOtgP4=;
        b=dv4Wt0cMniUpld7RIsNRoaM8KWapGB65ER4+hJ8fnXIOV9u/A9VtQ0oavLeadpyCil
         H9MH9Syhsk8y7Hjdd+jqTA76qdxLBP/xcexjv1hemMHKGWSGGZ74kk1s+gp/R+Vodk+u
         qK/F0e2cFHmT0CoD2aYc2nFJsTeOcrWUC8+H0BL/WtllSIO/o5MXpkWx8JBM2LY0LIsZ
         NL1iyHQzr0PHhhqGCR4hSSN/hes9bBEMdlREAKrownfIp01bnKkD11cQudT5KzIX031E
         RyvUro9OIOMePROfndX3pRCnUzVkRcFtxKDCGsKZfFmUWn30XTTHWr+4pNP5axFnRLrd
         Mdew==
X-Forwarded-Encrypted: i=1; AL+hErFRSRx1cLOKvBLrahEnpgx63dDPDT472XWrEzA1oFfsWB6gxQUK2+RT42W1YJ9RnJRVBYeCbVYvJjcY6/bqtVkj@lists.infradead.org
X-Gm-Message-State: AB4q+uFrWBWWPlo/4iVal0jOvx8y31VFEXn7muXi36NLFnEuAsvuimFP
	To7pGJLVwO6x8d/iXJVNk7QQWdSk4ujTQON/veiThgGDOpQH4QztrLVSv7MQ/elRug==
X-Gm-Gg: AZFdTZffQQUyAgpcRDZhJcriNPkzmULWzZAnYCKRh1o5HbPmNVdHU6IiAyqN4nnhZD/
	MFL6mL8U44NVHDW1tQjovOyEFYVSGncq8QIQeCKPpLKyG7yDlKmRpprLMTIIAOW1+SBSTf3A8Bj
	IABPxSdTCmTcfJeN+2URSywcHE1FKXqKd25N1RtU1suc20VAXmZ4/eyyHEC68rOoJ7/G5z4/NCx
	xi10jeGZhfKAo/lVDODeBiaOcAXUn7YaSwR/ZMXW9YA8g53f8Df/inhX9FW7HUsA7AVXHY69Mvg
	1VSPbiN1kjGlGmxyp7gjpIhuiE1oHUmwVr4xroPgw7ynOJLdNAMW8h5bslrbeDmL/3pesft76pi
	FL05PH9K4AgXEuitNRnkKQVZGzOT/3PE60VZ94yIT7wIf0+52B9SFmV5+iXJA7nQ/PE8rdNBhmf
	+MnWaSyYTQRaUnONaU5tk22oKmGP13/10jOG/TJFfeVIfBRh6nKyM6/T2EeWei8TSu4h7pR8RwT
	MrYyAL58Om7VMcHz2h69326/DFbkEcu5bBL4Yd6J6rjvnQwrytATFYDgQPD0sDpDrtCgbeoJu/u
	f/fVvBchEKxMfx4+V11NvKkPryGb+JmJoj7QSE7lEsRubqSNSrkVK+qAVXa82YLBlFU6lEdZFS8
	heoybVQ==
X-Received: by 2002:a05:6a00:909a:b0:8e2:273d:5762 with SMTP id d2e1a72fcca58-8f09c431c56mr1370843b3a.0.1797410791908;
        Wed, 16 Dec 2026 00:46:31 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79aed4dfsm4296609b3a.26.2026.12.16.00.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:31 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/exynos: hdmi: Move mode_valid to encoder and replace mode_fixup
Date: Wed, 16 Dec 2026 16:46:18 +0800
Message-ID: <20261216084621.861491-2-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004632_978361_740D1D04 
X-CRM114-Status: GOOD (  18.06  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and falls back to
copying the first valid mode from connector->modes into adjusted_mode
whenever the requested pixel clock is unsupported.

This causes several issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  validation on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode without triggering a
  modeset, leaving hardware state (such as Mixer's MXR_BIT_INTERLACE)
  out of sync with adjusted_mode and skipping
  drm_atomic_add_affected_planes().
- Even on a real modeset, substituting a fallback mode into
  adjusted_mode leaves the HDMI PHY and timing generator programmed for
  the unadjusted crtc->state->mode (failing the PHY configuration
  lookup) while Mixer uses the fallback adjusted_mode, and traverses
  connector->modes without holding dev->mode_config.mutex.

Move hdmi_mode_valid() from hdmi_connector_helper_funcs to
exynos_hdmi_encoder_helper_funcs so both mode probing (via
drm_mode_validate_pipeline()) and atomic modesets (via
drm_atomic_helper_check_modeset()) validate the HDMI PHY pixel clock and
reject unsupported modes cleanly. Replace hdmi_mode_fixup() with a
minimal hdmi_atomic_check() that drops the broken fallback loop and only
calls drm_mode_set_crtcinfo() when mode_changed or connectors_changed is
set.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 65 +++++-----------------------
 1 file changed, 11 insertions(+), 54 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..149dcd9492df 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -930,10 +930,10 @@ static int hdmi_find_phy_conf(struct hdmi_context *hdata, u32 pixel_clock)
 	return -EINVAL;
 }
 
-static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
+static enum drm_mode_status hdmi_mode_valid(struct drm_encoder *encoder,
 					    const struct drm_display_mode *mode)
 {
-	struct hdmi_context *hdata = connector_to_hdmi(connector);
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
 	int ret;
 
 	DRM_DEV_DEBUG_KMS(hdata->dev,
@@ -952,7 +952,6 @@ static enum drm_mode_status hdmi_mode_valid(struct drm_connector *connector,
 
 static const struct drm_connector_helper_funcs hdmi_connector_helper_funcs = {
 	.get_modes = hdmi_get_modes,
-	.mode_valid = hdmi_mode_valid,
 };
 
 static int hdmi_create_connector(struct drm_encoder *encoder)
@@ -993,59 +992,16 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
 	return ret;
 }
 
-static bool hdmi_mode_fixup(struct drm_encoder *encoder,
-			    const struct drm_display_mode *mode,
-			    struct drm_display_mode *adjusted_mode)
+static int hdmi_atomic_check(struct drm_encoder *encoder,
+			     struct drm_crtc_state *crtc_state,
+			     struct drm_connector_state *conn_state)
 {
-	struct drm_device *dev = encoder->dev;
-	struct drm_connector *connector;
-	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
-	int mode_ok;
-
-	drm_mode_set_crtcinfo(adjusted_mode, 0);
-
-	drm_connector_list_iter_begin(dev, &conn_iter);
-	drm_for_each_connector_iter(connector, &conn_iter) {
-		if (connector->encoder == encoder)
-			break;
-	}
-	if (connector)
-		drm_connector_get(connector);
-	drm_connector_list_iter_end(&conn_iter);
-
-	if (!connector)
-		return true;
-
-	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
-	if (mode_ok == MODE_OK)
-		goto cleanup;
-
-	/*
-	 * Find the most suitable mode and copy it to adjusted_mode.
-	 */
-	list_for_each_entry(m, &connector->modes, head) {
-		mode_ok = hdmi_mode_valid(connector, m);
-
-		if (mode_ok == MODE_OK) {
-			DRM_INFO("desired mode doesn't exist so\n");
-			DRM_INFO("use the most suitable mode among modes.\n");
-
-			DRM_DEV_DEBUG_KMS(dev->dev,
-					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
-					  m->hdisplay, m->vdisplay,
-					  drm_mode_vrefresh(m));
-
-			drm_mode_copy(adjusted_mode, m);
-			break;
-		}
-	}
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-cleanup:
-	drm_connector_put(connector);
+	drm_mode_set_crtcinfo(&crtc_state->adjusted_mode, 0);
 
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1536,8 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.mode_valid	= hdmi_mode_valid,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog


