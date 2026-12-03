Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22B5606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bdtDHtSU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jjV7CwOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=; b=bdtDHtSUP2uuH8
	hGjQ4y8I/ESHdCIgd1tD9ISt6SRwSdSGP/z7iBYJbANd3+0LzOnQBjZ/SLQ/0InBb0ZMKpl94dqtt
	zYj8ZNRhO4c/MTPcheCpCCXBRn3ftMT8LZgCr/W/BW5lisFTtueV2q0hRkfJc3/kzeRz2GUAXzUVP
	XjfQmHiRMzEXYn1x5wBK2OATEG4CGFrRExJGlxAdAr9i3r2CCgsoDS4r1KB+7ntuRX1esICBN6Y2i
	o6HP8/nnivmaJLtu7zNg6R1IwuhfsWv9AbBzh/1B1BH6smGN/HIVbfbq3+TiLYNiY+sbY91dOB59B
	8NuCm0fLSaCy6Qsb1e8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Bj-0000000FD0a-1HyN;
	Thu, 03 Dec 2026 15:57:39 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ9Be-0000000FCyo-0liK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:57:37 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so16000628a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 07:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313452; x=1796918252; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=jjV7CwOp4kzjxz+GkUEFFeHNVwzg0TP06jenyoOx7uqO43MtQ6sogx24M+fOQOwLBJ
         1ClNgRoOLAr8iRSOA38G4U3eka4HVoa6vP/uhTU104V/BD4Q+iow9L8Td4RklB6tRZAE
         he+SlcsafvEF6zFOw1EZQ2n1Afa5L51HxgfRqo5nqbJmISW4bngbNuyJrntmJuoeqGJ7
         VW8PpO7F6tVYjTLgS9RtBXOW/TOFVpEVjkvXNQxXpSqhOoG6FkaootHssAcU2aNFuoyg
         6xmqV5O76UZUBYbGfSSe2SGrlYm2Fv2QZg8/p1d9XyfYY5YolLNlwWogU8E3rz6V1fUE
         sXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313452; x=1796918252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bq2g9v/f7ZfCZIE+WRUM7Jeo+NW9QM3QQWul+TDVaBw=;
        b=QMBVPyLHOx9CmuK3r7N0CEBLG1Jz1HeWLVWdro6SJiOUuxWmMEIjQlsPisXeSqj81o
         GHAxnrrTr4gn7Gq2AFvoTAJmbb7glcRC63Sb93kT+x1ZatJ0zrkxHCxJoAOTLwuNXONl
         LsymQoYWbzo+aXuaLHRdKbKAEveUq4zEcKkbZylri7Nytvc6TdzB0wrIcPH06p50vET/
         jY8Lao37w0izo/WnR1aYU7uLui0/rfIEUBhhsBE1Okj8jkL+l6VylEZaSSNcwkw7FyY0
         hGF+og1P2SiGkCV6NYB87mP17grFDaiiVy5Y4w6vXA+Ah0xZDIxa45b7ZG2kRFJeMrgP
         qy+w==
X-Forwarded-Encrypted: i=1; AL+hErE6nGn+TGxt5njDpbwJhfCJ7LvwXV+5uRBFn2Jr7zImTJ8f8BrygMXMzhI8r3GP0gzMX1S+GTfSetLdzXeLjzAP@lists.infradead.org
X-Gm-Message-State: APuU4Z+7w9+aDURrp63clvWiazLqmJKImIUV2a4IhLw9OBOGRSgEBrcw
	o8V3ryXxtPQVuzE7JMRrC5FYnmgrmQa0NUvz6IxG92XqZl2ZeH8gCs9d
