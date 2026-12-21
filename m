Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96CE60DBD45
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O0/FiPpc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=; b=O0/FiPpcBIdL2E
	ty2RpcKU2GRtbCAQsg02WlilTObP8Bzh3a6ZG923DlszscrFIcaPYTf0RaOtwFKe19wQiHY5Aanbp
	bsEl+kJHGeEM6Npbj0+LHkVkoC65ehJ9o6u8JqT5HqAd0QCav8iqQVckJBrYF51INn0rtBD+5dY4w
	7snwHUeJM6JPj14ui0VVW770iCHQNZ48O4rxycjMTD1I2u06QCfSyp7VHEEvhv/QS7DdbjVOt6kzd
	DLgCj7DqZIsX2UsgD6WMHyAZq4hfZEFQ6/yf1hPlnR8mZem37DipQWd9pW5sc/xXPmfIwTqGTbAdG
	2K+sj64c4CBH2q4C+NAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWt-00000008qjg-2Wbj;
	Mon, 21 Dec 2026 17:50:35 +0000
Received: from mail-wr1-f43.google.com ([209.85.221.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWO-00000008qIH-2rP9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:08 +0000
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1298166f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSTm4hyjklmrS8OJCWQRLGgSqkBlq4iVyFCrs+8e5tk=;
        b=qtvD9gLfuz05e5Pr99X/nSLxRZnJ1ICDLww4qBQAx4wIxti7vMk+aqFqlr+pEbzDL8
         Tn/48pFGxZ5Rk80R6Z9BMO9VdJ9xqAomiOxwUyAt7Hzh8cBDkW+3NVDmPWvJ4/CoQ2Sp
         6zkbdMFUqWAGLZ8N5zGFH3OvGqDWWYlDDa82XJkWg47NUgPk3lrzlzjey/5Uc9YmKKFo
         xC9OReP8Zg4WcOzF1JjeBfFVxSYNpqZWDas8io3fRwzBnKwJ1qmbhfWp/WUeHbxA5XmX
         GoEH4aTaMVnX9+c7KJh6jOd953T0WAhmK+2p96JLwG/YJf78CbcuuaIc8J7ebsU8ef1n
         cYDQ==
X-Forwarded-Encrypted: i=1; AL+hErF9l9VLhvkyIaI67nmR8hrL+JYOs4JpfrbTIslkkMiHf1bw60znM0iBm0hobWAgZTOMQzf/r08t8a+NN0RQQVOv@lists.infradead.org
X-Gm-Message-State: AB4q+uG2ZbbliTIH++Zy9EcTNhDsL9ivoOZiZhCFHJ1I1XpBllicKNZh
	NHIsfN3tw2BHqlf0TovMzHjTRY9Mv0eWsTWG2mYxpsFvwhMJC44MHwRS
X-Gm-Gg: AZFdTZetP1jC7QTOQcB8RwqCZ9XA5k4DzIuwogqOTtBLRVGLxBr879IhZ3b9Df4A1K2
	O7+nUfInt1qzDROaAwUE9WxdkJo23moT9A5XHSmXi3P/5p5s1ifGzlxj3S34fLEhZ7J2bJoqnH6
	6kN5fuhxPKjrV+twLFCEAqCXVT6YvO6BNzsf9H9ZkvBX12IO3tMt72IwaKdJ5jXMVgwvbgBgpkg
	gZ7e98gxmOtOYcuwTnjasdMwURIagE8GisFr+wlMbxyVoSwNUHyTwXim1zGkBQew26tMy7uhiPQ
	NIQVsd6/oNEwT6gjwOisnYkpiW9G4Kqeyl+LFARpsV/nhswsVX2U6gI+aj8OisGcs8M3xUV9kvE
	bpyN52Yffb+et2G/BvZNm+1tsep5/ZnALrJf75GsekbMm6vEMdkAv4sNlHwj9HYOks5RlqM/X/m
	vQCgQbTB5YUfoQXwWDATT4KahOmEbQ/B/iAQDbfiJAOqUiWE/RsfRIVuiHAFrFhWZBCJjlss75g
	qY23b5iNM8yQMnWSoYB8T/jeEMOXnfGrxf4a6z95doz3O9YD6SHjgBAqyo67sniIWacsaCUe8zb
	OUKEKu/jVsW7tqAqXQJi2I7ynkHnFBKjVo1e5VJklyTt04JOmFsRgPKnlHB0Tj5iq3Mgv6u1rgO
	DfqU7Q9wX412UwF9IyYQ8XQuoM+ozXDbGdUtjm8tQ3wvQKw==
X-Received: by 2002:a05:6000:2c0b:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4eee443a906mr13916700f8f.41.1797875402595;
        Mon, 21 Dec 2026 09:50:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:01 -0800 (PST)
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
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 2/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:57 +0000
Message-ID: <20261221174958.478862-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095004_743319_AAE82813 
X-CRM114-Status: GOOD (  10.74  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index aacdd0db1ca2..75e6498e7d70 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -241,6 +241,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-250000000 {
+			opp-hz = /bits/ 64 <250000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-500000000 {
+			opp-hz = /bits/ 64 <500000000>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666666 {
+			opp-hz = /bits/ 64 <666666666>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-800000000 {
+			opp-hz = /bits/ 64 <800000000>;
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


