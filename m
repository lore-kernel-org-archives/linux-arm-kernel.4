Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93699606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xFp9EBze;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sPoSHxsi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=; b=xFp9EBzeqaYJeh
	Zw2QIxyyARkgFFY0u8U4T2HlJpRnXki5aY8fZkyj88Lg50PiLyKAKLu9P8UmBpfiDqjdxlGdUbdsv
	7iIJEnwTKCtUefvKhr6xHXoKaDLkdD/jtUoCxsor5rA3n6dORWbYJslPK8aLUbeFsf3jBTBl4YKPW
	dHvTSWy41VxDgbskzcGYXB0Uwgsir3zWmST4H1A7+wb74JyakxagMU5WfKe0HVhuR2QLFuR+J/EyQ
	XP5cPCuI3lutH/K12VVV0biOe8l+OVi3gjJMbeTJadAyPCmWImLAStvjIZqlH9Gx3UtGwUWobaMBF
	AOdhSaZ8kPMnaCHVl2hQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhb-0000000B2oG-3e3h;
	Tue, 15 Dec 2026 15:44:31 +0000
Received: from mail-ej1-x630.google.com ([2a00:1450:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhZ-0000000B2lU-11kX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:30 +0000
Received: by mail-ej1-x630.google.com with SMTP id a640c23a62f3a-c55995a9ca3so121672466b.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=sPoSHxsiVbrz2UkibDLGQUyzH5sHOsTSITpb7wlUsqNmC8zhoOHR5g00ycuptaxnPa
         OFziES40WJpgo4fkx1le97U8k9dfl8rr6BI32qxOApyQNcR7ILYIb1YhJGQ0fjOz+yae
         hSjYOmGv05H4nMWO1IgQGrMTxM1FT3SiShTf7jlJZpCv/HdNDJB3BGEbtbRFBnp5Vqat
         EZ1JfaWiVRckIszMzVpG1S2O+wvFRJtZuZd0/EW1R64XVHFx/nTHXiAwsujU87yUiDPE
         COTFOWOg2PmqGCyHfm17JjadbrhMpI/zXREm5wmYMabGKBNd2WzV9Ss6qqyTVCjDgQnx
         Tjow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=C2sVSh1Q/3F/uhMifcH2wbGT1z/O0iCzJHB5xHAt2awyHPZKZUfjEBDUCg1g1Efr/9
         6ja8d9gm6nCbbZOz5CQdcjWgDM0TCd/WJln6J61j4O3mo8ICeSGekLNEFj1aCcpc/YW0
         48RdIz8xc3JjHwbHeCu0keDeMll4+wdvEPBhGeHP4U7mfee04pn2JYK3inoLfCt6EqgN
         i/Co3BaMeEYYZSGfVn7REDRO73KzWaNyle1CtjB4pc6Np4aCpfdYMPcJT5WyjfrLP1Wm
         OcEKZrRhVew6kX989TDu3vNbZ/sfDZDFBtZulMzMQDO+4aDLZlotyWX70JEkOIyNCMkz
         Zz3w==
X-Forwarded-Encrypted: i=1; AL+hErFHV5qlh+drenqwDbheSbYEQFNjMa6UE0KPZICiiMvDD753G+zjT5Oz3lt8BDyoHHClwDQADjbB4j15D3F5hmwK@lists.infradead.org
X-Gm-Message-State: AB4q+uF+OUYbDtqOL/nMFEmPfP0VyMRt2SFtZ0cPJ/avs0ay2ZjtDOvx
	sBTs3jhf4J750Eff6H2iP51Np++4ybN50jVDvBqnvz4qDmOglb5eWuexBwwDyLt9cl8=
X-Gm-Gg: AZFdTZdFEU2TLP5RFqgQNzTrto8hmELzqzKOBRj170JK/N4Y9aGuz8tb77DSf3io6YT
	yrNt9DANs/sseunwuH1RMLFQtDsvOin+lVMI/GKMaenpgEU4DKy7t5m95XoDLwVrmJTz3rQ+U7O
	60vLldE29thF3IHCmLMsWH0B1Thsmfj0IoyZdwNmNzI+PEkaa0Luckc2tAfBFICpWUXeZvBOe9i
	urWjlwsKQobKbgHT5IivbOvlqrsNtE5amKSLNkR0xMFi94lsGlO1+8zu3KgPVKqOZH6T6UfYlI/
	y6POEuKgoyfrpZ85cDAc0jt1K6G8M6W3nnEdLh+B8XbESNEbevPjFkSBVgaCob8Jn5H4eqRuqzi
	lukttzLU0MiyHUFtJEXwWfBVs/0VaFBpjp+JNrfhlRBcowXLDdwL1NTUCeKVKdXGWQ8QDvpfGd5
	EmbVis7vJDJtmNyaOb7crQVDYfOxAfph1Qqic4fNqmY+zdwi3+TmbIGzCLlRzPtjqPFEtPNR0du
	SdiAoZUdE+5o9p9K8EddKCUONmgs99uR4ccvgaZpmIC6LEuhQmOJ0WuTbZVQBjF6vsuNqyJij97
	fdaABRwvutoe229tRVB5LIxTmu1GFch4uIf8bhOfALiPwvt22E/bQWxEistuiJShmuuMlFg0ooa
	7bK0uZe1qK20grv6CkHDzkSlCYycF1Sbu/EH6/O8=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074429_378195_8EA4C256 
X-CRM114-Status: GOOD (  10.29  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.56.1.987.g2ec0ab4260-goog


