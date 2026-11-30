Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC43E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0/y4tpGj;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=r+ScUVn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tSwBDT9uiBM17nX2TNHbndJ85Dz40rJKI+401EHyQio=; b=0/y4tpGjo50HmS
	w6MqI7UVLQR3KQTvH9GQtYCw64kW0VmiMPViH5/LqgYJ7m0/YpjUYyoGpfDn1ZiIgthUu1t/lEw29
	3m3EN229PJDrtgwKE7/UPKNqXRwMFUGhTakts7ZHi3QpvzX5HKrDzH4u0qgnfLv0WucdRDwri4O7n
	5fAFBxgGLjkHcsrcLhPoyKRUu4/Na2mjt4acP6ZVHXuQeDmKb8zC6QXdOXVI22It7X48KFIZWiPxO
	j3quRMWNRxP0R/DX6+F6+zeE0KA6njKa/5f5j9jys/zciZMu+KLvMKlw6OrdAAaEoOUvirDwPTCuL
	HdHy5ocgnZjtZ8woEUdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqph-00000002uNf-0PoX;
	Mon, 30 Nov 2026 02:09:33 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqpa-00000002uGb-0LHO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:09:27 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D1EDE42A36;
	Mon, 30 Nov 2026 13:09:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004557;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tSwBDT9uiBM17nX2TNHbndJ85Dz40rJKI+401EHyQio=;
	b=r+ScUVn/oroMO+7V1hvN1HHGFQ1La+2USiG11lb9/L5UbKYOSqud7aCYXoZEEmgEQCGAQF
	fYspzAUEFO6p39NaqXGl0hPHeq3yGxibUuetEXLT32XWrsICudZmWFaLsPSJPgc5gwU2U9
	hUek6LqPDilVi2x45Xay0WrA56ozXq9poeIp7CPTJEAyvqLpeHbKapcPEw94dUBBYcrkLC
	QD538Y4IGG9ZB/dIRSfFyxmzTZzxTMmDrTXSflGRRVjf7cnQH9VEIBvTBlD6TYxRypfmGK
	j3heFCgpB83fPpL4X/WIyJ10T6uuapFpsSRQ3LI3GINZaMeV76haYGcG4/ntSw==
X-GPT-Reason: This is a legitimate personal/technical communication.
	The message is a technical patch description for a Linux kernel
	(RFC PATCH 11/13) regarding hardware drivers for an Orange Pi
	4 Pro, which aligns perfectly with the sender's identity (Alastair
	D'Silva <alastair@d-silva.org>) and the recipient's mailbox
	(alastair@d-silva.org). There are no signs of marketing, phishing,
	or urgency, and the content is highly specific to software
	development/embedded systems.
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
Subject: [RFC PATCH 11/13] arm64: dts: allwinner: orangepi-4-pro: Enable HDMI output
Date: Mon, 30 Nov 2026 13:07:56 +1100
Message-ID: <20261130020758.3593663-12-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_180926_278236_1F23C93F 
X-CRM114-Status: GOOD (  11.34  )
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

Enable the display engine and DW-HDMI controller on the Orange Pi 4 Pro.
Add the HDMI Type-A connector node, define reg_cldo2 on the AXP318W PMIC,
and connect reg_cldo2 as the HDMI 1.8V supply.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
index 374287d962a8..a11b195a0f57 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
@@ -21,6 +21,32 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+};
+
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
 };
 
 &hosc {
@@ -51,6 +77,12 @@ axp318w: pmic@36 {
 		#interrupt-cells = <1>;
 
 		regulators {
+			reg_cldo2: cldo2 {
+				regulator-name = "vcc18-hdmi";
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+			};
+
 			reg_dcdc2: dcdc2 {
 				regulator-name = "vdd-cpu";
 				regulator-min-microvolt = <500000>;
-- 
2.53.0


