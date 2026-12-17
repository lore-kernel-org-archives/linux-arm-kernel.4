Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF620606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T45EycTe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqMSCsdj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=; b=T45EycTesXZHMb
	sEP3kaX4a4cEux0+haHGnmL9S2HuhOQ8wXNvkc2e2YXnw7vTFxa2Rmco20pE0MXmTTUAdXMdaTp4t
	XEir761Tx4Z5JxwOoFJzXGU4k9l37RUL9pjEmlrpSELdfyeyYSt2XhVSyJUAitlWj4lfqYAt1HjlK
	CWVtUFvl5YooG3qWWrukB3QTgZP8uLK3XQG2xegHvt7tfn+h+s9M4K2tZX+GePaECk+Pk8FmHhj9V
	tN06trpK02ZGcnj2gqNs5fKWSb/EBCpcO6D2iJWEryfVMCYvQELW3wrzuM/Sw08+b0ubpfqYCepSQ
	NVdxRJMhIS5Eiz+nuCmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAxU-0000000Gm3r-3to3;
	Thu, 17 Dec 2026 12:51:45 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAwx-0000000GleF-01If
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:51:12 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5040495e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 04:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511869; x=1798116669; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=AqMSCsdjPJa+GHEgNxcmNuLbweP+bhKb5bmIecNHICeEj59WNFIibBPULmR/PMHc5l
         fynZdeKos8c1PvstKHlW1FPZF7xxEPKnODsYTT78MsJuK9Rd9pg5f0R3eiUWjKOxNW2l
         muqXsOz4yMI+g/G9eYo7rHwcGbjmZJPtpAtHNFQ0kDGc1ckM1ne1kF3uHwD8J1IE7slr
         gmGlTqyVHmditeHsHZ2hUrgaursOFjWinSdeiBorqX7N0q4SA3v8kBER0mu5Y2+4TIwv
         FwTZPahdb9Zazb3mFtbblBZQm9RdR3YynhYC2ha0VJXGSlwjsfySyneKnZHFEPhtIt98
         pX6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511869; x=1798116669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EG6nvQMclp8XoudPH7iABH1oq+1AWmOFK4ng0JaDUoQ=;
        b=ChL3gR/L4HkTgqMO3jVYxg49rPqIeePE/ATiMZjzGpRLDoumxetEqfypHMRRBhFDPi
         QhDaLr0lSPhnAQgj4AAlG6sh7mJ6e9vbo0VrtXj3Hp3Rl8WwCsisJtd0Fn7RQlnod143
         8wJ4guoQZtEoN7VItEIBH1F4S3uln+KFZ0TIAPE0AbrnBgSd0AstWwqzwNT6Gnw+bmib
         hqJ03qfQV9UculuvDxU9vJriXDEu1mOtFf0KNdmCbQxzCXzGnOhSCKZWcLKt0sztUc9v
         X7P5GmAUbfnuzlVfbk71dXYr8pRLX4dAQfwNPSfhsD4Bd+PdL44eZj2SOhiLX7DAWNI5
         gplQ==
X-Forwarded-Encrypted: i=1; AL+hErHe9ulOdt90yGrMe3pbtsIUJmo6kpx0WVTiBEt7IVvjEJOCe22ikL533a1GdNhidDqpEAIxl3pckgW/AtMx3GPs@lists.infradead.org
X-Gm-Message-State: AB4q+uErR7rgZ7+bUHSDSdJ3uRR6wJb0OhuffdOOH2ghf+PMVk7AQnU0
	Usncv0TplyGhulWnmA4F6arO4fADVYHnNkPflsKqv8siR9L7ZVybgC31
X-Gm-Gg: AZFdTZduqi/aL9ZoP3Kp/q2sxAAHHUm69nW8M1rDujOgsHGmz/ClKUMK8XzQLM1StkT
	FKbno7GKkyJKs33+SeRaB1Zc1RKN6NQKi7GNYnZSysjbxizN9FZ1aY5ig5PMPwIC7WjPeikhdD1
	wQx7sDW4ygQv/uOhuQ8hhblIlB56FlspBesTTML3dZD9HsEFxZvsgAmv50WtTlOsyC9IjdOsaWR
	qaM8eoM8W91isvneqgHHxnMeE4XWsyTpnvD8XWxMa/mBTLWVgY2kH69HBiPpkIopR/gzv5uu/yj
	T4YW3Pkx5dNs7EadneXYpRBlx5Y9tATOJge+VWs8JShb2sD+xy2ud8A4uqk5ozv0ksriRYt9Igo
	x50R63YRx2xmkpWUJga5uOCwfNB2RD+snNsCTTJ/9wSdeXdN2fVzI6JsF+LPJwTHCsdlwzPlL79
	ozohO/paOSBlanFm3IE5RMs0Pk47F9lWgQ1ZzKz8iAMl107g4SVToQ/LQVVDLCt4LbbRYz+/E9S
	nxcjObSMHSSF1bGk888BWQFHZwCcC3NcNfoA1vbR2uunLFlHUwXmT/TiBJe7n3Cg7HoJW0eY2rD
	7FYhTEgN6/PXjF01mQoFMwmY49Q1pB32rWz5vwNeCIBWZN/h7n8riigPddIMwrEgm7ErrSi/Qzg
	CMJlFsd1KPKb4XEfcilgIAf8Dya0KEiB0KY/z3PaRF0cPocg5s4Z0hBkTPIB4VztI0SJa+qNmiQ
	XCwuO3TV6AS8U=
X-Received: by 2002:a05:600c:e544:b0:4bc:13e7:f9f with SMTP id 5b1f17b1804b1-4bd9e0cc965mr26757545e9.23.1797511868832;
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:08 -0800 (PST)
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
Subject: [PATCH v7 10/19] ARM: dts: imx6ulz: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:06 +0100
Message-ID: <004b0068cb49db65d344597d34c78e63822c2892.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045111_084092_9FEB6661 
X-CRM114-Status: GOOD (  16.21  )
X-Spam-Score: -1.9 (-)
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

From: Stefano Radaelli <stefano.r@variscite.com>

Reuse the i.MX6ULL carrier wiring for the DART-6UL with eMMC and
microSD. Disable the peripherals absent from the i.MX6ULZ.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the basic DART-6UL board here. Add the VAR-SOM-6UL files with
   the Concerto and Symphony boards.

v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 20 ++++++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 31 +++++++++++++++++++
 4 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..3b541625d76d
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,20 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..8b4fa4e77586
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,31 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3


