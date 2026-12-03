Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA7606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LeMlSVid;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=HzXRkkSl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x+eTo+bRPhynEfndNaDrRECjjH3BrxpGfGEuj5OIAhA=; b=LeMlSVidC4gwLAljnVRA4/EzTH
	cVXnF8TmxGrNwrjzmenY0wDOk2qGuCFlCWj0SO5hbEcgi9Gb1v2lYTcv3HVC26RsQndpb/OMiDLTK
	pfkfgdK4UMK/MOT3/IRLp9dTwM0wnHlrNQxdDsydOR46SoOt1B6tW1w7XbNstgxP5Fy+bO+HGm/wj
	oH/fQ2YpIyCAGlj6+l6uHwX53iL5HwkIwt7Pp3x+5E1lPIFkYe9KX5gRVkuQete3n4bMX2SWMzdzF
	PpLzoUBU4ETD9lIZc6Agrtj9GFcsxJuvPi0VJz8EesFhfLrzhitEgbYF5R23NceObwm+oT4wLDbmi
	wAB/HfLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEUL-0000000G1Of-3wEP;
	Thu, 03 Dec 2026 21:37:14 +0000
Received: from mx3.wp.pl ([212.77.101.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEUI-0000000G1ON-1tro
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 21:37:12 +0000
Received: (wp-smtpd smtp.wp.pl 15986 invoked from network); 3 Dec 2026 22:37:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796333824; bh=x+eTo+bRPhynEfndNaDrRECjjH3BrxpGfGEuj5OIAhA=;
          h=From:To:Subject;
          b=HzXRkkSlU1+N2sCKfm11x0JCUosHp+MOhdyGy8cv1H8oW2naTwI9PCQdWwlQiJWKi
           klj49Ag6F5/0OwbHjvj+sBtYfyqCRq4IGHZ0y07+b6IFIZCSH/8KoINu2UXHR8HCJQ
           vgIqwSYY5eI84mH27DVS/Msg98J0wG5kyFnah6qL6bynWVh5oVx1eB5x8gV8rALEqU
           4Cr9225vlALr3sZEunLcVr1YGhXVPTRHG7m1uZF9IDUESDi38WbCu9rljSrMhHj0ky
           QoMkkUcVA8gn0NebbPCPPTP57aM6VYvBDFnI92zBQy39cywIzpZgsLOoUyW/7cCHcH
           finj5cOD95Zuw==
Received: from abajkowski.enigma.com.pl (83.5.245.190.ipv4.supernova.orange.pl [83.5.245.190])
          (envelope-sender <olek2@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <robh@kernel.org>; 3 Dec 2026 22:37:04 +0100
From: Aleksander Jan Bajkowski <olek2@wp.pl>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	michal.simek@amd.com,
	olek2@wp.pl,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] arm: dts: xilinx: add ethernet LEDs on Paralella board
Date: Thu,  3 Dec 2026 22:37:00 +0100
Message-ID: <20261203213702.179996-1-olek2@wp.pl>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-WP-MailID: b4623420d7649c13875fc0f93b41f534
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000B [0bMU]                               
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_133710_949124_DEBEBCEF 
X-CRM114-Status: UNSURE (   8.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Ethernet LEDs on the Parallel board. This board has two Ethernet LEDs
(green and yellow). Both LEDs are active-low and inactive-high-impedance.
Previously, the polarization was configured using marvell,reg-init
property. This property is deprecated. Keep the write to the 0x3:16
register, which sets the default triggers.

Signed-off-by: Aleksander Jan Bajkowski <olek2@wp.pl>
---
 arch/arm/boot/dts/xilinx/zynq-parallella.dts | 33 ++++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/xilinx/zynq-parallella.dts b/arch/arm/boot/dts/xilinx/zynq-parallella.dts
index b4651540935a..750168657f37 100644
--- a/arch/arm/boot/dts/xilinx/zynq-parallella.dts
+++ b/arch/arm/boot/dts/xilinx/zynq-parallella.dts
@@ -11,6 +11,9 @@
 /dts-v1/;
 /include/ "zynq-7000.dtsi"
 
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+
 / {
 	model = "Adapteva Parallella board";
 	compatible = "adapteva,parallella", "xlnx,zynq-7000";
@@ -46,8 +49,34 @@ ethernet_phy: ethernet-phy@0 {
 		compatible = "ethernet-phy-id0141.0e90",
 			     "ethernet-phy-ieee802.3-c22";
 		reg = <0>;
-		marvell,reg-init = <0x3 0x10 0xff00 0x1e>,
-				   <0x3 0x11 0xfff0 0xa>;
+
+		/* Configure LEDs default behaviour */
+		marvell,reg-init = <0x3 0x10 0xff00 0x1e>;
+
+		leds {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			led@0 {
+				reg = <0>;
+				active-low;
+				inactive-high-impedance;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+				default-state = "keep";
+			};
+
+			led@1 {
+				reg = <1>;
+				active-low;
+				inactive-high-impedance;
+				color = <LED_COLOR_ID_YELLOW>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+				default-state = "keep";
+			};
+		};
 	};
 };
 
-- 
2.55.0


