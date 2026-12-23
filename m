Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9296D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zf7p3JRZ;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=le5zNUbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3ZMAaMA26IpVh2Seg1VvK8dVZJoIAiQSGFcF8ZR0Klg=; b=Zf7p3JRZjRoYWg
	vw+5ilF287htBJO+fdwgXdGOsg4jIXa80BRvlu3hAU1gxrHmXoKh0bJV4lLrwV6D+gnlGi0OqwtjN
	v3e9AKhIOalUP24XCA5lucf2nP0cZesz05y0qBiOaEemCh6hEEPQ0/yWQWB882zhCX6pb47rTZAwY
	XDZvzgPZ6jCFK8NDigWL5BeTvhHI4tGwljQ5jrQ4cxMzMeUt7PfmXR8mj6BZquVr20mw5CI3oJlAM
	dmkG0TgADnJP/l5PVW7uXxqjOYLlkKEYT3ai8nY0BFi6K58YSA5zgrE7EY/V8+hTpbnIHJ6xaOy2P
	0RwbnWOr2nYuoJYk5kNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdU-0000000DJtZ-1W56;
	Wed, 23 Dec 2026 12:40:04 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcT-0000000DISz-3nSI;
	Wed, 23 Dec 2026 12:39:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029540;
	bh=yMmBnEENw+/gG6U4sf8MYrwM428Lv+7MV19xNxjUhb4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=le5zNUbMDOzBvBS9NbIgxdJYaHkUhyBFcxEuEoEbTzN8afgOeSU2LssPEl3pByAuq
	 2tVoAUewxplUocjOW0uWc3LKc4HAMvBwyP6/jEMYbbXFby4q+94Jo14T9LXzgFFPGx
	 fFbwqmrTuxClA+sO9bwmfpBIim+9RE8UDg6aWv1cXI96qogvN1HUPXZhpUov2wW/9c
	 TOkzrQPPw3vZw1B6oAEN/ZYEHzPpczkJinM9qFATDllRNntebVvXjBBO719CIAqYNU
	 2xlRdNCH9Ab5H240hUwDvP8CsNgh2J0T9Rus9EENS/JqE50IvJwJWsPwlll3ROumLt
	 7MZ5qx/2u9rvQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D9E1B17E3CCB;
	Wed, 23 Dec 2026 13:38:59 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:52 +0200
Subject: [PATCH 24/27] drm/tests: connector: Add HDMI 2.1 FRL init coverage
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-24-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_043902_898900_2F48FA52 
X-CRM114-Status: GOOD (  16.86  )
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

Add KUnit tests for the FRL validation performed by
drmm_connector_hdmi_init():

- All .frl_* callbacks are mandatory when HDMI 2.1 is advertised, so
  exercise each of them individually.
- The FRL rate/lane limits are inferred from the specification version
  unless the driver provides its own, which are then only accepted when
  describing valid combinations, and only for HDMI 2.1+ connectors.
- A maximum TxFFE level and the callback used to apply it are only
  accepted together, within the specification limit, and only for HDMI
  2.1+ connectors.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/drm_connector_test.c | 365 +++++++++++++++++++++++++++++
 1 file changed, 365 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/tests/drm_connector_test.c
index c4f18b7aa5e3..9649c1c13bc9 100644
--- a/drivers/gpu/drm/tests/drm_connector_test.c
+++ b/drivers/gpu/drm/tests/drm_connector_test.c
@@ -109,6 +109,11 @@ static int accept_frl_fallback_tmds(struct drm_connector *connector)
 	return 0;
 }
 
