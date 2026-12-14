Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B072606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 05:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SMfVOmqP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB1qz5J8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=; b=SMfVOmqPE1cw3GrhMMXGpiCgwC
	5LIcTc03f4q6gHH1ErVIrCUppiuj0SGIPXWkZPfDrA1ZnxIdrznPTV6D/6JcGufdQgYjGcDnBgcAQ
	eYGMsdqIldJ/bnlmzIxo3cdXvfwjHcj4PJjBer2p0NFWF8BX29eHDcH49xxbHDJ0vjIlW8g0aETaL
	2YrMAbZqCMQlMHB+ojdHDPNq0hJZ6ycOuzFaTkTtpdThiCyJNMqunHZ9VzXd7uRQnV3mASPCs/l1Q
	XTB+C/CMAYZJnVQZXyO5Mp8DuY7pgMkKI9GNCaAG49TeBfP5uWdqxJamTkBTbDuw0nFegidRiXMwr
	mhzpSYcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGG-00000006Dnw-3RZG;
	Mon, 14 Dec 2026 05:06:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcyGA-00000006DlR-0NQP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 05:06:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7BD4E44897;
	Mon, 14 Dec 2026 05:06:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797224761;
	b=3gnssNj9uNgcG9mEliD56Cu9d2f6CvBUojQ/mywqMHU7CkkJ7a5j8VxE/0QzxvoETBKG
	 1AsBfsYqFujgM8KulfnuD7Qj7M7InN5rRB0cs/1hA4jrDUSPEu8mGrdKGqn6D4r1dNx8r
	 LVWkSdbhwxNstcbu2agr/TOXpxF8RQAHvi2TQM2BZbzAl5638BNl9tD0dZ/gGsvxShCI2
	 JNe5tiL8MneXpFreExNnOYqLRO4pv0WCwVlF9CUsN5JYtmEvPD9zt+SFfdStNjyPYxytq
	 B7rWsJZvauA4lQjt3KbthmTyHuFk3tjHlZS+2mKkXcu51Y1kUAOHsi9V/GU3WhDhCyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=;
	b=qumIi1Zedg5K0ZxdwOXr/0iBwbdoElnafL4Z45hBFfGj1ky6YOWDXU99Q/taU6YvBMjE
	 1Bgdhfd9QIPxtXDPgodVuucdLY5a/2i2jABRR8Q1lk6TBq7CxTjTjhUC2ewfnFmNj6wrh
	 dTpLQvOuPG6YdDNJCRP/woe2EN6fyLVs1DepXg7aYOQc9rvmUYLUJTX5TM2OC7r4iG/V5
	 /1iidZsfH6OUrzSdz5lvL7XUv8Jy78yZpycHwGqiBTn0q2NNZi317E1xA+PgTZcOfkaCP
	 W9WiaR/KoU1hdylYEznAv7GuC8jnAEGjL1Yn+bQuCzsTq8dZXDzsHidSdVlghjUn+4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F9791F00936;
	Mon, 14 Dec 2026 05:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224761;
	bh=jyKnuesEkb0nw0stsM81XRPG7ulZYWVBEpm95EAW/8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nB1qz5J8kIttkpMwswRIIn9145ZmkJLJ6mz8tDmG0qBpEljujhCiEyOOe+ULVBZNU
	 tkfipnt5sRx5MhUbAxcyTLoQu1hxJ+CrHbPXIMd7PmkTDmkEEe27/NeVROPJnOYM+3
	 WAc0strMhz0W82cyvrM40jFGEjUlxmLhs1qD5YHS5OvUw6A8EyHeqDNoCUVquqbZ8q
	 BsrX8Qz3O/n6iPtAgf8CFMfQWkl2ZEOmzrwEUjf7PZUVT237Tkrrmfl4Z6ktMiLpzT
	 PIU5Cdk49pvVN91q8tjcbGiTFs26GJpyIW1i/ZYuhmf2LRfj94dnCwXoAtg04ubTgF
	 e5/XzSBpAPqew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 836C75394D;
	Mon, 14 Dec 2026 05:05:58 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 08:05:57 +0300
Subject: [PATCH v11 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-cs75xx-v11-2-982af5114756@gmail.com>
References: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
In-Reply-To: <20261214-b4-cs75xx-v11-0-982af5114756@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Drew Fustini <fustini@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Jason Li <jason.li@cortina-access.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 soc@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797224756; l=1652;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=RFdYRqz4INbswFi1IKEmEhlQlIRhWtiFVfBysnoFQ8Y=;
 b=SoptHH8o8cn2+DmWaz8A4ge8FrYVwXziqyqXYFgQubeb7X2isvPELpUqwfA1yXGT/I7Uyt8JX
 l/SFfiGMQyKC9OJ6cHDTqkg5TSiLvyrKW96L1lD6xRZEUcWyvpKClQB
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cortina.yaml | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cortina.yaml b/Documentation/devicetree/bindings/arm/cortina.yaml
new file mode 100644
index 000000000000..1c04b1781592
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/cortina.yaml
@@ -0,0 +1,31 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/cortina.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS75xx platforms
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS75xx ("Goldengate G2") family are network processors from Cortina
+  Systems. The CS7542 has two Cortex-A9 cores with an SCU, GIC, private
+  timers and a PL310 L2 cache controller, a packet processing engine, three
+  PCIe root ports, a NAND flash controller and low speed peripherals.
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: CS7542 based boards
+        items:
+          - enum:
+              - securifi,almondplus
+          - const: cortina,cs7542
+
+additionalProperties: true
+
+...

-- 
2.53.0



