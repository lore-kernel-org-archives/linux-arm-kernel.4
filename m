Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DB9606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AC6JgMLK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYOLdb1U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=; b=AC6JgMLKzby9EU
	7wOetmbBvaJNarXcKPplqA47UfLOmorA6cG7FE9QyCNQlx9knyqc032pYmGmLX5ohU8N2w18c03s4
	70K0/OiDUlm9/fXVdXY610iPXa8irKLip63iIsueNG0CFPI8hA0NEdejXvnCRZIv9SsIufVSnoLag
	v1y8LizWCAlPesVfcoGKeMhELaR+9oNpVYO7KV88KD3jRZNvi1dvW0MmZwPfaQAq70jbcvD8zZGQn
	5PovFSHCuQp/yhm0tT1noOPG0f1vcrQUEXddi7hasj7iTJBRjjkneR25xYuvURFyvMy2KKJwq9jPr
	OKVvV990jtCKNb/K08CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxW-0000000Gm5H-0IRa;
	Thu, 17 Dec 2026 12:51:46 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAx0-0000000GliD-0luB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:15 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so489491f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511872; x=1798116672; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=HYOLdb1URDIDqEW2Ubh4WlXQOxAsgDSVlelUR9TeEpSJ2i6IbC+xu3zMV7eM+MLkTU
         Wu2i4o8eVlc3Q4DVTCX1u3DcSc2C7iuZtqRLMejImG3i2GdGc8lSDCZYvJMue2e9RXrw
         WjpAsWk1hn3UDjMUPrvttObvOqJR8g3TNZyr6LkZmWExibFig19heck5mPGw3fRaaTNZ
         luS8e6cuxJuOQXTs8Qz2k3bduMbtsoW/xnHSUkibpLs4Jl2v7R11N5Fq8TJx25aJqNCD
         5yu0fl/qz5OvcauNhq2zG6q9qd3CZs3cfmzF1fG46wDEJQ+Gz2kfZ+7sicPL+np8fdxO
         iucQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511872; x=1798116672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=x9E04ss2YgsT5Wrt/osgGraq02u8C652vk8/mWCPghy3TemCkT5UgpA++F1X9snboV
         5x/1uUhA6cEXhux8iS2ZveL7kpKv0vPYzObTm2+o5AGM5AEGiSzjiuZCo+QrmLpJBvIB
         /WYQwkccBGXAsHyZEaKPXHb3VET5gnSTbETeB1KLlMlH97IGW08dK9tnVAU5b3tm3AdC
         QpM5lGX7UPerK+dxgW58Uk8vVvtSavLZKVXuOBgwnF8LROJSgnnU+tG06FKRxqvaSW3r
         fqP4lNHuZI5nAQ+eLMj2ucnMyWmhCnYW571djrN8m4TLOrX6pWYCOducIHgZs+98K3FL
         3SsA==
X-Forwarded-Encrypted: i=1; AL+hErFIAsRFSrIMBsusiIbziIy+0/sJoI5K5JWhTST12L/Qry/ahM7nGsi4ptsUvw99yFFNRFqfqRZGv0kzIROTdeBN@lists.infradead.org
X-Gm-Message-State: AB4q+uG5u+gyHjnC5egIoNBf2uLNpxxnMP8kNGjDlztK599rAAsyAZS9
	KAwsN37iUIae+Gmh1qVFFjIk/8Bv640mhYsGnGxxAxbKik2RHWz5wT4w6oLbUu8d
X-Gm-Gg: AZFdTZciGOFFV26uSVw5f5uGtIJ61tI2TIme4FH6SPtpEFFbDZTKEHflWG0NIXWui0p
	4Ua3rZu3yXKq5POo7afMK82MFmz6UTr31OACcwdOPNZsLVHU6xANRut8GI0IN/B0DOwRIrdH8O5
	rvu5eFVLsu0kl2wwpZBgGwLgCWjSs1ApAsGA++r9i8IqAZsSVLMDTp0hbHSRMECOyCDtPjvemuE
	zHKS9zBge3Sz9c2Xy1ji4Ad6nECCNo2NSyAZ7hSAa/mIeeMtTCIhE1dhXbmHu9t5ffH9JM485Ht
	GRbkk8xyoK4ZaHoM7qjNrsKYT0NUwkTD2eIOlfxEk1RJ90UszaXf49TaprRPv/PkeCfpwc9eWFU
	zGR9tuLRPzACikQwgpUw4Qvri733MbXzmpg7ZpQFyd3SaocbeQRWtmCl/Onma3HgXOrI6isvepo
	vUEr+OtplsRbu9SYwbvFoRsGJRbotBzQ6VZcPHmwJXhDPwAAI7xleaLFsZ0WP/+Fat66hYtuXsb
	HGnAqU1n34zODn6qY5WXjJO6sP/MNCoYk+dB0mII1qSE33fBlCpG7D76EpJPIUtCYAfaj4Fne9t
	VpeHck9EXIO/Z3htMapqtXADuEVE6Sm1ZmEMFEDvkoganFrqtiWxW5hUXSdNd0IOWRAl1nYbXIc
	pkVsrSRQT5jTxmop3NlEIY1wEVTDA+Awg55s3H+Kqkm9Whrm7f5bCPGE0m5bo0yyN/5/SiCaIQJ
	HI+BHUNZTQfqo=
X-Received: by 2002:a5d:6f0a:0:b0:4ec:7b4f:39c8 with SMTP id ffacd0b85a97d-4ec7b4f3b23mr1814223f8f.27.1797511872012;
        Thu, 17 Dec 2026 04:51:12 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:11 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 12/19] ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:08 +0100
Message-ID: <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045114_251278_849372E4 
X-CRM114-Status: GOOD (  11.39  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

Connect ADC1 to the fixed 3.3 V reference on i.MX6UL and i.MX6ULL
modules so the ADC driver can report the voltage scale.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Group the ADC changes for both modules in one patch. Add the 3.3 V
   reference regulator together with its first users.

v5->v6:
 - Move the VAR-SOM-6UL reference regulator to the codec patch.

v2->v3:
 - Set the ADC reference voltage to 3.3 V on both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi         | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi   | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi          | 6 ++++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi        | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi         | 6 ++++++
 6 files changed, 38 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index 415154c8e19d..e4c3ffff8176 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -27,6 +27,14 @@ reg_gpio_dvfs: regulator-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &fec1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
index 617224662492..cceec59334fd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 13fec4cfe450..14357015dc90 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -38,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &clks {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
index feea24c0e068..3164e05a2cd9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 /dts-v1/;
@@ -16,6 +17,11 @@ / {
 	compatible = "variscite,var-som-imx6ul", "fsl,imx6ul";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
index 369d5d452913..f88209152931 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index 7049ac0283bd..88e64afa0a61 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,6 +15,11 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
-- 
2.47.3


