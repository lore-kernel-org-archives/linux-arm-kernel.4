Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0758606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GSxMXALX;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zKxSHEqf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=; b=GSxMXALXTJd+Ro
	RQ+FEQruucMvrAMMYO+CE2HtyYh4H/jB2iL+3aUHECJi/EAw7Z+Y0rqH12/q8ZqyT8yONnNlTgcJ6
	Z4VZtDWBvD9SxJkze4u0PKfIjYkIq86yQF31XJpaK06SiX+82yEwl6hXficE6VMqPIyIrw0TzKbfK
	aWStdRATwlD1YGpCU7ckPnEJUummbOZHD+6fcdV50titpWGqu0LnXHU554lbBUl+TNN0H6nYRflDS
	304jeN6vSUKhtXp7p+vbqCbMb98hsTUrgeSOOjbfOzD2Hwt8rzcNwccR4mFMbTx2kGmwl6fUaHjfO
	G81v0ii7F1HPxcglMxJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5v-0000000HAyn-3ocX;
	Sat, 26 Dec 2026 08:25:40 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5i-0000000HAtX-2gy1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:27 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c55abbe80d3so578133166b.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273525; x=1798878325; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=zKxSHEqfcMsFRE93DVbVYUQtdULhComhBIle/e729QGmf9sRKf1rWE2yVHhkRnsjK4
         CVUCED/JV/06yFRb0VDj2pgIO+cEI68u/hPgvDFjC5N0WQsjEPeSkCN0VLN5zJiY8cTg
         7d7g+FQV3nvbwJqlsrOr4OQx/vUChaVsleYQ2tj7qcn1CzoQFg4eQks5bSCOJTpLSoP1
         GpZJrim3ghPpzVApkDuVaPAo4/T9OVb6qMGDiU9r78+kGg1HV7kzpD0E99vjGEkjYRA3
         x+wbVzs3Pmy9vKq7M+ZjCTa6ilXGdNaBPnmV+VOYkkHClABOh/AZvcAiHRhrraXiN5iR
         pgrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273525; x=1798878325;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl1L3RvSCoCYb3X6v82uW0db/gBQCkxTkqmPYKMBvpk=;
        b=GXE52ZuzzHPQ0IluOmjBjZEecI+B8LnVt8z7oJqLvFbcA9EvUSz7dt1c2mWiqY5BNu
         FLp0TAH7pfR2N66GShNX8ok7bU3UiomjFNbuN0WNUcQ1MleEEcoUmhVMA0K94zKXLPNc
         ywU4uOXNMLvO0qGjPX4OtAifdI1Bhn1KgMBKg680yJVq47Z8L3cqPhPUUaB5TR7lO75f
         /EBRNAqsaUdfnD4PvAriUMP2GSGMqZwP7oT2PvwKpIKZpCwd4ayoPS17ldIofsdeDCJg
         eu44r63fUzc7LMOMywApfg85z6jHIEbRc8xKNzgSnBaz7KTJNrKJIRglhvO85maFE+w9
         xl3w==
X-Forwarded-Encrypted: i=1; AL+hErF5khT8UpllKfMCc9Wv9HUbiQM1027M9uNi4wbD7LTUGFrtS/VjLvVV0d5ba7jzoEdupMGNd6d1+g1NwpBZS1or@lists.infradead.org
X-Gm-Message-State: AB4q+uFRnPmtjT7QGV1Hfnl73d2qtjNVuHTSjV8iwZLrDhq4Mvlj+0xK
	Hw96eF+y7L77TZg/yOgh07INF17+kRInD01Xxx/U/dOjd4Eh3mrOuOCbjQA8xHkpNsY=
