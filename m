Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01A2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BI7C5jWS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=kHQO1K60;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eR4/wjsx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XP5OW6WmdSD0LqhuDjVgrx09zc+cc7/gaTS0emozpbM=; b=BI7C5jWSGb49sP
	9zbz8hQD9XHDFOFnLDC/VfRJmpme9FQ5VujOWZBvWUpU8+uQBTohj/eMysEjt8tqXYURSLErecUVy
	ikiZEDQnOFZ6Smc6TQNbmj+/8/y6wue8r1o/jh4OwzOr1UG54IWnziq0h2kUwQugacqk/DhrbOBiT
	iNJUZjApmWvEZoS8Wm9yAan8zjMkrDIDEWeHqeilfBRj7OR51k+SyfNqQlQMON9Ji4GpI23iCB5W1
	IIz8910Pgtjiv/lW7X/lWGgEX6kIQp/PcTHJawp2WV/hrLz6okyLadfj7LgIrt+tN3QYr1aTk9lzH
	XmHh7Q2RoCShELlnCvlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdN-0000000DJbf-2VKp;
	Wed, 23 Dec 2026 12:39:57 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcS-0000000DISM-2Igt;
	Wed, 23 Dec 2026 12:39:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=XP5OW6WmdSD0LqhuDjVgrx09zc+cc7/gaTS0emozpbM=; b=kHQO1K60Sl58T8q4EduGhRQReM
	RZJ6bS3UO3ueZT3pl4LpBgE+ydoqE+cf1dw3l51bDq0HEkhqiORVQI1jAXygTxpSppeo/8az2Fktk
	3S9+6umgh000Qv3hYk3x4K0AZaqGAx9GpSLa3tky8ZbqWlpvBPf/n9Qc2UtHt0snI4YD9M2USlfSW
	GgXDv5SPEafrEH27rP9qjrhCr5wljTqdGVJN12ABzaiN11KAsC0du1ItDhsIELtPRFbKw8Dk1Uy5Q
	rHZuXmsFj9XcIezvz6LViOTOb17WZO0WAOWoh3dBjmzAFs4bj3i/t3oFykcKHQzgcGczMKrfsokT+
	D/D317KA==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcO-00000008Frv-3BoK;
	Wed, 23 Dec 2026 12:38:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029535;
	bh=2EnoXlbgx/j4XoPgHDMYg5W5XGfHWLxGZPqqBQRriTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eR4/wjsx/ckgmTRmpHsWOWrB0pF5t4ERd5g4SttuXKjVxXVXHivpLsrITETzASKYg
	 gHYNn14D7byd/MF+nEp8gN+C/bULy6bLPAaIazntMRTF6rWchogPY+NzB3sYOYhaRW
	 GuA71t34cy+K/ytJEZUy9dyVDEIWIzPiQa+E9ox3zc6aJWysQC2M6hrizFZvreCn8y
	 +gCRgYHg/QZJ01hT1Upz8d73m3QW9JLkGW9Z+OKvS5aW7+xVv08Q9bTvmV4zXT17po
	 fLJ9n2Qgks1P5Q/YGLgwxIvQJBDOHae+AKGz9rc0FwQ/w3xDJotqTLjsaKERLoiCt6
	 h9kn8NIFU+S+w==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6B82717E3CBF;
	Wed, 23 Dec 2026 13:38:55 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:46 +0200
Subject: [PATCH 18/27] drm/connector: Add optional HDMI 2.1 TxFFE level
 control
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-18-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123856_916613_7C97C99A 
X-CRM114-Status: GOOD (  13.90  )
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

Provide infrastructure to support TxFFE (Transmitter Feed-Forward
Equalization) level control during HDMI 2.1 FRL link training.

Add the supported_ffe_level field to struct drm_connector_hdmi_funcs,
indicating the maximum TxFFE level supported by the source for all FRL
rates (0..3, per HDMI 2.1 spec), along with the optional
frl_set_ffe_level() callback to be invoked by the FRL link training
helper when the sink requests a TxFFE level increase.

The callback is mandatory when supported_ffe_level is non-zero, which
in turn is only allowed for HDMI 2.1+ capable connectors.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_connector.c | 12 ++++++++++--
 include/drm/drm_connector.h     | 29 +++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index a853cbeeb015..887d68b6696e 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -614,18 +614,26 @@ int drmm_connector_hdmi_init(struct drm_device *dev,
 	     !hdmi_funcs->frl_set_ltp ||
 	     !hdmi_funcs->frl_tx_start ||
 	     !hdmi_funcs->frl_tx_stop ||
-	     !hdmi_funcs->frl_fallback_tmds)) {
+	     !hdmi_funcs->frl_fallback_tmds ||
+	     (!hdmi_funcs->frl_set_ffe_level && hdmi_funcs->supported_ffe_level))) {
 		drm_err(dev, "FRL callbacks missing for HDMI 2.1+\n");
 		return -EINVAL;
 	}
 
 	if (hdmi_funcs->supported_hdmi_ver < HDMI_VERSION_2_1 &&
 	    (hdmi_funcs->supported_frl_rate_per_lane ||
-	     hdmi_funcs->supported_frl_lanes)) {
+	     hdmi_funcs->supported_frl_lanes ||
+	     hdmi_funcs->supported_ffe_level)) {
 		drm_err(dev, "FRL limits not allowed for HDMI < 2.1\n");
 		return -EINVAL;
 	}
 
+	if (hdmi_funcs->supported_ffe_level > HDMI_2_1_FRL_FFE_LEVEL_MAX) {
+		drm_err(dev, "FFE level exceeds %u spec limit\n",
+			HDMI_2_1_FRL_FFE_LEVEL_MAX);
+		return -EINVAL;
+	}
+
 	if (!(connector_type == DRM_MODE_CONNECTOR_HDMIA ||
 	      connector_type == DRM_MODE_CONNECTOR_HDMIB))
 		return -EINVAL;
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index f19bae9701e3..1b0df6b3a8b0 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -1551,6 +1551,17 @@ struct drm_connector_hdmi_funcs {
 	 */
 	u8 supported_frl_lanes;
 
+	/**
+	 * @supported_ffe_level: Maximum TxFFE (Transmitter Feed-Forward
+	 * Equalization) level supported by the source, applied to all FRL
+	 * rates.
+	 *
+	 * Valid range is 0..3, as defined by the HDMI 2.1 specification. A
+	 * non-zero value requires @frl_set_ffe_level and is only allowed for
+	 * HDMI 2.1+ sources.
+	 */
+	u8 supported_ffe_level;
+
 	/**
 	 * @supported_formats:
 	 *
@@ -1734,6 +1745,24 @@ struct drm_connector_hdmi_funcs {
 	 */
 	int (*frl_fallback_tmds)(struct drm_connector *connector);
 
+	/**
+	 * @frl_set_ffe_level:
+	 *
+	 * Callback invoked by the FRL link training helper to set the TxFFE
+	 * (Transmitter Feed-Forward Equalization) level. The level is reset
+	 * to 0 whenever training starts at a given FRL rate, then raised one
+	 * step at a time, up to @supported_ffe_level, each time the sink
+	 * requests a TxFFE level increase during LTS:3.
+	 *
+	 * This is mandatory if @supported_ffe_level is non-zero, and ignored
+	 * otherwise. In the latter case, any TxFFE level update request from
+	 * the sink makes the helper fall back to LTS:L (legacy TMDS).
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*frl_set_ffe_level)(struct drm_connector *connector, u8 ffe_level);
+
 	/**
 	 * @avi:
 	 *

-- 
2.56.0


