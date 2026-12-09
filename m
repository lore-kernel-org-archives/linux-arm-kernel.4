Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8445C606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4IRIAkC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=an2bTJDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=; b=f4IRIAkC3hGxxh2SDhWRsaXiHY
	oN0aG57VjsqFbhHryf+hWOzEq9IjqdbNSUyiwkrXNtaO3KsCCuRQsBLQi4OjL5jchiqUL3YtTrcsg
	WAuR3xxYA0t3kmtuTFHynSdioWu86RrBav34AdI94RpS7Sfhg+fJMUzNwHAqQfcIKuq6toE5wWu2I
	rxn/x+i+LWUJWBsFygUFp1FUWZlJDfn2njJoVnlrXi9Nu2zv5KJ3tAxejJ0wg4N8C4lls1mkryhCe
	yWCIN22Wo790DIfJSR32Qe+sxG/oPfQjw8asCPhymRhtLkWZn9UAUFKFeoxWlyml1q6eNfCNHbaQZ
	Znn24njA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBX-0000000D3ZB-24HG;
	Wed, 09 Dec 2026 19:18:39 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBV-0000000D3Xo-0ter
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:38 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso12199451fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843915; x=1797448715; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=an2bTJDTHXCSy91mukoa8Eo1l+bmggDa24DiPP9NIlXoLsG+dKiSxmV1WzGMDv7uNl
         uSjNeN5S6JlgcjAGeYxbls8Q32cpLYQCSvTQd/arV/zBVc796ucPpyE3/p7JudSYP/XF
         HQeHexEH0BqJ72SofzfKxn6Ecj0zye0swNORur69d6bU3Mg8bfNwWVSSSsEAYShy93Z5
         wByjjdi0/0q7rbWRQ4cYSpGvb4s28yVAvRrIEBjV1Y5MgHmeD5d5PStR3ORoO18KvcYZ
         NHWslI+wCWi0kcVWsB1ajP+TLvvV+3yA+nWZ26ohAK/hFYWf6ctxdJMLTvIFENuqPKz0
         +rig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843915; x=1797448715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=Y/hvzG6XTqvUJYrThNugwMZ3Fu2+LSQ52FPN8xPmseQAPEn0xRazuR9YPZBOjEbcss
         IR5oJoFnKNeeZ90nmO41+DQcBYCChPrIob6CMlHAYmTO3eiYfBQSgVJSG8bzUm/mQGpG
         sNPqEPe1Yad9gCLO/1gbJsaq2g7dJE7DvW0SbeVSg1siB+6aV3d4ga2LDfazfj2r0lCc
         OerscL0CD5/9fecQxvzBLRypJ9hPTW8K/zXUWsbkp6L7tkdKBss3Z1Gh3F6D1BXdTTWh
         SYLSafMplxQ8gkX3NH2IbVXsP7vdwTo6/e+Zaq4nbIiykqEl/esTJ+ZeA5meUpE2ZhfA
         eupQ==
X-Forwarded-Encrypted: i=1; AL+hErHbPc+LBGR+/S0A8vjJTRE1N8vzbNezn/Jt9iPv4eTJX/hZv604vl6JoQhROYy4A2cr9alBxPbJZBrvWzTkrIwJ@lists.infradead.org
X-Gm-Message-State: AB4q+uGUN59VePNb7rYkkzVI4H4K4ttDszvejTECpxRYXLlEmsr26z7E
	Wop1WCo8IPMXhJCMo0PbXY6hWUBXeJflrLw/WowuoFAIdL6RWO9Izdtg
X-Gm-Gg: AZFdTZcR7xFR42DLVnWvbwTZS4DSvOfOAWIBsSI48zZW5IDrOvcRdO+UAK+hrWDaGPm
	F5ayGVP3szilJiTPD/Sy2jJvqlg11zkGWSTijk/mW4QoEJk+MOvCr8DpalMKXu2PpunIss+8TAS
	ZY+lZnny9/aGo8l0+ptOUUu/5genCbLyG31SfjCQo4x59XETrhoaYaco2ii++nVVZfqgzZnF6Dh
	AcUApdDZsDQ2YjdzrkRFgIHGLIrt6KZrClUCGkWHGM0YJUEjeaLXsKOHR0mkzxmE3jGACJwb2JK
	FIRCjF4q1Yampuqk5IaNfCH8YwZl1wgH2U/HaFJk1bVpzsxmlSBplZQD+4ykxRAhrnyOh4V6nHh
	4Mc4FZHXPzcqUNmEy9ipvg3jvvtQySgmVSCp4W1GJExHqrQ+a/QvZPcuWjIJ5Xuw86ssn7vDs0C
	sRy5LjwzzuezFDKM1nr4Xz2HqZIMa1Uhj0o1pDEEfoOuHSXoKAZEN3HNLXEf+zJAxcpbbj2Ms3d
	TCTkJGCej1vlNFm+61zFWvHzqF7advRT+0aaBVs3kaqtcBdPNOusus1oSzeG7owY5+KW1nPHxg9
	k6c/hvSmHWdecyYAgZl8PiFTcDnapCmnfuqbU8TJrixcaw9T00ekChMg
X-Received: by 2002:a05:6512:1112:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c3b4c99d8fmr959573e87.62.1796843914965;
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462c46bsm708430e87.82.2026.12.09.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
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
Subject: [PATCH v10 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-2-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111837_275435_E9E6F8EE 
X-CRM114-Status: GOOD (  12.75  )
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

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../devicetree/bindings/arm/cortina.yaml      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/cortina.yaml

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

