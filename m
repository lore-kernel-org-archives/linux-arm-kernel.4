Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6AF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 10:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hr9UIacD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyRs29Zs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=; b=hr9UIacDTFuZDd
	N1dGeFUEU9GR9R2S2WHZSEXpCF2yBPOYl5ri1gfqLUekgpDbonf4KdGu2AOGxLntjswcLe0JLnXww
	wRdRijRGAbL0Qjn+Y0Ce8WYobCogrkvinqab+QmcAastOBR4pN7ib1xQHT6YR7Hs50zt/g2YrL488
	zcIc3h0skaLHZUPepXWqeCz9cPpE7LDnUDG/Ky2bc24NGOW7/ebuZppC2sp7WUmFTCqloTQDaZj7J
	iAoC9uyO+L/wQ1adNFMQNMSj5FZBEFGJln9OwPoJpHRA3243poEDL7e1e0M1tS0AW10/jPAgYeeYv
	jtMVBZcHQcksCQlce47g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb5j-00000007mwQ-1Jze;
	Mon, 21 Dec 2026 10:58:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfb5h-00000007mvL-0CMH;
	Mon, 21 Dec 2026 10:58:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 36E18609EA;
	Mon, 21 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797850683;
	b=FD0g1n+2LZTeM6KsdwVvrcwiboOfFhgnqo0ehVCL0+9koVH1YtbcTcTejn9azgOGjxE7
	 NSXdaKJWDGP0aiWDvy9Z2tLPXWXQ+TrWFgRlt+HY0xLt5E4h59JPzi6v286pPPk5EG7VP
	 ZykM6Yw0+d5H+mq+uhwx4YNw325Uzgfrej/GYIBM2EjG438s/68benclGvYGtRRxqheDt
	 NRqqaK4WUjtM3OOJicCrY6KIyhnI6z0FfIIRfunQNNsxl/VSClTsiJE7JMBD3QKP87wro
	 aOnA+MdsbgF+imvIyQG2cT9qteMaJFU7BlArH4AdWEeOrCeItGn1EWHL0UrPlyLbrjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850683;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=GGvqIuyz7oSSmMDOf4zjlrBz3mzg6pcs54bq5tRo4Jd8JEsPfAeA2IY7f8NyNIbtGPrH
	 DolnWswVc4V0fz/lkUljUa9lgQpscWrgaxWMFNCiOm67U3pWvbmWw2aHV1/j2lM9tERZ3
	 SeEBgFksFvYCWSZNnT5RXMvQ07WXe8ic+/zvpEs7TWy+WaQGSWm001ygS5hFqgWHTHpPk
	 /8LiDS9vLqed0ICQr3xowzgIb3Enfdt7q9GIk583cNJyK+GsXFjBRYaX6+9Lg/dVIJcu8
	 kBD/LTIJDJ7CBwD5uqqZEWsvfH8Sq80DV7srQ+Nlw9VGCC6hBZFt/MnJCjlELVvqmwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AAC41F000DA;
	Mon, 21 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850683;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DyRs29ZsNPzB3qiqgCfUdpVLc8AvcR1uAZeGsSPOMN7za2wf3Ihq/CsSBKZBjD3XT
	 KLJSgVNWR9qf4HGQe7iAdxNIYuTUvAt/si5dPTw6VoJXuJt44z953NBEiB+fx5ElE6
	 62RlkZQ3zwe3+01IgWCdQu099YE423mcL8n4HO56Nwx057gkKgADAsH95WLIWK5Is1
	 rr+k1hJvJgdvre4TG4kbHuhLJ7J0AHvNsLDKT8+nUWL4Q9CaOpra62rsOFGaNCnRmK
	 Ua+NEtygbTQGDMKGToDbnBrLRYEgg75TuMwpT9og1XD8QUpoV3Of81VM1QdwjT9Kfr
	 E1MHY5kDMemDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E022C561CA;
	Mon, 21 Dec 2026 10:58:02 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 21 Dec 2026 10:57:59 +0000
Subject: [PATCH v7 1/3] dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-s6-s7-pwm-v7-1-44a0e167d1a0@amlogic.com>
References: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
In-Reply-To: <20261221-s6-s7-pwm-v7-0-44a0e167d1a0@amlogic.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Junyi Zhao <junyi.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797850680; l=1867;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=EyhN/nBz1aGm3bA756eZeqYpc8GpJGOBSwKy4zTbe6s=;
 b=0eEDrOrzCatMmevxTL+YOK0aEAnqXUEmC/e6ht0Y3jZ90QVGtbjCnlZ02o1JKkgZlpSQH26sD
 O6ygnu9hHcXAqbPEwJu1D1A2tXF4fikgKbQhfmshwSD8neJfpRQ1yWR
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Junyi Zhao <junyi.zhao@amlogic.com>

Amlogic S7/S7D/S6 different from the previous SoCs, a controller
includes one pwm, at the same time, the controller has only one
input clock source.

Signed-off-by: Junyi Zhao <junyi.zhao@amlogic.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 .../devicetree/bindings/pwm/pwm-amlogic.yaml          | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
index c337d85da40f..93fa97f4011b 100644
--- a/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
+++ b/Documentation/devicetree/bindings/pwm/pwm-amlogic.yaml
@@ -37,6 +37,7 @@ properties:
       - enum:
           - amlogic,meson8-pwm-v2
           - amlogic,meson-s4-pwm
+          - amlogic,s7-pwm
       - items:
           - enum:
               - amlogic,a4-pwm
@@ -45,6 +46,11 @@ properties:
               - amlogic,t7-pwm
               - amlogic,meson-a1-pwm
           - const: amlogic,meson-s4-pwm
+      - items:
+          - enum:
+              - amlogic,s6-pwm
+              - amlogic,s7d-pwm
+          - const: amlogic,s7-pwm
       - items:
           - enum:
               - amlogic,meson8b-pwm-v2
@@ -146,6 +152,19 @@ allOf:
         clock-names: false
       required:
         - clocks
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - amlogic,s7-pwm
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names: false
+      required:
+        - clocks
 
   - if:
       properties:

-- 
2.52.0



