Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41552606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QXee8X7t;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dbwe8Qkk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=; b=QXee8X7tcpqEZ/sTsbqwOE9x8s
	hb3yIfHJeHvEHub8ZEKYvbLYqOB/KbU6B4GJDj/BHmo7Rfj0h/PQAFJJqIvUgeFH/+WufAF5jFY8v
	/6rUvV3JoRaTv9dp6VL+G0cSSnP3mqGKS7DCnNS+95d/vGkmYsfMpbSE2DLrHc8NYTbUP7tdbNCl9
	RppcRx2BuTxuhXzf7wVmJrV1CpiLT5llca6RgWVJaElmHRJiaI8EpvlLSxMLFyxbX7jNoygwOk9nE
	VSynnJ0gqNLdAbAQob5beIu22t4/5YdcICleT0s4i+rKCnqj5NO8BvU6XkMTOMqzY5veIitf30IB2
	O+sgjExg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBm-0000000D3jy-1qdr;
	Wed, 09 Dec 2026 19:18:54 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBf-0000000D3dS-1aF9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:48 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1105349e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843925; x=1797448725; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=dbwe8Qkk8yoyYqTaEI5Ngih9z2KTWWAGnIkNpsLmHerEqXStqDmM8qmLX2y/VUjUx3
         H55rn+WdWmqR/VMwk1LMrhF2Ihw4BufQbn8llSFXPdSeMu73dESyFNcfvlQsWbkdFC3F
         +T2p5gF0b7EbFacR0zm4PW3qkBrcnBnYkmBwcbZpAW+XS0Qag7CEavO4eFQHmaoCECmO
         lyXob5mnDtAcz/v1noIGoix/z3oN1zxfwVH4T4JAlG29S9jjnLxqSRKMwFE7PWlG/UpC
         bkBTfB/heSERv3fC9jjj7xfR0nB3XRaLrIKsu/pzifGOYiHdJkchosNdjfl7ZcfCFX6c
         ZCAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843925; x=1797448725;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4fI6y/TGA8Dnaf+ELtF+o/yQqHfxJ+d/CPfV0/I8bzY=;
        b=ldEaANIVbDihVQ6sB95dztXJtUWmgRZmZ0Q1YOdsoY/TVpfOmc3CpxKmSCkvlBXRwx
         4ifV08il4E5goblPxUzZ01L0eYpT0y+ChVOtLpbs+BOZhS9ICGCUg/PY16qXRxLNk/mx
         jMkTuX9iZ2SRmKNr609wII/H/qZclIIme0p+ZkQzg3F5831RKVTacquuIaYxMWmq7Uc/
         hneDPZpd6VU1rRhhaEbhBNXTiUA0WzGZTQj5dgJp/6A0JSZJL1kdiWzyFluyWInmMvTC
         US5rr/GxEvDDeg6KveXg4c4sABHwxxqj8vfdMmRl4qEm58xPUZxrcmkyjhe8x0OYdgFW
         oqRA==
X-Forwarded-Encrypted: i=1; AL+hErE97vOnlqRrxmPW/VcROuHIIJ34Kv06gbLsDe2afXjpydJhGO2bX/XRB19rjXr6Jp4u/Io3AopmStZ5YIJA59qi@lists.infradead.org
X-Gm-Message-State: AB4q+uFBL9+CriGovM//OlD0QCla2U5OIltKOX0UA7LYP7ZDckeumzw+
	k6nbHS0c46tGrJSt6o5i8gcy/3udbugd1peuqlPE2f8zC4agCBRHc6DJ
X-Gm-Gg: AZFdTZfXkJCkvr2B8Vx3EoIbuSbV6U4KcrY5OwWTYu3uoFOcvZAH6Y7QpSZD1tWXWOA
	qOUZkXE9ffXVl/WR5PkT8WzCrE0FUlyRYria6ejoMBU8+ihjmpZsdgVCtjVVXpqjAGSDHo1iBQ2
	LO722loHUm43jcCpH47fIsFai5hL66w+smGydhn+yajhnWCC41ANloyMYKY3gMkSpN9TbUvsn/y
	h0mQxbatMIHvz8y40761XP+49/fBNpCHmywCOr59frfKdlWfi71PNlVpYebfMiRFZbfTXX/Nnt6
	bJzwx+Jl2AQETZKcIJNnw9cJyAHI72t7aFznGlyBLD3mufT2Z4tLaC+tW6aduUGVavar0frubbX
	dCeKP7VBjSkqpCEUYOMSUFkZhqXEk5YeeKvBloWjcIUvwZ7F2pxuCWQW7OuIefn1MmPvW/aJxaF
	5ueiwHqm9uROPMTNYXSXt6LucNO2JPzM4Q1pgl0IqIdhZK8g+6IFKOXBSQOnriWSiavJ2lxa279
	uPM6vO2nFTJWgxHH4RnZuGKs+sedlpX7AsRPsjVzs0Vzyv4xfV5Z6u59IaWR4wHih2QWQBvska0
	1rSB+Hmpp1HuZTb5nRVFA5JRPJUwlLubqr3oJsx7YgwC9ufNR9iKpJM=
X-Received: by 2002:a05:6512:1103:b0:5c3:9c93:4a2d with SMTP id 2adb3069b0e04-5c3b4bdf961mr885113e87.19.1796843925155;
        Wed, 09 Dec 2026 11:18:45 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462d1e9sm719681e87.83.2026.12.09.11.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:44 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 06/10] dt-bindings: serial: Add Cortina Systems CS7542 UART
Message-ID: <20261209-cs75xx-platform-v10-6-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111847_441361_878CCBED 
X-CRM114-Status: GOOD (  13.50  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the binding for the UART found in the Cortina Systems CS75xx
(Goldengate G2) SoCs such as the CS7542.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../bindings/serial/cortina,cs7542-uart.yaml  | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml

diff --git a/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
new file mode 100644
index 000000000000..62f80d7220b1
--- /dev/null
+++ b/Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/serial/cortina,cs7542-uart.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina UART
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The UART found in the Cortina Systems CS7542 (Goldengate G2) SoC. It has
+  transmit and receive FIFOs and a 24-bit baud rate divider running from the
+  peripheral (APB) clock. Other SoCs with the same block, the rest of the
+  CS75xx family and the Cortina Access parts, are to be added with their own
+  compatible string and "cortina,cs7542-uart" as the fallback.
+
+allOf:
+  - $ref: serial.yaml#
+
+properties:
+  compatible:
+    const: cortina,cs7542-uart
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    serial@f0070110 {
+        compatible = "cortina,cs7542-uart";
+        reg = <0xf0070110 0x30>;
+        clocks = <&apb_clk>;
+        interrupts = <GIC_SPI 6 IRQ_TYPE_LEVEL_HIGH>;
+    };

