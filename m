Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 630EB606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g7As9xps
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=; b=g7As9xps0JxeqE
	7FCJuoHPSx8AR8n9Slxlps3P7Sf7pKqPBrTVkcTTqe5dV52f5v6/YlVEkYZTuhbiZR55iIqps41Ax
	aK7eEggSPH6TITw6Hco8rq0HmSbY019hAd/OTv6NyUJuF8T9Lw2R4zB6iqeTOerK1Msatvb3vMy9W
	seDX67NT5GqPUigfwY1W9EC0mLUgnVEz4SP4NxOq0CVV+Um0ayA1bhhyOzMCdvMqp1Vo/2zREZzec
	dTehAoqtPX519XwrWSU93v4RXt2OR/bEI+0p9gkEPVN65MLT0cHc/lumrXmYn72Vu0wrR52VEA3Q6
	SDqGGfNXtkcM+0wjKw9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSD-00000004WLb-48Pz;
	Sun, 13 Dec 2026 10:05:17 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRa-00000004VM1-0yRZ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:39 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so13330365e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156276; x=1797761076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
        b=j5A4u/ifWoch/MXfqNNJe/TvSdpPBeu4W0X7MMTkQZnW3TdMPvEau6KYZYv2aSD0Iz
         uWiFYh924ChyLmpGFQveC8FAy3l70WtMpRP+1krKVpJAUrnriDmhOoRSuCpuD5gFsAM2
         ZJEKS6J501LdohY0SvnH3lk03IxF4AzXiEI7nBU9HguyMw3sm4AMu+kRG+jHx5Ll/px1
         LN550xRxfTkNGjfLTj6EDVoD+VI2S0mlQGUBQIQYiaqXsNOWEoAHeLEONKqd5LbL98xX
         o0Tnf7YjdSUBzQrkZvbP0JUOym8w9p7teaNLgujrAk7ZSD6t6rQxUR9s7c9eQYAEjqnl
         0f0w==
X-Forwarded-Encrypted: i=1; AL+hErEnLa/ThLULXxoA9S7eAmIlBfv5olASIXrOFH5/8MQQo9QddEMW6IoEsCM0a8tfZFE5V/sQFvycpKWWK4RvskNa@lists.infradead.org
X-Gm-Message-State: APuU4Z/7r3+UlHuVnTM1n89r4Dywf7muN5yzh6ckNSzOzcOVyYdTWBRT
	lp74TPuD8F0BXOTmBsXN5t9zMEEaKXKAQqVrxbkdnqQSdZb8Gf7vYhix
X-Gm-Gg: AZFdTZdIeAb2HJuuqaMFSERrmqz/C97VLWRFONwx6Ih2H8DhmBKfucDnuhEGbcLv/n8
	5JZJ3KUKANvNg8lnizIq2r3jyHM6GVyGEVMRnqjy+deb36MxfEZIfez06zo65rIR8CK5eHc1MOg
	2kR+9X1b0zq9nX0ZPOHU67EHSGCiReMzHRPi+V4O1xaH8KrNuJx8jiOeAe9deKe3cX1GmGSWgiJ
	kbc3A5JVmugrX5Jw6kucKkTtyYrOuHQshyZMrIdtC0mugTkWzsFMfJ4WCyCw55ybQdvNqmY1/KI
	ozEusppPaDL52vZQLKiZf/HyGFNct4xkgfY/CXsJ2FkV89ddzmEZ2blMMz/bdbl3nOQVDf7O21F
	MCBtA8CW7aMh+8qpeZuqGzpVeEmuQ57HUlnqB2+MCe6LP0B9/qIcM5V8tyUFSXDCFmABDrr/NGF
	AwQlBPYwKL8+I1OFlE6mJZpEkbmeUhaAkMLf0qIUAKNEsX9rboGmhnKhUFkP7+0P0uSSKU2pMI7
	8Y+AYg2TUTi/U727Ps4gXlSPB3QkJ1xLo2HdsNv+zqkojPJQXsc3tUHb/5EJQ3GU5i3A7PnmUL1
	sW0ZNiqkMvAb+NH+9Ie4JZS/oPik3AGl23euE0tgbKhw2+CRtOeiM1ltj4auwuxrlUKl2vKMruu
	0YI6l5LoOGTioU6FEuejiwSYc
