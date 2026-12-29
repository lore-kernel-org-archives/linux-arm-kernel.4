Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8167606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 07:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eM2hsTzm;
	dkim=pass (1024-bit key) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=d6djm+A9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oQZ+56UUxbMQLDytsuGEesV+15WjfsWiGWfWa5CLMC8=; b=eM2hsTzmN0ozKX
	S0vQOgA3uGDqjCOkgBrzMfK94nixTYSy+qoMjhnq1rn+JnkCmEYezi66ITWHYOUyc+TK3+GJl8sJW
	8CSh3Y6xp6eOH68qUVY7S89dHgFcEbf1GgBil2MjZONwWz7S+ypeurgzGPTsK6mgX6iN7zE3xHXOO
	xZPiokpTYPfSmHqV32c1eJ00axURk2z0G4jV6lZBfIOohq2dlfnW6TWXdlbdIvBWjaVdo7K8XRlkk
	RMo6Lyd0Zikq4cyFner3GYBPFqABwcyV3RyTZhqj2LhFIP3d4ixUxlidHRRFMqK2zfrWu6FP2T3pP
	u+VVG8n1l/HgDeoKN24Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRMO-00000003W2Q-3WIL;
	Tue, 29 Dec 2026 07:11:04 +0000
Received: from smtpbgbr1.qq.com ([54.207.19.206])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiRM5-00000003VqN-1xTX;
	Tue, 29 Dec 2026 07:10:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
	s=altu2504; t=1798528185;
	bh=oQZ+56UUxbMQLDytsuGEesV+15WjfsWiGWfWa5CLMC8=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=d6djm+A9QtOZE2b+v2KwRaXJYZ/mW1Nzjyvdd1B2PPG+9mNJMgQna9kE5RUJMK2c3
	 8ULaGbk3XKifNuhVt/gOUK/fvU0ANZJc1on0MfQgiRgsBCsb777d+vLqufRhEfND2z
	 LqCXscIqpVQ3Qjh+a1zQ25z6HYz27VRrB+aYj4uU=
X-QQ-mid: esmtpsz18t1798528184t42a07829
X-QQ-Originating-IP: HpkGeJ2dFffzL+9Q+xraPltj0JjlpkZlxdbkkXO+SiI=
Received: from [127.0.1.1] ( [58.22.7.114])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 29 Dec 2026 15:09:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15379125311205042982
From: Chaoyi Chen <kernel@airkyi.com>
Date: Tue, 29 Dec 2026 15:09:33 +0800
Subject: [PATCH 1/2] drm/fourcc: Add Rockchip RFBC format modifier
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-vop-rfbc-v1-1-ac9acbfbecc5@rock-chips.com>
References: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
In-Reply-To: <20261229-vop-rfbc-v1-0-ac9acbfbecc5@rock-chips.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, Andy Yan <andyshrk@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
X-Mailer: b4 0.16.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MjuprvNQPEAVTx6DaX/Dy5/UTnLxTEZCR6wwoplYzUBw7bfXc8q0HUOM
	vKfpe437fFeVt6j8odsKqZ+ifa8gLc2Q4D/YMNtPunPpHevlnyPt4bD69A/IFsnGYNCLQxU
	gXP7IMJhRt2zbUZI12T6ZIvGn7R3lNZQEzRK6aZ7ZIOzWQnZVaRkRXKY4Uxmy0xYVDFlHN9
	10snXqz6QNJrkiWQ/Zz4l2jFsXpExSTkf8NdJniyaSyCeOYfSoofETR9p3+t/Kb6A2ETlbt
	Wu2QrTLBaj6VxRQfNlVOMHISRV4v7bkuro1fFaARIotSZrT8Ww2wMhzFtINGGk9LQA8ne7G
	8G52uHBEOz8SyGcj2Ac2A2jqvrrootVLCgidYUuHxj0KgfUXZ62yJhooH7+ErlX6/Rxs4WT
	TW5RyGV9m3lkhG1xiQuqf5bhX6HlPbrCknnDfanSGi8e7KApGbDHm3jU6IbUPkp87MZ2zVu
	FuD6snDS40JX8Yx7Of28U6sWpJm3vx6L8piVeXMfLqsRAejivZG3/OmYZZ/+uuFyMWZIWwX
	JcPAkLWcDPxwtB6yJAzT9BHCxOR/qUw0q3pg5O0RwDX80jZbIxxUScMQ0Eq3IGG1BPHfu86
	CVEC7VFG/ZAJhLkSJIzUWwNpAHRx3Ej7C5Ve+yFNwFjwQQGbOWocUL7B1dByRVf5MKLrEbg
	L/AHp+FVTvtkN9iMgIBxVEGEetkcDIjvDpEDaN4VwMVC9snae6wU4Er1Bah7Xd5inniXiI5
	nJJIbRWvObLFd+dU0bqaqiNW7NB5tFMAtGTjXzecxDnjGYn+z5iL0thV95tbDJ9Ksaxdutd
	0gBSZPHzHQCOrpwySn4gUi98w9LWcumP2UETtbYpHJqfchgyJ8jNVbsaBHFrG67GSpvPop4
	16g1f6HNf6Hc5uL01VrYpznVj1UR3G9pjn+3iZun9QoSh0dMpYeyFVc+YZYDx+hnMTuI5us
	gRCcDpvOYToupSNuYCUuTwxaNW12QmLi58XFTzK/+KbTuFw==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_231046_422931_BE2294CD 
