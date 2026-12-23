Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A19606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k+OyFPJb;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=b2Hjup2e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tO1vZPU6M/zIAbK94ukwdz0bMeL+f+Isi6r9eoza5bA=; b=k+OyFPJbzHH5Gf
	VSfYBvY4kzDMPBFXQDwt3QZLTo+Udw65T4UlgFsfchi9yyhpUmmfOW9QlxtCvJj5VP68HR7irqBta
	j7ECzLvSai8RL06eoTaZgHhfhDs/4W33XXdhx8Vzrc0eBJmkHd7zLSXgQ1JKE86fpXNoKfrvuQAMF
	NjR7Nb9+mzV4iusk8N1WBBJHrNMmENkF69DXZXC2SOfWKmvyj9C7pjBXIsRfHUUwMGIQeI6gTvG63
	bv5EP5oxbiSwEnv9WSHQomrxjIbrrUaCfm0zG/tmFpblF+j/zBODLsLj6syM69t0Wp5n0vNLjH+n+
	2D2AoBZe/PpL1a2lF63w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcH-0000000DIIy-3kgC;
	Wed, 23 Dec 2026 12:38:49 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLcE-0000000DIHS-4A4S;
	Wed, 23 Dec 2026 12:38:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1798029524;
	bh=UPv9E6g1VZAcI4h+/c9N6Lh+9zbSJxyd/XsSTeRkwCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=b2Hjup2eu9Y/8hvZRzE0bZExrOFKXReS0SJ5RJ4KH5Y/wFDmQGonFDslMRuNMWn4A
	 En3NisTv0R2iUiihx3DeoEsCTok7ZMJvnuuVWidjDSaYirC0PpzLzvD627fanhOD2d
	 7q6juUgaKOMyy925t24+SUj1gM0kmOu4F2SLSQI7EjQoVRSv4S6NhUaNTVimJ9+7LQ
	 tS8XnT2ouk1iakP1vTHIgs/P3SVR5SyCDX02Sq+otxQA06aZHQ2Y22uq39wanNC2LO
	 188qKZYWuTWgD9QkNlBMgXJ7PYLRTCyCIMvRA3MmJp4/YPGK0T0HqRCtJ8csz5lp1l
	 mIGXICykvQJ2w==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4EA6A17E0F9F;
	Wed, 23 Dec 2026 13:38:44 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:31 +0200