X-Received: by 2002:a05:600c:540e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc31c1a524mr85458505e9.2.1797156276360;
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 10/22] dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:09 +0000
Message-ID: <20261213100421.907799-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020438_351481_BD5BCE81 
X-CRM114-Status: GOOD (  10.61  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 peripheral clock controller holds the video clock tree, the VPU
and VAPB clocks and the HDMI transmitter clocks, but the binding has no
IDs for them, and no input for the HDMI PLL that feeds the video clock
tree. A display driver then has to write these clock registers behind
the clock driver that owns them.

Add the clock IDs and the optional HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../clock/amlogic,t7-peripherals-clkc.yaml    |  2 +
 .../clock/amlogic,t7-peripherals-clkc.h       | 61 +++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
index a4b214a941ea..71c0094f7d7a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
@@ -44,6 +44,7 @@ properties:
       - description: external input rmii oscillator (optional)
       - description: input video pll0 (optional)
       - description: external pad input for rtc (optional)
+      - description: input HDMI pll (optional)
 
   clock-names:
     minItems: 15
@@ -66,6 +67,7 @@ properties:
       - const: ext_rmii
       - const: vid_pll0
       - const: ext_rtc
+      - const: hdmi_pll
 
 required:
   - compatible
diff --git a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
index 32c4b62037de..b88eabc5f35d 100644
--- a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
@@ -224,5 +224,66 @@
 #define CLKID_SYS_PWM_AO_CD		215
 #define CLKID_SYS_PWM_AO_EF		216
 #define CLKID_SYS_PWM_AO_GH		217
+#define CLKID_HDMI_VID_PLL_DIV		218
+#define CLKID_HDMI_VID_PLL_SEL		219
+#define CLKID_HDMI_VID_PLL		220
+#define CLKID_VID_PLL_SEL		221
+#define CLKID_VCLK_SEL			222
+#define CLKID_VCLK_DIV			223
+#define CLKID_VCLK			224
+#define CLKID_VCLK_DIV1			225
+#define CLKID_VCLK_DIV2_EN		226
+#define CLKID_VCLK_DIV4_EN		227
+#define CLKID_VCLK_DIV6_EN		228
+#define CLKID_VCLK_DIV12_EN		229
+#define CLKID_VCLK_DIV2			230
+#define CLKID_VCLK_DIV4			231
+#define CLKID_VCLK_DIV6			232
+#define CLKID_VCLK_DIV12		233
+#define CLKID_CTS_ENCP_SEL		234
+#define CLKID_CTS_ENCP			235
+#define CLKID_HDMI_TX_SEL		236
+#define CLKID_HDMI_TX			237
+#define CLKID_HDMI_TX_FE_SEL		238
+#define CLKID_HDMI_TX_FE		239
+#define CLKID_HDMITX_SYS_SEL		240
+#define CLKID_HDMITX_SYS_DIV		241
+#define CLKID_HDMITX_SYS		242
+#define CLKID_HDMITX_PRIF_SEL		243
+#define CLKID_HDMITX_PRIF_DIV		244
+#define CLKID_HDMITX_PRIF		245
+#define CLKID_HDMITX_200M_SEL		246
+#define CLKID_HDMITX_200M_DIV		247
+#define CLKID_HDMITX_200M		248
+#define CLKID_HDMITX_AUD_SEL		249
+#define CLKID_HDMITX_AUD_DIV		250
+#define CLKID_HDMITX_AUD		251
+#define CLKID_VPU_0_SEL			252
+#define CLKID_VPU_0_DIV			253
+#define CLKID_VPU_0			254
+#define CLKID_VPU_1_SEL			255
+#define CLKID_VPU_1_DIV			256
+#define CLKID_VPU_1			257
+#define CLKID_VPU			258
+#define CLKID_VAPB_0_SEL		259
+#define CLKID_VAPB_0_DIV		260
+#define CLKID_VAPB_0			261
+#define CLKID_VAPB_1_SEL		262
+#define CLKID_VAPB_1_DIV		263
+#define CLKID_VAPB_1			264
+#define CLKID_VAPB			265
+#define CLKID_CTS_ENCL_SEL		266
+#define CLKID_CTS_ENCL			267
+#define CLKID_HDMI_TX_PNX_SEL		268
+#define CLKID_HDMI_TX_PNX		269
+#define CLKID_HDMITX_PIXEL_SEL		270
+#define CLKID_HDMITX_PIXEL_DIV		271
+#define CLKID_HDMITX_PIXEL		272
+#define CLKID_HDMITX_FE_SEL		273
+#define CLKID_HDMITX_FE_DIV		274
+#define CLKID_HDMITX_FE			275
+#define CLKID_HDMITX_PNX_SEL		276
+#define CLKID_HDMITX_PNX_DIV		277
+#define CLKID_HDMITX_PNX		278
 
 #endif /* __T7_PERIPHERALS_CLKC_H */
-- 
2.56.1


