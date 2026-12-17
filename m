Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4E0606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 17:01:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1TieeCf;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=R9ADXAdL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=; b=L1TieeCfBjao//
	EqFVdLYV43Huzby99fFgoxz82CmEEHeYcHEnKRMOr43Skng+pFYXKgRnA/i0eJ347TwgK1jotuL1U
	pehHJrFq4DAGRHENWMfTElP4Kx+wjhmUHV0SExn5uTnwd46TmijAu+QqJn/444cEu201VKlmSHx5y
	cvTRR5QOtyeFl7PVRkpLj++RMK5yL8B5eVyqrCRlF/oCMpQIvYlv/MnbH3GqBql2Isl0J1pyOwgQW
	TlF35BtQ//8/SAdCbbO276dYkM53MhitRlfvCDXSC7M6ZtmMBIX9YfOGGknvYI6nTnspYM+FVeE8g
	C8mbP4Pk5RDBX1cwVEcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEr9-0000000HU1K-17wR;
	Thu, 17 Dec 2026 17:01:27 +0000
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net ([92.204.71.250])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEqz-0000000HTwv-1yiS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 17:01:20 +0000
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eEpvxYoH0VYepeEpwxcKNx; Thu, 17 Dec 2026 17:00:12 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24151c
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=LW9cNjHqm6Rms-ohjTEA:9
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 7DF4BD053B;
	Thu, 17 Dec 2026 18:00:11 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B4012C2BFE;
	Thu, 17 Dec 2026 18:00:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797526810; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=2ebwJjDm+rEwwe12Dxa9H3ITgW8oBUJDH7Mcix0qDpQ=;
	b=R9ADXAdLDfhINJTqzMcKlp44RL9AoCzE4vn6QqnsMv5wD6EVSByqpfYamwEE1PO8wJh9IE
	tbrhr8K5zO9snwN/nqZADpKRGO6kps+0teHM6KdXDMcBqmh/7+gUH7y6gb+g+OlyXL1xD4
	dH701KdIrv7r2ykglXtWbejCCM/o1Y8rg0rSz6V97RdOcG34+495SqxygGkF14b8IkNWRj
	40UsSCxnjjYO61UkaIDAN2NskDZ3dRHND0cWwlxSuP20K+diliyMsZfRfKpXROdWaTaJlY
	SXE2KkCrTfpWmJmqC9HqFbcPYOh+D27PaTEgzPw2QNNf2Ozm5sKnUmVnLZZQpg==
From: Ilko Iliev <iliev@ronetix.at>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: kernel@pengutronix.de,
	festevam@gmail.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ilko Iliev <iliev@ronetix.at>
Subject: [PATCH 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Thu, 17 Dec 2026 18:00:03 +0100
Message-ID: <20261217170004.835405-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217170004.835405-1-iliev@ronetix.at>
References: <20261217170004.835405-1-iliev@ronetix.at>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfMUbrElXE/TGSlM7ZdBZ+wzJI43yw/ISeVj/kC4AR5z26jGZ6E0egzC/gJZ9y6p4vMROPF8FFsERmNBK5yTIILrBrAFjaWGlG4Wz3r96Ib44FTIdzM7l
 9KtLHRngVtaRUmoQxXRsdeR+zMA5rHa+iaZXF1E74m14zpUHIR29skA/NKkhvWq/5RIUve3QbfQFYQndey1h2eYdXjoc1E52dwP7fuW4A58+8kfJ+PGNOqpa
 EG87k6rrFIxOHfMujs1XGo2Gl5za7V5/iH0uFL+XEh2IduGz0PwB7tt0l4vijdiD3f69OLqVifslGlf8rVDutwsB1Lx7kymDC6KdHmWUFnD7at8XrplnkDoG
 t79h/svPZAEOP7CcOOwWhvaxWRdrlVbPgq9FJCGqQ5XRyUBh8+SGiKAlX6xnzd8MiJzZqEBeD5V5VVK6/AUQnb7kWYwBxeT8Jn9YQx+pX72xC7qAfE5hxhXa
 hAObcWh3L1ayf7PImOsa7eThV94FZQw14BWNR18/f8zlSdz4kVa1wXR2dm+EIiZFSzX1wI7XTRgqybTdXny+rzQiaF1Bvhzpde0esg==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_090117_680635_6B87F02C 
X-CRM114-Status: UNSURE (   8.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.6 (+)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f..b4dd47379 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1790,6 +1790,12 @@ properties:
           - const: kontron,imx93-osm-s    # Kontron OSM-S i.MX93 SoM
           - const: fsl,imx93
 
+      - description: Ronetix RNX-iMX93-SMARC SoM based boards
+        items:
+          - const: ronetix,imx93-smarc-carrier # RNX-iMX93-SMARC on RNX-SMARC-CARRIER
+          - const: ronetix,imx93-smarc         # RNX-iMX93-SMARC SoM
+          - const: fsl,imx93
+
       - description:
           TQMa95xxLA is a series of SOM featuring NXP i.MX95 SoC variants,
           designed to be soldered on different carrier boards.
-- 
2.53.0