Subject: [PATCH 03/27] drm/display: scdc: Convert bit-field macros to use
 BIT() and GENMASK()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-3-ec4c74878c2e@collabora.com>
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
X-CRM114-CacheID: sfid-20261223_043847_234352_44368A74 
X-CRM114-Status: UNSURE (   8.62  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UPPERCASE_50_75,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the open-coded bit shifts and masks with the BIT() and GENMASK()
macros, and realign the definitions so that the values line up
consistently across the file.

While at it, drop SCDC_TMDS_BIT_CLOCK_RATIO_BY_10, which is defined as
(0 << 1) to denote a cleared bit.  BIT() cannot meaningfully express
this, and the symbol has no users in the tree.

No functional change intended.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 include/drm/display/drm_scdc.h | 118 +++++++++++++++++++++--------------------
 1 file changed, 60 insertions(+), 58 deletions(-)

diff --git a/include/drm/display/drm_scdc.h b/include/drm/display/drm_scdc.h
index 7f0b05b2f280..3532f2ee771d 100644
--- a/include/drm/display/drm_scdc.h
+++ b/include/drm/display/drm_scdc.h
@@ -24,84 +24,86 @@
 #ifndef DRM_SCDC_H
 #define DRM_SCDC_H
 
-#define SCDC_SINK_VERSION 0x01
+#include <linux/bits.h>
 
-#define SCDC_SOURCE_VERSION 0x02
+#define SCDC_SINK_VERSION			0x01
 
-#define SCDC_UPDATE_0 0x10
-#define  SCDC_RSED_UPDATE (1 << 6)
-#define  SCDC_FLT_UPDATE (1 << 5)
-#define  SCDC_READ_REQUEST_TEST (1 << 2)
-#define  SCDC_CED_UPDATE (1 << 1)
-#define  SCDC_STATUS_UPDATE (1 << 0)
+#define SCDC_SOURCE_VERSION			0x02
 
-#define SCDC_UPDATE_1 0x11
+#define SCDC_UPDATE_0				0x10
+#define  SCDC_RSED_UPDATE			BIT(6)
+#define  SCDC_FLT_UPDATE			BIT(5)
+#define  SCDC_READ_REQUEST_TEST			BIT(2)
+#define  SCDC_CED_UPDATE			BIT(1)
+#define  SCDC_STATUS_UPDATE			BIT(0)
 
-#define SCDC_TMDS_CONFIG 0x20
-#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_40 (1 << 1)
-#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_10 (0 << 1)
-#define  SCDC_SCRAMBLING_ENABLE (1 << 0)
+#define SCDC_UPDATE_1				0x11
 
-#define SCDC_SCRAMBLER_STATUS 0x21
-#define  SCDC_SCRAMBLING_STATUS (1 << 0)
+#define SCDC_TMDS_CONFIG			0x20
+#define  SCDC_TMDS_BIT_CLOCK_RATIO_BY_40	BIT(1)
+#define  SCDC_SCRAMBLING_ENABLE			BIT(0)
 
-#define SCDC_CONFIG_0 0x30
-#define  SCDC_READ_REQUEST_ENABLE (1 << 0)
+#define SCDC_SCRAMBLER_STATUS			0x21
+#define  SCDC_SCRAMBLING_STATUS			BIT(0)
 
-#define SCDC_CONFIG_1 0x31
-#define  SCDC_FRL_RATE   0x0f
-#define  SCDC_FFE_LEVELS 0xf0
+#define SCDC_CONFIG_0				0x30
+#define  SCDC_READ_REQUEST_ENABLE		BIT(0)
 
-#define SCDC_STATUS_FLAGS_0 0x40
-#define  SCDC_DSC_FAIL (1 << 7)
-#define  SCDC_FLT_READY (1 << 6)
-#define  SCDC_LN3_LOCK (1 << 4)
-#define  SCDC_CH2_LOCK (1 << 3)
-#define  SCDC_CH1_LOCK (1 << 2)
-#define  SCDC_CH0_LOCK (1 << 1)
-#define  SCDC_CH_LOCK_MASK (SCDC_LN3_LOCK | SCDC_CH2_LOCK | SCDC_CH1_LOCK | \
-			    SCDC_CH0_LOCK)
-#define  SCDC_CLOCK_DETECT (1 << 0)
+#define SCDC_CONFIG_1				0x31
+#define  SCDC_FRL_RATE				GENMASK(3, 0)
+#define  SCDC_FFE_LEVELS			GENMASK(7, 4)
 
-#define SCDC_STATUS_FLAGS_1 0x41
-#define  SCDC_LN_EVEN_TRAIN_PTRN 0x0f
-#define  SCDC_LN_ODD_TRAIN_PTRN 0xf0
-#define SCDC_STATUS_FLAGS_2 0x42
+#define SCDC_STATUS_FLAGS_0			0x40
+#define  SCDC_DSC_FAIL				BIT(7)
+#define  SCDC_FLT_READY				BIT(6)
+#define  SCDC_LN3_LOCK				BIT(4)
+#define  SCDC_CH2_LOCK				BIT(3)
+#define  SCDC_CH1_LOCK				BIT(2)
+#define  SCDC_CH0_LOCK				BIT(1)
+#define  SCDC_CH_LOCK_MASK			(SCDC_LN3_LOCK | SCDC_CH2_LOCK | \
+						 SCDC_CH1_LOCK | SCDC_CH0_LOCK)
+#define  SCDC_CLOCK_DETECT			BIT(0)
 
