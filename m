Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16875606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 05:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hoh657PI;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=XqrJwoN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/sgs6O5uG6bur0lkBS8Bwi7NhjhmhznhD3ccfBsmf24=; b=Hoh657PI4LobUu
	e5toIWi94vzbipDtgSHuVLmXOgUQcvGpCuG6c5eTmA+Y1zR/Rdl3O4usYRHhz5SHdLEG4XhRoEih0
	v2Ablxjw/5eLbk75HbVLl8r0hHDeX+xY0F049SAoQ48Khiz6/3L8QUvNsjwBbwLyJDAoSzzjYATyl
	lemYxB58gm30ukaHcv/ueKK24y5t2XuQHl9iwTPVksD0fFre4R2Ej46otj8Q7abilMBO4lPHFFR1u
	6GjJVFh9i28hUdK8KSApZNYmIHjiZAdkRqVNwoYKda4DJ83DAomJ00g2pAzXOcUoceimwDYlvuc3Y
	3RPhdlzB1EhFcePD/Bzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtuP-00000003H5k-3JJH;
	Mon, 30 Nov 2026 05:26:37 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXtti-00000003Gk1-3RVW;
	Mon, 30 Nov 2026 05:25:57 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 92E9C45857;
	Mon, 30 Nov 2026 16:25:46 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796016346;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/sgs6O5uG6bur0lkBS8Bwi7NhjhmhznhD3ccfBsmf24=;
	b=XqrJwoN/YvyRPq1faJi14ScjzUHh4h1Hj3dcH17JpQOOlfleLd2t6UExtMe41bltlFDv7s
	SM11ScMjCM0v8QDw0Hj9JzpruKOOQpD4A0QYHesRn0nTuNl3CNt0FSrZQDy9V39EgDIhMA
	V8Sw4e2nYnf9v/c4zv9x0FNxHpSl9aiQUEXK4u4GqRJnO9hzSNU0TQLVwZHcB0GuTMOJkJ
	Fpy308NvJqy4EMoxK0Zb9zCsmVRoBJdj8aolc9ZyGYgEjiZ7MMx9yXOEDDnVKUdvyZWL6O
	1BKftu5CR1OGpCeMs4xIPxkAgTRjh62I/NbMBBInrsvn8SvJapW2pRKa8ZKJjw==
X-GPT-Reason: legitimate personal/technical correspondence. The
	content is a technical patch description related to hardware/software
	development (Linux kernel/Device Tree), which aligns perfectly
	with the sender's identity (alastair@d-silva.org) and the mailbox
	purpose. There are no signs of marketing, phishing, urgency, or malicious
	links; the email uses a standard technical "Signed-off-by" signature
	and describes specific hardware components (Cadence Combo PHY,
	Radxa Cubie A7S) consistent with professional engineering communication.
From: Alastair D'Silva <alastair@d-silva.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Lee Jones <lee@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 8/9] arm64: dts: allwinner: cubie-a7s: Enable PCIe
Date: Mon, 30 Nov 2026 16:24:49 +1100
Message-ID: <20261130052450.177136-9-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130052450.177136-1-alastair@d-silva.org>
References: <20261130052450.177136-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_212555_959014_1AD6912C 
X-CRM114-Status: UNSURE (   8.69  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Cadence Combo PHY and PCIe Root Complex for the 16-pin FPC
PCIe connector on the Radxa Cubie A7S.

Use CLDO5 for the 1.8V PHY supply, PD20 for PCIe power enable, and PD22
for PERST# per the v1.10 schematic.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
index 98a878a2d739..de69fcc2709a 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
@@ -59,6 +59,16 @@ reg_ps: regulator-ps-output {
 		vin-supply = <&reg_vcc5v0_sys>;
 	};
 
+	reg_vcc3v3_pcie: regulator-vcc3v3-pcie {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc3v3-pcie";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&pio 3 20 GPIO_ACTIVE_HIGH>; /* PD20 */
+		enable-active-high;
+		vin-supply = <&reg_vcc5v0_sys>;
+	};
+
 	reg_vcc5v0_sys: regulator-vcc5v0-sys {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc5v0-sys";
@@ -68,6 +78,11 @@ reg_vcc5v0_sys: regulator-vcc5v0-sys {
 	};
 };
 
+&combophy1 {
+	phy-supply = <&reg_cldo5>;
+	status = "okay";
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc5>;
 };
@@ -129,6 +144,12 @@ &mmc0 {
 	status = "okay";
 };
 
+&pcie {
+	reset-gpios = <&pio 3 22 GPIO_ACTIVE_LOW>; /* PD22 */
+	vpcie3v3-supply = <&reg_vcc3v3_pcie>;
+	status = "okay";
+};
+
 &pio {
 	vcc-pb-supply = <&reg_swout2>;	/* via VCC-IO */
 	vcc-pc-supply = <&reg_cldo5>;
-- 
2.53.0


