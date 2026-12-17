Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA2A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3/Q2Aew5;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z4i2isSx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=; b=3/Q2Aew5Dv8Xi1
	Fp23IDraQ3R5Dp9sfZEvIjeDmE+6HMR/wUJN5uzR9fPF3jsWjsZyoPMpzgaSYSB0eslGI8pkAcLgA
	nnIimnGAPiDtmEenjERJfX/tSLHlhYUazmwu3jPT3RPpLrRXDVcfh0qmbccOsFHR3HVZxCzSce7aC
	ek21BbmhMQ+X623369TCUyQucP/WQW+3T0SWYae45W2fck8zF9QLyoG3dbZiqEpnswSX+6T2Gtsmr
	hWRerMmuGmrtOHy0IapSAoLg3O/0XOcSLzzc5CjTlrLIBCdHa/IyRCHXe23Qsuji0D8ffQ73cyrjY
	DdQRo/bs0yXqPCUNVJMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3F-00000000c0N-2Syy;
	Thu, 17 Dec 2026 22:34:17 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK38-00000000bvE-1b3Q
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:11 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c526cd606f0so206966566b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=Z4i2isSxX7mzwJtuCCCuKBmZ6RRLy6mmPIKl5jX2iJWuwz6UVfMPLOfz3aPUDUPmH8
         G0TZN4VOcqyXI/ptiW0fxDoxUlDppaNh23GGKchnakgTaw8GhfXJcTCyPJJEonHCrtZX
         uayQu4Opr/C0IfotMSexhlRvPnQF2sUXw1wv1Ic+TK39um66SViNkzazJZWB8NXj4vyO
         ZYRJ5SBwtvEURIUVfr0UnLF8h8Ra7STPOVP67wraP1UD/EuYeq03D3gM6IngxEbdnjNi
         zphVUMTSEFJ7twGFydnPSgCPvdCY+ci7DVyDFZmWSqAcUkULgRMndXTp95sc6sBrkBCk
         fECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=Fmhofr4x/ajX1WhkxD23Egzwr4WFEUaKOsRWbQaku1ARkRP3X/xwG3j+iCp3PiUEpl
         Ti0RFj7NxDASm9pbZU2Gwh9rE16IloR0MoYPNEtYU+6YLMpul0Oq+zd/AcXL5ApQ42sT
         nVHVjQZAycaEn4ZtusYMeawQJX119NM9oIUS7+zRw5Ssqtf7maD0GSP/y1Sd13tLGIbc
         RGHXUNgW2XoUQ02tNdY73xSEKPp86Flk5NZwTS5SBUf4ggr9KBEayD1hC4QDhTPsKFWn
         3vXdY5+v6zj3qvSuVK8MpFFDtPVDpgjEXU80yuVme/RSdIQNlxU+ejfMnaMqd4OyThxs
         XTIw==
X-Forwarded-Encrypted: i=1; AL+hErF+Ti2Mif4Wf/uu9KvoG+9U47hZqhPKrVUzzsQXicmlrhnVKn2Usv40ht1iihSD9PFyTsVpBmrW6H2pW+Jj1TYY@lists.infradead.org
X-Gm-Message-State: AB4q+uE3Z3e25Y0UTgOvLT4YaOaxlCFhGHmvuY/b15ePwzJMEhVfjYwd
	RallTht04iDBraLV2R4dzx8fZo1kjU331R2f9TJOZQyavWBIlwEoKeCoNMqBT8pJgb4=
X-Gm-Gg: AZFdTZeXyX9LGzYYjqz3p//vlzOsX6FbwHNmI3iAcGxkFHwX2ZlbU1ifj4o9vOnMTpJ
	q34/XxVasVhE+GVDRaTrEEj/ZhbS2qG2pidnN7MnQWN1qetWf/4l7oVgbQKh9gA1uux8LlGYHZy
	+F5qoeQd77Gl5EVGlv48yrsKKz6pWvaY7KFgVXTR/LmYcGS6N+TVHV2kSBpuGnGMbuHnEDKnZAu
	Xq280+/jDQoaLzVzhBpu2jJpnG/3eRoQjkeIEv6HdxsbaNi1yqxxOFm7INdDYnlTACa1RpVYtoW
	cHIp7rXnb5Zydmw/SMHVK1JfhrbIKWLlgzc1JYX7e+Ua/7/H1afeSASTbM97czUxTinEjc+gFe+
	T6t4pAvO6kYtL+sJ+FLDt/i3uDNKkV0t4dgbgL2uA4fWCMpRr1mizY4ZVlTTpFYHHwsG3YolPde
	+IBwLjClhi/Z3q9N09ymFHRrETLlxu4OtAEYXq8rtfmv2b/dhiTGph5/O3FuXD+ZJ3LU9fP9rBV
	AJph6DsvwH57I1GlwMk7pPi7Kdym1/rmC/q4QTWNd6rGwP70isQKjEMv/XwNigvYyUCUgIYdRmD
	M2TXoHeIKRLcSDXPGwL7p/URRs2knk0BCsffUh6ZeDVq6tbZpLCdqP9Il4koUSHSUGa1NFVOa5A
	mBcd5YdQWOBNSaJsorhkR50W+6L12DiCuW0wjLTc=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143410_438342_93CB5C50 
X-CRM114-Status: UNSURE (   9.79  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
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
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog


