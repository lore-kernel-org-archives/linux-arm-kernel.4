Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202FB606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fpjri+nB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=YYX5yGjk;
	dkim=temperror header.d=ronetix.at header.i=@ronetix.at header.a=rsa-sha256 header.s=dkim header.b=NjzRg2bs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/QZCRezmTKBCPgRzGTYVvC5uMx8E4QpLTlgkblShFI0=; b=Fpjri+nBf4zAig
	th9qMc+9sLtO9deVqIqubsEUahX8urilcP+R7lsSdfZ+1chqVLD6hSufpvEndkt61KIp/kGD/W3JE
	ahQK0jd98YV286NOnnFbo81K1ndgyWMJKRPPlE2GQRXMjrIjzr5qFihakunIkNaSIzh8/mZCSB2fx
	gjPkv2+455f265Qd8KInNFJkBsKLzbu8Au8QXAZ2ujCKKgenR1un/OVPypX4/nXjo14Gpeqfp1IsM
	GAY/DwibD+PCcxl0n9ciIDaVHNth12an097hblfQRf63A0aBRC4mefSh3sfnoKxSpEcNFeataR1ax
	7dsJrgZkDvP1noaHuZmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU2u-00000001lWv-0DDd;
	Fri, 18 Dec 2026 09:14:36 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU2t-00000001lWm-0LMR
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 09:14:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=/QZCRezmTKBCPgRzGTYVvC5uMx8E4QpLTlgkblShFI0=; b=YYX5yGjktHosnD4mz6A5Lk3fy4
	2jep083CFWVWVyPoN+8DiDrSIMR87HzBiBboC1hkgdCk9sVV8zbOR+4KylIlDHaEI0U2uyVhVgpfU
	T9/AZdH0yBbBvpeeiybEaPe+bzmzQ+9TDj6tDIsqHOGSdd0kkYIlpoMq0Wh6YKQlb98dGnlF9URn5
	4hnabT6iGALncDyo99bJmu4T+/9LM10jMBrO4rIsIQN13J/t6y8iz6tobddD9eCvIp8vsIVRGNWh7
	ZHTbrHpe/xCsEOxZccgp2evcNSqeZMQSAn5o7iPFuOVpG87N+q65y7E3AEAJtIpBkV0kq6Cu2rQfl
	g9Ieg2dw==;
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net ([92.204.71.231])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeU2p-00000008NRR-3nNJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:14:33 +0000
Received: from 231.29.205.92.host.secureserver.net ([92.205.29.231])
	by : HOSTING RELAY : with ESMTPS
	id eTqvxbeGHVYepeTqvxdvzO; Fri, 18 Dec 2026 09:02:14 +0000
X-SECURESERVER-ACCT: 92.205.29.231
X-CMAE-Analysis: v=2.4 cv=d6tgWhjE c=1 sm=1 tr=0 ts=6b24f696
 a=LII3X3R592Ck8OAKyCFUZw==:117 a=LII3X3R592Ck8OAKyCFUZw==:17
 a=pUM-KoujPXoA:10 a=zPMjwnpXkM0A:10 a=XYAwZIGsAAAA:8 a=Nq2OQvaBfuekitrF2qoA:9
 a=E8ToXWR_bxluHZ7gmE-Z:22
Received: from mailcow.ronetix.at (unknown [78.142.71.97])
	by 231.29.205.92.host.secureserver.net (Postfix) with ESMTPSA id 889E0CC646;
	Fri, 18 Dec 2026 10:02:13 +0100 (CET)
Authentication-Results: 231.29.205.92.host.secureserver.net;
	spf=pass (sender IP is 78.142.71.97) smtp.mailfrom=iliev@ronetix.at smtp.helo=mailcow.ronetix.at
Received-SPF: pass (231.29.205.92.host.secureserver.net: connection is authenticated)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7ACA317903;
	Fri, 18 Dec 2026 10:02:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ronetix.at; s=dkim;
	t=1797584532; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=/QZCRezmTKBCPgRzGTYVvC5uMx8E4QpLTlgkblShFI0=;
	b=NjzRg2bsIaiC5djGvza9Fiqx5x5PGPlvaCeHMtzg2ge4bpKm8ucoOeyDrHyOQlzfWrKwBO
	Dlc1Gf7L8UEhtzLt3QRGztzsQ3wCVDRUD/lk8Jdgz+iJnrxm9diVo/tx7/jE5J2Clsrqyl
	CwPADth5ClJyeMMs9RX3ztxEZBBdbLQYO7nMCVYCTi9vDh/Sx0iKjDdXYD2ccAc/2w9GN0
	/8h0L/YTDwF34CClxGgv8Z4hTNixUTeLgIiqn54fnX8nVpa9Tb51k+bVtoMJLfHbRb4qnt
	BtNO2fZ7M2rB+ubiAGSKXoOrteYi3XxPk5oqYK1m2k7XsoUdBqJ92WSPnaghUg==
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
	Ilko Iliev <iliev@ronetix.at>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: fsl: Add Ronetix RNX-iMX93-SMARC
Date: Fri, 18 Dec 2026 10:01:54 +0100
Message-ID: <20261218090155.931001-2-iliev@ronetix.at>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218090155.931001-1-iliev@ronetix.at>
References: <20261218090155.931001-1-iliev@ronetix.at>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CMAE-Envelope: MS4xfO9E2UFUiWqRMmiBtPkm9sFdP36D3PuWagTptBp+XIW6BUnyJ+dWen/9KUG0CeCVlogYOOnrZAZ/F1NsCmww8AS6p8BNX3QR5WqwoDUd2wwxy8V+Qcfc
 7efoS5C065ejO3+r4CLXfpJezzOJLGYxKVlEP0t8K2oZRx8Kb0Qymbnz7Go7MDfUdIhZt0CWFDZeuH4KRBVzT8c1SZSArWUr/E/bJwInDUN1Rc/fxdswUo9H
 yJlcZKtxuFiBlDlcAmwLtRBL92/pH2SZ3kUmKNqHZBZ26gfRVjJTuhOJcyObIgk0nV3zhuS1HVxxbL2+xC+j3f+6ruWSBHLvBRYEotNSEbe23tZSTn2UB8FD
 i2Jm/L50+CWMAS7gEVtaIiziTuSDXaDVEqmbkxkSJ3ayYg5gNMGo/4zagDTpCtxf4gCUURgqSkWNCqNV4jZACbJnIyy6gvT1Xbh7Qj2Rjw5UV5B09Pjisd2W
 AqEQrhO5yNTAw7JTtCPqk4EwkU7IgJk1JbwF0K2HADd4Z89v3simUlZeVRjbE0VI5MkaFgLvyYB/37yS7C+SuFTLnus2TARHAZ4GWOQiu94pK+qt4ZEYFt9C
 8w8=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_091432_008854_6B2470E4 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 3.8 (+++)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible strings for the Ronetix RNX-iMX93-SMARC, a SMARC system
on module with the NXP i.MX93 SoC, and for the module on the Ronetix
RNX-SMARC-CARRIER board.

Signed-off-by: Ilko Iliev <iliev@ronetix.at>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f7721..b4dd473794c2e 100644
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


