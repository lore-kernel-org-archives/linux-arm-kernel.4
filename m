Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03349606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yteV3+E8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=nfE3vG8C;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GecHe1Dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FJjcg46UpmGyOPq85eskkL+jFLsaMiHwc/7yeohfAhY=; b=yteV3+E87msoqy
	dEcSmbZnkOt3SZBYeEf2QiZJWdECWIzVVx6JsScK+vYjXJhoBjuIB5xd/GG0HZx5rfWTrfwSpKDdU
	oz4j7ayQDx5pbJY5VhHXwiYS8pbQcgCKZfjsjDQQGvzpXDAyxISflWa02zkegqcugu5IYmu/EWWLr
	JI06ft+gNhm/2ZADOg20SSyUZR9qCivqhNd/HE02r29f4P/kWfvLUJjeRQXlBr07/VEvMx1Dub8hV
	ReLa37Cs35wJpUyTqSWYPkS7P0MTjakE4+5OgBwI6IPf46SMwlyeRJDZeTqLlcqsFUqPIFqZucDfd
	n9EIfaV+EZDjMOzGuhgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLdA-0000000DJ88-3IK0;
	Wed, 23 Dec 2026 12:39:44 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcN-0000000DIOb-3lwx;
	Wed, 23 Dec 2026 12:38:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=FJjcg46UpmGyOPq85eskkL+jFLsaMiHwc/7yeohfAhY=; b=nfE3vG8CtPGIoTQjjBeDM/ODif
	xCsSFM5b85fZcOOXxOhl3FvqwP+MfzaNVp6HGSBrpI9SZfEuLp4ZfvnULOQ8A3MGwBUs+trmB/MGZ
	ujzMxerkKZnfwPKKA30X6r7m38dr6mNrzjgNjflkmsS5PUV0ta6RCLRg60mhw8MCkyg5RQN9comN7
	zTPb0YxlAtHFhY3m8dsu4pQqCzI1DQ+BiRuBXflKubAJpfbMkIx4uxxWjvx/AyrAL3sJR+0142+NN
	YaObrsCuaHGFqDd9UdaK+QT1Gjzr8ZHq9LRfaxoMROrB38uyYo6p5CM6PuKtnCT8lDhxYN0+ZP+U2
	HvLI0gWQ==;
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcI-00000008FqD-3q68;
	Wed, 23 Dec 2026 12:38:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029529;
	bh=AeCmfC7cGW4tHsL428CgiCfFXSorckwXnYLlljMgeQU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GecHe1Drj92W1woKlLpe6sXooTrcrnUWk6/sfXiJK2Lk8tte685p9W+7lH78+vMg4
	 v97p4vSYsstQ3i8fNiERgspcpuI+6rGqeF1yr0g7SxNDrNfK8KprJmROxVVdTB2OTn
	 HxD7CBB8xnaX4lDEvrwWHZjkR7aBE0VY/rvDMssKdhB4Crti5A+gnELGiQrzTRQTsH
	 DhLANcw2MMesNHU0QOXxtc9CYAeejYlx++mn2FcrPnTWM9JqFTTW5EjoCacoYQiLHA
	 3ul5I3o4HRvZNfQwFCRz7W6UNK04Ok9cQskLgHPQ58GdM6KQFIE/V20KMUYAudwXPa
	 qkyb/cm+JiqjA==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7E09F17E3C8C;
	Wed, 23 Dec 2026 13:38:49 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:38 +0200
Subject: [PATCH 10/27] drm/bridge: Add bridge ops for source-side HDMI 2.1
 FRL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-10-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123850_995059_C9E5D216 
X-CRM114-Status: GOOD (  14.04  )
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

Allow HDMI bridges advertising HDMI 2.1 to support Fixed Rate Link (FRL)
by introducing the max_frl_{rate_per_lane,lanes} capability fields and
the following callbacks, covering the source-side programming only, as
the sink-side SCDC handshake is handled by the HDMI connector helpers:

- hdmi_frl_configure() to switch the PHY to a given FRL rate and lane
  count, when starting the link training and on each rate fallback
- hdmi_frl_set_ltp() to apply the per-lane Link Training Patterns
  requested by the sink
- hdmi_frl_tx_{start,stop}() to resume and quiesce the video
  transmission around the link training
