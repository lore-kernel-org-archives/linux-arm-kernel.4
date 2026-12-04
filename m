Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021C6606A682
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l7MiT30r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zeu4eYsb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IkutB7E1wbV7fxQhDXIgw7Sz+zt+f0ChmyRsjvaW9ag=; b=l7MiT30rmh7sWe
	kUkzL8VIqqV8rYMKcHHd5+Ag8aIbYYMCv4qUTsUe8xtdq6bfRMClix4TFBA44ZtRWEvZMtflMf2ps
	prfZTHTUbVRQmIaMLuksT5JSDw5vX/E/YS5XT9gisu0N+BdkCC4DTmPHz86W1++4YxRtnK0H0+xcC
	CnuVz+Q5iEPxHylpuBfAOgOoLRyliWTh7ZvP2sxVGByJBRiUAPVQDG4f7L6bW+HTpsnx3ExsdLy9z
	M+YL0DC/4SVebSrM+FCXiOqr5XebtUhgfn4IGIAsKJXNBrm2+J/OWFtgLjFbMIO1PyHFqOqXFH4qq
	vkpAxCU7wRaXRfq6YJKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWrZ-000000011qs-0Dua;
	Fri, 04 Dec 2026 17:14:25 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr9-000000011Uj-1Hrh
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 104884556B;
	Fri,  4 Dec 2026 17:13:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E143A1F00A11;
	Fri,  4 Dec 2026 17:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404438;
	bh=IkutB7E1wbV7fxQhDXIgw7Sz+zt+f0ChmyRsjvaW9ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zeu4eYsbg3mzGQFyug4cStknT4eIAlQHnU3yyND84PJof7R//UsAthHEnAsuupUfZ
	 ideGnha7WnNwTlDbHeiSMOlVHOYTvb/magLHMsLE3ebEys34asZmYkhUI6UCwBN26p
	 fxq5yiYdQ3dnui+OJD8JP+UZXOV7CrqqyC0bsgd/T6sCSM8zJ2al6H1lxhfCyRxD1L
	 77/h5yoxcVdtVQ2woyqqxYvZwHSufHvMLzZhYcj5syI4ms8bLFjrGVF0j4sRouuSiY
	 nuUVQ7k/DR8iGL01CVHyPHE7x2t27rJr1mrj7gm+KJAzX2/fMzgux5FhMi6DEBAehc
	 j/Lx1M9hz01eQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS
Date: Sat,  5 Dec 2026 01:12:59 +0800
Message-ID: <20261204171319.745792-10-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Orange Pi One Plus and Lite 2 schematics, AXP805 ALDO3 is only
connected to an unused DDR4 VCC25-DRAM net (both boards use LPDDR3).
On the Orange Pi 3 and 3 LTS, ALDO3 is shorted directly to CLDO1 to
share the 3.3 V I/O rail.

Mark aldo3 as unused in sun50i-h6-orangepi.dtsi and define it (3.3 V,
always-on, named "vcc-3v3-2") in sun50i-h6-orangepi-3.dts and
sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
One Plus and Lite 2 drop the unused aldo3 regulator properties, and
Orange Pi 3 and 3 LTS only change aldo3 regulator-name from vcc25-dram
to vcc-3v3-2.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 9 ++++++++-
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 8 ++++++++
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 7 ++-----
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index a571fb1adf89..67fe3adc47dc 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -46,8 +46,15 @@ wifi_pwrseq: wifi-pwrseq {
 };
 
 &axp805 {
-	/* ALDO3 is shorted to CLDO1; both inherit regulator-always-on. */
 	regulators {
+		/* ALDO3 is shorted to CLDO1. */
+		reg_aldo3: aldo3 {
+			regulator-always-on;
+			regulator-min-microvolt = <3300000>;
+			regulator-max-microvolt = <3300000>;
+			regulator-name = "vcc-3v3-2";
+		};
+
 		/* DCDCB is polyphased with DCDCA. */
 		dcdca {
 			regulator-min-microvolt = <800000>;
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
index 27bba0455093..435460af174e 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
@@ -42,6 +42,14 @@ wifi_pwrseq: wifi-pwrseq {
 
 &axp805 {
 	regulators {
+		/* ALDO3 is shorted to CLDO1. */
+		reg_aldo3: aldo3 {
+			regulator-always-on;
+			regulator-min-microvolt = <3300000>;
+			regulator-max-microvolt = <3300000>;
+			regulator-name = "vcc-3v3-2";
+		};
+
 		/delete-node/ bldo3;
 
 		bldo3 {
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index de8f570249d7..668fe0f4fd2c 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -167,11 +167,8 @@ reg_aldo2: aldo2 {
 				regulator-name = "vcc-ac200";
 			};
 
-			reg_aldo3: aldo3 {
-				regulator-always-on;
-				regulator-min-microvolt = <3300000>;
-				regulator-max-microvolt = <3300000>;
-				regulator-name = "vcc25-dram";
+			aldo3 {
+				/* unused */
 			};
 
 			reg_bldo1: bldo1 {
-- 
2.47.3


