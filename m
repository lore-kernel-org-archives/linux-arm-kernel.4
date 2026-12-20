Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23B3606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nX1R/OSG;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZDaH8m8W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wDcpTiEpJmL1AtVaepajzb6Jp7edSLR9ZepzLv8VtA8=; b=nX1R/OSGWpQnfn
	LFlk8rTV6T5wE4FRS++/m1WWO61RALgbV7sZJJRSm1rK2wzGj+GZ3g8qHGC8QjkiscdUl5mDA4iNB
	u+VsJa2VEVXPyRXmB8DmszlOj5vMr9frg7YXsTInJ6vaFmH+A9fNUEiVFk/xyAS/7dA5gRcuxPC1P
	g3+oH2g3l09h6C8mP70Hu5u3USqNrBGn1Zj0UfQ1eSbwGt/vCxh6RUIORVZJa2BD88NCDckcTA8yM
	ScDwrWsuZ2X/WIRnXeoVTm0oafnltWQE6UC6aG8IAeUf5mjoVUQLM5S9Mb63cGvj5ztpaOXhYaFBd
	0UMfJ+zMLufxt2aPGwQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPQE-00000006pxm-2rHX;
	Sun, 20 Dec 2026 22:30:30 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPQ0-00000006prR-3Bi2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:30:18 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 89DFA40105;
	Mon, 21 Dec 2026 09:30:07 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797805807;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wDcpTiEpJmL1AtVaepajzb6Jp7edSLR9ZepzLv8VtA8=;
	b=ZDaH8m8Wpg/DUq5FPxVaN+1Zq/ZaGUyqArI00Lgb7tViqYOyjiHPpB+s4rMV3xDxMMvfJP
	i4MxyZP25TOi3gGy5ARAUDoCH5ke1fnnkgwh//+uSbVhQ8iLk4wiQvJjX15hWRtKZBffx+
	nA1353PwpIlvhMim2iv/YMiW0UDzLZxs/fZU0XiHz7QUArDLUUtegE463nccBXZzDVxuIK
	FnfOcwm/h0WrslUGB/wrRUFBjElOgnjhLXABljCEnfToB8giu/zmSDR2Axa8WEtAhcBu4c
	Ew2LqdGszQS7yeLHsivQHLBlTM3rpa1ZTgOKrDX81ai31SiJ9zldHNihhaGwvA==
X-GPT-Reason: Legitimate technical/development email (kernel patch
	submission), not marketing or phishing: the subject "[PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes" and
	body describing MSI-Lite MBUS bridge power domain nodes for the
	Allwinner A733 SoC are consistent developer content with no commercial
	pitch; the From address alastair@d-silva.org matches the d-silva.org
	personal mailbox family and the Signed-off-by line uses the same
	identity, so sender/From/Return-Path alignment shows no brand impersonation;
	no URLs at all were found, eliminating link-domain mismatch or
	shortener red flags; there is no urgency, countdown, credential/payment
	request, or scareware call-to-action; authentication results (SPF/DKIM/DMARC)
	are not shown in the provided headers, which neither supports nor
	undermines the verdict.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 21 Dec 2026 09:29:37 +1100
Message-ID: <20261220222937.3460442-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220222937.3460442-1-alastair@d-silva.org>
References: <20261220222937.3460442-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_143016_962764_AE0F1D97 
X-CRM114-Status: UNSURE (   9.74  )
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

Add the MSI-Lite0, MSI-Lite1, and MSI-Lite2 MBUS bridge power domain
controller nodes to the Allwinner A733 SoC devicetree so peripheral
nodes such as USB 2.0 and GMAC0 can reference them via power-domains.

Existing mmc0/mmc1/mmc2 nodes currently rely on CLK_IS_CRITICAL on
mbus-store and will be wired to msi_lite1 separately.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index e2222379765c..b1d231f1a347 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -546,6 +546,42 @@ mmc2: mmc@4022000 {
 			status = "disabled";
 		};
 
+		msi_lite1: power-controller@4026000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04026000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE1>,
+				 <&ccu CLK_MBUS_STORE>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE1_AHB>,
+				 <&ccu RST_BUS_MSI_LITE1_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
+		msi_lite2: power-controller@4400000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04400000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE2>,
+				 <&ccu CLK_MBUS_MSI_LITE2>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE2_AHB>,
+				 <&ccu RST_BUS_MSI_LITE2_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
+		msi_lite0: power-controller@4600000 {
+			compatible = "allwinner,sun60i-a733-msi-lite";
+			reg = <0x04600000 0x1000>;
+			clocks = <&ccu CLK_BUS_MSI_LITE0>,
+				 <&ccu CLK_MBUS_MSI_LITE0>;
+			clock-names = "ahb", "mbus";
+			resets = <&ccu RST_BUS_MSI_LITE0_AHB>,
+				 <&ccu RST_BUS_MSI_LITE0_MBUS>;
+			reset-names = "ahb", "mbus";
+			#power-domain-cells = <0>;
+		};
+
 		r_ccu: clock-controller@7010000 {
 			compatible = "allwinner,sun60i-a733-r-ccu";
 			reg = <0x07010000 0x250>;
-- 
2.53.0


