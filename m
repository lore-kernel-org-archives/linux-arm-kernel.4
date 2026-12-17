Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E69606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bYwvqQA1;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZmXqnkaF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=; b=bYwvqQA1Qs0MA0
	THYCaajj525YRlnALn7XWjwca3xq7vc6vCT3210K6fa27YO2FNA7wk+1l8ANM8rFQdZxIacMAvCfn
	ZL6+EYj0UvP540fPOAYxjVHYUJxHE19HlvEzQRBqMatQdCxTOSgHvQg6WhY7+lHFfxJ1TVDOgTBx8
	ZwQdk7jmavcQ7/OIBhemUP97gX5W7cNmzdmLH0mQyGNjaHpQxqT2yw+T9y/pd7cmXH9Dto6ssYOAr
	zMIKd3Dx6cRbaMixyKh2fBRA732HJ9QyxsnTp7xQjC64ZLszxgjepIYawJrFM75gxxK9AXebfl8en
	a3an1+9MHKgQ9lka/G4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4F-00000000cro-3dhC;
	Thu, 17 Dec 2026 22:35:19 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3M-00000000c80-0CKt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:26 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c55995a9ca3so182735166b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546862; x=1798151662; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=ZmXqnkaFtkfvhw0W+BeshradwRRma5wjmoZUA8UGHPcyVp4wxy1Ynyi0RvmZpbUYu3
         5w/vHBYXIN75hbU3sAIGW3u/8C7YYdOKiBXzEcRXZsPlJUeMva/mcyTILC9ecFMDdNh6
         g49FLROHanwA87gSot8Qjdctp/+TjQmUKHU6LwRCrVCsxJcum5Qiqn6hjlZ1irHVd/dj
         rqBrw0ROmXktVlN0yTYoykw9nDBokhjPxQFP3WXeAkGNIdwEB9q41qMXMNXp/i6EQQoI
         YZqKGRv4c0A4jdLWQM5ospP7tzYdjzdSCBahjQZni8WFzitdLtqV56fVP6Ysi5JOlYlk
         TopQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546862; x=1798151662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=cCg2BNYf2joPTFXtpFTujYViYG10upJGX5LDtLJ8qE7RkdfBqSdMAEFlOgfm97+pGK
         pnYdqmAoW3WfeBrVHnWsGc9g8AGyx5OjJjxdIX39rqhnweI60DrJWmyAtzUL7w6GVyhZ
         x8YEFsgJosCMlwUT7mszFQl3WuNqitnM3c16rXNK4iuc8ax9fQgYv+rcCDh4Yx3qt7lz
         Bx26hmz9MX9bvFBYfPwkW60ZY2gF/3t7vNnh7PPazE5sR/uYjzuHHq3us8sX7tVpnhH+
         afdRVjsgI933reop86REaUCcf5VjZgq8kaOkPa/vlg8rC2DFFQ8xwzg35mSk2uVT+p7M
         g2VA==
X-Forwarded-Encrypted: i=1; AL+hErEGfbTfhae5Xmcp9kSI5nX6GmgAUDD2yvlpDWEwHYNiK7nQh088kqlHa2JL3wNyEr524Ds1IPG3KBwgPnn+yOVs@lists.infradead.org
X-Gm-Message-State: AB4q+uHlxvV4lUIbqkxLJZ21UFqyAYar7ssDy03eMqiNwFS/1F4Ku8wH
	yUWtgy4eQ584mgCEMeh5rLO5+FuPBidRW1ztL/yJrikzOTEgbK2ZlJix7muaopYDqqI=
X-Gm-Gg: AZFdTZcKIuQ1VJ0qSdM9iKcs6lOf43RDDC0Uwf2A+WVi0dHMCp9CSnQzyCnZAxw2boD
	2aho8IAuBb88OJEjW06eOTzyKumq6PYgFlIWmLUz/IFBtFjU3J3LuEv33AI3DrPvE2qFP5lsc9C
	3ZVrgRgO/Qgn0dIBQe4WT26/a6AoCxoSGnOUud1HnQC3fx7zajUXvESKVGyWuOJJv+/gVXvDrG7
	8yY0bfNVV/pN0T3F6i+F5P1sYWEpJrUPZLuGZgBj50m5UQpLunDlIvPxpk8arS7U8BFG96sQkZF
	xzk68mhTHSc2w3UlGPkZwnmsLbVr2oJWctlfn69mJDj7LYiIHGC0hrL+Ws52Kr/RryfXLqU9OFE
	/LvBaHgocsL0UcCsIYg6yXigDVcqvIk2P9BcTYCZ/leU6+HGGtkRGtPoAqBRVEMIsJXPGGExQah
	OIwOs+BH/lHqI1/YYvRmLq8rgDOz5aAlecJZYNZ89XaPTjT8R5I5FDMHaeeU0IBPwIAtU1GbOiX
	BIyFH5/4S7YY3FldtX5z9UhmPEGnOYXc2kmzVeRgbwkq7W7GoKfC3whRlPHqyPNiD1NEpyhVf5L
	L2VM6660HG+tvtymsGGUVRRvNhiZu2KxHwmLekjUneqTFfP07Ngf5kw1HzlfR2HnT5P01a0smeN
	/Fis6sLEXnJCp7DGSFXPjQhfNd9AEEp9dg2WlAGY=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr233077766b.16.1797546862113;
        Thu, 17 Dec 2026 14:34:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:18 +0000
Subject: [PATCH v2 17/18] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-17-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143424_132554_51831149 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog


