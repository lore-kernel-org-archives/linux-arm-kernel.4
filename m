Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EE2606A323
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dz8EAF0H;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GX/dTX1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yMmhZVM3G3YGUKC6hX463aPJF2G0C9VUU4JF1SQ84bw=; b=Dz8EAF0HMFNREgMAXD7ix9o/PJ
	SPOZdFBXwjtGuhVNUp1M6ivaOOG4JbFo+eerWIF8C/yppNaB9QrJAAYG1xV3qVOfQ50rnAJanz5B4
	iZVxldAJ1OIdAwpvE5UN41NTcwiTCpqGsUZdGnR0Fv27RWZFBQp/lmXKkg4UfMrK8Cr7WuPwOjnom
	KdOPg2yUir/c3d6u2l1QMkYq2HheN2TOsQ1rFLxZQUFdBXVqDhHpzy7QNN56o9y4L1icO8cTdyACh
	rUkE73id1LeSNpfCZRTXjiUwy+eBkbL5lYKY2AzMSNqE8wySXd2cS47Gcc8zgaN8Jqo5g2joIeEQq
	/5o9dWgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXicl-00000002Ic2-2fBf;
	Sun, 29 Nov 2026 17:23:39 +0000
Received: from [117.135.210.5] (helo=m16.mail.163.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXicg-00000002IaZ-2t3F
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 17:23:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=yMmhZVM3G3YGUKC
	6hX463aPJF2G0C9VUU4JF1SQ84bw=; b=GX/dTX1hFl563sdiLj0TTCHN3xxGztx
	8QQ0OO3jH4Z3BFCfuLVNP2YLYZaacPsOiGD0PV7mrYeSzXo9AbI7IgyGFpeI8R6h
	ZT4VdhtjBUZv/ydqyp6N9RJkb9pmmJ/a9SfuXymjVJmQ7rQnY7YmFLyiR0ECPruP
	JibGSFPNwXY0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnH3GCXwxrKOCWKQ--.12618S2;
	Mon, 30 Nov 2026 01:23:14 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 01:20:26 +0800
Message-Id: <20261129172027.2410-2-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID: _____wDnH3GCXwxrKOCWKQ--.12618S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1UXrW7Zw45Ar4Utwb_yoW8Gw1UpF
	Z7CF1vqFWfXw13W3yxt3WxCr45XFyUua1YkFZrXrnrKanrCFsYqr4akwn0v3WUAF4xAFWS
	gF1I9w1rtrnFvr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUUxhdUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC5wPVcWsMX4N4+QAA36
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_092335_166997_A8FE3BDA 
X-CRM114-Status: UNSURE (   7.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
compatible string.

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 28437c47ac01..f91c7f6159f0 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -579,6 +579,11 @@ properties:
           - const: allwinner,mk808c
           - const: allwinner,sun7i-a20
 
+      - description: MR-DHV3 V1.0
+        items:
+          - const: ailian,mr-dhv3
+          - const: allwinner,sun8i-v3s
+
       - description: MSI Primo81 Tablet
         items:
           - const: msi,primo81
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..80315fd860b9 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -76,6 +76,8 @@ patternProperties:
     description: Aeroflex Gaisler AB
   "^aesop,.*":
     description: AESOP Embedded Forum
+  "^ailian,.*":
+    description: AiLian
   "^airoha,.*":
     description: Airoha
   "^al,.*":
-- 
2.17.1


