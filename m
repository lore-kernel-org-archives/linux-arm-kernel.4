Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658BE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=geQGyZdN;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pESDQx4N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=; b=geQGyZdNEaLNvq
	Evo3FQ87+6Ve6V8WXmnNTUm5qdz6m18x638esimfKawz65XU2TNvz3cmyt2FDJe/p/JFDjfn7nuzM
	APEiIEbKCl/E4ihhsBrJM58f+okP91M7H1Gl/wL1bp+2h3LIVOp28aMyHPufRpX2G2xyVI56w3JhU
	mJ6Ce1DgWMFLEx26YLhLZu9hBTyxE1yeuNd7I16GB1Mur0FstBlbVm/LDgJC13OlLLYd+aWmxNO4V
	qtvRYJUG+DsY+iMPSeyfQZYB+JjMqBN/xRTCB1gxuSLnnXdVR5u20cHGtK4l9O5M8YWr+CT8l+dvD
	Opruwv/rq0mZ1GOoWMpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4G-00000000csv-2OFO;
	Thu, 17 Dec 2026 22:35:20 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3M-00000000c9i-42l7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:27 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1675754a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=pESDQx4Nh7g6BgxRYSmxBXcKMJUMvBEulvWsWSPPzRvk7CKtsRwk8Sps3A7QieY8ro
         qO7YGTCnTWpr+tuVcXuvE9jjIPzDNLv6YJYODav6ZCOzI/+D4ADCc//WdctYEa6Pm9JH
         vPmZTg9C46VMI2APYnijyY1MEqlY+YXuwYprUXI6WTTqvOqRHskwB7J2wVtP7HPNSswe
         2DdMxpb7fO/+6cMaLpztiZlXMb65Me8DOLcOfhAwgCMI7c+Dm9cvCf8EsXDxk2FQbyNB
         GhqDZitW0D0B98ytQumdnyDaNVpcbbaHWqvkRx8/pk5thIOKvPGimsMpi6GZkEahXx8b
         uVNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=rXkUn14BvI9QH26CTF3NaKy2poavthP27S2ZPrO7XSbdgA2j5EP91bbbkUTq78iRiy
         34jtmA9AP23jc49oxgAO4vtixrx463zlgso7xmsySBySwVfiSbFfQYIyMlQm/6Kw9yq0
         DbW2mBgcoXHlf6eymCTLQ+K3tjNTi182rWL5icIyaFuiq9G+4oFsMrdrLHH4y30NOnv3
         IkfKrUsIC3QriV7uS9MeAMPYLx6KT8mL5OncohEl7hy04AEkCzKVOECRMk3rPqWj5LwB
         b1vVpWd5W0PjGGZ1amzfEJpOFESUTVFfF+WEWyUKczDWJ/2ckkNCGpQdPmgCOmlQwPIk
         Y6Yw==
X-Forwarded-Encrypted: i=1; AL+hErF+JUcoKK3d+Ua3Izo0tNyq848aSEJL22PhS5FyzMPWiOF5+m7D6IoAdW1CpigYYHTY7m3vvyWgwYAjduZ/Swci@lists.infradead.org
X-Gm-Message-State: AB4q+uF435DwNKc6dCejmlRPXn2ryavl9yN7LRWFLQmP4fynXOMcTBIK
	QRhSjMxpx9sep8o5myAVQlTqjS/zOpnFcin6RtLb3JmFj7pmiKMBoKzW6gxc835iXn8=
X-Gm-Gg: AZFdTZf1Wy1p0BmYCy4ZImRRMXNXjnUBgHO8v5oSW79d1rVr9QI5nnsnYoiT+v2dEDX
	nBMexfus68YU2AHZVt8cJ1ms0N1p26u4d1bttqYJRzFNqLzi+TntMIIHsevkJJfDVUDbWbxlCdH
	sdT3KkPvgrnSD88ZJ41J4Zmv6/Q+YxZPrsPJRT3TpNwKOrIPaVBRw2LQVPK4Hwnw8sN8qYL4v/1
	01NFJxtIol5gi28KWHYPz8Yxf0plMhVN/EG0ZOu0fvejrlrpHX6W6c8u0Jg+dStdtbg0TAeB2Sv
	mlzof4szuuRBAQgkja6yXXfsuNQUimTfMG4ZouCFvJ7UrKL+EerEVIi9GXg5OIyY017dpJYhaGr
	StDZF6tF4Tth00IHopvvpvxEWSp+mhiJ4k2uAoWTnWcaDaORo1T8JARsO2+P9mc73VNbgHxHxRf
	ub6r7mt1/V4M2845FSsoWraNzLR/pMq9825RAmiExVnZqOkm5DL+Iw+3XJ4rrxVbPKW98/eckGv
	9goa5TwDbF5J97nvBKsTmee9iz3FCgcKPIr133qtKProDeV6YZneFSvjCliCzZQGYGEPDmHdzNY
	H6NvKSavr3cxFn1MLXMV6jXN8ixDnvYETWdy+vwmkUsPwh2KggVs246ZYtW61oUSUrIFgMjSPKE
	49eYOLZ+V8oZsXvqqpquYKVTCOtz5n2Z27r+Ma+s=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
 and hwmon
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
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
X-CRM114-CacheID: sfid-20261217_143426_409011_CB2D1014 
X-CRM114-Status: UNSURE (   8.72  )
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

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog


