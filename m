Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335FC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 03:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4fjE3ucm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsl6AEvx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=; b=4fjE3ucmU3XgGu
	hRJMLbwwmuovFgt2EDaGQWC17F+5vA1wJYP19DxAMZh2CHyjbgpSy1u9RGC50k9wZZpUSbRJCZM+i
	Zqlp7FqEA6ot59nGS3TXR8OpoUgz+g28rXEJ9xKy/hkRB3H89euPGYCOoR8aTYIrgV+XY5CcR1Ob4
	fpRYomuhAx+O8xo7gI8igR3HedEMYn4JcOPV9AbChd0sJxIaYL2NWLVDfcHs3Pb7B/TilHayGB5oX
	2pFyaHWt5r/Y6qfrfmPKwNnW86xCt2KkXAktKpGccyXXvbAt7BXnHhO8xQeutv6NKpOjzQ6ZeVDTc
	akjYWybbjRx1uo4h89Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEdJ-00000006Shw-44nY;
	Tue, 01 Dec 2026 03:34:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYEdH-00000006ShC-2qb4;
	Tue, 01 Dec 2026 03:34:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2298460E62;
	Tue,  1 Dec 2026 03:34:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796096058;
	b=YulfTTUSR46OyKb7EHP1hAa/Ypu6csM18a1ibpRnhY/x7P5T4n7rSNpWzvAwPiQ7Qd8v
	 NAKb7uB45VUOJfjfRqTorD7UWumzo5vLvFJQyVkZzvfKOhet6vO5PTFtJDoveQ3+VaXXQ
	 vB7X/KxpxJd9VPMa4DseP0v+cqRGXuoeLkeufvFIizX25+meTorxFqRxEXzC44XiXRA4U
	 ea2NRYEct3JMpyoGWgF/XBDBF6eoos2q3NZGwg13f+++i8ywC5AAMkaanBLEFhAUGv7WE
	 fk3aIVYzIsyDy7WP2BJoz30rJhq9rTYBX4ZHDLI6S5M6edi726yJuhmL5QgCE4rUH8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796096058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	b=X6YycNfCrYGHm6TxCl9oq6qzwF3zr7V20EXZGLxDdYPpWq2n1pqMZupF3eE/KeEBJL1X
	 nGDilIOhqEt6YPtphAqNudcFam3egU8VlRtLFtYhWrJXLbdU2Ui6FGckQKqjUUulb7spE
	 ZsjYyEnSog8XrnG5/xCly7t+u0joeppubTX2Bw8bjHq3oZvcUQIMkX+MIgn9vOWde8KQH
	 lfgrOmFH2D8DhPNPQJ3UrBnMTQwYBRsoE4O6e+TzleF6BA1T9uln/3PfOX0jZmb7V670b
	 XfUsg9RI7/P15qvfItobp0S0K4pveo6W2d7CHUqj1G+g1GbzEw+ACcZompQVFSfORUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D58B1F00893;
	Tue,  1 Dec 2026 03:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796096058;
	bh=6+d+7MJ54ia63NXM36i1TgmSA0wAPIjaooK39p+8MRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xsl6AEvx8B4KQHNUSvFT2CprkWLT6OjLJ1Tv9P1637YtyXV0PW0KE9jNRe3eJmd3a
	 uEZ4ZsYisCTsldFRB9FguB+3IR4IebPQX+nb8e3GesSGcTTb3QIwmygQo3XeHrlibq
	 ydyu5ICtb+MfuJg+gEPnTGMLMp6FrgyOFhIDg2AduD5WPhhP8PBC0zvc/+S+T1+6FL
	 QD0ugl0zxiZMVw1alNdLfZ6bMF1CONPEcOorq1qlS8dWRDksnOpOGBUvq6EhR1ryzk
	 H3fwCYqWyp4E/4uH+anzFMZWNohWICDOkK4WqyX0u3rYm+ru3Abjx5ShBwSIAlxetG
	 QJP5lPuu0UiEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B70F24EB80;
	Tue,  1 Dec 2026 03:34:17 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Tue, 01 Dec 2026 03:34:12 +0000
Subject: [PATCH v6 1/3] dt-bindings: pwm: amlogic: Add S6, S7 and S7D PWM
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-s6-s7-pwm-v6-1-703cc13d4da5@amlogic.com>
References: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
In-Reply-To: <20261201-s6-s7-pwm-v6-0-703cc13d4da5@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796096055; l=1867;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=EyhN/nBz1aGm3bA756eZeqYpc8GpJGOBSwKy4zTbe6s=;
 b=VWP6A0j5zB8K1EBi825553Z+ZNWCquU8xV/0E8ypZCIe8R514tGDF5Htu88+lvlVyf1ZfrqZU
 xljCoUNYbJgABmUhUOryCWwatwK1hZIeGkoL837hWVZKINZSF6L3MAI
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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