X-CRM114-Status: GOOD (  11.16  )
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

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Rockchip Framebuffer Compression (RFBC) is a proprietary framebuffer
compression format produced by video decoders and consumed by the
display controller to reduce memory bandwidth.

Add a format modifier for Rockchip RFBC so that so that it can be used
for buffer exchange.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 include/uapi/drm/drm_fourcc.h | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/include/uapi/drm/drm_fourcc.h b/include/uapi/drm/drm_fourcc.h
index 2c9f56df64c0..2eecb219a5d4 100644
--- a/include/uapi/drm/drm_fourcc.h
+++ b/include/uapi/drm/drm_fourcc.h
@@ -487,6 +487,7 @@ extern "C" {
 #define DRM_FORMAT_MOD_VENDOR_AMLOGIC 0x0a
 #define DRM_FORMAT_MOD_VENDOR_MTK     0x0b
 #define DRM_FORMAT_MOD_VENDOR_APPLE   0x0c
+#define DRM_FORMAT_MOD_VENDOR_ROCKCHIP 0x0d
 
 /* add more to the end as needed */
 
@@ -2028,6 +2029,29 @@ drm_fourcc_canonicalize_nvidia_format_mod(__u64 modifier)
 #define AMD_FMT_MOD_CLEAR(field) \
 	(~((__u64)AMD_FMT_MOD_##field##_MASK << AMD_FMT_MOD_##field##_SHIFT))
 
+/*
+ * Rockchip Framebuffer Compression (RFBC) modifiers
+ *
+ * Rockchip uses a proprietary image compression format for hardware
+ * video decoders and display controllers.
+ *
+ * It reduces memory bandwidth while writing and reading frames in memory.
+ *
+ * The underlying storage is 3 components, 8-bit or 10-bit per component YCbCr
+ * 4:2:0, 4:2:2 or 4:2:4, single plane:
+ * - DRM_FORMAT_YUV420_8BIT
+ * - DRM_FORMAT_YUV420_10BIT
+ * - DRM_FORMAT_YUYV
+ * - DRM_FORMAT_Y210
+ * - DRM_FORMAT_VUY888
+ * - DRM_FORMAT_VUY101010
+ *
+ * Data is compressed in 64x4 pixel superblocks.
+ *
+ */
+#define DRM_FORMAT_MOD_ROCKCHIP_RFBC \
+	fourcc_mod_code(ROCKCHIP, (1ULL << 52) | 0x1)
+
 #if defined(__cplusplus)
 }
 #endif

-- 
2.53.0


