Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06280606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 14:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R8x6Qxdm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj6ZVfy1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=; b=R8x6Qxdm/mie6t7FCdKVe8D+2j
	vwYFve/W6la52pk01BpUkMBpY6aexyIEsItmfLUwF21N0UC13vAQjoFohKasLab5gf6CX6lOxf215
	+o2CwqvBseujlGAx3Xos567lW9GTA8iLx0Zehhv/lD/O+N9Ab31z4GxpIu73ndHExSrrryoAk2JRU
	sMut0q0pOM13kxQa2wGO8944802tAQs3cn47WaTm7AFnn5WV86ikxWr0OZheOqIj1HXZ52A2gP4F3
	b+c7SRfkpUDhIY2CBO/2tYD2CH1yv2Lrfi0Ns0Bhhf2Bcp3szF8fcBn6264eXVjF1Ev44qG3wCiK0
	Beytij8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWG-00000002hPg-3Kxf;
	Fri, 18 Dec 2026 14:01:13 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYWB-00000002hNu-43TH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 14:01:11 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38699cf08dfso2818982eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602466; x=1798207266; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=Wj6ZVfy1gZHF8Ahq7G+x7tK1z5Ls25mY7g/IdF7wrOSg+gLeuPJKbRZE94M0i3dm33
         Md5ISZ9xU1jY9sFbdiyyzFTskRvsVLJMkR9h+luTTZS/BZMEzIJYp7yOzmcSlDv7pptd
         QuNhfp8uvTh5Vsa+G5oJD6ilAkfPhhvBYiEZMJURMXkfz2zkTkAn/mu7wee4Phfj+4+X
         u2ZzeZKUvfBlD1oMbGajEynUVJsrEcYEtlQ/s6cDtRb/eyfWHPMMq+D3/DQgSS7EMDtY
         kmOxoOe9Y4wjrA2mpcSLBpt4hiXoIi73Zejh27PuYSfEtRlz15WpnuJSHZ/px4tnSkY7
         Kf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602466; x=1798207266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNKlIEzumKJunJJ0reHHIVHg4xkQuG57MUi+hmb59bs=;
        b=r5nQmU4oJ408iIP1YKt1fLVpqdXclza1PPJNWHXjoNZMxJJmb1MlSsvl9iPgWt2VBY
         tt10+dhwT56WmJcVh9hFPzzeqtGf9s7OFi1hAOpEru0Vc7sISXcS1Vf5XmS7Hrvm1pHw
         YYANYNVmQa3g3fDFgMGKD64f8rC/ebPtHCisGnRiY6o/qTo3h7GhoOxTJWBZ7YJdSWuQ
         8UAZLMkH2aT3c8B26KdfW1xPFysSjX5ekq5GyWtoqC/B0qlOXDuAMwrqRr7I9VDF+2js
         JFHL9fFT9DHrnd0HWh7fWtA+HU0vCIdqWi0WtIVySNeYn07v8p+2pX8T2WdUrlM4LM64
         K3aw==
X-Forwarded-Encrypted: i=1; AL+hErFEVl+NaWCTr69j1tP377n714ZQQyLVlxHScZvL7QwYvl1dLka8foA7TH4Zn0DIyZiyHFa40aN/RSYj10T0SDXm@lists.infradead.org
X-Gm-Message-State: AB4q+uGHUscPfbwQgwbUDuhp3/iybSB2TcAgxeOJ+2aeMrQsoWCag+Ej
	1IPIN+vSA39gix8M/YO0RgVMBDZWPwnxdrKD5YUxs0Pg2p6NM5P2yVnE
X-Gm-Gg: AZFdTZcg/zR6nz8xKXpgpUnrt4C4E18A4haBUfQzz50HEUPCFNb7lysOa1TsrksP0eE
	CHJGLQvLJodp9jW53GPr9hg8V9oJ+7gypPit2eKyQcUrTlIOTc1A71eRBpWWBUvZcKHQszT2kRj
	8myX9aSrTjzFTpgjX6+DyStxXniuJMRn10KtaGZCs8FoI7NTcdqLFFidtfWV/R0L83U+iLIi6Xc
	BhhtFGFLM0+Hi0KJFFLKiPlk/Gf4rVXMgXRYMoCwvgQ4MtOmg/WkSBHUgvrpD88OEmkzZnszAiX
	sWxExSad0cIBLXVZhHcyuDXwelJD0LhMRE4csFtakzIdK4z120t/fMsYPMp9vg7MFl6c7qFZcG7
	PQi8B2K66AeDg9ZiFGerQZL/8tU/RiYjwSo87M0+5uNVIlksvZlDpgLKsd+NgYEpDfstNEdkXNM
	1s7gLmCK6HPGfhxD4rqMjYxRy4vLR5mdiO4iXALV6Qjno9yLZ02WqIMpwIdsiLf99yEoGEHDTRU
	OGvTV9IS+jW/yH1d/mObMfjl5VL3GM65Vd7/pForcbZg8kKeyrJ21r6OIYw4rRLQJBy9+N5fzgA
	m/69ZIxshw5vUeFH05xvrgJ4Zpz/nY4R2mdHhrpuCW9rC6Kn+qARKnYextP9zhJD3I49mxahfNi
	d+83HyFIpgRmMtPrOkA5Ev/Hht2y0a42r7CEYS00v27hd
