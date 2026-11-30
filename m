Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F94606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pX/+35t6;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=Dljx8XhF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0/mOQyXafZKjb2zImPTBytiZ/1Wl/V1Jud7ooGqE0rQ=; b=pX/+35t6MIA8+i
	JXgHyNDAk7hStLgQHX1ODf/3wk4RvHP9ZrfIkP0tMhF/UFPl0Fx5fuhHYF/2pSbxB7OQtga5Oncok
	wobs8k8dTjiwZgL613C0XLemCa0Pnp/Mmf546jnKVCd8e0IUiyn2yAn7U3EknriG0w8OOCGhniCFw
	Y6K7OhsVn2NTVbkZ2oKlfzsz1kMJXf+QXp6K9eBASbIEa17xVW4KAVjc9mGgc4E7NfqSR/XrLY1gg
	ezOHs9ZQwaTiTGOM5foTINLb5fU1ECxJxFA5j8J/h+TgDjCMF+EU3tTxGtxPcCDzS5iftSAKZI1FP
	uHUXtDmZyKSfk2N5Rd0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqqZ-00000002utT-2JXg;
	Mon, 30 Nov 2026 02:10:27 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqpn-00000002uSd-0CrM
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:09:44 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 330A845867;
	Mon, 30 Nov 2026 13:09:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0/mOQyXafZKjb2zImPTBytiZ/1Wl/V1Jud7ooGqE0rQ=;
	b=Dljx8XhFPCx/R4dWhIpVec+F1ay4xp+Gws7v7/7yRKu7CXuqZ2TJF8PiekyzbgiV0VnRVc
	wfkOEp05prLt8jTSmQ+6ANdGktk+/y5PojBE+NqR3Al3u+Hd/xo8kPdPFQ96Lvj0+H+/ka
	4rctyk6D3psdAtx6atJoI0fy4otAQ6obgAm+I71xdeDd0DikDfu7EiLlbPjJYrw9TQ0uq4
	iE9ClAz+heQEhpctZdVD4qvFYrwe6xuNviA+Wignn7mlSeEghWyDfxhokP9kYtdTDdl3Mh
	TI3IvP2dIY1k4iKyCCur25cF83VzajEaaXkTS4noGuaIZ2NWU2Piv86vw8DoTg==
X-GPT-Reason: legitimate_personal_business; the email content is
	a technical "RFC PATCH" for a Linux kernel/device tree (arm64:
	dts), which is highly specific and matches the sender's identity;
	the sender (alastair@d-silva.org) perfectly aligns with the recipient's
	domain (alastair@d-silva.org); there are no marketing elements,
	phishing links, or scare tactics present, and the subject line clearly
	describes the technical contribution.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 13/13] arm64: dts: allwinner: cubie-a7z: Enable HDMI output
Date: Mon, 30 Nov 2026 13:07:58 +1100
Message-ID: <20261130020758.3593663-14-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180939_234993_74410D09 
X-CRM114-Status: GOOD (  10.93  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the DW-HDMI controller on the Radxa Cubie A7Z. Add the Micro-HDMI
Type-D connector node and connect reg_cldo2 as the HDMI 1.8V supply.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
index 049e6b67c23a..1ba0542ba347 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
@@ -25,6 +25,17 @@ osc32k: clock-osc32k {
 		clock-frequency = <32768>;
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "d";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -102,6 +113,21 @@ &cpu7 {
 	cpu-supply = <&reg_dcdc3>;
 };
 
+&de {
+	status = "okay";
+};
+
+&hdmi {
+	hvcc-supply = <&reg_cldo2>;
+	status = "okay";
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
 &hosc {
 	clock-frequency = <26000000>;
 };
-- 
2.53.0


