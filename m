Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64212606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MojlrcQc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=pu0J/w2e;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VzHGW7BH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zOwn2IXz1cQBFI+JvvKc4IJD2X2kDYGLvOfyR7obQC8=; b=MojlrcQcvy8kgE
	u6WgLgoWI/JnChpmDeLa8kfxT2naiP7oXwofAVCTMG0QwUAAP2JjTJmHET1/T+OHEmC2GtKuI/3pI
	ivDYmbG9k4BG1vNZzwq70qavKOvwks/Jor6cVgAtbmZANqU57OW9ebN4H7WLyKSroV+YtnD67DgEQ
	RQwtLFBiUOEt06eF+rMUT0QbGuB5MDlqzWA1XH3RLqXW7x1R//phZ4RUAGteC9fnpsBjSrvoaefd7
	e0BRXOmMhbE4wnlVdaVC2oJbq1PK8bk9cUSWdGt6BNLPzU2vbo2iHI+ZH0M4x+/XdJU0nCcnbUxYu
	XMaqEZ7mvAwHH2CrRK6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcz-0000000DIxh-150s;
	Wed, 23 Dec 2026 12:39:33 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcM-0000000DIMs-0uyV;
	Wed, 23 Dec 2026 12:38:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=zOwn2IXz1cQBFI+JvvKc4IJD2X2kDYGLvOfyR7obQC8=; b=pu0J/w2eJm0A1oeLSxLV/GueiW
	Hm/cfoG6AamiaI/AxTLO1QX44b8LXRn4cKszaJ/q/nhQs/7GSyK6Th7eYF6U6KWA/9KvvanHLmWmJ
	RtXBjXL3RW/l7ijoSuUuJyLXtYHFfuGBvo3+QzBSbPIjFBcqR1nSHMjjt8IDITvHEavjtKCAqMyzU
	fiAjS5e8q/YEWMsWhl6xCwbC8cIAR53HPlBXoju/vUPeOjgI6K5nG0DjiIaCrB1fVuD32v2rT17/B
	ROLJFK4/gyUxHxQ46uvpa7d6kNVN2o+TO5pNcE3GIt4dn4jA9YCVLAmEMmuCQBVhA62bWKRgGU+xP
	492ZwAtw==;
Received: from bali.collaboradmins.com ([148.251.105.195])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcH-00000008Fn7-2vCm;
	Wed, 23 Dec 2026 12:38:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029523;
	bh=AAylQJoH9tDtoz7C/4oBD8p7lq92erfU+KsgmQfDA6g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VzHGW7BHX7Y9y3OmU9h1gAeKbg1LVrDKJMpE+9Sd+R3XFgRRmEW7Ktza7oBcTaiyZ
	 kirQ52JUy02yrpXnl21VwoKOeLyIsN7cOoimkEHtrCOAVxJhHRPVKWuH9M3NytRqBb
	 CkHw0Mqr1bJ6fzkeDJ/s0JhKULesfkp6Uzv0Gz5h7w6PszHQleomMk6XC3DBfB6XO2
	 57tm7OcnvOSp8T7/3/PjghdzcDO3jjm2rxyuYzipP7U6ZCeutcQ+0mssOtf5wU4e3u
	 cRtgg4+JrnPTQbxbGcGxj/vZ8b5pKUjyRWKKQeU3o2GCJHpPlznRHNtWkGEptDCm3C
	 op6GOEa7ck6Kw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id CCA0717E05BD;
	Wed, 23 Dec 2026 13:38:42 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:29 +0200
Subject: [PATCH 01/27] video/hdmi: Add HDMI 2.1+ FRL constants and helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-1-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_123849_854386_D25D41FD 
X-CRM114-Status: GOOD (  19.76  )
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

Define the HDMI 2.1 and 2.2 FRL lane rate, lane count and TxFFE level
limits, along with helpers returning the max lane rate and count for a
given HDMI version.

Since the spec only permits a fixed set of rate/lane pairs (3G x3,
6G x3, and 6/8/10/12/16/20/24G x4), add a table enumerating them and
the following helpers built on top of it:

- hdmi_is_valid_frl_config() to validate a rate/lane pair
- hdmi_frl_config_from_bandwidth() to decompose a total bandwidth into
  its rate/lane pair
- hdmi_frl_bandwidth_range_from_clock() to find the minimum and maximum
  FRL bandwidth able to carry a mode within the source/sink limits

