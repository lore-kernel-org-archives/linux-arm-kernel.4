Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA90606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 15:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eBfCciU4;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XCt8bJtW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RPo/eTMliYsB85Wd9ybexsAD+l5qdlmVfqIlaxXJUqo=; b=eBfCciU4WCGWKBdxIV3RJZHJFC
	NQ1SpLKkxgUK6g30zGOONbC7Ywv1oFxZaTVJpEJSeq/Hqs4mJDOhMHGdtzXdCwH2QLBZ3DnTG4J2u
	PEIG+RWvrGQsdojuKrK3iksZSyfthvZffAdj42612/3SIJrvMAfmY5qBw7ttg0HLSO6SBtb2HlALo
	brCFhV3LDP61WVPnMJJstmFohqqbfs4IWisfpJj7K+pPSqEdA3vvgly+x1G5z5oaOrUIs8lDOVXDF
	BwYxew1I8IxJWoW4AMpRakjf9alXnRdW7WiA7iybMEueJTTyVbGy1JnTwtOnm/PDYiOo9J04PN5Ab
	X/JOb0CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrsF-00000002bos-3Aqv;
	Sat, 05 Dec 2026 15:40:31 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZrsA-00000002biq-2iAt
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 15:40:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=RPo/eTMliYsB85W
	d9ybexsAD+l5qdlmVfqIlaxXJUqo=; b=XCt8bJtWIJ9NQanA485mxWSD8xr5Mej
	XsAToPXc7P3pugAJdp7FppfKEOzyHWhlY8XFUsB397YdFWitZl/CEBXesz0WIGtd
	yJeOJuRniZBVNJl6mUqg0eHr+5wcN8JaYVC5artTQMut1sZsHnTd46V5+B0kr6Xb
	JcNZw1V0Y2ds=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S3;
	Sat, 05 Dec 2026 23:40:08 +0800 (CST)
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
Subject: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Sat,  5 Dec 2026 23:40:01 +0800
Message-Id: <20261205154002.13537-2-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261205154002.13537-1-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
X-CM-TRANSID: _____wB3ZzlXMBRrYH4nMw--.1996S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxur1xtw4kAF4rXrW5ZFb_yoW8XFW3pF
	Z3CF1ktFWfXw13W3yxt3WxCrn8XryUua1YkFWDXrnrKwsrCF4FqrsIkwn0v3WUAF4xAFWS
	gF109w1rtr1qyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMJPiDUUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BgCnWsUMFjfBwAA3g
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_074027_089876_F8691138 
X-CRM114-Status: UNSURE (   7.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
China. PCB silkscreen reads "MR-DHV3_V1.0".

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


