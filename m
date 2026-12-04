Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CF7606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCU9AU6K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq4qqqvc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zRihkFdhvVpv74DT4RkGcuOVqa83oyZiHp2v3UGSW+0=; b=zCU9AU6Kqopp1n
	1Ar1dFlf/QfAMoknJu6Zqiy7azbwlOTyTrfHcIIlfFY3UbFrkDzCSGokoFueIer9kkThl7j8JkZNR
	WUvoRvbOXqCqeDSZbjEu0Z/bbRG75w7yLzZO7YDrpmH5a0fp8PBR0Ux4QmoL43zG1R7uF96FaiXfi
	dfOhJGYizgXeefwY5UTsMe9rPJov4xXB8TIewwVNx3/YQILPEAj3v3qnG1E//QtSFVW9BovUKRCvP
	85btoTKYoNWHeotXWUQ8UWGsVWDGDo68eJNCch+mhpPxpuniyDCovPDmKmItXqnpm9up0CfBRPuig
	lNNE0GIT5CrR/MGkToGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWr8-000000011UF-0eBZ;
	Fri, 04 Dec 2026 17:13:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWqx-000000011SO-0Jzp
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:13:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D07A14342B;
	Fri,  4 Dec 2026 17:13:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD511F00936;
	Fri,  4 Dec 2026 17:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404426;
	bh=zRihkFdhvVpv74DT4RkGcuOVqa83oyZiHp2v3UGSW+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hq4qqqvcYrejg3yEaxw1hsJOp/jofg3gNJYgAxzcsO68uCuC+FGn+rEotSwaTugq9
	 AFtUpUOuSojl7pasVvWjlR6d9EnupfoO8dFkoVn0xgqJ8fWiAB9///I9ABTw2/l2n8
	 FXaQSQyuzWcUj9rUe42Joyv6wAKtMz9PYxhrOC3KANQ4scRCYL76sfDlee2pJ93njw
	 XAYLr/48ZJP9LJe46RrE6hYVort+Ebw48+L/EqlwH1vCt2lPvOPhnAfLlwABTtrTXn
	 5F8q6EJ4strVWTpW34L2zDIgNThpqAncTBWrhdWJ22aw9OzWkJEsvqsjUp1yeeDQqg
	 9kAiFzYjwq29Q==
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
Subject: [PATCH 4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common dtsi
Date: Sat,  5 Dec 2026 01:12:54 +0800
Message-ID: <20261204171319.745792-5-wens@kernel.org>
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

All four Orange Pi H6 boards (One Plus, Lite 2, 3, and 3 LTS) power
VCC18-HDMI from AXP805 BLDO2.

Move hvcc-supply into sun50i-h6-orangepi.dtsi and drop the now
redundant override from sun50i-h6-orangepi-3-lts.dts.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
3 LTS DTB is identical, and One Plus, Lite 2, and Orange Pi 3 only add
hvcc-supply referencing bldo2 on the hdmi node.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts | 4 ----
 arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi      | 1 +
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
index 4c500ccc34ba..7e3c8e88d5f4 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
@@ -82,10 +82,6 @@ &emac {
 	status = "okay";
 };
 
-&hdmi {
-	hvcc-supply = <&reg_bldo2>;
-};
-
 &mdio {
 	reset-gpios = <&pio 3 14 GPIO_ACTIVE_LOW>; /* PD14 */
 	reset-delay-us = <15000>;
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index 0fe3e417f134..f1ce38fb3e04 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -88,6 +88,7 @@ &gpu {
 };
 
 &hdmi {
+	hvcc-supply = <&reg_bldo2>;
 	status = "okay";
 };
 
-- 
2.47.3


