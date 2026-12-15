Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D41606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f38hqALA;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MZUTUDr9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=; b=f38hqALAzPDfxx
	QG1FLvqciNXJ4rT5LEHFcM56x2diWdNNOakZPFC4lz2b07TBQk6BqrBDdvZlLo1q0VHA00VaA4CnN
	7qSXIAMbnf6d05+2CAus9TSauAIzQe300p4bM9tlmpQCuuTCOe8Bc3EGjZipm/0Y3qaOKMuRK0GJ7
	NPy/aktW7Le+dlDb69z3M+kztyDEg2x2pHOwoY3z6gXX9ElyGLUDyx/Umjna3w+evoz5WFK+zQipX
	Tt5uBUvZbbOEaN3Tj316+SM6FerSdmn6mXU5QkYvppfs6qQUdqVcq54eQV/WpUGTPjPzA1RQf1wh0
	hRHh9YWKPysyfilmmFAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtk-00000009mxY-2Zw0;
	Tue, 15 Dec 2026 07:24:32 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdMtg-00000009mwK-10XU
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:24:29 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso229272a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319467; x=1797924267; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=MZUTUDr901Vkh01mBhhCT/Wc9me5tr5l7H1D6Q95XTS/dyee078iYZAzS8QHWTaOvJ
         XqYQRLlQOcIhZ20uKBhqk9dYEVLpSrZUGOo2at8BUktA5HHs4qWPLyMD3qG996LpK5VH
         HTPOFuM8jtuhAUx7hNvgWwR4Cu2n7GVzfvlv0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319467; x=1797924267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQEoNNegFvzLQ8EIenBb9kF+xBkhqFZnxlmypLcj1g8=;
        b=1WlN52gSDPMfNYjKYMjAVhEvQv6CwjNmYk+8L4HkGpcGSLUfxvn5acJ00JFHFArA+D
         e3HfFcaehzP1dpMzajH9WOe/xK9skWr42plz7VC21Dt1HVQMScfpr/4NP2HEHV2oWgIw
         lU64e5FvdhYwHLkUUkYwc7k7THaB9xx5GiZcICyqAn8VI2Qjd60m2LoHyyTr6i2MSodZ
         MjB0g6XQEa72nVJlVLXN7uXg25vHU9cQH/lHUyJkCKrpHgQcm2DBcXmJAC/GMkk7m9sg
         kLSsAa/PGbaeW8VzwlBmPBQX/lukhEZ2RlnJljnCkH9CuzIYAd4Ju6xgPLIV+29e/JMU
         wFJQ==
X-Forwarded-Encrypted: i=1; AL+hErF+qopc4hPuRlBbmw8fECuzKX84SHkxvTpQ7N7t3Dxn6+/IpTRd3f3qjH50v848Z+fGflDg3UcBQceJxDkxQRQG@lists.infradead.org
X-Gm-Message-State: APuU4Z+/Gm1Oi64PtwAK/kv+4HSPk2M4/jzWVbFwR21rWp4sBIna+b4u
	qPw1tISqT8ZpJH3+pG5jJ4SVtdB51wzH70kQqDwhkOq3mkePScXvjVa7dBEwk9hqZwSkNLQAdwZ
	RI67P0Q==
X-Gm-Gg: AZFdTZfFKgMEkBXAhtb8chKUwkuEpF5N1pV10V3ydUfTBrz20tLGqanEOgJpa9pbIuv
	zi2XJ5razpsVV6+IhtAjULaAvCTVeQ2Tlsc/RyklTF7xpsRSgzr2jKrykes3v6OcBhzXviaDcS9
	CZENpY9ErJTjkvQ1ooTxFfA84rQtCDKy1xc+JovZ+RmQMG9vlWtYEpyPccE3W7wHN+zrjEO40dv
	99YFszHLesM9SR0yCDHYRFLqy+QNq3So5oCbFfY6l1lt3RmDW5mxwqEicCERAk1B+7F2755OEEW
	r7SRLN62PFeVM985OeZnED2OT9JSZSLn2PcYa2QF0hf9E0J1KygpztGwK+nwDiaYX23nuQid9s8
	AKkMRvCdg68wzb0Dct2lNO2L8uhmbR8nn6RNJ94Oj7l2qKCZzWzzbV6DLmwVzII2jINTYkBPsFk
	F7n8j4/hgzqPivRQ/a8ihPhZiVqab3y4ph41on6xi78uOlCpwEvFAFhSlS0t1NxetVAK9012WW/
	JiwXZAAa7zyrVv6KujVIjcf/gsApj+DI6FIxEkx7LEZlkLQlZvBZYw4pcCB5eJ9PJk401CKubIz
	qoHe4kbgr8NGzWM+gCBd4TThy90ebAW/Ufz89fPQgXzPUepokStl8Bz83X89s0R01tTkUqh3Pp7
	gyze/kw==
