Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A48D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:06:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RYOioHj1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE3q3lae
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Zk348rISyGfyMIzM1Gl7sDrK4b+CvIcQizVvTrQ2qXo=; b=RYOioHj1IvqZfR
	kFxiR8Ayf+pieeI16aOA+5VuLTiGYnKZ6OdamTIS8JDnHvUmgv/LfHiUMM1/Q0SqyOQ5jhbMLmDR2
	qE/TteoQVVp6juKqvzCYGXybDgLEukQMXNo9sSLo8ugUVPGSjInQYg7veaEkVHWJZ1MmUb2TPjnKW
	/cYTMGrceh5QlRBMK4tKrleXvK13LEknWkjekYfxhT++1VSfPrDL2LRPZQyfUvCqvulWVKlxy5QPj
	yi1Sqqn1wMptSWIDvtxcwOwawUMhmb28jlSWNPxpbGWtRzw78IwASuo7SslVpePO0m9Y2JLQs/9Al
	ElH+I13gr5OxK8pSTlUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr8-000000011UX-2Id1;
	Fri, 04 Dec 2026 17:13:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr7-000000011Tm-1QvO
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C51BC60E4B;
	Fri,  4 Dec 2026 17:13:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75BD71F00936;
	Fri,  4 Dec 2026 17:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404436;
	bh=Zk348rISyGfyMIzM1Gl7sDrK4b+CvIcQizVvTrQ2qXo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hE3q3laeSLCv7B6QG0XKiMvTxQYS381KWGTneSuaPAu8bx3qCt2tHsrKXwfOyWrT/
	 We21HTK2vVugp2badNogNw80HgLP3ztPBlhtQr0AKIgbFyHlHN4Fqwsh+sIsrQ6a7D
	 8Uzfa5NZA1L6EJbKQanxog7LAlxjT2R/L7EfBuLroS5wWc+102CimkjYDbrOy3RHr1
	 ls/tgbzA/SFGaS5/ukytf2Zty8FzfzOfi/tu9YZuLkm8tSASvfPd355IXGpqDP8d7h
	 60EN6xhCIPQYOxHaZunzrR1ezYUsvz0jFzLH9YrAqgEt2eMSkUjMRzFRyvQPm/xTZI
	 CwZFXgmoa1Vgg==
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
Subject: [PATCH 8/9] arm64: dts: allwinner: h6: orangepi: Drop board model and compatible from dtsi
Date: Sat,  5 Dec 2026 01:12:58 +0800
Message-ID: <20261204171319.745792-9-wens@kernel.org>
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

Every board DTS including sun50i-h6-orangepi.dtsi sets its own model
and compatible properties. Remove the leftover OrangePi One Plus
model and compatible from the common .dtsi file.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
all four DTBs are identical.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index 7e97d72a7bfa..de8f570249d7 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -11,9 +11,6 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	model = "OrangePi One Plus";
-	compatible = "xunlong,orangepi-one-plus", "allwinner,sun50i-h6";
-
 	aliases {
 		serial0 = &uart0;
 	};
-- 
2.47.3


