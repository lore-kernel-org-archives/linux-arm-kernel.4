Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B791606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=25BOU+Og;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=X5UkRgi+;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FSgzBrk2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P7RdVm31oOxLZGKlMhhI0uMt+MOxa9DuETFIO4ZNHaY=; b=25BOU+OgCFP/U0
	U9upDRwQtatzaTCT0lGxqWC781T0etqSDkCNwbXJ4tM8qcALTOo2Agag8fxKkMkZqaRX/ULjawTfb
	SeZhyfO41gLVb0SjKsQ/NI03/x8gbQhmaM5qHyo8/SB7tzlnBRch+/LhYMa0TA8ccPKw8CykqIR/o
	ObD/InXecdlNNAm4fF63ua9+PC5WIMKmA5KGrQsVxFzCYJxc6NuAV8MLFYnoVtOcosAFCUE+iNEXs
	R+XM8M2oH8N2xS8zLSLrTz75JT03I+rKj2yju7sG/Bw44uynmVdSuE8Iz47YUUbSjJIDVDVxZTpW7
	YlxZp2+TUa7sSCHufRaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdC-0000000DJBr-2P6g;
	Wed, 23 Dec 2026 12:39:46 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcL-0000000DILb-1hww;
	Wed, 23 Dec 2026 12:38:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=P7RdVm31oOxLZGKlMhhI0uMt+MOxa9DuETFIO4ZNHaY=; b=X5UkRgi+bLKEenS1Qxj+onFmBj
	1Y88Glf65enA5Ub5tL1p3pEGSthrZD6o802CtzLfuxNYwq1bSsRE7Mj3UmIb2RnzRCJ9O2ix613El
	FdVXVgFiK3tl62c7bACdd7zBZOAwp96VWkIyEXWiXZVjssjs9S2vMVZQXZswjgwXCE18m+3MFvm8K
	2lyMXBLtXw8lCPLatAZrjAYd2eCoARoeYbZ79o+N4ynPKWpJqS71ZDS+kc6EQd9dG4Kns39ENQisk
	AiMMVHhggifqwsxqYBEVRqLK5RQozo+z0KXcvxA01qVXb7qKk5qYGVyaOI27XTN/CfhCT3KPkR4RV
	iEozvrUQ==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcH-00000008Fn9-2vaD;
	Wed, 23 Dec 2026 12:38:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029523;
	bh=XC3YZfIs8TQkKMjH2LgcZTYlbuJ7Vc4kzIL5Ia46AXg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=FSgzBrk2yIpQgzu03kpJuwok4kPFYQP8E9gGBL5/NGhUauMquNabIQN4NTA19XjK3
	 78IoHHEPjtyBQoKM/ANH3CaktNX9s8aukw7bBe5LG6bunXJhwxKRi8ypC9Cecf9dJj
	 +dUD6dpRgVqb0KcIMdz7GKdvulH29fAUyHim+mPOi6vTYsahtdfpdwkqxamAsVmi+P
	 SMHvzdWn/0e+o6hUUy3ApSIbo04YRtqb+M68bk12224NkLFHGpHWsf0XsmVB4QmLox
	 wfLverBvaBq5Mo5c2TCKQj9N5N81TziinSX+AA3KeCNAXKhjEpoCRwSCwQCVFrB5qn
	 qjsW1ZReV6ZlA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9114117E0D79;
	Wed, 23 Dec 2026 13:38:43 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:30 +0200
Subject: [PATCH 02/27] drm/connector: Add HDMI 2.1 FRL infrastructure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-2-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_123849_851095_B43AF103 
X-CRM114-Status: GOOD (  24.03  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the HDMI connector framework with the bits required to support
HDMI 2.1 FRL:

- .frl_{configure,set_ltp,tx_start,tx_stop,fallback_tmds}() callbacks in
  drm_connector_hdmi_funcs, mandatory for HDMI 2.1+ controllers
- supported_frl_{rate_per_lane,lanes} in drm_connector_hdmi_funcs to let
  controllers lower the FRL limits implied by the HDMI version, with the
  resulting limits stored in drm_connector_hdmi
- frl_{rate_per_lane,lanes} in drm_connector_hdmi_state holding the FRL
  configuration required by the mode, if any
- a frl_enabled flag tracking whether FRL is currently active
- a scdc_work_data struct holding a snapshot of the FRL configuration
  taken at enable time, as scdc_work cannot safely access the connector
  state
- a drm_connector_hdmi_frl_supported() helper

Make drmm_connector_hdmi_init() validate the FRL callbacks and limits,
the latter being only allowed for HDMI 2.1+ controllers.  Since the HDMI
2.1 and 2.2 cases of the max TMDS rate inference test would now fail to
initialize, add a dummy_hdmi_funcs_frl instance providing the required
callbacks.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_connector.c            |  63 ++++++++-
 drivers/gpu/drm/tests/drm_connector_test.c |  59 ++++++++-
 include/drm/drm_connector.h                | 198 ++++++++++++++++++++++++++++-
 3 files changed, 309 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index 1af1fbb816b3..a853cbeeb015 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -609,6 +609,23 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 		return -EINVAL;
 	}
 
