Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A31606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 16:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YLxS/E2V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gp6PDSBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=; b=YLxS/E2V7OTsky
	eQLDxbvW9i1Po7HM1d+A2ZV2J85S0qjPcgbBvfJhp08+ud5ER9LmXolLV5OnTai/g0s7kpyJ5XHhD
	LzITAjNnpG2ZNkIkn/VIbhm8WIcjiCkoDflMYFf/kLZnCvxCK/R+b23cwn7ax8VVAI1bn/vb1Y4jD
	LiuHDzLbznU5yRHnVVL2KKM7ZARlhohaXhgjRu2BpKwkmtQyY+CmpQSRMiLAi2A4J3OnCS9gCjEfE
	+7B7tCsGMzrJAyXw6K56KNLPkvw6qufd9Rh6Vh9ibHMzN3WeMxQZ+Rs/j0xhPK15CqcJihTYWAVIp
	V00xqI19FDVqvC1g1b8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwvA-0000000641e-3MvJ;
	Wed, 30 Dec 2026 16:53:04 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwuz-000000063ye-2qsa
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 16:52:55 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so65173815e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 08:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649572; x=1799254372; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=gp6PDSBcmXDw7FdjM3ZREqnGrij5wPLskoFDf12yaMjHTPwW51ZAw3niCFTZlwu5sy
         w6rlAqEs3wmc3ngD+zHShrO4duVAsv/ng+LSPA3iAr11q8JA8QZ7J6Nq3baZdM4BQLMl
         m+pfzGAHa+4jtIOrDTHDVP9lXmWJvcjuVHD3jH++oo8c/Ml/G+HQg/NBKquaTsPo5Olm
         3ILry5m91U6MOqdg+fnukDD9LKtioGKHTDpEEnWcpBjwRR63PKiNJ4UvE6We0TSM5a1W
         Rq1w4tAweswuKwL95gQeZpstiNfJiRaCD+48Fb2gpYl706H7xwiER5yfLu9+v220KyLo
         NZdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649572; x=1799254372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=spvJejrIO5aLc1vOalOXwh3V0/dZTWMZIGrPDxxcwyg=;
        b=S5P9jdyhUEiDJhmh5LCuuDELFFHHG8oHDUu2DczdFXgO5IgBQeudiogZd0uPEVSpTb
         rwuvZk2Pz4AEZQIcdpfwqtx1nJOeSJGfrCmPV9qd4m7/s0p12eFrQeMPehGV5CEWpIG4
         v8mbTat/jRVMjEBO/Vy8jaUPE3Q4vXK6lcDnYpJthUSojfujgKaQghWZoYWPusj96CQK
         DPVnWa7+vWQheAjSQX36ufN079R5hXmPhT+z6iYvBuL+BdPtzN5pQ7g+W/bWR872A7/r
         t5+mPTe4awww8a32WTM3OJv0+CN6Xud+0prrAKhzZzA7kJjhL2YBmmylzKYx06YGIkVD
         eIcg==
X-Forwarded-Encrypted: i=1; AL+hErFB34XGPUghoAQj6uqe7O5tgS1VMah+NXNX6hS4MFR1955GsMAQi5rYS+ER8x5GqlgnFTndK+Ob2Ub1Wc81y5LG@lists.infradead.org
X-Gm-Message-State: AB4q+uHKhDqPPduBnRFH/HbgHUY6RAFXZDhb+xyB0Py3ig2ryKWS9Aac
	6UWJs/7Eigv+51kf5qYh3lPE2mvQI5RhaAsO8r4cVSjHNV2d9n1bi+sp
X-Gm-Gg: AZFdTZfZa2CbpcmPHNr6P7qCkgJ+Yf+gubZcHNykXvSOKM2Lt2BZgVgq/cIvpvFrpLV
	g5tgd24qFfikZARKlXjk5c1ldfO/Iem1j8zHEakTnOUphGejp2/uWi6Wh/ud6LqSk1gWBFuchfh
	EB3ckj+AqeL0cReiJwiAMaBVUyWI2HKcqNgtQeR7dTv5V0XXZ4VSRER8nm8cHbu2Kwz1/ejetpA
	EOoBG2WnN6vAbNZPplzRLAd8y5Y+dVHs0+zpWrggwEGtpU2NHqJaKnRyIMu//CcCo/3o0j2nv4C
	CGxa9m1M6L2Dt3wM/gFylIAv3FyE0s6wB+oOuJb7hxUxggNb0Cfhfb+RJ5MqTI6nxZofZjbOP2h
	1fk4RECQ3+lugzE66/e9O76jYjYNm9Ss2WNhzgqRMX1ohI6AzR/smQo+AYxS6laZKyWq4vPgNEW
	ABMGGtg5yC2Nrr2KcXm64EFwyESiqRXMhjFsYEQYz94dv3d/UXmeA6SQ1kMKOU/U7VriWp6q7tC
	3uRzb1xodFJsBNCGSCvBxRTZzVI9LOmALybmPRww+CVL3R2nqfDWmhcwnMdjXtXmkeFeklXmkNS
	KDb/Po6YF3Ns6tytLxRwLKns78AenARDW2pEIUpJW80wc5Kgq1B4Lk627V1+rhgOW0OKqf9u/QD
	1fUNbEgISYxrN36bfdsDRMDhXw52yKYN0IxAfkaDrZ+/R4ALBPpq7sFybr8jx+fhbGJj0M81SpM
	B5G77Cc5DUZv2Y
X-Received: by 2002:a05:600c:3110:b0:4bf:3cb3:c8e9 with SMTP id 5b1f17b1804b1-4bf3cc1a675mr111357545e9.11.1798649571501;
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:51 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 1/3] dt-bindings: arm: fsl: add Variscite DART-MX952 Boards
Date: Wed, 30 Dec 2026 17:51:47 +0100
Message-ID: <1318483a3819683b111d61c80915edcaaf81cd1d.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_085253_758626_6C475A00 
X-CRM114-Status: UNSURE (   8.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stefano Radaelli <stefano.r@variscite.com>

Add DT compatible strings for the Variscite DART-MX952 SoM and the
Sonata carrier board.

Link: https://variscite.com/system-on-module-som/i-mx-9/i-mx-952/dart-mx952
Link: https://variscite.com/carrier-boards/sonata-board/
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 Documentation/devicetree/bindings/arm/fsl.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/fsl.yaml b/Documentation/devicetree/bindings/arm/fsl.yaml
index ec0ef6d1f772..179a25a8028e 100644
--- a/Documentation/devicetree/bindings/arm/fsl.yaml
+++ b/Documentation/devicetree/bindings/arm/fsl.yaml
@@ -1686,6 +1686,12 @@ properties:
           - const: variscite,var-dart-mx95 # Variscite DART-MX95 SOM
           - const: fsl,imx95
 
+      - description: Variscite DART-MX952 based Boards
+        items:
+          - const: variscite,var-dart-mx952-sonata # Variscite DART-MX952 SOM on Sonata Development Board
+          - const: variscite,var-dart-mx952 # Variscite DART-MX952 SOM
+          - const: fsl,imx952
+
       - description: i.MXRT1050 based Boards
         items:
           - enum:
-- 
2.47.3


