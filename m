Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F60606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=keIAheJ1;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=oZZ/MWzl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n7L1B0IT7NP0vKOxgV0S0yEmWQsBTCsWlO1dTa/kmrU=; b=keIAheJ10jxPmi
	qE42vVR/DyAD1NTuypIy8pJSKxSd+5d4BAzDIcZKM3VZ7so2CcA3TPocW5tHzREnIv8aAXbysuoNB
	xy/+pIZeFJmieRpsXO4QfUOVlqv2QNBSa7XrF0KpuTpBoYN6WJZwnN0r8eP9RPD0xd4qTrM3FB4iL
	aaCjQhXtxwCVvIefgUe1Vwj/bbXTwC6hM3rWvyNiVhGThq9TF/JbFEcz4PwUX+SCvsh8SzOsRsKeC
	Ygfz6bJZMMSIwUlDBanhPBw3lf0KKsVT7GkLUTkETVXv3V6zCqjzgS1UIFAuQOZOxpIkHKjI3sI/y
	6GkFmLy1V4fx2uyY8chA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrwG-000000034pD-01rT;
	Mon, 30 Nov 2026 03:20:24 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrv5-000000034by-1bAZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:19:18 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 0199345857;
	Mon, 30 Nov 2026 14:19:04 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796008744;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n7L1B0IT7NP0vKOxgV0S0yEmWQsBTCsWlO1dTa/kmrU=;
	b=oZZ/MWzlh8y4BLHSbi25GEVhGpge8upVzRawOQpctwaRgEEKZ+IzPne6JJ8tfHECT2D6VH
	jjSbIPAUDWGIvbj3fz+DcmXA1lJ0uaf/C+i+YQx+7IWFbSuOpjxLYqYf/76Vftw3m5KaSB
	HI1VKJwMx+kuiiyFoW0v8QwugMTrCUo/vCEgs/QUWKpSxehg5vySdcY33vUV3bu0SzsoKM
	i7YLI33uWe43tEoi0Cl/KiEn38kNHA6nNJyLq6Atv2BwYr4+4CjlOD5BWg5b5+Kp226NIw
	s9jeg5Ex5ZXVNJOkvh3u5YhTfk5FrGD/HGxU/DCaHCelJdAc4JZyrqXzxcw6mw==
X-GPT-Reason: The classification is legitimate. The content is
	a technical software patch (Linux kernel/device tree) which perfectly
	aligns with the personal mailbox "alastair@d-silva.org" and the
	sender's identity "alastair@d-silva.org". There are no phishing
	indicators, no links, no urgency, and the From/Return-Path domains
	are consistent with the recipient's own domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3 3/3] arm64: dts: allwinner: sun60i-a733-cubie-a7a: Enable SPI0 NOR flash
Date: Mon, 30 Nov 2026 14:18:40 +1100
Message-ID: <20261130031840.3709230-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130031840.3709230-1-alastair@d-silva.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_191911_676573_0C5D2876 
X-CRM114-Status: GOOD (  10.29  )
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

Enable the SPI0 controller and onboard JEDEC SPI NOR flash (Winbond
W25Q64FWZPIG, 8 MiB) on Radxa Cubie A7A, supplied by AXP318W CLDO5
(1.8 V, vcc-pc-combo).

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../boot/dts/allwinner/sun60i-a733-cubie-a7a.dts    | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index 9017cadf6c6a..d50d3f99d5e6 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -378,6 +378,19 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pc_pins>, <&spi0_cs0_pc_pin>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <50000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.53.0


