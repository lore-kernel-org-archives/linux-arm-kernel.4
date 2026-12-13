Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B64C606A698
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OGS/8h1C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HZDr7n2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=; b=OGS/8h1CyjtJJV
	35vQbD68TiYFrMipJXyHBjArnixeTAbbGUvOhV2pLVq/EQ68zL+bIy4wtGcvOC0oFmOyYIZiv581P
	I6i0+TjNxm+6QsNgP2F6v34dhTpsUk5ox1yKQb4B/VOfzRZKhTX59nus2z3x/LujCxNmjCZY8Ever
	urximdsx3iIe8w59GjcbcPlUm5f+D0e4iumwi/AIV9fQEigci74Soe+9p4/q8xQhkDyjrvjsrC+tW
	XsAfUIZKkiZHNtJJPfE8Hv0t/f7SFgdbrADKEOmWl55G6wBdr+Hug+IO5vbjVA4uiLg159tAUX6VQ
	IsICUPY+XpQnJ83l3pPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgTE-00000004XwF-0cs4;
	Sun, 13 Dec 2026 10:06:20 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRr-00000004VqE-1ZP3
	for linux-arm-kernel@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=; b=HZDr7n2W7DCLv4GG+Y9HLOuMLu
	4AvyIZhSWEWD+ugkDpStLZr4OjGJZp4+lXWSrx1zYdh9YAqBDgT/mJNoGcBelJ/B1FjfqT3sbDI2y
	euLqeucVkeBC/TmGd9jZ3WNw9ynEX74KpJLlLc1kkN5air4Gwg0KTAKnQPfzunLhcXtjX3cEpn9AN
	+tJLAiawbbUo/IJ5aYY0Bq9ztsS2zcRAhV2IRNXSpyZkGkU8SB/2J9H82hXQT0oSTLAFO66CaIU94
	QpNtmEJSYyVmK24H03JvPh41vy0TbpsM6jPO46G/em9/kZBfuChSbzWhl7OX/8wqq1niChBsADtbr
	+1EkfnIg==;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRl-00000001VOM-1jOS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:51 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so24639275e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=DlYGQ26JbaGlv7NSq/gmG/H+m5gJN45rPrPE/QnB+5d+r60ElF6tNMfRb3oQT44UOb
         cqjEnkLBWzGR/5iMW900OpCVr+lvzFwh+/NG/sKntipiv/+ppwdY+knCqI7BW/5lXHEM
         l5Dmqeg0ieaTUqf7vHAXkzASl3CAVZqJHjs4ycfbhsayrwnU6nUzmBBb7kD4uApMqyJA
         E31b63xW7uYGpvcuz2TJ/LgRg1pYbg4VSkbfhax9Hq58MRkpp93t+GRvAPL5ECvVIPN6
         c5WusbIv1gAPdE5hs3HUR3fGhr4HzUeeRwwFWf7o2SfoSA0EgyW4TdPyj9YRfa3GBuak
         V74w==
X-Forwarded-Encrypted: i=1; AL+hErHcEymMqSIL9d9Dkxe/ua/ghVgKE5oWpfyPse+dKWp7O/g7MSXYTp8RiaE2yThV0dSjLtPix7TTRRD4xweCGBHt@lists.infradead.org
X-Gm-Message-State: APuU4Z86Ni9LAusAkH3v60CE00vTCKt8Zm4i4xtJcxi0dPXhnz2990pv
	F8YN5BbTdxJEjrt5cmBpKkmZgjMGq1zIARUk35YyhPRgot0eEWpIyuWw
X-Gm-Gg: AZFdTZflM5vUle02mJI2ft4/o7bxNt42cARKZx6MRw49W41FnYmKUJ9cDKhlT03FWAT
	BmPfebTxbUglvPZ0U8OtOONk6LnW+zn9gr19sqYDJV3OnY/KrBR9lvaPg9JtzMTmDmTJ2Zznsmo
	7/9u382eAupSCZH6huzFwDGOp8YUntuznvmCOrN/xoTllvzg1c8jXOCixjGdtNteyjPnQKCQ8hb
	nH5zbo9uoFEaoGMW8tuEWlHWbgHChmqtn+I7xIX5QIa5FeXNEo4evESSjBJt1Vf0xld57acNsoq
	B36uXa8OZ473MyhoO86GghdCVlN1QUpIaB6iL6WYRr7Ln2PCXdrzsJk6YySu89y9hO7gI6brNNe
	kKIt7oMc85gzePnirmzrDtG3VkhuYedsKpBQ3tjJxQdvBmiqCCCWGo+82B9+FNx2mL2XkPyxIJM
	8mDwDxubRsuva7AdiXY5hXUf/ZcD8vKh8htgTUZZtKJvqSs0yS2zflqrSeDGOxq5TG9O3nl4Tov
	Pg1rPdWyG9Tq9RYiVMmtAhwREmp2QAzKhhkMdRs62DaELUyqMfwQ+btPfeJM/3o/nERvJBEobM7
	RpBgSiYgZxxRyetfxIuMiGNvd8VZc7j/1N2dT6nLd6MBQOK/CXCtg+a0Bpah8QdTnR3LYveGpa8
	EMolvSTekJJKTln7meFljoHzqYPkb+rApIniIrMpSUCWOCA==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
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
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100449_508099_49649DD6 
X-CRM114-Status: GOOD (  10.55  )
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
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
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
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
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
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


