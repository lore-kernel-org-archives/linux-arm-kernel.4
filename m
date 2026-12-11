Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D90D606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:40:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DxwTtnG4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvb5vtMl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=; b=DxwTtnG4rUAwqy
	+3K6623SoVRJQFZ5Wg0cF4bhgg8ykkdGsE2Tnh8wkVdrFzrrEYAqBFRrTcontroNj9No3o7TIRtoG
	w8ni8lnbhsRQz0BB5WGXhoxKY8CZLPWQLIlaG1tzy8uMafUO6PHYVuAhEV0kYtKKmT1yc3OeCdRc5
	V6dlCSG8oda5IJyRrSVOhYLj2W4HQJfSTvFcuSWagFxhgBzL2pY5DIJnWAGyo6q3EqQWZH0IrywDh
	+VKV9XZwm1/2CwyoSi02aihu6u+XPf55SOMcstWzHHz7U3fITG6sPPgwp4SFwG5kkKJjaaXMjFMqp
	1CWBVG+2WEBIM4t/GCvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Hq-0000000273m-1Ryc;
	Fri, 11 Dec 2026 22:40:22 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Gs-000000026qQ-0his
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:40:09 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1003660a91.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028761; x=1797633561; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=vvb5vtMlnG+uKpHxAR4i7m6NGNNfUSS8VBEVJDrg0/VhTMOBcu5GmbeYO4Sc+x3w49
         BY5u+PcRSEhV2GJ+3Zvk2KCzMKIrIK2OxJPQf545bGT3Y1RxOuibiraaWIz3o8qz819H
         LTrtpatr4FlM+K9srUUZa4m0G51q3oXBQpkcc7mW78qQfhBJu4Ts+ZtAsi55JybsPIKi
         jSeYoX2iQA/HE4kAPZO+muNrdya/Cr03wN+J1FQ4lVUTXIF0yRUyngmNbEXZY0+81Z13
         HhjwWDdYMuUdkbUOMaW+ULoDi6YYRl62dwoxnHP4UT3t7N0qkb4H7efbX6dt/Yv238Sq
         8mcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028761; x=1797633561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=DxsxF69zIyKhkhZmHvgZS+IKnuPjt4WvmhcHadRAr4GdZm8YaXoaGCfJcu+XrHspNU
         RWZHG4npFmmEWOngjPI2Idd0Pkd1vmLsjl1rQtRD/IiCvRaYXnEWW1bcqDIZURYMf+w7
         HNVtWsYkt6he9CjhZnfeHMjgVW71mjM7e/NAEclCBnHcWatdZPPceIWuiOEwOCaLKvDI
         Br1r53WWQlxrwDq8RbTGKCq7zTvYoJoV3JPfV9IU91+b5FUtlRN5xywiT3kO2SKsm3bd
         CwBAXOZcBRV07AczZ/OUqTXJx/L1KoWQriRHVM0YbYeX9B/Psse/FQRm38t4YaIed/qj
         tpog==
X-Forwarded-Encrypted: i=1; AL+hErE8w9uY7Z+7YLW3YcEVCnaqIFX6ELtMRVkOU1FbDfV6I4yKH7OE0+/s4RBUY2xGNTaGdFNSUAM3fKjoXvKTpxn3@lists.infradead.org
X-Gm-Message-State: AB4q+uFwBOM1uhrSFwTTVsjjlewD399XfIBrC7rQ3WRuCFDa8T0jhtsr
	iKpAy6DgYXEbAvi863BsIVaV3a/K6b859K6R0mmY9VepSCOJx3h2xTNI
X-Gm-Gg: AZFdTZcs/buAfUd4ba97tG+wrRg0XZE4UB16wzwkLyP3pBSzzvi26G110i8LAgk7PkG
	ThSTBYLdVXo6f/C0spbatmlP4lj8a/lyuUvyP78rYAjn4zcmoS1/O4U5ntRhLwzQSVq5tuqY+5q
	UHi0YrkCcaFaXZvWOMrzCSBiIzaONbIfhoF6dAGlK8+QrTT/XgJG5yHcxqH5MWESfVqDYrd/JTi
	6qAQz29wDdhTeOpMTpqulmMVKuqItOIRpQDFOtayOA9b2DkBLxMeW+v+V+Tk6AdLynJDuEuIqZY
	geV8otMPN7hAqB/oY+GNret5xrAsxZFmxF+DMp854/saL5uUbVg9QtOnR3HlRpPE7JD7jRYWzcM
	Oq0oqHQXO4Ofeg/asVr4O6vVzFpp56Gj3AGDKvXFOEa0BDohahKdM49AhDYn4AzgENj7wa89dL6
	kn7TN1SAGuwjy9ur8qjAljS9wHJHXLgd50QufRqdHTevE8WbgsSuGHmjUle9Qj5lZ/Jmd8wNPNb
	Fm8qQeCnU2Tb46+apdkAVb64xX9mEivRAGx0aPNaUSuS8n7CFB1vrvYkj79HfR47lKc9v9XYz7D
	qwjZ13eAHV5elhga+OAEGl48oCnMtkpjOlc1iSvMolEEEDNPgX0LM2Ye
X-Received: by 2002:a17:90b:57eb:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b8ba695635mr3679152a91.13.1797028761100;
        Fri, 11 Dec 2026 14:39:21 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:20 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog
Date: Sat, 12 Dec 2026 06:38:44 +0800
Message-ID: <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_143922_209496_CF63B554 
X-CRM114-Status: GOOD (  13.79  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Device Tree binding schema for the watchdog controller found on
HiSilicon STB SoCs.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
new file mode 100644
index 000000000000..189eeeff9328
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/hisilicon,hi3798cv200-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon STB SoC Watchdog
+
+maintainers:
+  - David Yang <mmyangfl@gmail.com>
+
+description:
+  HiSilicon STB SoCs integrate a watchdog device, which triggers an interrupt
+  after a configurable time period. If that interrupt has not been serviced when
+  the next interrupt would be triggered, the reset signal is asserted.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: hisilicon,hi3798cv200-wdt
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description: Frequency of clock in Hz
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/histb-clock.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    watchdog@8a2c000 {
+        compatible = "hisilicon,hi3798cv200-wdt";
+        reg = <0x8a2c000 0x1000>;
+        clocks = <&crg HISTB_OSC_CLK>;
+        interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+    };
-- 
2.53.0