- hdmi_frl_fallback_tmds() to switch the link to TMDS mode when FRL is
  not required or the link training failed

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/drm_bridge.h | 108 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/include/drm/drm_bridge.h b/include/drm/drm_bridge.h
index a22a0bdf3251..4cd4d61843a7 100644
--- a/include/drm/drm_bridge.h
+++ b/include/drm/drm_bridge.h
@@ -596,6 +596,98 @@ struct drm_bridge_funcs {
 	 */
 	int (*hdmi_scrambler_disable)(struct drm_bridge *bridge);
 
+	/**
+	 * @hdmi_frl_configure:
+	 *
+	 * Configure the bridge / source PHY for the given HDMI 2.1 Fixed
+	 * Rate Link (FRL) operating point, i.e. the per-lane rate in Gbps
+	 * and the number of lanes (3 or 4).
+	 *
+	 * Called by the FRL helpers when starting the link training and on
+	 * every rate fallback requested by the sink.
+	 *
+	 * Note that all the FRL callbacks are invoked from the FRL link
+	 * training work item, asynchronously to the atomic enable/disable
+	 * paths, hence implementations must serialize against those.
+	 *
+	 * Mandatory for bridges that set the DRM_BRIDGE_OP_HDMI flag in their
+	 * &drm_bridge->ops and advertise HDMI_VERSION_2_1 or later via
+	 * &drm_bridge->supported_hdmi_ver; unused otherwise.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_configure)(struct drm_bridge *bridge,
+				  u8 rate_per_lane, u8 lanes);
+
+	/**
+	 * @hdmi_frl_set_ltp:
+	 *
+	 * Apply the per-lane Link Training Pattern (LTP) requested by the sink.
+	 *
+	 * The four arguments are the raw request values read from SCDC, with
+	 * @ln3 only being meaningful in 4-lane mode. The bridge is expected to
+	 * translate them into the IP-specific lane training register format
+	 * and write them to hardware.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_set_ltp)(struct drm_bridge *bridge,
+				u8 ln0, u8 ln1, u8 ln2, u8 ln3);
+
+	/**
+	 * @hdmi_frl_tx_start:
+	 *
+	 * Resume the video pipeline once the sink signals FRL_START, i.e.
+	 * when FRL link training completes in LTS:P.
+	 *
+	 * Implementations are expected to unmute AV and start the control
+	 * packets transmission.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_tx_start)(struct drm_bridge *bridge);
+
+	/**
+	 * @hdmi_frl_tx_stop:
+	 *
+	 * Quiesce the bridge video pipeline during FRL link training.
+	 *
+	 * Implementations are expected to mute AV and stop the control
+	 * packets transmission.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_tx_stop)(struct drm_bridge *bridge);
+
+	/**
+	 * @hdmi_frl_fallback_tmds:
+	 *
+	 * Fall back the link operation mode to TMDS when FRL is not supported
+	 * by the sink, not required for the current mode, or when FRL link
+	 * training has failed.
+	 *
+	 * Implementations are expected to program the PHY for the TMDS
+	 * character rate of the current mode and leave the link ready to
+	 * transmit video. This callback may be invoked when TMDS operation
+	 * is already active and must be idempotent.
+	 *
+	 * Mandatory under the same conditions as @hdmi_frl_configure.
+	 *
+	 * Returns:
+	 * 0 on success, a negative error code otherwise.
+	 */
+	int (*hdmi_frl_fallback_tmds)(struct drm_bridge *bridge);
+
 	/**
 	 * @hdmi_clear_avi_infoframe:
 	 *
@@ -1139,6 +1231,22 @@ struct drm_bridge {
 	 */
 	unsigned long long max_tmds_char_rate;
 
+	/**
+	 * @max_frl_rate_per_lane: Maximum FRL rate per lane, in Gbps, the
+	 * HDMI bridge supports. A value of 0 means the core should use the
+	 * default limit implied by @supported_hdmi_ver. This is only relevant
+	 * if @DRM_BRIDGE_OP_HDMI is set.
+	 */
+	u8 max_frl_rate_per_lane;
+
+	/**
+	 * @max_frl_lanes: Maximum FRL lane count the HDMI bridge supports.
+	 * A value of 0 means the core should use the default limit implied
+	 * by @supported_hdmi_ver. This is only relevant if @DRM_BRIDGE_OP_HDMI
+	 * is set.
+	 */
+	u8 max_frl_lanes;
+
 	/**
 	 * @max_bpc: Maximum bits per char the HDMI bridge supports. Allowed
 	 * values are 8, 10 and 12. This is only relevant if

-- 
2.56.0


