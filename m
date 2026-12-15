Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC04606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwHNSTrH;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pQ8Z+mjr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=; b=SwHNSTrHu0rOy0
	RSmVBMzgoL9iXTg3igpqOiWPwn5le5rP/asoaenNp/1PHSJgkrC7a0TnOBI6F+rkFEuBY6cCa4Tu5
	7/hH1QLomStZXexfdxa97HEYz3p3DuILbfuTcBgSb9iOmryVfP3j+7xL+TB3vSreK116fdLhDgXYZ
	fM2wZ+le7y3l1QXQr7b+KqpNTbRCb470BFAvdhAzjRyn3H6kOmMPfREugxjphqQCxu8NL+ygvtKaJ
	hGwz4qE4IfgZRiGiltHMeYb9/+DYbNYsYO5jP7bPvvh2dIVL/SYnsyhsZhEMr1g0L1viRHtF0VajT
	Xlimk6xA00gk29T/cXcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhz-0000000B33L-0WDm;
	Tue, 15 Dec 2026 15:44:55 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhd-0000000B2ns-0iyO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:34 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c530a7692bcso133697566b.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=pQ8Z+mjrby1EtvNF+lxELF+1IV2xp05NI+iQ2wvXieCJvNJUCZ9wjnxrsDckXUPN0I
         xYGyijGL8pXGZh9CiKFT4gmLURRK7JC+Xi32DpQshRJQ5Hfj0Xw3qBca3EGcoazMyzNx
         s/47D+gqsdgPr0WppV1E/QOImSzkRuTTO5xut/Utlk8FubIIibjAXQ6jyTVOIintKYKA
         M4guVJoF0PfHBkrgTfSQ44AjO02CbPDFixnUaIp9G5lYjdo/jB8TD5HUlsx23Nt+wW6m
         ZbQ5+rb6LfCoalWdtWElh08F/WHPkL5h8Rt8+/PjOxSBABhZH2Usmzna7VFqzgEdIjGU
         LePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=SAs1GkTQr6yl/gsgAeZdEC45YHsnJJAY6s6HG4+eW8crXuMBUuUEnDwB31sU8XqmDa
         BPIlZHApyq3k8TyRvx0lH+TSU/0Ep5dyEG9ERJMrk/F7Zr7y8UTZ6MzFJLt6Z0khHo4x
         lQGi8B0DcCycEbQI/TaJjGj1oPPibBsxjp0ShMRoT3lVogVLYngUTWw/j9XrsimNVdby
         S+TSRT5VG6gTrDXWOusPmmWhvjg29kCe85wP1VR53nufNYjQY+Ut1WI6jhGk0gy90jRF
         XRbmV5HhjADEvVf9GRDTolO7u2A2FmfynLq5pd9/368DtJXODPm+0b9WVZzk3rl3CUDy
         yLLw==
X-Forwarded-Encrypted: i=1; AL+hErEKbPShu+a6Mz/Yea9KKJmtjXSNhOr0KDaAXGLChHtgQb+syiJek/FASDfZqIUHJpKIxOaFtutX2ucNAflCPbmk@lists.infradead.org
X-Gm-Message-State: AB4q+uFG5+pNUjE+GKyYU/4gs+nyXRN+GzX+Ol45vEIaD7wCUIvw0jBy
	XykHekDEEasJjL72iWSBqx9kji8s6QYn01GYFPxqNGEUAseCwDRWwc+Kz8PeUKL24mY=
X-Gm-Gg: AZFdTZdjWveMbE/0l09aJU3kDirAVilFqiPjmSV6U5cidElUT+Or/LBKl5kV46CSENY
	uHHhQ7ZJgJLbpFOngj00D57Wj0nq+osHHccZDQBFSWh0c2rEphzPM+vTgShxJU7971qFqB3yOQJ
	gHSIYnfJOL+yzcVDEGfHkIJDhudx+O6SPWcb6FUkIfrf9i/5x1iEm25wZwKDvd9LkeWH08l1u/u
	X1mI3+qfuUEJSsBx4Xx+uaXeZwSqgMOuIR+mjOv9fcS7PpMMXELhUSYJrlWYhVKq53tTKLLRGei
	X0SlO05cApljkswG+T7D6puUtg8fmKEdft56U81aOqtQgdTVgu9Arxoaz5zEw6Ve+zPV4FAsvpO
	V/Hg/XFs25HwByy+Ibr/mV92VrW5ft5FMBQV3TlwtNMRRYIk19zXTR9uUF3UVGAEDQlc0dVTvzp
	QApH7uYreLLKJ4Aq7wu5Tyv9XS4DKvXjqHhMMoF1EdEKoQuxhklPYBb50O3rEE4S7YidLOsEida
	mNSl41Utol8JP6qPdG4OPWUXGgnhGw3IsOULCooDaCg6jD/bPZO/7hWiXLuD2NxrXb075FVHc+U
	okOWNKTGIDjfjZlYwSAclEITXqFF7YDzUX7Yxm/fflufKqs1Wo6tnQWY0nEoBESOX1GQLodhoBW
	uhOrOePezEZs/cFdmcoQSKbmPnizfY8YdtPwmnws=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074433_252235_AC48F5D4 
X-CRM114-Status: GOOD (  10.67  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
2.56.1.987.g2ec0ab4260-goog


