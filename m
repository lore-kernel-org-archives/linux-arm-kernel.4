Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30301606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OGoCSOVM;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GFh+ly18
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=; b=OGoCSOVMMQa+i5
	UlrYTFa8l8iuQpZ8V7VpoqZVX27H3ZqWsY77jXCWzEZGN1UfooJUOAKCKqy8dE6kxlUYb3/NDLGBJ
	448hmwKYk6D4SOY0GNcGN68nn7v/NCQqVMdwvlsTdLdTRw+jls1NfnuI8Fi+sCWSVWFNZeSmExFX/
	B9jy3hHOBZeeoafZvUli2PovuZCsdaXB1/jyfXEa8XYa7oqenqMO1Bd5d1igiutXA3XlrXNetvWzo
	KPdiKNgEsO5m/AqhRMEJPdjdFPDqhFAZD7GKhL/neGDqzLrkTV3S9srkIlspuBDk4QXL+gZEf/b+D
	0kgsPniKRZAmfei/jQ6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDsC-00000002apq-0Ciw;
	Mon, 28 Dec 2026 16:47:00 +0000
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDro-00000002aiR-0max
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 16:46:40 +0000
Received: by mail-ed1-x52c.google.com with SMTP id 4fb4d7f45d1cf-6de3e578338so720992a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476394; x=1799081194; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=GFh+ly18QNOmBe0AWQH6SKvLMbZBdVZrCTyNA4pE7lC0m0uONUcGsSOJLbcIBfAd89
         M/7/s8lkwzScxnC6+zD7RyAc5WJ7VGZk7fJgkyg5ZTqlIyh6+TTSTOvzA79AxAoESXzU
         YpSdoptH34NcYbfeoDhXeQ/etH0cfRuKwt106v0nea5k7DY+ya9AVl66F/3QCint/vEd
         mg7GBkWwXUkAzkFgMZ48Q7jOGRLCDbOhohi9EW9Z0S5QSLT/aJnth06e39RhZ8hWqBDB
         gTBTdTAXEavfw71B0CCDiiCbUX0ZYeRKRn3XLbGGrBAtCvJX1YpKSDXzBpKltfImZ/j+
         d6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476394; x=1799081194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=WABsn1E1xZuV8CbHlKYmgI7morMWhW+7vLC1vvEKSLlgY6iSj/+kL8ByjTVI9gJyMr
         Ci4ys2AJcwSq97LoWIHhSFK8NJPy6ttwRaiY1spCCZqP9eicsJgVw+x8g7u0t8khhTzG
         n2q6oIlL3PzgXvA7BocdBWbuh3Hz8YIp1mD1puuaw4uXgu1UGBO+XaaN4LX5Aj1k61cq
         E17Npd5iievaHVlF79PVWv8SIQXt3WeAogAVbM/obQBdNXN6Ny5+BCCTrQ31Gk6OWkqc
         xmGnNkzUNahRARV0dpBFn0sRa6Xk8aXLPr0Nbm5ojhApIA8E/tSX4ktVrxvCiLRQHYJO
         Rm9g==
X-Forwarded-Encrypted: i=1; AL+hErEEGgLUl2TpKT5qIOyTYlL0wsOLoxfT6CsxPIa8PkoHv8jPdSTqCWXYrVtsaDr0jeJczlNTRbX7jijsXUznmJxE@lists.infradead.org
X-Gm-Message-State: AB4q+uG1UtnXSTTRQTEU+n/DQhK5G84eRXdi4Faxw2JMW4VlTmlLU2qo
	2SEsibKOy4X0t2EDnYbRCvDtWF06mJ72wD9Mi1YC0qytexYPuTR50O4xmDqwk4dSwzk=
X-Gm-Gg: AZFdTZeISfgmditKZ8uXoMo583Yvqa3SFf1fmISD5KfB86w5xX014SvK90a7+WJZxhb
	24eO4wm2FFB2Brs7Hm/BaAfhYAkXhyBiquloidvgcEx7kMXl0WkTlhrDh3OO6h38cLaxO+rBM8M
	iORNTxS83vvzRUIC3qTiSgzpL/eAOZ+HsM/zzqCqvemM4MWY/Y041OXIBeKvCoB4xYu1wb7IL0e
	QIQ8LMby8mTKD0o/wAmeoqt1v4o0IMwadaSQKxDNsK0KTzC7BqPt8Npxzf6t53DdT5kaiCiBb81
	hVCGUUiN6WsryfvrAJz6XLj96ew1WeNr5p5NqVtsE1gWcU+1uRb0xNA/MgO+t/nSd83Xdb1qCet
	JAtOJ0QnsLZrM4Eyk2hBP0T+h0/v2Mrot1gwlWnvWws/BVKRcCvbBQdMDTHVCrEyQn9d9NRNPUr
	kvTZbMug4HPpzrN3LEfhQGefAPJ0lAsGHO0w88oLtf6wV4dXEnJcRZpvs2w6CgtjYBlmHFKZEOF
	7OF7y87VDC6WBdCpNpQdmB6AdDbnVPQYrWvd5QKbyki6X7klvhzkG9Tbr7T0REdkOmDkPoHcbGG
	oiqyzunEj6czoaE/GGAlRzw6A7GwZ6Ul77ubyF5ku4fzwFXQOXENPaF6hegRD26Xoqvv8ZYMcCQ
	vOuzi+IW4LOacLpEibsIPlfqCy+yclV6vsJtLagY=
X-Received: by 2002:a05:6402:916:b0:6c6:e89e:ad13 with SMTP id 4fb4d7f45d1cf-6d2fed38233mr10687231a12.13.1798476394179;
        Mon, 28 Dec 2026 08:46:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:28 +0000
Subject: [PATCH v10 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-3-7147996543f4@linaro.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_084637_461500_3D19CBB5 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 .../bindings/soc/google/google,gs101-pmu.yaml      | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..4b48da7f1fbb 100644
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
 
@@ -70,4 +117,19 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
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


