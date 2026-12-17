Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A003B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZWhOd2a;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uBsInoqz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=; b=zZWhOd2aPyL2Os
	S+qyHhaQIbCUmWn0Td2wWLgLrDM4Rz1cyc5iIxwpB4hlz5+nonJxrajltCXedyuAffDtVyPVFWOoL
	nG1kGgFHxZfz8m6uQmHofX/qsj16CiDDWRbvhRyMGvABjDktdF2iHpBqOhhGzTtizBQ2hFQ8NFB5n
	G9JMTOVj3sa73EpeY0//c3gpb9PYSrLXMfE9S9U++dTjxQKv1C3tAMhpmckJ7/lykOXpzsAWMMxdW
	I8SHFlrhZzW7SZIS4goDC9npRrjnmIM/YqqpVJsENmCr4QlbGje0ZAUf00evw1FoeKTKzflwHiyJR
	dCNCJVQdkHSXBMd31gVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3F-00000000c07-1m7w;
	Thu, 17 Dec 2026 22:34:17 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK37-00000000bv5-26qz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:11 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56bf0629c1so14224666b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=uBsInoqzXbjd0iioMekssblDQZVHyQ3XXL/+amDYI9tgmtK+s+Zg9FG6x4EZjlgkll
         03AYWMAf2Ypj7hCxgJIURcaDdpLSqTzoIyZfYd/XmJtFJaHqkBEK9z+bBh2H/vuT3pNW
         CTrFur2B5+8ycFTb5nrkVegH2o8paaVT7TCBc2qZB63S7Zu5ZGww2ZWTH0ZQEFxbONO3
         4IOHgFLzVvPq72qK41oMDmLqkBMK1lm/9nLdxMlP8AI5tYtIMwJ8jLv9Vyn8T2+T6aYb
         ymreyMeXoxlivVCABK4dTBxXK9dJ62udw5LJWYmQUmUuOFc6rBB6j1Mb0GM5VbrEf7tJ
         PVSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=ib7JTKJfrqa24e3eGcbZNdlwZi7YDzwPNQTQbwD1QBlX3v07Tlj4h+SX7L+YfyCDLH
         lUVougPUmJwKh8Q76wrn9b/taxtWnpn6qMJesiixGFCFR8hh7usdgIwO+zvJK3pCJF1V
         nuaY30m22/NKZMiHMkbyCaPgo+PulESioJ7V0/S53OiNxdBUh55+iLpgyxRTPYv7xH0I
         81K5PmAyAlXYTMCGTRGo165RtXTa2HtOw3/B1Ftm1MwhFaClFYqPknphG75kekENuzT5
         ezv00MQ5pJrC9bjUQOwWT5btboPFMM6tvaxLKurfqaS+PCSdMPELFkocs6oJ9oNtfDc1
         mGtQ==
X-Forwarded-Encrypted: i=1; AL+hErHKkt4P/sXOa/aAmujbr/EtAqaKJTrsWxpIyGorTPVFjcac+EsmDKe78CtmTWnCTNUpc/q5Njuh+HHJLJhdzHu6@lists.infradead.org
X-Gm-Message-State: AB4q+uGFXdZtQ/9/iLoUqBSNL7A8vXammEZwKramQ5Oefv+ZJnM8+WJD
	JmT+ObqgUvutd3cH4qbzu2frUxJv7NUoCKPfFxAXj76nZzkFmTCa+cLD9wx7xCXBC2Y=
X-Gm-Gg: AZFdTZdDG3IKAoUerU0PBG3/zVqVleTwONaEekdnkHgBV4yQcb0bnggMQbAoRRp4O+7
	719GJOGjozXRAZLqNccTaUIA6lJ0hQFXd8OOGAOusFYQHFeJafBk2RZKfCkk0GxCY7qELRUSpOB
	frU7zP8itYziz2rhZl+E0kn8A7KhFQBNwD3tjxzpnBhSN/vEkePRTi8r9hjHBS8RsdSD98uVwRG
	ADYaBzFXf1FJ7FxdpxAhc8MNl3uDb+OTQdCVBmlxF0LO2IOMZP6XscajPB4lfQd2J0dUjXoH2wI
	DEyCIpliJb+g4YAX+I+/p/PxDESDMvkWdUi2QkE5fnBhzIkESRQnnM2V8+iW0iGhD0MYIGWIHB3
	Rw7Wd83rBldzNAaKmqelG44HyZRXg23V92/dmihZySeEGcaa3hyqolcrbv/H59s1GyD9dQnKdni
	rAW43NEk/v329KGlsYpMs+IhQ3QVPtMCCpqPW7rquOyYli0p+ZJR5sgeO4uZqVcFged7M7KhDkv
	YXLHHAIcuGknWctG4IUUlrDGFCx5S+R5JqPtqLQcb8cbYfkX1Y2vSo/qCMYjh9h8Lm/Qj3ELyie
	mJzRtTc0Se/4CyP4A6DhsUAXNL9niYLATE1HtvLZ8EQSRktz+JT0Nv2JXmuu77Z+d5zkGb+qZ8q
	pzCgbyRLUKNc0R1bYcjN7lFmXoT9flwlEnVU5Hko=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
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
X-CRM114-CacheID: sfid-20261217_143409_562731_4101959B 
X-CRM114-Status: UNSURE (   9.55  )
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

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
2.98.0.rc1.299.g237ac43ce3-goog