The latter estimates the required bandwidth as the TMDS character rate
multiplied by 24 bits and the 16b/18b encoding overhead.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 140 +++++++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/hdmi.h |  54 ++++++++++++++++++++
 2 files changed, 194 insertions(+)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 7eeadac2de69..55036b6870eb 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -32,6 +32,146 @@
 
 #define hdmi_log(fmt, ...) dev_printk(level, dev, fmt, ##__VA_ARGS__)
 
+/*
+ * Valid HDMI 2.1+ FRL configurations, ordered by increasing total bandwidth
+ * (rate_per_lane * lanes).  hdmi_frl_bandwidth_range_from_clock() relies on
+ * this ordering.
+ */
+static const struct hdmi_frl_config {
+	u8 rate_per_lane;
+	u8 lanes;
+} hdmi_frl_configs[] = {
+	{  3, 3 },
+	{  6, 3 },
+	{  6, 4 },
+	{  8, 4 },
+	{ 10, 4 },
+	{ 12, 4 },
+	{ 16, 4 },
+	{ 20, 4 },
+	{ 24, 4 },
+};
+
+/**
+ * hdmi_is_valid_frl_config() - Check if the FRL lane rate/count combination
+ *                              is valid per the HDMI 2.1+ spec
+ * @rate_per_lane: Per-lane rate, in Gbps
+ * @lanes: Number of FRL lanes
+ *
+ * Returns: true if the rate_per_lane/lanes pair is a valid HDMI 2.1+ FRL
+ * configuration, false otherwise.
+ */
+bool hdmi_is_valid_frl_config(u8 rate_per_lane, u8 lanes)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hdmi_frl_configs); i++) {
+		if (hdmi_frl_configs[i].rate_per_lane == rate_per_lane &&
+		    hdmi_frl_configs[i].lanes == lanes)
+			return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL(hdmi_is_valid_frl_config);
+
+/**
+ * hdmi_frl_config_from_bandwidth() - Decompose an FRL total bandwidth into
+ *                                    its per-lane rate/lane-count components
+ * @frl_gbps: Total FRL bandwidth, in Gbps (rate_per_lane * lanes)
+ * @rate_per_lane: Per-lane rate, in Gbps (output)
+ * @lanes: Number of FRL lanes (output)
+ *
+ * Reverses the rate_per_lane*lanes computation for one of the valid HDMI 2.1+
+ * FRL configurations. Since only a few rate_per_lane/lanes combinations are
+ * valid per the HDMI 2.1+ spec, and their products are pairwise distinct,
+ * @frl_gbps unambiguously identifies the source pair.
+ *
+ * Returns: 0 on success, or -EINVAL if @frl_gbps does not correspond to
+ * a valid HDMI 2.1+ FRL configuration.
+ */
+int hdmi_frl_config_from_bandwidth(unsigned int frl_gbps,
+				   u8 *rate_per_lane, u8 *lanes)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hdmi_frl_configs); i++) {
+		const struct hdmi_frl_config *cfg = &hdmi_frl_configs[i];
+
+		if (frl_gbps == cfg->rate_per_lane * cfg->lanes) {
+			*rate_per_lane = cfg->rate_per_lane;
+			*lanes = cfg->lanes;
+			return 0;
+		}
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL(hdmi_frl_config_from_bandwidth);
+
+/**
+ * hdmi_frl_bandwidth_range_from_clock() - Find the range of FRL bandwidths
+ *                                         that can carry a mode
+ * @clock: TMDS character rate equivalent of the mode, in Hz
+ * @source_max_gbps: Maximum FRL bandwidth the source can drive, in Gbps
+ * @sink_max_gbps: Maximum FRL bandwidth the sink can accept, in Gbps
+ * @min_gbps: Minimum sufficient FRL bandwidth, in Gbps (output)
+ * @max_gbps: Maximum usable FRL bandwidth, in Gbps (output)
+ *
+ * Computes the FRL bandwidth required to carry a mode with the given TMDS
+ * character rate, assuming 24 bits per character, expanded by the 16b/18b
+ * encoding:
+ *
+ *   rate (bps) = clock (Hz) * 24 (bits) * 18 / 16
+ *
+ * and returns the range of valid HDMI 2.1+ FRL configurations that can carry
+ * it within the source and sink capability window.
+ *
+ * @min_gbps is the lowest configuration sufficient for the mode; @max_gbps
+ * is the highest configuration permitted by the capabilities, independent of
+ * the mode. Both are valid FRL total bandwidths, and @min_gbps <= @max_gbps.
+ *
+ * Note this is only an estimate: blanking is accounted for at the full
+ * active-video cost, while any FRL link layer overhead beyond the 16b/18b
+ * encoding is ignored.
+ *
+ * Returns: 0 on success, or -EINVAL if the capability window is empty or no
+ * valid FRL configuration can carry the mode within it.
+ */
+int hdmi_frl_bandwidth_range_from_clock(unsigned long long clock,
+					unsigned int source_max_gbps,
+					unsigned int sink_max_gbps,
+					unsigned int *min_gbps,
+					unsigned int *max_gbps)
+{
+	unsigned long long mode_frl_bps = clock * (24 * 18 / 16);
+	unsigned int cap_max_gbps = min(source_max_gbps, sink_max_gbps);
+	unsigned int found_min = 0, found_max = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hdmi_frl_configs); i++) {
+		unsigned int gbps = hdmi_frl_configs[i].rate_per_lane *
+				    hdmi_frl_configs[i].lanes;
+
+		if (gbps > cap_max_gbps)
+			break;
+
+		found_max = gbps;
+
+		if (!found_min && mode_frl_bps <= gbps * 1000000000ULL)
+			found_min = gbps;
+	}
+
+	if (!found_min)
+		return -EINVAL;
+
+	*min_gbps = found_min;
+	*max_gbps = found_max;
+
+	return 0;
+}
+EXPORT_SYMBOL(hdmi_frl_bandwidth_range_from_clock);
+
 static u8 hdmi_infoframe_checksum(const u8 *ptr, size_t size)
 {
 	u8 csum = 0;
diff --git a/include/linux/hdmi.h b/include/linux/hdmi.h
index 7d96821b486d..8952d214c7a6 100644
--- a/include/linux/hdmi.h
+++ b/include/linux/hdmi.h
@@ -68,6 +68,60 @@ enum hdmi_infoframe_type {
 #define HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ    340000000
 #define HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ    600000000
 
+/* HDMI spec min/max FRL lane rates, in Gbps */
+#define HDMI_2_1_FRL_LANE_RATE_MIN_GBPS		  3
+#define HDMI_2_1_FRL_LANE_RATE_MAX_GBPS		 12
+#define HDMI_2_2_FRL_LANE_RATE_MAX_GBPS		 24
+/* HDMI spec min/max FRL lane counts */
+#define HDMI_2_1_FRL_LANE_COUNT_MIN		  3
+#define HDMI_2_1_FRL_LANE_COUNT_MAX		  4
+/* HDMI spec min/max TxFFE level */
+#define HDMI_2_1_FRL_FFE_LEVEL_MIN		  0
+#define HDMI_2_1_FRL_FFE_LEVEL_MAX		  3
+
+/**
+ * hdmi_frl_get_max_lane_rate_gbps() - Get the maximum FRL per-lane rate
+ *                                     for a given HDMI version
+ * @ver: HDMI specification version
+ *
+ * Return: Maximum FRL lane rate in Gbps for @ver, or 0 if @ver does not
+ * support FRL (i.e. is older than HDMI_VERSION_2_1).
+ */
+static inline u8 hdmi_frl_get_max_lane_rate_gbps(enum hdmi_version ver)
+{
+	if (ver >= HDMI_VERSION_2_2)
+		return HDMI_2_2_FRL_LANE_RATE_MAX_GBPS;
+	else if (ver == HDMI_VERSION_2_1)
+		return HDMI_2_1_FRL_LANE_RATE_MAX_GBPS;
+
+	return 0;
+}
+
+/**
+ * hdmi_frl_get_max_lane_count() - Get the maximum number of FRL lanes for
+ *                                 a given HDMI version
+ * @ver: HDMI specification version (enum hdmi_version)
+ *
+ * Return: Maximum FRL lane count for @ver, or 0 if @ver does not support
+ * FRL (i.e. is older than HDMI_VERSION_2_1).
+ */
+static inline u8 hdmi_frl_get_max_lane_count(enum hdmi_version ver)
+{
+	if (ver >= HDMI_VERSION_2_1)
+		return HDMI_2_1_FRL_LANE_COUNT_MAX;
+
+	return 0;
+}
+
+bool hdmi_is_valid_frl_config(u8 rate_per_lane, u8 lanes);
+int hdmi_frl_config_from_bandwidth(unsigned int frl_gbps,
+				   u8 *rate_per_lane, u8 *lanes);
+int hdmi_frl_bandwidth_range_from_clock(unsigned long long clock,
+					unsigned int source_max_gbps,
+					unsigned int sink_max_gbps,
+					unsigned int *min_gbps,
+					unsigned int *max_gbps);
+
 #define HDMI_IEEE_OUI 0x000c03
 #define HDMI_FORUM_IEEE_OUI 0xc45dd8
 #define HDMI_INFOFRAME_HEADER_SIZE  4

-- 
2.56.0