X-Gm-Gg: AZFdTZdQu7mEQ4clQlI218KGVk9VKlwAh4LWO34LtGkjA6m9BXwYgK6VgA/BwpcPd+R
	zI7tu5yv4IS0SEoNsHnL6zDp2RruYh+FeAGkhv0Q9Nr7O7Nvd2EL9TfgTbqTxc22Lxa5CuUe34j
	AsTQxJvb8+Z3qkpE17mZD40+NDE8x0mCTb5bpqdO87JsEKoeV03QUzchtOpjAWGYdxXDuJBLFVf
	qA/0qQA793ueAXOyq0y9Q5bSN3Gvft11dt5JtUN7dsQAu1c2E+xEQycJnLxWzgFw9J1Dn3O2Rge
	JKHIJa6yGA0+ThGH8qdCwpc37+yqEmLQ9y+8s0g8pVoYZzwgprJKYhbLX5Yrzxwfmwxw6iBC/nY
	O4bYVxgITS8/afpXcKuTZ1e+fuk96nsDbO4fH/nVR0tODkBgwPAyJmYedeoKEdDGMJGs3zqIgMT
	ueUEs0LUMoJWuaXIYJ/oYz7EE2fkbeR++dzGJdSh9B/YdAxtS/49/jr4xnwU8nxY1rr3fRo2dyp
	Hg/SKUB9PW6u50SKVlwgqmEkYKGkkCx1Y5ETqnElNPLIyNp5iZhqgNJtcCyLMcpFO5ktT0rFZ9i
	IPZ4hVJ633bVC8kz/O5gPUiyE9Ih0W24C60CJ64kAlh1TQBoMB+94OtDH9fwwR3xQrke9avYaRc
	fnobWys9mT9SXWu8nj259C5pcWxkjh+lesr3AbZM=
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr872200666b.19.1798273524813;
        Sat, 26 Dec 2026 00:25:24 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:12 +0000
Subject: [PATCH v9 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-3-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002526_733168_A2A63AF1 
X-CRM114-Status: UNSURE (   9.77  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Power domains on Google GS101 are implemented in the PMU and should be
modelled as child nodes of the PMU.

Allow power-domain@ child nodes (requiring compatible) and the
corresponding ranges, #address-cells, and #size-cells properties.
Conditionally require ranges, #address-cells, and #size-cells when any
power-domain@ child node is present, and link them via dependentRequired
so partial bus properties without children are also caught while
existing GS101 DTS files without power-domain children continue to
validate cleanly.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 63 ++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..ecc64b5932f6 100644
--- a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -16,6 +16,14 @@ properties:
   reg:
     maxItems: 1
 
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   reboot-mode:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
     description:
@@ -45,11 +53,47 @@ properties:
     description:
       Phandle to PMU interrupt generation interface.
 
+patternProperties:
+  "^power-domain@[0-9a-f]+$":
+    type: object
+    description: Child node describing one power domain within the PMU
+
+    additionalProperties: true
+
+    properties:
+      compatible:
+        const: google,gs101-pd
+
+    required:
+      - compatible
+
 required:
   - compatible
   - reg
   - google,pmu-intr-gen-syscon
 
+dependentRequired:
+  ranges:
+    - "#address-cells"
+    - "#size-cells"
+  "#address-cells":
+    - ranges
+    - "#size-cells"
+  "#size-cells":
+    - ranges
+    - "#address-cells"
+
+allOf:
+  - if:
+      not:
+        patternProperties:
+          "^power-domain@[0-9a-f]+$": false
+    then:
+      required:
+        - ranges
+        - "#address-cells"
+        - "#size-cells"
+
 additionalProperties: false
 
 examples:
@@ -57,6 +101,9 @@ examples:
     system-controller@17460000 {
         compatible = "google,gs101-pmu";
         reg = <0x17460000 0x10000>;
+        ranges = <0x0 0x17460000 0x10000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
 
         google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
 
@@ -70,4 +117,20 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
+            samsung,dtzpc = <&dtzpc_g3d>;
+        };
+
+        power-domain@2000 {
+            compatible = "google,gs101-pd";
+            reg = <0x2000 0x80>;
+            #power-domain-cells = <0>;
+            power-domains = <&pd_g3d>;
+            label = "embedded_g3d";
+        };
     };

-- 
2.98.0.rc2.307.g244b56dba8-goog


