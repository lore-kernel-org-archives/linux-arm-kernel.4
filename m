Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF06606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L5nXDPZI;
	dkim=pass (2048-bit key) header.d=fris.de header.i=@fris.de header.a=rsa-sha256 header.s=mail header.b=Q6TkkttG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=; b=L5nXDPZIsB6fjd
	1KO5A5vsw4fZuZ6yIk80NqI39iQSJz0i/79znasDmaJiDLiaRutNGRykAnSsXQ653zCQWYfRP4GaV
	VjJDu0qXK2Z+jcTdVJfpLsfg9wqzCeVjNPiCEhHtvybmfm0giwPoLqZkr13o1EJ4QblbJQk2B66eT
	z8lKwEUtXZUKrysDmKlpWOqPjF1DGL+Ua6KDrEPzFT0qU1KC3B/tSVUK6avDcKIaqnn8kYmPjv15G
	XK4d+UTaxlLzmY0OE9GzkEbfgcOPGFp1PdCIHzOt12IRchPsZlN+iXSeagDEXsILD1Izvf0tbskbA
	kY8ANz38pbiljbaQhj+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVz-0000000FIX7-0KVt;
	Thu, 10 Dec 2026 13:48:55 +0000
Received: from mail.fris.de ([116.203.77.234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVu-0000000FIRe-0Rkr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:53 +0000
From: Frieder Schrempf <frieder@fris.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fris.de; s=mail;
	t=1796910524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vzxhQ+c11OjhYn4/uOvSNaZ/T9hugYqSwmGHNVrnwJU=;
	b=Q6TkkttGPVaEzyTMUsPim/QOB0P0TXtSvZZK+Er/Yl350zeFWqYH1oe0Va2wkdp5ZKqzpa
	3rs3PV3b1jxrTGcTUfMfASHKUKFv7D0Yt/1RLwp63DcML7hQhn/kU3MRvOkVsUxnFhl8St
	XAepn0jQKhPX0S7ShxpJZpdipwN0AJKXnRt1NSg2bWoLld/GbwXpTNFF52rHwOINJcw7Zk
	GPKcSb1KT7DybugUiq1UJn01H8CGeSqWFBAFGmgehrq4cn9gmJi7RuaOo5VED+IjRoQZKl
	wpAcwrkMxdAxeOurkCSnyvXZhfvvWyBTWM4dra6jVQzHHVEfnUbsU9Wf85bZjw==
Date: Thu, 10 Dec 2026 14:47:58 +0100
Subject: [PATCH 3/5] arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO
 descriptions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-upstreaming-2026-12-dt-fixups-v1-3-48b145dd6975@kontron.com>
References: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, 
 Eberhard Stoll <eberhard.stoll@kontron.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=1170;
 i=frieder.schrempf@kontron.com; h=from:subject:message-id;
 bh=L3HSRwulFaT/cQUPiU7BOrsq5jy+TCXrUtxzm45Yymo=;
 b=owGbwMvMwCWWWSatKlDTJMZ4Wi2JIVtq7c5TlwuNGmZwWpbzCrxY2hT2fjXf+WqHb1Mu7nXcu
 0I4ZlJsRykLgxgXg6yYIosUv8VrW7NYH/lj1VEwc1iZQIYwcHEKwETKnjEyrGyyZX55TDil/Fxf
 2YG5NpuX7+cU/DBxTZGD4uLvW2bqFDP8r9fo+dy5c+GV/q9n9c8buIcc0bsnsPjuj7hHpbuUFe4
 GMQMA
X-Developer-Key: i=frieder.schrempf@kontron.com; a=openpgp;
 fpr=1A0F38EB3D365D4C1FC67B5A69761B25107C8216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054850_664931_5E10A698 
X-CRM114-Status: UNSURE (   8.43  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eberhard Stoll <eberhard.stoll@kontron.de>

Add names for LTE_BOOT and LTE_DTR GPIOs of the LTE extension board.

Signed-off-by: Eberhard Stoll <eberhard.stoll@kontron.de>
Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
index 324004b0eca3e..b7559c6a173be 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
+++ b/arch/arm64/boot/dts/freescale/imx8mm-kontron-bl-lte.dtso
@@ -98,7 +98,7 @@ &gpio3 {
 	gpio-line-names = "", "", "", "",
 			  "", "", "", "",
 			  "", "", "VDD_IO_REF", "TPM_PIRQ#",
-			  "TPM_RESET# ", "", "", "",
+			  "TPM_RESET# ", "LTE_BOOT", "", "",
 			  "", "LTE_LED1_B", "LTE_LED1_G", "",
 			  "";
 
@@ -122,7 +122,7 @@ &gpio4 {
 	pinctrl-0 = <&pinctrl_gpio4>;
 	gpio-line-names = "", "", "LTE_RESET", "",
 			  "", "", "", "",
-			  "", "", "", "LTE_PWRKEY",
+			  "", "", "LTE_DTR", "LTE_PWRKEY",
 			  "", "", "", "",
 			  "", "", "", "",
 			  "LTE_PWR_EN";

-- 
2.56.1