+static int accept_frl_set_ffe_level(struct drm_connector *connector, u8 ffe_level)
+{
+	return 0;
+}
+
 static const struct drm_connector_hdmi_funcs dummy_hdmi_funcs_frl = {
 	.vendor = "Vendor",
 	.product = "Product",
@@ -1604,6 +1609,353 @@ KUNIT_ARRAY_PARAM(drm_connector_hdmi_init_scrambler_missing_cb,
 		  drm_connector_hdmi_init_scrambler_missing_cb_tests,
 		  drm_connector_hdmi_init_scrambler_missing_cb_desc);
 
+struct drm_connector_hdmi_init_frl_valid_case {
+	const char *desc;
+	enum hdmi_version ver;
+	u8 max_rate_per_lane;
+};
+
+/*
+ * Test that the registration of an HDMI connector advertising HDMI 2.1+
+ * support succeeds when all the .frl_* callbacks are provided, and that the
+ * FRL rate/lane limits are inferred from the HDMI specification version.
+ */
+static void drm_test_connector_hdmi_init_frl_valid(struct kunit *test)
+{
+	const struct drm_connector_hdmi_init_frl_valid_case *params = test->param_value;
+	struct drm_connector_init_priv *priv = test->priv;
+	struct drm_connector_hdmi *hdmi = &priv->connector.hdmi;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.supported_hdmi_ver = params->ver;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, drm_connector_hdmi_frl_supported(&priv->connector));
+
+	KUNIT_EXPECT_EQ(test, hdmi->max_frl_rate_per_lane, params->max_rate_per_lane);
+	KUNIT_EXPECT_EQ(test, hdmi->max_frl_lanes, HDMI_2_1_FRL_LANE_COUNT_MAX);
+}
+
+static const struct drm_connector_hdmi_init_frl_valid_case
+drm_connector_hdmi_init_frl_valid_tests[] = {
+	{ "2.1", HDMI_VERSION_2_1, HDMI_2_1_FRL_LANE_RATE_MAX_GBPS },
+	{ "2.2", HDMI_VERSION_2_2, HDMI_2_2_FRL_LANE_RATE_MAX_GBPS },
+};
+
+static void
+drm_connector_hdmi_init_frl_valid_desc(const struct drm_connector_hdmi_init_frl_valid_case *t,
+				       char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_connector_hdmi_init_frl_valid,
+		  drm_connector_hdmi_init_frl_valid_tests,
+		  drm_connector_hdmi_init_frl_valid_desc);
+
+/*
+ * Test that the registration of an HDMI connector not advertising HDMI 2.1
+ * support succeeds, and the connector is not reported as FRL capable.
+ */
+static void drm_test_connector_hdmi_init_frl_unsupported(struct kunit *test)
+{
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &dummy_hdmi_funcs_scrambler,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+	KUNIT_EXPECT_FALSE(test, drm_connector_hdmi_frl_supported(&priv->connector));
+}
+
+enum drm_connector_hdmi_frl_callback {
+	FRL_CALLBACK_CONFIGURE,
+	FRL_CALLBACK_SET_LTP,
+	FRL_CALLBACK_TX_START,
+	FRL_CALLBACK_TX_STOP,
+	FRL_CALLBACK_FALLBACK_TMDS,
+	FRL_CALLBACK_ALL,
+};
+
+struct drm_connector_hdmi_init_frl_callback_case {
+	const char *desc;
+	enum drm_connector_hdmi_frl_callback cb;
+};
+
+/*
+ * Test that the registration of an HDMI connector advertising HDMI 2.1 support
+ * fails when any single .frl_* callback is missing.
+ */
+static void drm_test_connector_hdmi_init_frl_missing_callback(struct kunit *test)
+{
+	const struct drm_connector_hdmi_init_frl_callback_case *params = test->param_value;
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+
+	switch (params->cb) {
+	case FRL_CALLBACK_CONFIGURE:
+		priv->hdmi_funcs.frl_configure = NULL;
+		break;
+	case FRL_CALLBACK_SET_LTP:
+		priv->hdmi_funcs.frl_set_ltp = NULL;
+		break;
+	case FRL_CALLBACK_TX_START:
+		priv->hdmi_funcs.frl_tx_start = NULL;
+		break;
+	case FRL_CALLBACK_TX_STOP:
+		priv->hdmi_funcs.frl_tx_stop = NULL;
+		break;
+	case FRL_CALLBACK_FALLBACK_TMDS:
+		priv->hdmi_funcs.frl_fallback_tmds = NULL;
+		break;
+	case FRL_CALLBACK_ALL:
+		priv->hdmi_funcs.frl_configure = NULL;
+		priv->hdmi_funcs.frl_set_ltp = NULL;
+		priv->hdmi_funcs.frl_tx_start = NULL;
+		priv->hdmi_funcs.frl_tx_stop = NULL;
+		priv->hdmi_funcs.frl_fallback_tmds = NULL;
+		break;
+	}
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_LT(test, ret, 0);
+}
+
+static const struct drm_connector_hdmi_init_frl_callback_case
+drm_connector_hdmi_init_frl_callback_tests[] = {
+	{ "frl_configure",	FRL_CALLBACK_CONFIGURE },
+	{ "frl_set_ltp",	FRL_CALLBACK_SET_LTP },
+	{ "frl_tx_start",	FRL_CALLBACK_TX_START },
+	{ "frl_tx_stop",	FRL_CALLBACK_TX_STOP },
+	{ "frl_fallback_tmds",	FRL_CALLBACK_FALLBACK_TMDS },
+	{ "frl_*",		FRL_CALLBACK_ALL },
+};
+
+static void
+drm_connector_hdmi_init_frl_callback_desc(const struct drm_connector_hdmi_init_frl_callback_case *t,
+					  char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_connector_hdmi_init_frl_missing_callback,
+		  drm_connector_hdmi_init_frl_callback_tests,
+		  drm_connector_hdmi_init_frl_callback_desc);
+
+/*
+ * Test that the registration of an HDMI connector providing its own FRL
+ * rate/lane limits succeeds, and those limits are left untouched.
+ */
+static void drm_test_connector_hdmi_init_frl_limits_override(struct kunit *test)
+{
+	struct drm_connector_init_priv *priv = test->priv;
+	struct drm_connector_hdmi *hdmi = &priv->connector.hdmi;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.supported_frl_rate_per_lane = 10;
+	priv->hdmi_funcs.supported_frl_lanes = 4;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	KUNIT_EXPECT_EQ(test, hdmi->max_frl_rate_per_lane, 10);
+	KUNIT_EXPECT_EQ(test, hdmi->max_frl_lanes, 4);
+}
+
+struct drm_connector_hdmi_init_frl_limits_case {
+	const char *desc;
+	u8 max_rate_per_lane;
+	u8 max_lanes;
+};
+
+/*
+ * Test that the registration of an HDMI connector providing FRL rate/lane
+ * limits fails when those do not describe a valid capability window.
+ */
+static void drm_test_connector_hdmi_init_frl_limits_invalid(struct kunit *test)
+{
+	const struct drm_connector_hdmi_init_frl_limits_case *params = test->param_value;
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.supported_frl_rate_per_lane = params->max_rate_per_lane;
+	priv->hdmi_funcs.supported_frl_lanes = params->max_lanes;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_LT(test, ret, 0);
+}
+
+static const struct drm_connector_hdmi_init_frl_limits_case
+drm_connector_hdmi_init_frl_limits_invalid_tests[] = {
+	{ "rate-limit-below-min",
+	  HDMI_2_1_FRL_LANE_RATE_MIN_GBPS - 1, HDMI_2_1_FRL_LANE_COUNT_MIN },
+	{ "lanes-limit-below-min",
+	  HDMI_2_1_FRL_LANE_RATE_MIN_GBPS, HDMI_2_1_FRL_LANE_COUNT_MIN - 1 },
+	{ "both-limits-below-min",
+	  HDMI_2_1_FRL_LANE_RATE_MIN_GBPS - 1, HDMI_2_1_FRL_LANE_COUNT_MIN - 1 },
+	{ "rate-limit-above-max",
+	  HDMI_2_1_FRL_LANE_RATE_MAX_GBPS + 1, HDMI_2_1_FRL_LANE_COUNT_MAX },
+	{ "lanes-limit-above-max",
+	  HDMI_2_1_FRL_LANE_RATE_MAX_GBPS, HDMI_2_1_FRL_LANE_COUNT_MAX + 1 },
+	{ "both-limits-above-max",
+	  HDMI_2_1_FRL_LANE_RATE_MAX_GBPS + 1, HDMI_2_1_FRL_LANE_COUNT_MAX + 1 },
+	/* 3 Gbps per lane is only valid with 3 lanes */
+	{ "invalid-combination", 3, 4 },
+	{ "rate-not-in-spec", 5, 4 },
+	/* Inferred 12 Gbps per lane is only valid with 4 lanes */
+	{ "lanes-override-invalid-combination", 0, 3 },
+};
+
+static void
+drm_connector_hdmi_init_frl_limits_desc(const struct drm_connector_hdmi_init_frl_limits_case *t,
+					char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_connector_hdmi_init_frl_limits_invalid,
+		  drm_connector_hdmi_init_frl_limits_invalid_tests,
+		  drm_connector_hdmi_init_frl_limits_desc);
+
+/*
+ * Test that the registration of an HDMI connector advertising FRL support
+ * succeeds when a maximum TxFFE level is paired with the callback used to
+ * apply it.
+ */
+static void drm_test_connector_hdmi_init_frl_ffe_level_valid(struct kunit *test)
+{
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.frl_set_ffe_level = accept_frl_set_ffe_level;
+	priv->hdmi_funcs.supported_ffe_level = HDMI_2_1_FRL_FFE_LEVEL_MAX;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_EQ(test, ret, 0);
+}
+
+/*
+ * Test that the registration of an HDMI connector advertising FRL support
+ * fails when a maximum TxFFE level is provided without the callback used to
+ * apply it.
+ */
+static void drm_test_connector_hdmi_init_frl_ffe_level_no_callback(struct kunit *test)
+{
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.supported_ffe_level = 3;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_LT(test, ret, 0);
+}
+
+/*
+ * Test that the registration of an HDMI connector advertising FRL support
+ * fails when the TxFFE callback is provided with an invalid level.
+ */
+static void drm_test_connector_hdmi_init_frl_ffe_level_above_max(struct kunit *test)
+{
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_frl;
+	priv->hdmi_funcs.frl_set_ffe_level = accept_frl_set_ffe_level;
+	priv->hdmi_funcs.supported_ffe_level = HDMI_2_1_FRL_FFE_LEVEL_MAX + 1;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_LT(test, ret, 0);
+}
+
+struct drm_connector_hdmi_init_frl_pre21_case {
+	const char *desc;
+	u8 max_rate_per_lane;
+	u8 max_lanes;
+	u8 max_ffe_level;
+};
+
+/*
+ * Test that the registration of an HDMI connector not advertising HDMI 2.1
+ * support fails when FRL rate/lane limits or a maximum TxFFE level are
+ * provided.
+ */
+static void drm_test_connector_hdmi_init_frl_pre_hdmi21(struct kunit *test)
+{
+	const struct drm_connector_hdmi_init_frl_pre21_case *params = test->param_value;
+	struct drm_connector_init_priv *priv = test->priv;
+	int ret;
+
+	priv->hdmi_funcs = dummy_hdmi_funcs_scrambler;
+	priv->hdmi_funcs.frl_set_ffe_level = accept_frl_set_ffe_level;
+	priv->hdmi_funcs.supported_frl_rate_per_lane = params->max_rate_per_lane;
+	priv->hdmi_funcs.supported_frl_lanes = params->max_lanes;
+	priv->hdmi_funcs.supported_ffe_level = params->max_ffe_level;
+
+	ret = drmm_connector_hdmi_init(&priv->drm, &priv->connector,
+				       &dummy_funcs,
+				       &priv->hdmi_funcs,
+				       DRM_MODE_CONNECTOR_HDMIA,
+				       &priv->ddc);
+	KUNIT_EXPECT_LT(test, ret, 0);
+}
+
+static const struct drm_connector_hdmi_init_frl_pre21_case
+drm_connector_hdmi_init_frl_pre_hdmi21_tests[] = {
+	{ "rate-limit", HDMI_2_1_FRL_LANE_RATE_MIN_GBPS, 0, 0 },
+	{ "lanes-limit", 0, HDMI_2_1_FRL_LANE_COUNT_MIN, 0 },
+	{ "ffe-level", 0, 0, HDMI_2_1_FRL_FFE_LEVEL_MAX },
+};
+
+static void
+drm_connector_hdmi_init_frl_pre_hdmi21_desc(const struct drm_connector_hdmi_init_frl_pre21_case *t,
+					    char *desc)
+{
+	strscpy(desc, t->desc, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(drm_connector_hdmi_init_frl_pre_hdmi21,
+		  drm_connector_hdmi_init_frl_pre_hdmi21_tests,
+		  drm_connector_hdmi_init_frl_pre_hdmi21_desc);
+
 static struct kunit_case drmm_connector_hdmi_init_tests[] = {
 	KUNIT_CASE(drm_test_connector_hdmi_init_valid),
 	KUNIT_CASE(drm_test_connector_hdmi_init_bpc_8),
@@ -1641,6 +1993,19 @@ static struct kunit_case drmm_connector_hdmi_init_tests[] = {
 	KUNIT_CASE(drm_test_connector_hdmi_init_scrambler_cb_ignored),
 	KUNIT_CASE_PARAM(drm_test_connector_hdmi_init_scrambler_missing_cb,
 			 drm_connector_hdmi_init_scrambler_missing_cb_gen_params),
+	KUNIT_CASE_PARAM(drm_test_connector_hdmi_init_frl_valid,
+			 drm_connector_hdmi_init_frl_valid_gen_params),
+	KUNIT_CASE(drm_test_connector_hdmi_init_frl_unsupported),
+	KUNIT_CASE_PARAM(drm_test_connector_hdmi_init_frl_missing_callback,
+			 drm_connector_hdmi_init_frl_missing_callback_gen_params),
+	KUNIT_CASE(drm_test_connector_hdmi_init_frl_limits_override),
+	KUNIT_CASE_PARAM(drm_test_connector_hdmi_init_frl_limits_invalid,
+			 drm_connector_hdmi_init_frl_limits_invalid_gen_params),
+	KUNIT_CASE(drm_test_connector_hdmi_init_frl_ffe_level_valid),
+	KUNIT_CASE(drm_test_connector_hdmi_init_frl_ffe_level_no_callback),
+	KUNIT_CASE(drm_test_connector_hdmi_init_frl_ffe_level_above_max),
+	KUNIT_CASE_PARAM(drm_test_connector_hdmi_init_frl_pre_hdmi21,
+			 drm_connector_hdmi_init_frl_pre_hdmi21_gen_params),
 	{ }
 };
 

-- 
2.56.0


