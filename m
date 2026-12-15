Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49C0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mXdZtIOM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=; b=mXdZtIOM/LaaJF
	DJXoTjXsB0zdsOUH9DKNyEh0//L19qJy5252NSMLIJpsPUSGxlJhI1C5o03b54oho6+iAg45AwEvc
	WHVxez0VzVxy6s2BubeQ6bmpGhDOiWKiUPuJrUDdRVUPUWkce2MnxWsRIXrbqDtzp1/U0bw+rSX0y
	WP+isxmqWUkHbfTsI2l/BQK7saYhxEeZ7hrb2643UYUwlRrUjHeW4Wx1f8d7Z/i9H1i58vpocb9zK
	xHL2bk7D9Wj3H7qO87Rm3ox6KW1lgjsefkOAVOdVTndxA4fgH15fyZLUxaF1UpweP0GOCIzBDGsAw
	M6udwomkFu+v/vcuuLCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtc-0000000ABBp-389O;
	Tue, 15 Dec 2026 10:36:36 +0000
Received: from mail-wr1-f41.google.com ([209.85.221.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtK-0000000AAwU-2W5L
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:21 +0000
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so362096f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:36:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330976; x=1797935776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yucY82lDO5Q4Enpxor38oEhe6DAOGxTfa+Xtli6CkmY=;
        b=Ub/h8t+Njp56y8Fk2BcVAkWdBFzBS18KI3aoHtyfcn9Bm/UYkCmGUvxMIUAq8/DVsx
         mZRkkMryqhJhLEbhn2Vs3hus5t2x4zppd6RvBnwgipT3tPXMCePHQ0p5E9qo/HQchH8T
         SXF6ZErqY8jzVYnQU0tQnkOnZMpo+YM+K6gMzW9k+en/FI2UImFhb83g1CD5T6WxSM7W
         5HAlWGa3WUSpB5+iSX0IQA8UMh/MwFzn2tzEQ093UNSGizyjj0/1tv+yY3ia/U6UcEGm
         FO96CqBDwhvcmWIidxFWgT1LFkD6lacXZ4vcCHGgVyafuB5xwZ6/PyzH6kHcdA48FHYa
         lVfw==
X-Forwarded-Encrypted: i=1; AL+hErEzNJRM/UNnHvC3SZnHFeCFK5aBfa23qHid+66p0A8+a81bF5WxE0Uvn8XKcLwcozY5FB3Ws4WCHH58vWsiP4WE@lists.infradead.org
X-Gm-Message-State: AB4q+uHLwn1j5R71CqTotiRi/P7rnXy1v+GWyYo+6lgDFUAIzpFsA9HS
	vJgxXsRk/JBe+M7yvZ4o/RuG8lruk3o114+FWNq3fjkdAQD3Op1LNEqM
X-Gm-Gg: AZFdTZfkL6HJxv2wqY7OR2cazaQAmsnScvIEYdKElCzQdsvm9JBb114TTQsxw1P3/xt
	HhjSrAjgArcggzki9udRf/uGNbHH0TcCOQgKdTssW9pusJ1j6PvpMX9WGPRl14mqs5kSGrqSK8e
	uwbUAt4oeGqzvGTfZBw68rHzIJsTnu5EG02M2xsnRhRhESjF/3QbIT5IZnk9Eu7hKxAHgOMIrs2
	2Ods0BK8/y4mN2HG5qq3YIYofxgCTxW3f9AaHBraE0pvUFeGlhFllfbU4fkZGpN3Nlb+Lekt1QB
	/JWd/4joVud/zqQiwudLp1lUbEjguVPKi6eI9JUKYrlVuuWF6TCSDuxE3q09spOKKBM79xofl91
	W4uxVrnixrPSauG88tmqWGwl9TUtL6EiZLnOAb1posv/UApwegeLdkQljyNbuOHGj0dSDXxHR/w
	tDq0Y7qNnaenu5nM2YBlFE4jql2ro1SoVDCtklYlhKEvV3+SItl8lKVk8BNEJW2YaBRs/xblaqG
	6kc7cY055KPmK08jgQ85MCwLlrjs1A/EAYb6zuOvzxvqytvb1PKaK4nLqjlZgKcWDONSQNt9QNm
	28Y54ev/S38Gyc63IzsEnx+th5lSMIMCwLMyTgrhRELJxAK44Jp2v/0z2Tuzcbgp3AsZyZv4/Ai
	DIjY31t9nq8fl90EpReUk4v1EfXK/HLkC0s/0dRhi09i08Q==
X-Received: by 2002:a05:6000:1a8d:b0:4e5:11ba:915e with SMTP id ffacd0b85a97d-4e9257de739mr2899787f8f.43.1797330976392;
        Tue, 15 Dec 2026 02:36:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:10 +0000
Message-ID: <20261215103611.49320-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215103611.49320-1-tanure@linux.com>
References: <20261215103611.49320-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023618_675662_180B6DAA 
X-CRM114-Status: GOOD (  11.55  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

The GPU is cache coherent: the vendor kernel sets its port to ACE-Lite
coherency. Without dma-coherent, it reads stale data and its jobs
fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..c44828d76ab6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -885,6 +914,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 	};
 
@@ -986,6 +1042,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1