X-Received: by 2002:a05:6a20:258b:b0:3e8:b7fd:628f with SMTP id adf61e73a8af0-42340c29fe3mr9077797637.22.1797319467332;
        Mon, 14 Dec 2026 23:24:27 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3c8487effsm778196a12.29.2026.12.14.23.24.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:26 -0800 (PST)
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
Subject: [PATCH 1/3] drm/exynos: hdmi: Convert hdmi_mode_fixup() to atomic_check
Date: Tue, 15 Dec 2026 15:24:12 +0800
Message-ID: <20261215072415.2975393-2-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_232428_287637_ACADEA19 
X-CRM114-Status: GOOD (  16.55  )
X-Spam-Score: -3.7 (---)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi_mode_fixup() currently scans all connectors looking for one whose
legacy connector->encoder matches the HDMI encoder, and runs on every
atomic commit that includes the connector.

This causes two issues under atomic modesetting:
- On an initial enable from a disabled CRTC, legacy connector->encoder
  is still NULL during atomic check, so hdmi_mode_fixup() skips mode
  adjustment on the first modeset.
- drm_atomic_helper_check_modeset()'s mode_fixup() invokes encoder
  ->mode_fixup() even when neither mode_changed nor connectors_changed
  is set. On a subsequent non-modeset commit that includes the
  connector, connector->encoder now matches and hdmi_mode_fixup() can
  silently replace crtc_state->adjusted_mode with a fallback mode from
  connector->modes without triggering a modeset, leaving hardware state
  (such as Mixer's MXR_BIT_INTERLACE) out of sync with adjusted_mode and
  skipping drm_atomic_add_affected_planes().

Convert hdmi_mode_fixup() to .atomic_check(), use &hdata->connector
directly instead of scanning legacy connector->encoder pointers, and
return early when neither mode_changed nor connectors_changed is set so
adjusted_mode is only modified during actual modesets. Also call
drm_mode_set_crtcinfo() after copying a fallback mode into
adjusted_mode.

This bug was identified and the fix and commit message were drafted with
an AI coding assistant (Antigravity / Gemini 4 Neon). Compile-tested for
arm64 with LLVM=1 W=1; not runtime-tested on Exynos hardware.

Fixes: 47a7deff3606 ("drm/exynos: atomic phase 3: use atomic .set_config helper")
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 40 ++++++++++------------------
 1 file changed, 14 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index ad36446c6bbb..a961bf3718e3 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -993,34 +993,24 @@ static int hdmi_create_connector(struct drm_encoder *encoder)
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
+	struct hdmi_context *hdata = encoder_to_hdmi(encoder);
+	struct drm_display_mode *adjusted_mode = &crtc_state->adjusted_mode;
+	struct drm_connector *connector = &hdata->connector;
 	struct drm_display_mode *m;
-	struct drm_connector_list_iter conn_iter;
 	int mode_ok;
 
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
+	if (!crtc_state->mode_changed && !crtc_state->connectors_changed)
+		return 0;
 
-	if (!connector)
-		return true;
+	drm_mode_set_crtcinfo(adjusted_mode, 0);
 
 	mode_ok = hdmi_mode_valid(connector, adjusted_mode);
-
 	if (mode_ok == MODE_OK)
-		goto cleanup;
+		return 0;
 
 	/*
 	 * Find the most suitable mode and copy it to adjusted_mode.
@@ -1032,20 +1022,18 @@ static bool hdmi_mode_fixup(struct drm_encoder *encoder,
 			DRM_INFO("desired mode doesn't exist so\n");
 			DRM_INFO("use the most suitable mode among modes.\n");
 
-			DRM_DEV_DEBUG_KMS(dev->dev,
+			DRM_DEV_DEBUG_KMS(hdata->dev,
 					  "Adjusted Mode: [%d]x[%d] [%d]Hz\n",
 					  m->hdisplay, m->vdisplay,
 					  drm_mode_vrefresh(m));
 
 			drm_mode_copy(adjusted_mode, m);
+			drm_mode_set_crtcinfo(adjusted_mode, 0);
 			break;
 		}
 	}
 
-cleanup:
-	drm_connector_put(connector);
-
-	return true;
+	return 0;
 }
 
 static void hdmi_reg_acr(struct hdmi_context *hdata, u32 freq)
@@ -1580,7 +1568,7 @@ static const struct drm_encoder_funcs exynos_hdmi_encoder_funcs = {
 };
 
 static const struct drm_encoder_helper_funcs exynos_hdmi_encoder_helper_funcs = {
-	.mode_fixup	= hdmi_mode_fixup,
+	.atomic_check	= hdmi_atomic_check,
 	.enable		= hdmi_enable,
 	.disable	= hdmi_disable,
 };
-- 
2.56.1.987.g2ec0ab4260-goog