X-Gm-Gg: AZFdTZeDZb3VAKxHtzhyc1BlgBga6/QBcXP1bAdYCxgQOpBvanZsmOW9FJO1bdFu+8l
	MR5ECwhJpfccKer4dNCd1lWVDoj8GmmclSonIvIrCIASZ/gRpWxuL28+r57tx1F/M1VgIOeReb+
	OXiU76YQTdQayiAdlaeVVvr7P7tupz90CPWrwFUKBs29eAhlOimCSw+4N2FvbE6Z/IIPVAXBgMx
	0ANGgT1r+Ff4hoFi++02Lrcuf3RYy8y4ersXTkSsG6fe3KSUeQ+xeFbKVaN9E63VZttvmWz+8OD
	x7v6MHfIQ72jOLjD21BQyHyzUO12z+HzlO+rrV5fpRf1XkhX2UcmEPh9B9da8zWgtpR3tr5hkaS
	7eFxgdqimkjNKPSfojx0AZylC3dGT4u8ogk2Nw2WLcF8qQgmYIKwrdsujYXnqWGUA5jYd7dlhmj
	LaL/MojH2lpXjLyqD6cByPb6O3HyQQH4WB8/8h0b5Diwx5MzRKihdkj9vQYm4m2fXChNNv5Qk5y
	MKsOHwDkLbSAYcVH8y/6FYim9x5wboOBXoS6uwvw8sbQ82Cz1VvVfqUneWQQArub08lPPmSWKNA
	VeNMsqXBKqkrQ6M41GCHlZnou+0Dt+GIGzZD6E4v3mt9bi1za8sS+BrIdmglvy+CScAfGM2afr5
	vzrniXljNgBTMc07UuPcW8yEKyPI/ZVaM9ev9CTYHkMHm
X-Received: by 2002:a05:6402:1e90:b0:6b6:8ed8:765a with SMTP id 4fb4d7f45d1cf-6ba37eb79cdmr30419889a12.38.1796313451916;
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc65ddf159sm1896383a12.10.2026.12.03.07.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:57:31 -0800 (PST)
From: Jeroen Trappers <jeroen.trappers@gmail.com>
To: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	sven@kernel.org,
	j@jannau.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	neal@gompa.dev,
	towinchenmi@gmail.com,
	konradybcio@kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] dt-bindings: thermal: Add Apple T7000 die temperature sensors
Date: Thu,  3 Dec 2026 16:55:58 +0100
Message-ID: <20261203155600.3911447-2-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
References: <20261203155600.3911447-1-jeroen.trappers@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_075734_249372_6B166536 
X-CRM114-Status: GOOD (  16.36  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
nodes of Apple's device tree: two in the power manager, sharing one
register page, and three in the CPU complex (TCC), sharing a second
page. Describe them as one thermal sensor whose cell is Apple's
tempsensor index; the TCC page is optional.

The binding was drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 .../bindings/thermal/apple,t7000-thermal.yaml | 65 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
new file mode 100644
index 000000000000..c5418ba9697b
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
@@ -0,0 +1,65 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/thermal/apple,t7000-thermal.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple T7000 (A8) die temperature sensors
+
+maintainers:
+  - Jeroen Trappers <jeroen.trappers@gmail.com>
+
+description:
+  The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
+  nodes of Apple's device tree. Two are in the power manager and share one
+  register page; three are in the CPU complex (TCC) and share a second page.
+  Each sensor accumulates samples between a start and a freeze of its
+  control register; the result is a signed fixed-point temperature in
+  degrees Celsius, converted with the calibration the boot chain programs.
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    const: apple,t7000-thermal
+
+  reg:
+    minItems: 1
+    items:
+      - description: power manager (SOC) sensor page
+      - description: CPU complex (TCC) sensor page
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: soc
+      - const: tcc
+
+  "#thermal-sensor-cells":
+    const: 1
+    description: |
+      The sensor ID, Apple's tempsensor index:
+        0 = power manager (SOC) sensor 0
+        1 = power manager (SOC) sensor 1
+        2 = CPU complex (TCC) sensor 0
+        3 = CPU complex (TCC) sensor 1
+        4 = CPU complex (TCC) sensor 2
+      IDs 2 to 4 need the "tcc" page.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - "#thermal-sensor-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    thermal-sensor@e02b000 {
+        compatible = "apple,t7000-thermal";
+        reg = <0x0e02b000 0x1000>,
+              <0x02230000 0x1000>;
+        reg-names = "soc", "tcc";
+        #thermal-sensor-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..667f9f37b824 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2140,6 +2140,13 @@ L:	linux-hwmon@vger.kernel.org
 S:	Odd fixes
 F:	drivers/hwmon/applesmc.c
 
+APPLE T7000 THERMAL DRIVER
+M:	Jeroen Trappers <jeroen.trappers@gmail.com>
+L:	asahi@lists.linux.dev
+L:	linux-pm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
+
 APPLETALK NETWORK LAYER
 L:	netdev@vger.kernel.org
 S:	Obsolete
-- 
2.47.3