-#define SCDC_ERR_DET_0_L 0x50
-#define SCDC_ERR_DET_0_H 0x51
-#define SCDC_ERR_DET_1_L 0x52
-#define SCDC_ERR_DET_1_H 0x53
-#define SCDC_ERR_DET_2_L 0x54
-#define SCDC_ERR_DET_2_H 0x55
-#define  SCDC_CHANNEL_VALID (1 << 7)
+#define SCDC_STATUS_FLAGS_1			0x41
+#define  SCDC_LN_EVEN_TRAIN_PTRN		GENMASK(3, 0)
+#define  SCDC_LN_ODD_TRAIN_PTRN			GENMASK(7, 4)
 
-#define SCDC_ERR_DET_CHECKSUM 0x56
+#define SCDC_STATUS_FLAGS_2			0x42
 
-#define SCDC_ERR_DET_3_L 0x57
-#define SCDC_ERR_DET_3_H 0x58
+#define SCDC_ERR_DET_0_L			0x50
+#define SCDC_ERR_DET_0_H			0x51
+#define SCDC_ERR_DET_1_L			0x52
+#define SCDC_ERR_DET_1_H			0x53
+#define SCDC_ERR_DET_2_L			0x54
+#define SCDC_ERR_DET_2_H			0x55
+#define  SCDC_CHANNEL_VALID			BIT(7)
 
-#define SCDC_ERR_DET_RS_L 0x59
-#define SCDC_ERR_DET_RS_H 0x5a
+#define SCDC_ERR_DET_CHECKSUM			0x56
 
-#define SCDC_TEST_CONFIG_0 0xc0
-#define  SCDC_TEST_READ_REQUEST (1 << 7)
-#define  SCDC_TEST_READ_REQUEST_DELAY(x) ((x) & 0x7f)
+#define SCDC_ERR_DET_3_L			0x57
+#define SCDC_ERR_DET_3_H			0x58
 
-#define SCDC_MANUFACTURER_IEEE_OUI 0xd0
-#define SCDC_MANUFACTURER_IEEE_OUI_SIZE 3
+#define SCDC_ERR_DET_RS_L			0x59
+#define SCDC_ERR_DET_RS_H			0x5a
 
-#define SCDC_DEVICE_ID 0xd3
-#define SCDC_DEVICE_ID_SIZE 8
+#define SCDC_TEST_CONFIG_0			0xc0
+#define  SCDC_TEST_READ_REQUEST			BIT(7)
+#define  SCDC_TEST_READ_REQUEST_DELAY(x)	((x) & 0x7f)
 
-#define SCDC_DEVICE_HARDWARE_REVISION 0xdb
+#define SCDC_MANUFACTURER_IEEE_OUI		0xd0
+#define SCDC_MANUFACTURER_IEEE_OUI_SIZE		3
+
+#define SCDC_DEVICE_ID				0xd3
+#define SCDC_DEVICE_ID_SIZE			8
+
+#define SCDC_DEVICE_HARDWARE_REVISION		0xdb
 #define  SCDC_GET_DEVICE_HARDWARE_REVISION_MAJOR(x) (((x) >> 4) & 0xf)
 #define  SCDC_GET_DEVICE_HARDWARE_REVISION_MINOR(x) (((x) >> 0) & 0xf)
 
-#define SCDC_DEVICE_SOFTWARE_MAJOR_REVISION 0xdc
-#define SCDC_DEVICE_SOFTWARE_MINOR_REVISION 0xdd
+#define SCDC_DEVICE_SOFTWARE_MAJOR_REVISION	0xdc
+#define SCDC_DEVICE_SOFTWARE_MINOR_REVISION	0xdd
 
-#define SCDC_MANUFACTURER_SPECIFIC 0xde
-#define SCDC_MANUFACTURER_SPECIFIC_SIZE 34
+#define SCDC_MANUFACTURER_SPECIFIC		0xde
+#define SCDC_MANUFACTURER_SPECIFIC_SIZE		34
 
 #endif

-- 
2.56.0