X-Received: by 2002:a05:7301:3c0e:b0:387:428e:611e with SMTP id 5a478bee46e88-38a725fc313mr6355151eec.23.1797602466307;
        Fri, 18 Dec 2026 06:01:06 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a801:4013:6475:f87e:217f:a218])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm32284403eec.1.2026.12.18.06.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:01:05 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	alexander.stein@ew.tq-group.com,
	maudspierings@gocontroll.com,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/4] arm64: dts: imx8mp: Reference existing LDB endpoints in overlays
Date: Fri, 18 Dec 2026 11:00:51 -0300
Message-ID: <20261218140054.34765-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_060108_010100_1F062109 
X-CRM114-Status: GOOD (  10.11  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EVK and TQMa8MPxL LVDS overlays repeat numbered LDB port nodes
without reg properties. DTC checks overlays before applying them to
the base tree and reports unit_address_vs_reg with W=1:

Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@1: node
has a unit name, but no reg or ranges property
Warning (unit_address_vs_reg): /fragment@4/overlay/ports/port@2: node
has a unit name, but no reg or ranges property

Target the existing LDB endpoints directly and set their remote
endpoints. The base tree supplies the port numbering.

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 ...x8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds0-imx-lvds-hdmi.dtso        | 10 ++--------
 ...x8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso | 18 +++++-------------
 .../imx8mp-evk-lvds1-imx-lvds-hdmi.dtso        | 10 ++--------
 .../freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso   | 18 ++++++------------
 ...x8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso | 18 ++++++------------
 ...mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso | 10 +++-------
 7 files changed, 29 insertions(+), 73 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
index 4008d2fd36d6..aeed0b4fdafd 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link2>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
index 9e11f261ad13..58448837df6c 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds0-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
index af2e73e36a1b..f9366721b084 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtso
@@ -27,18 +27,10 @@ it6263_lvds_link2: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&it6263_lvds_link2>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&it6263_lvds_link2>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
index 527a893a71b2..a1a0feec7db0 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-lvds1-imx-lvds-hdmi.dtso
@@ -17,12 +17,6 @@ it6263_lvds_link1: endpoint {
 	};
 };
 
-&lvds_bridge {
-	ports {
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&it6263_lvds_link1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&it6263_lvds_link1>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
index 1b71890d43d5..dc08bb286efe 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk-mx8-dlvds-lcd1.dtso
@@ -60,18 +60,12 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_odd>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_odd>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_even>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_even>;
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
index 129b02a69ccf..8d8998149c79 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtso
@@ -52,20 +52,14 @@ &lvds_bridge {
 	assigned-clock-parents = <&clk IMX8MP_VIDEO_PLL1_OUT>;
 	assigned-clock-rates = <0>, <988400000>;
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
+};
 
-		port@2 {
-			ldb_lvds_ch1: endpoint {
-				remote-endpoint = <&panel_in_lvds1>;
-			};
-		};
-	};
+&ldb_lvds_ch1 {
+	remote-endpoint = <&panel_in_lvds1>;
 };
 
 &pwm2 {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
index f6aaad91d7f8..5dfeacd5dae1 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtso
@@ -42,14 +42,10 @@ &lcdif2 {
 
 &lvds_bridge {
 	status = "okay";
+};
 
-	ports {
-		port@1 {
-			ldb_lvds_ch0: endpoint {
-				remote-endpoint = <&panel_in_lvds0>;
-			};
-		};
-	};
+&ldb_lvds_ch0 {
+	remote-endpoint = <&panel_in_lvds0>;
 };
 
 &pwm2 {
-- 
2.43.0


