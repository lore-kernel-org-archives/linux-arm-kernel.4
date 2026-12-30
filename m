Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6345606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tNOGvSOv;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=kTxIMGef
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q9YKmOslcnWsxZ5aR91R4KxkYV8EKJropT+l6GdyaF0=; b=tNOGvSOvKEMZhQFfMe+wwa5oXV
	s0KXh0DmKVvLmfKIwEp/NVsceUU1lYN+AmQNWSnqF6pOjiZ6/nCaClHMav+wJtSIJE+ZTtbBzf0Q6
	UWN64kQ/PHlyek4ZSafJJ+YBTa0wHlUl6S+eJ19ElQUwpjr9/9k+bQAqRGo8HmUznz1SDgyKW8jad
	w4EJBr0+w2RRzR0tuM3DFhaJ8G5ThhtS5ju+mTWzD8fsi1Rho0YhR9JNYh/7wgHJ9o7iUkklll/s0
	UaLLX6kQllxwL7BscGko4far8R8C7seKg/MGrwTsALNcTEOjPj/vOgcbtLM6xIzEX82CRivU2dneO
	2Bo/wBZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1qm-00000006RvO-1GnR;
	Wed, 30 Dec 2026 22:08:52 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj1qi-00000006Ruw-2t2U
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:08:51 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F2E76108AA0;
	Wed, 30 Dec 2026 23:08:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798668522; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Q9YKmOslcnWsxZ5aR91R4KxkYV8EKJropT+l6GdyaF0=;
	b=kTxIMGefX+kcaS3zT5VSZ20WA1F6Uy5Vuac0cEBBgS4DFjKEnK59KkHLLP8OdbGSTAk1dC
	YrEfoeBs+69ktAaTUf4CWS91mF0TzTV5PQrXFNcSbQhp8fq9xiZUhCVxyt+vNPG9LSDNWL
	KCzVrCl5xLj+mx+lfdv8xROuntTl7QxQz+bxij9vw7ox55GhiAYy/hVhqNWrvPIf6lcoNc
	VtQAY1XZ9STyrEJhkhG1elDqQ2NVJfMzY78X6jjHthCo7V5eXV7AysJExO8rWIfxlWetdm
	nzHeCP+F5q5PxYlhLZmaOa647FmUlJ6RB0hnx3prX+o+Dho76nA17aVjDjZYkw==
From: Marek Vasut <marex@nabladev.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Marek Vasut <marex@nabladev.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] arm64: dts: imx8mn: Use C style comments on ifm VHIP4 EvalBoard
Date: Wed, 30 Dec 2026 23:08:26 +0100
Message-ID: <20261230220838.353606-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_140849_465561_5CD2C0CD 
X-CRM114-Status: UNSURE (   9.34  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Consistently use C-style comments in the DT. No functional change.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
---
 .../dts/freescale/imx8mn-vhip4-evalboard-common.dtsi | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
index 5cb7f0af29c17..9ef2bdefd1dbb 100644
--- a/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mn-vhip4-evalboard-common.dtsi
@@ -185,15 +185,13 @@ buck2_reg: BUCK2 {
 				regulator-ramp-delay = <1250>;
 			};
 
-			buck3_reg: BUCK3 {
-				// BUCK5 in datasheet
+			buck3_reg: BUCK3 {	/* BUCK5 in datasheet */
 				regulator-name = "buck3";
 				regulator-min-microvolt = <700000>;
 				regulator-max-microvolt = <1350000>;
 			};
 
-			buck4_reg: BUCK4 {
-				// BUCK6 in datasheet
+			buck4_reg: BUCK4 {	/* BUCK6 in datasheet */
 				regulator-name = "buck4";
 				regulator-min-microvolt = <3300000>;
 				regulator-max-microvolt = <3300000>;
@@ -201,8 +199,7 @@ buck4_reg: BUCK4 {
 				regulator-always-on;
 			};
 
-			buck5_reg: BUCK5 {
-				// BUCK7 in datasheet
+			buck5_reg: BUCK5 {	/* BUCK7 in datasheet */
 				regulator-name = "buck5";
 				regulator-min-microvolt = <1800000>;
 				regulator-max-microvolt = <1800000>;
@@ -210,8 +207,7 @@ buck5_reg: BUCK5 {
 				regulator-always-on;
 			};
 
-			buck6_reg: BUCK6 {
-				// BUCK8 in datasheet
+			buck6_reg: BUCK6 {	/* BUCK8 in datasheet */
 				regulator-name = "buck6";
 				regulator-min-microvolt = <1100000>;
 				regulator-max-microvolt = <1100000>;
-- 
2.53.0


