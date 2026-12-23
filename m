Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BEF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B2SV4gs1;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HDE3vYP4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Nz0bXOG1i6Pzgj0fXxWKoFJpj2XUGVIt+UIjrEXmHI=; b=B2SV4gs1Lu6Vg1
	bBOx8rf9wDbOrE9M6Hl+wnxkg2LPMqCAPKjcVn0ftDpPJEb2gOBcqL6a13JnR4FlnRRlpj1BY92Xg
	qhLmfbfdxLih11T+lSTnGAQNEFEjOtrYOgcl6cuHoaKckOT8/DkxSAAaf+dXv1eVIfjKixrMbiWDI
	TxPajjXSt9HO5gquuLsOe7t1ZHHrIHF2QGDEaBmh7C7kGiTkt8GSq2EM7aSfjO4ltf3bIUWMuiqAA
	HJn+xldAZmYgOZb1ZFxjIxr1oDjwbJUnezFLrRZzONaOrDdppwF+NF+jEXTgHtGgfN1Kky2jXqK1d
	7EwqhrTmo0R1HwF54ezQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdB-0000000DJ8X-0EGH;
	Wed, 23 Dec 2026 12:39:45 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcM-0000000DIMW-2Avq;
	Wed, 23 Dec 2026 12:38:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029531;
	bh=ic0ZlqBFgYHVWAywpsMfxs6bN5YQaEwte8E0G6JQ4+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=HDE3vYP498eNGOrjj9vey56rXO5w8dP4sJ7NlS9Ndn9Cnzdj4zdDQN/tmAQBlDhmZ
	 lkipKnGCxfwWEY9Y0LOICMEibmmaabLv7OS3zNgQHXVGszb0RIZxi0OpnYXpGqvf2N
	 n2bbvFzC6+nhPopsvW9eH16TSQeeY3pbrN6NLJJFnHrkaEAiVXUyBBF5uBqYPg0cre
	 Ipo66dV7XGxBMythIqqALe3gIaYWZUB7wIIWFKv2u7rKKPRVodwnfAAmH1RqocP/ob
	 Yjx8hcAYcVTrvdGzl/g9/iLkxpZ+6bVNK6IjwE2lcuqgokTQtzbI7OMUgNHV62RcDQ
	 MOghP64las0kA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 008D117E3C93;
	Wed, 23 Dec 2026 13:38:51 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:40 +0200
Subject: [PATCH 12/27] drm/display: bridge-connector: Wire up FRL rate
 validation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-12-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_043854_721144_CF9DCA7D 
X-CRM114-Status: GOOD (  14.83  )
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

Similarly to .hdmi_tmds_char_rate_valid(), add an optional
.hdmi_frl_rate_valid() hook to struct drm_bridge_funcs, and implement
the .frl_rate_valid() connector callback in the bridge connector by
forwarding the call to the HDMI bridge.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 23 ++++++++++++++++++++++
 include/drm/drm_bridge.h                       | 27 ++++++++++++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index 1caa6d16845c..1421a254a136 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -450,6 +450,28 @@ drm_bridge_connector_tmds_char_rate_valid(const struct drm_connector *connector,
 		return MODE_OK;
 }
 
+static enum drm_mode_status
+drm_bridge_connector_frl_rate_valid(const struct drm_connector *connector,
+				    const struct drm_display_mode *mode,
+				    unsigned int min_frl_gbps,
+				    unsigned int max_frl_gbps,
+				    unsigned int *pref_frl_gbps)
+{
+	struct drm_bridge_connector *bridge_connector =
+		to_drm_bridge_connector(connector);
+	struct drm_bridge *bridge;
+
+	bridge = bridge_connector->bridge_hdmi;
+	if (!bridge)
+		return MODE_ERROR;
+
+	if (bridge->funcs->hdmi_frl_rate_valid)
+		return bridge->funcs->hdmi_frl_rate_valid(bridge, mode, min_frl_gbps,
+							  max_frl_gbps, pref_frl_gbps);
+	else
+		return MODE_OK;
+}
+
 static int drm_bridge_connector_clear_avi_infoframe(struct drm_connector *connector)
 {
 	struct drm_bridge_connector *bridge_connector =
@@ -696,6 +718,7 @@ static const struct drm_connector_hdmi_funcs drm_bridge_connector_hdmi_funcs = {
 	.supported_formats = BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
 	.max_bpc = 8,
 	.tmds_char_rate_valid = drm_bridge_connector_tmds_char_rate_valid,
+	.frl_rate_valid = drm_bridge_connector_frl_rate_valid,
 	.read_edid = drm_bridge_connector_read_edid,
 	.avi = {
 		.clear_infoframe = drm_bridge_connector_clear_avi_infoframe,
diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index 4cd4d61843a7..915f2cc1f566 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -688,6 +688,33 @@ struct drm_bridge_funcs {
 	 */
 	int (*hdmi_frl_fallback_tmds)(struct drm_bridge *bridge);
 
+	/**
+	 * @hdmi_frl_rate_valid:
+	 *
+	 * Check whether a particular mode is supported by the driver within
+	 * the inclusive [@min_frl_gbps, @max_frl_gbps] FRL rate range.
+	 *
+	 * The driver may optionally write a preferred rate into @pref_frl_gbps,
+	 * see &drm_connector_hdmi_funcs.frl_rate_valid for how it gets handled
+	 * by the core.
+	 *
+	 * This callback is optional and should only be implemented by the
+	 * bridges that take part in the HDMI connector implementation.
+	 * Bridges that implement it shall set the DRM_BRIDGE_OP_HDMI flag in
+	 * their &drm_bridge->ops.
+	 *
+	 * Returns:
+	 *
+	 * Either &drm_mode_status.MODE_OK or one of the failure reasons
+	 * in &enum drm_mode_status.
+	 */
+	enum drm_mode_status
+	(*hdmi_frl_rate_valid)(const struct drm_bridge *bridge,
+			       const struct drm_display_mode *mode,
+			       unsigned int min_frl_gbps,
+			       unsigned int max_frl_gbps,
+			       unsigned int *pref_frl_gbps);
+
 	/**
 	 * @hdmi_clear_avi_infoframe:
 	 *

-- 
2.56.0


