Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E72606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 07:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B83/aKww;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=gsMGnfyT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Xb0hrLdRhVbWF9yiA7OkL46T7s0YERMWoTCzPesIhGY=; b=B83/aKwwEAJHH1
	8yqIophNj/7rRCfiVe1Gwk6hd+j/pRXRhfLFrTGwJSdISsBqVA0g4y+ovU9VbPREJiOl5jeI3WpRq
	FLiG8fmlVp7YSy2xPSwYSPAcDKWqp8WjM0F4kCJLTpiKUQTlAmA4N6tbgX17l+Qimbt3UO1EQN285
	16zX0u8zcnia/3AHm2cYRcpMiD2O9xPToLNOtcMhceAqbndi5q2ITluj8+8oFQSCeky4EhRChsDar
	d0LIi3HhzDC+bD4p9oQTWwvuRyqFpDOoZQC4o5r11tF3qyL7hVlWl8lSPUZ23bbwWYfYoG+HyuEUm
	B/Qtq4QSXeYU7H0K968A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapgS-00000008Olw-2dfJ;
	Tue, 08 Dec 2026 07:32:21 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xapgP-00000008Oka-3QBx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 07:32:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Xb0hrLdRhVbWF9yiA7OkL46T7s0YERMWoTCzPesIhGY=; b=gsMGnfyT/IDXMhs756cF8z585M
	YW5kfJLKfX259bSxsdRC2JRLT06/6G4MBm1l2Hp/KtcodFCCnBZ01mNcAhdL4GXbsqBA6Bq/L/EKi
	JNxKFWxQfpXO+OrGBbznWcVrH6d2P3IWVLPYv0coQt9JBDqzPxaYrIJBtihU4CGYA2bAo7QRFl4+A
	upuxocsgWdJjiBaXYU0sHMcisHgGqPBdQtcBoZtrcLNCYY7OObT9b7LNCWO1l4mv21OlL6/8Tw44c
	FTGj0UzB35k7qcJdEsrnkUBQoYCL5GjQ4daIvRI4Kfa9SFBAlBxkY3wdxEXMQw20LhhOWWEHzsP+I
	aUepDOwQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapgN-0061sB-2O;
	Tue, 08 Dec 2026 07:32:16 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the FFALCON 65S535D Pro
Date: Tue,  8 Dec 2026 15:31:42 +0800
Message-ID: <20261208073144.2257688-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_233218_263677_81CF5574 
X-CRM114-Status: UNSURE (   7.27  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The m7642 is a TV SoC that MediaTek markets as the MT9652. The 65S535D
Pro is a 65 inch 4K television from FFALCON, the TCL FFALCON brand.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 Documentation/devicetree/bindings/arm/mstar/mstar.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
index 937059fcc..d9ec936ec 100644
--- a/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
+++ b/Documentation/devicetree/bindings/arm/mstar/mstar.yaml
@@ -37,6 +37,12 @@ properties:
               - thingyjp,breadbee # thingy.jp BreadBee
           - const: mstar,infinity3
 
+      - description: m7642 boards (MediaTek MT9652)
+        items:
+          - enum:
+              - ffalcon,65s535d-pro # FFALCON 65S535D Pro
+          - const: mstar,m7642
+
       - description: mercury5 boards
         items:
           - enum:

