Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE76606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 14:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MBmRvjik;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=; b=MBmRvjikaLwZRgVxUx4SKcTx7I
	AeiJKi9zut6k/0AIgwYhcagOs/NwTuOTySPOERVpGsKaFPpDs4EcqbkX6eKYCCIDVECnlYdBrqtJw
	hxhxTPbg4vUpLIjhebMwExSXS/lqWx9+poGvCSJVhIjio9PPZ8EiGsj6fLClAIYBVyPHLPVn4VIOx
	M6kvJmP1yliVsFHfvzD6LB3k8HEZG4rHgnnUI6QML9/LzGtXvYAKlpaMi7s6NaSN5S6YSkcYFrWZ8
	PCs0O/hyK2VogsZQ6PpVwBSJQOtmAMD2GQqiFnocyU+6DJKen5m69yhbGYdcWmXPZnr7LyYbUwWGB
	1uA8oWEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiv7N-00000005vk2-0mZl;
	Wed, 30 Dec 2026 14:57:33 +0000
Received: from mx.nabladev.com ([2a00:f820:417:0:178:251:229:89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiv7J-00000005viw-3ZwP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 14:57:31 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3C311037D9;
	Wed, 30 Dec 2026 15:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642636; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=gkx+MS2cLhLUyQbcE1Xyr+Zoj9luXOz1Nu3A0L6HPhHmxf/Xy/+BA4rl470PUAe8hveG72
	O0XhjUVTtQ9wux1PGt2s7XbK0QFaYZwttiveTrbWVAO5hJcZ5kAoP9yd1bLXssI2qysRJM
	KgQla/rsteyyb+yu2w2vQSlz9051UlU2BTgZhi2TrQjKDbQwEX1vMdsc2aq8EsYj6ZXKrb
	BkLEQdk2PaXey3PV+1sW9rvQ6iWmt8x5BmQhkbMod3VlXNXKh88zu41BLlc9yINfkn9/fq
	nKlq64QNrGg11eP+o4MVlb34AZxtjVusT6pbFQ9ME8Qh9qOoPFrcnmldVzLaYw==
From: Marek Vasut <marex@nabladev.com>
To: netdev@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional MDIO clock
Date: Wed, 30 Dec 2026 15:56:59 +0100
Message-ID: <20261230145707.213850-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_065730_098239_69166D60 
X-CRM114-Status: UNSURE (   7.77  )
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

Document optional MDIO reference clock and clock-frequency property
which allows configuring of the MDIO bus MDC clock from DT.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Clark Wang <xiaoning.wang@nxp.com>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>
Cc: UNGLinuxDriver@microchip.com
Cc: Vladimir Oltean <olteanv@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: netdev@vger.kernel.org
---
V2: New patch
---
 .../devicetree/bindings/net/dsa/nxp,netc-switch.yaml  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
index 1b35e4cbd0490..8dd39cee9e030 100644
--- a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
@@ -30,6 +30,17 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: MDIO reference clock.
+
+  clock-names:
+    items:
+      - const: ref
+
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   dsa,member:
     description: >
       The property indicates DSA cluster and switch index. For NETC switch,
-- 
2.53.0