+	if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_2_1 &&
+	    (!hdmi_funcs->frl_configure ||
+	     !hdmi_funcs->frl_set_ltp ||
+	     !hdmi_funcs->frl_tx_start ||
+	     !hdmi_funcs->frl_tx_stop ||
+	     !hdmi_funcs->frl_fallback_tmds)) {
+		drm_err(dev, "FRL callbacks missing for HDMI 2.1+\n");
+		return -EINVAL;
+	}
+
+	if (hdmi_funcs->supported_hdmi_ver < HDMI_VERSION_2_1 &&
+	    (hdmi_funcs->supported_frl_rate_per_lane ||
+	     hdmi_funcs->supported_frl_lanes)) {
+		drm_err(dev, "FRL limits not allowed for HDMI < 2.1\n");
+		return -EINVAL;
+	}
+
 	if (!(connector_type == DRM_MODE_CONNECTOR_HDMIA ||
 	      connector_type == DRM_MODE_CONNECTOR_HDMIB))
 		return -EINVAL;
@@ -619,12 +636,13 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 
 	/*
 	 * The supported HDMI version can be used to determine the maximum
-	 * TMDS character rate allowed by the specification. Some controllers,
-	 * however, may support a lower rate than that version would imply.
+	 * TMDS and FRL rates allowed by the specification. Some controllers,
+	 * however, may support lower limits than that version would imply.
 	 *
-	 * A non-zero hdmi_funcs->supported_tmds_char_rate lets drivers override
-	 * this default with the actual controller capability. A value of zero
-	 * keeps the limit inferred from supported_hdmi_ver.
+	 * A non-zero hdmi_funcs->supported_{tmds_char_rate,frl_rate_per_lane,
+	 * frl_lanes} lets drivers override the defaults with the actual
+	 * controller capability. A value of zero keeps the limits inferred
+	 * from supported_hdmi_ver.
 	 */
 	if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_2_0)
 		connector->hdmi.max_tmds_char_rate = HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ;
@@ -633,6 +651,13 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	else if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_1_0)
 		connector->hdmi.max_tmds_char_rate = HDMI_1_0_TMDS_CHAR_RATE_MAX_HZ;
 
