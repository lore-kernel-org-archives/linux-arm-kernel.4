Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40504606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSDYQeKt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=; b=SSDYQeKtbTcNfy
	ohmViXwQ8Ji2YGN50NMJ1QDxLhoD+bJD5orD1ycHM6XvLQxJw+AvqGQOmoNigZXsBaK5l+v+C77ka
	Ydtr2Ix1Amw38/OmNovHaF3rREMUJ9gJ69MwvozsKglWmkJMyJmUnsHGfXCSOb9w7Y1YlxceFx8YX
	ddI0z8mRXC4/Gvxaf7q35vqShcthaUecayWWgv6hhVpiye3qPeRkPZuggbRLue+260N5T1oS3iMLC
	sFLja1csiG4axA8gPjQPkqaNiwz3wLdfSA9FzQLw66RYEKaVLlngBUYi/ZZjs7+2plKySnc0TWJhx
	M6A62JXtAGq2ZWAAhOfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSP-00000004WkJ-1CHX;
	Sun, 13 Dec 2026 10:05:29 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRg-00000004VXm-30nz
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:51 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370505e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=kuaOTf5WPrQjrpQUVn5dNxgp4Ybw0oZkTHF+ZLDeF0wwGK4TgQL6HJqQ0VvUpUVZvn
         FvZisUpZKk9I3RIRJgjA9LvXp0rZDmi4IEUwqAoC8/WWHY8LIjKTUCQDV4FHYouANz+0
         yN5XeMkS2aaL9drmtWkIGBrYiZmiuYa7aUyul7gx/hKGL4i/tYWOt08Rs252d6q2gieb
         EGPkxV/+UKWBJ7pKfXwWQ42c3V2gF9j5zqPCabK/hN01XRn7lFtmbXH7yeqodndHHP+C
         MHNSIOW2qRDXA7ioRlFbAzCOAIyP3CXJalOzCGYT5uO4fr5Xd7Stck2KE7nGidPXxnVf
         G5nw==
X-Forwarded-Encrypted: i=1; AL+hErGnGpmYXkumNVgffSTFNCcAq/p0fSi7mlZHmiCC2iRNAvIFGYdrx4kJ7aOwjztZixPONtgQ3Dscmsa5TCyD7jx/@lists.infradead.org
X-Gm-Message-State: APuU4Z/7cPXsMpA5AqBvpgn1uTv8neY87WOgIlAvRxjsKaE0Hc78DNd1
	EMv632Lp4oLBJOgqsuMOM/Jo/UdVwW+ClQsMWF9KMfuoXF+3aJxGlLzc
X-Gm-Gg: AZFdTZcDV7MzU0n58qBLGgziO2ShJUKlZfAMn1r5lhYM1RQTwxi5iHSPgvhAkpoUlMQ
	xbzOIGubI3u3+QQgy116hyczWU2vQe86uHnMqLFUgsTQz1aIvBd2ix7PfeOBqrbt1FRROwHGk4w
	h9dGkQSEQns+U5Hb3YELrSTTncj/GejyTsgpCHxfy7nMNSU4cuvV9dVYSUuhICf2KT2Xm46AJ9g
	RsFh49Fbv7blSzFY7U0bhSFgQZ7P9OFFWljKbgJgR6zCSMiCbQNUfSh12QEMyJPu0SWzh4I+Gq2
	0c0CXf7TDopNkSkAs6ESLJ/mAUnGY08uiGn+ZKlDkFSTPhmWjKPPZBKTWQ0JQZBp4VaOjDQ58Cp
	WP4qdg0+T5BnoXo9XCpbbpwdS2eAWBjrSqTfoBBvFbDHDoiz1V4dYSWqgTnSZHYe5If/MyN9yId
	lUNCcowMDc+j2ronLRg2mfjHz0yrbxyKRZaK9SWb38p9pX1Z0czGvXrA5uOmvnmFdARZaB/Zo2R
	uVy+KiIZcvu+1L0ZpcYP2vqZjPYDbMXppdOm1aBc6fqc/FAN3CFTjWe37+cUKxsk7Olx/RQjZIE
	g4yaaouNg9HBZWACMxnDMN8spzqzNLKg1pPvfxDm7gh/R2JqXyAcMh+IY93GzfK9nlBJexKVTqp
	WoKI5qhwPvXybbHrOxaodSTh3
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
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
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020444_977383_9EC51B0F 
X-CRM114-Status: GOOD (  11.44  )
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1


