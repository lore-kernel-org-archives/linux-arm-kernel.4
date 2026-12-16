Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14648606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SlZ7xWnC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uGlC0/IN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=; b=SlZ7xWnCeL7uQZ
	Sh2vyikPUYikM+BHd377KCQwxP15K7+DbXtlDzKpsMEv6tDmlQ+7gGNkJ0xE3rmhV8ARffwQZQD5n
	3OqZBlVO5KW/zsNb5WjtTsY9qFKZ3rP6kftdK5hhIq7HDjA7c4ELa+Vh7WZarm8/nNsFG3K/MJa/S
	T6byvO79a8GRV4qA1hYWuWsN8ACxWk0274udt91AE4szP5S37xXmp7op2TAsspyELkUtUz5pQW9rx
	8WzqqZI2k6meNr74jwf70ZUfPXlnAfYJcMMaFABOBSgGQwXrpcIQSFM4pEdN/vMCSF9L9uPhLZXrs
	3YEuDPdayI+ob5Zs0LTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhG-0000000CFud-00js;
	Wed, 16 Dec 2026 03:28:54 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhD-0000000CFtQ-2HNx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:28:52 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so752706a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:28:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391731; x=1797996531; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=uGlC0/INkism5gr83SpxSo0Fl6nN3WDCwGFDQ6gGUiFehqjmPcgFAeNIdZh+Ynu8WO
         RpaDk8goRCG7s8J30D+nMhF5k6Jz7Kq0olHjJIwftO2hRfPAh91pWn8V+Ie9/gDQX48X
         Gih/hO3t0Z6kEvdoNRnWUmJoY25rcEo/YArakmmj3KimFmfJx1EX2SXgv8xLmp7RR81n
         u92mY/CmDcMtt27OukDvDK2q49iogokjkP7Uxev5wD12LolzwJg/NyRxSsUUzGfLaFPt
         MRi+bBLyR0sqN6jCQlHhH+ZVnR3hU2JEexFdsQDlhfktOH95wg5TWVpLCWb/jzgfXo5Z
         8Zzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391731; x=1797996531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQCZxZZtO64lLfyFCXXBPJZfcDkUx+EdoL3x3RlKTNs=;
        b=aCKWWbJinrizyJbELABqXh3IQY6FtQ8AgpPQBZFwuzQVsDKs/i/Z8A7Rl5smcHukwp
         s96002qNcIgqaVm8/b90yKHmTo1u/dg96G6r9s4bfFzH/auznAkoHPVRV9bllCbniI79
         wLypaUohU/9uWWbNFvfWayfKpuoyNP0KW4OJeDGhsEUawmjgWz4X+dtUQZ1MjeJ/BJgd
         sSifC4YHpHGsCfLolL0+tecfxjOCtXYUo8i8tZknKZeHpcLvV/piD3wO5wPdc33AIyIj
         Hb6kiq0+oE9jvGlbtqoUZb75x08319wJyQwcAsXPsp9iAYtBnk2xpAyIb5VPTrOya+/A
         Kk9Q==
X-Forwarded-Encrypted: i=1; AL+hErHXpOaQOvc3rggxBlLZr51qYgQ5zcPFUB+yPwV9+cVieKIOMJkZp9X/8Ivux6TYFEUmDO0aKFPR9T7pO7n3xvq9@lists.infradead.org
X-Gm-Message-State: AB4q+uHg3T4gP251/33KAmqB4xVNCznMnPZGdKK2bc+QncugLvJPmYiO
	SyFUl1jycx+w994ExMd/8CbORDvAfN1ZAcXhTYutRMoqnhrcKJS+fB0b
X-Gm-Gg: AZFdTZeWOWa152X57yg7UTMdR8CYVmBX2bmhD+43UkfgiNMZMcfyEg6cHIj0UA9MkDa
	RZAdK7W4PzFLK6YGinoosVcd37ua6TdFa7i2nHOiDzwKEiECNvPhrrlicrqB60xEsBpRW2z6ixc
	kZ1QyaHmp8H4ym3DsOn8oVSIN/PR5TcvEISmvmfFlCA2fzaXnxEkATZwqnxCdfd9hBLC5mEBhTR
	mGxsK4kBk3oSah6V3Rm+PGWDSIMKkjf+o/Ve+d56yKJwTNBbFl1feICbppVNvpMccUVwmko4Z75
	UR4eAtriQCBhXR7jad8MXHHWLgfCID/kwXPrQk+uft7+MUYm5Ec6YPj7kKaS7iBiToZBLDpO0dl
	AJIn0cuutbb6lA3JcTeeC22Q3NxaMRI56x5eATrDG12mr0zK4qx9YXwDtsUbYvmjwxwwv3cuI3w
	R1S4Xft3BC3Drz+EzBMgXIEqpXw4FcthH8hbVDuXiJ6+H9fvEHPf22+qgV95m4/mll4uuTxf9Gq
	R3kr6OVEiV9j4O9eyi56Kf0waouMIXiyXfHdjVUcPR6LbMopxqHdCMjA0x5ZfbuHR0AeBAjo8FV
	11cb63GuqqAeNLRCPCuUXocJ33/3abz4Rln7zwG8gnGg7jSN7EuArw6crpIvNIG8t9Uo
X-Received: by 2002:a17:90b:268c:b0:3ad:47ce:3876 with SMTP id 98e67ed59e1d1-3b94c9eaa8dmr551501a91.61.1797391730376;
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3570831b3a.22.2026.12.15.19.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:28:50 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [PATCH v1 1/2] dt-bindings: mailbox: Add ASPEED AST2600 SWVIC
Date: Wed, 16 Dec 2026 08:58:17 +0530
Message-ID: <20261216032818.40643-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
References: <20261216032818.40643-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192851_591844_C2E3F924 
X-CRM114-Status: GOOD (  13.40  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AST2600 provides fifteen bidirectional software interrupts between its
Cortex-A7 and Cortex-M3. The A7 receives each channel on a separate
interrupt. Use a channel index to describe both directions of a doorbell
to the mailbox framework.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../mailbox/aspeed,ast2600-swvic.yaml         | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
new file mode 100644
index 000000000000..db815696c0d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/aspeed,ast2600-swvic.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/aspeed,ast2600-swvic.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 software interrupt mailbox
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The software interrupt controller provides 15 bidirectional doorbells
+  between the Cortex-A7 and Cortex-M3. Each Cortex-A7 receive channel has
+  its own interrupt, listed in channel order from 0 to 14.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-swvic
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    minItems: 15
+    maxItems: 15
+
+  "#mbox-cells":
+    const: 1
+    description: Zero-based bidirectional channel number, from 0 to 14.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - "#mbox-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.47.3