+	if (hdmi_funcs->supported_hdmi_ver >= HDMI_VERSION_2_1) {
+		connector->hdmi.max_frl_rate_per_lane =
+			hdmi_frl_get_max_lane_rate_gbps(hdmi_funcs->supported_hdmi_ver);
+		connector->hdmi.max_frl_lanes =
+			hdmi_frl_get_max_lane_count(hdmi_funcs->supported_hdmi_ver);
+	}
+
 	if (hdmi_funcs->supported_tmds_char_rate) {
 		if (hdmi_funcs->supported_tmds_char_rate > connector->hdmi.max_tmds_char_rate) {
 			drm_err(dev, "Enforced max_tmds_char_rate exceeds %llu spec limit\n",
@@ -643,6 +668,34 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 		connector->hdmi.max_tmds_char_rate = hdmi_funcs->supported_tmds_char_rate;
 	}
 
+	if (hdmi_funcs->supported_frl_rate_per_lane) {
+		if (hdmi_funcs->supported_frl_rate_per_lane >
+				connector->hdmi.max_frl_rate_per_lane) {
+			drm_err(dev, "Enforced max_frl_rate_per_lane exceeds %u spec limit\n",
+				connector->hdmi.max_frl_rate_per_lane);
+			return -EINVAL;
+		}
+
+		connector->hdmi.max_frl_rate_per_lane = hdmi_funcs->supported_frl_rate_per_lane;
+	}
+
+	if (hdmi_funcs->supported_frl_lanes) {
+		if (hdmi_funcs->supported_frl_lanes > connector->hdmi.max_frl_lanes) {
+			drm_err(dev, "Enforced max_frl_lanes exceeds %u spec limit\n",
+				connector->hdmi.max_frl_lanes);
+			return -EINVAL;
+		}
+
+		connector->hdmi.max_frl_lanes = hdmi_funcs->supported_frl_lanes;
+	}
+
+	if (connector->hdmi.max_frl_lanes &&
+	    !hdmi_is_valid_frl_config(connector->hdmi.max_frl_rate_per_lane,
+				      connector->hdmi.max_frl_lanes)) {
+		drm_err(dev, "Invalid FRL rate/lanes configuration\n");
+		return -EINVAL;
+	}
+
 	/*
 	 * drm_connector_attach_max_bpc_property() requires the
 	 * connector to have a state.
diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/tests/drm_connector_test.c
index 1520e4f8a9ab..c4f18b7aa5e3 100644
--- a/drivers/gpu/drm/tests/drm_connector_test.c
+++ b/drivers/gpu/drm/tests/drm_connector_test.c
@@ -82,6 +82,56 @@ static const struct drm_connector_hdmi_funcs dummy_hdmi_funcs_scrambler = {
 	},
 };
 
+static int accept_frl_configure(struct drm_connector *connector,
+				u8 rate_per_lane, u8 lanes)
+{
+	return 0;
+}
+
+static int accept_frl_set_ltp(struct drm_connector *connector,
+			      u8 ln0, u8 ln1, u8 ln2, u8 ln3)
+{
+	return 0;
+}
+
+static int accept_frl_tx_start(struct drm_connector *connector)
+{
+	return 0;
+}
+
+static int accept_frl_tx_stop(struct drm_connector *connector)
+{
+	return 0;
+}
+
+static int accept_frl_fallback_tmds(struct drm_connector *connector)
+{
+	return 0;
+}
+
+static const struct drm_connector_hdmi_funcs dummy_hdmi_funcs_frl = {
+	.vendor = "Vendor",
+	.product = "Product",
+	.supported_hdmi_ver = HDMI_VERSION_2_1,
+	.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+	.max_bpc = 8,
+	.scrambler_enable = accept_scrambler_enable,
+	.scrambler_disable = accept_scrambler_disable,
+	.frl_configure = accept_frl_configure,
+	.frl_set_ltp = accept_frl_set_ltp,
+	.frl_tx_start = accept_frl_tx_start,
+	.frl_tx_stop = accept_frl_tx_stop,
+	.frl_fallback_tmds = accept_frl_fallback_tmds,
+	.avi = {
+		.clear_infoframe = accept_infoframe_clear_infoframe,
+		.write_infoframe = accept_infoframe_write_infoframe,
+	},
+	.hdmi = {
+		.clear_infoframe = accept_infoframe_clear_infoframe,
+		.write_infoframe = accept_infoframe_write_infoframe,
+	},
+};
+
 static const struct drm_connector_funcs dummy_funcs = {
 	.atomic_create_state	= drm_atomic_helper_connector_create_state,
 	.atomic_destroy_state	= drm_atomic_helper_connector_destroy_state,
@@ -1275,8 +1325,13 @@ static void drm_test_connector_hdmi_init_max_tmds_rate_inferred(struct kunit *te
 		test->param_value;
 	int ret;
 
-	priv->hdmi_funcs = params->ver < HDMI_VERSION_2_0 ?
-				dummy_hdmi_funcs : dummy_hdmi_funcs_scrambler;
+	if (params->ver < HDMI_VERSION_2_0)
+		priv->hdmi_funcs = dummy_hdmi_funcs;
+	else if (params->ver < HDMI_VERSION_2_1)
+		priv->hdmi_funcs = dummy_hdmi_funcs_scrambler;
+	else
+		priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+
 	priv->hdmi_funcs.supported_hdmi_ver = params->ver;
 
 	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index be7b4b4a12b6..c9f0dda2fdb2 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1210,6 +1210,23 @@ struct drm_connector_hdmi_state {
 	 * deliberately not requested by the helper.
 	 */
 	bool scrambler_needed;
+
+	/**
+	 * @frl_rate_per_lane: Per-lane FRL bit rate, in Gbps, for the
+	 * negotiated mode/bpc/format.
+	 *
+	 * Set by drm_atomic_helper_connector_hdmi_check() when the mode
+	 * cannot be carried over plain TMDS, zero otherwise.
+	 */
+	u8 frl_rate_per_lane;
+
+	/**
+	 * @frl_lanes: Number of FRL lanes for the negotiated mode/bpc/format.
+	 *
+	 * Set by drm_atomic_helper_connector_hdmi_check() when the mode
+	 * cannot be carried over plain TMDS, zero otherwise.
+	 */
+	u8 frl_lanes;
 };
 
 /**
@@ -1516,6 +1533,24 @@ struct drm_connector_hdmi_funcs {
 	 */
 	unsigned long long supported_tmds_char_rate;
 
+	/**
+	 * @supported_frl_rate_per_lane:
+	 *
+	 * Maximum FRL rate per lane supported by the controller, in Gbps.
+	 * A value of 0 means the core should use the default limit implied by
+	 * @supported_hdmi_ver.
+	 */
+	u8 supported_frl_rate_per_lane;
+
+	/**
+	 * @supported_frl_lanes:
+	 *
+	 * Maximum FRL lane count supported by the controller.
+	 * A value of 0 means the core should use the default limit implied by
+	 * @supported_hdmi_ver.
+	 */
+	u8 supported_frl_lanes;
+
 	/**
 	 * @supported_formats:
 	 *
@@ -1592,6 +1627,84 @@ struct drm_connector_hdmi_funcs {
 	 */
 	int (*scrambler_disable)(struct drm_connector *connector);
 
+	/**
+	 * @frl_configure:
+	 *
+	 * This callback is invoked by the FRL helpers to configure the source
+	 * PHY for a given FRL operating point, i.e. @rate_per_lane, in Gbps,
+	 * and the number of @lanes (3 or 4).
+	 *
+	 * The @frl_configure callback is mandatory if HDMI 2.1 FRL is to be
+	 * supported.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_configure)(struct drm_connector *connector,
+			     u8 rate_per_lane, u8 lanes);
+
+	/**
+	 * @frl_set_ltp:
+	 *
+	 * This callback is invoked by the FRL helpers to apply the per-lane
+	 * Link Training Pattern (LTP) requested by the sink via SCDC.
+	 *
+	 * @ln0 to @ln3 hold the LTP numbers requested for each lane; @ln3 is
+	 * only meaningful when operating in 4-lane mode.
+	 *
+	 * The @frl_set_ltp callback is mandatory if HDMI 2.1 FRL is to be
+	 * supported.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_set_ltp)(struct drm_connector *connector,
+			   u8 ln0, u8 ln1, u8 ln2, u8 ln3);
+
+	/**
+	 * @frl_tx_start:
+	 *
+	 * This callback is invoked by the FRL helpers to un-mute the source's
+	 * video pipeline and resume normal packet transmission.
+	 *
+	 * The @frl_tx_start callback is mandatory if HDMI 2.1 FRL is to be
+	 * supported.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_tx_start)(struct drm_connector *connector);
+
+	/**
+	 * @frl_tx_stop:
+	 *
+	 * This callback is invoked by the FRL helpers to quiesce the source's
+	 * video pipeline so that link training can run undisturbed.
+	 *
+	 * The @frl_tx_stop callback is mandatory if HDMI 2.1 FRL is to be
+	 * supported.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_tx_stop)(struct drm_connector *connector);
+
+	/**
+	 * @frl_fallback_tmds:
+	 *
+	 * This callback is invoked by the FRL helpers when FRL is not supported
+	 * by the sink, not required for the current mode, or when FRL link
+	 * training has failed so that the link operation mode falls back to
+	 * TMDS.
+	 *
+	 * The @frl_fallback_tmds callback is mandatory if HDMI 2.1 FRL is to
+	 * be supported.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_fallback_tmds)(struct drm_connector *connector);
+
 	/**
 	 * @avi:
 	 *
@@ -2192,25 +2305,85 @@ struct drm_connector_hdmi {
 	 */
 	unsigned long long max_tmds_char_rate;
 
+	/**
+	 * @max_frl_rate_per_lane: Maximum FRL rate per lane, in Gbps,
+	 * supported by the controller.
+	 *
+	 * This is inferred from &drm_connector_hdmi_funcs.supported_hdmi_ver,
+	 * by default. However, controllers may support a lower rate than that
+	 * specification version would imply. If that is the case, drivers are
+	 * expected to set &drm_connector_hdmi_funcs.supported_frl_rate_per_lane
+	 * to a non-zero value indicating the actual limit.
+	 */
+	u8 max_frl_rate_per_lane;
+
+	/**
+	 * @max_frl_lanes: Maximum FRL lane count supported by the controller.
+	 *
+	 * This is inferred from &drm_connector_hdmi_funcs.supported_hdmi_ver,
+	 * by default. However, controllers may support fewer lanes than that
+	 * specification version would imply. If that is the case, drivers are
+	 * expected to set &drm_connector_hdmi_funcs.supported_frl_lanes to a
+	 * non-zero value indicating the actual limit.
+	 */
+	u8 max_frl_lanes;
+
 	/**
 	 * @scrambler_enabled: Tracks whether HDMI 2.0 scrambler is currently enabled.
 	 */
 	bool scrambler_enabled;
 
 	/**
-	 * @scdc_work: Work item currently used to monitor sink-side scrambling
+	 * @frl_enabled: Tracks whether HDMI 2.1 FRL is currently enabled.
+	 *
+	 * May be read locklessly, hence accesses must use READ_ONCE() and
+	 * WRITE_ONCE().
+	 */
+	bool frl_enabled;
+
+	/**
+	 * @scdc_work: Work item that has a dual role, depending on the
+	 * link operating mode.
+	 *
+	 * For HDMI 2.0 (TMDS), it is used to monitor sink-side scrambling
 	 * status and retry setup if the sink resets it.
+	 *
+	 * For HDMI 2.1 (FRL), it runs the SCDC link training (FLT) state
+	 * machine.
 	 */
 	struct delayed_work scdc_work;
 
 	/**
 	 * @scdc_work_initialized: Tracks whether @scdc_work has been set up via
-	 * INIT_DELAYED_WORK(). The work item is initialized lazily on the first
-	 * scrambling enable, so this guards the teardown paths against touching
-	 * an uninitialized work item.
+	 * INIT_DELAYED_WORK().
+	 *
+	 * The work item is initialized lazily, either on the first scrambling
+	 * enable (TMDS) or on the first FRL enable, hence this guards the
+	 * teardown paths against touching an uninitialized work item.
 	 */
 	bool scdc_work_initialized;
 
+	/**
+	 * @scdc_work_data: Data for @scdc_work exclusive usage.
+	 */
+	struct {
+		/**
+		 * @frl_rate_per_lane: Current FRL bit rate, in Gbps.
+		 */
+		u8 frl_rate_per_lane;
+
+		/**
+		 * @frl_lanes: Current number of FRL lanes.
+		 */
+		u8 frl_lanes;
+
+		/**
+		 * @flt_no_timeout: Tracks whether the sink has placed the link
+		 * into FLT no-timeout test mode (see SCDC_FLT_NO_TIMEOUT).
+		 */
+		bool flt_no_timeout;
+	} scdc_work_data;
+
 	/**
 	 * @funcs: HDMI connector Control Functions and controller capabilities
 	 */
@@ -2878,6 +3051,23 @@ drm_connector_hdmi_scrambler_supported(const struct drm_connector *connector)
 		connector->hdmi.funcs->supported_hdmi_ver >= HDMI_VERSION_2_0;
 }
 
+/**
+ * drm_connector_hdmi_frl_supported - does connector support HDMI 2.1 FRL?
+ * @connector: DRM connector
+ *
+ * Checks whether or not @connector driver supports HDMI 2.1 Fixed Rate Link
+ * (FRL), based on the HDMI version advertised by the controller.
+ *
+ * Returns:
+ * True if the connector supports FRL, false otherwise.
+ */
+static inline bool
+drm_connector_hdmi_frl_supported(const struct drm_connector *connector)
+{
+	return connector->hdmi.funcs &&
+		connector->hdmi.funcs->supported_hdmi_ver >= HDMI_VERSION_2_1;
+}
+
 void drm_connector_oob_hotplug_event(struct fwnode_handle *connector_fwnode,
 				     enum drm_connector_status status);
 enum drm_connector_color_format

-- 
2.56.0


