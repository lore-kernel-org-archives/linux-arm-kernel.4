Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F3E606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iwZJPkDO;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sZz7+UQI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=; b=iwZJPkDODReYEt
	3vMdpOJ0lDMlanixkL7EXkzTzlSY4fxH+TdSkWnwOYsrhXxAaZobizNC+Cuyim12MlL/VIfg4iIe4
	spzSv4I3LbNaOrgXlvMx0OAgUnE3o1oY2ctsrKYsngzdn7AB+lFHtcWSsWWj0uN+G5dExKFhBftIS
	f1Hs8+j2ITrBdaYGWNlVFYejS+jD9Kqu/iPJfdmnC4EX47RiM5eBu7ESCyFJ5u719KlpBpn3nLEYA
	z8VQdqseZfXa0fZ03O2sS7rS4AG9WtxdcoaB5lhE2JwjJgXQd13T3L08xmkvtoqRw/EKybYHR8gFj
	LmJkI4pjiCMfOd2LiklA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9I-0000000HC2S-0gzJ;
	Sat, 26 Dec 2026 08:29:08 +0000
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN9F-0000000HC0r-23Uj
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:29:06 +0000
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5389660a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273743; x=1798878543; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=sZz7+UQIS1I/rrmGCsEriPomp4qtCDpzG/gYeNvRqwKHYFmfRm2U63KFhV9CLV98Ed
         l9ruMjd5K4NQ3JmeVX/nhDV+9Xuqe9IoQITyugq8Y5FcQ1lPen1655j4cZOxaeBDlvHJ
         mLSzs/2fM8cpLKI56qH8AD+UNJOw1okNghho/f2Z7xRHWkHq7hGE7m5ZS3JIbsbFFiLj
         bP6mVXmKTiUACAu9sw/ytmcFc0mQ+yxv8y73fJcMg1qSUn9Xap0E/a7OwRd4FQX7tjqG
         6O1ApbpbaYPYgrjxmL47mtIwfbmjUQrctNFGo4wjfYAzsPsIzxaSMg2wqq6Vc5b8pRLo
         04tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273743; x=1798878543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PkDP/50EXhJzGT6VKEvH6jwSjkpbOQ/E9unL2oyvPio=;
        b=Livq7qrMjAEzVExg4GZyeRIDMid7KhhvOLnNpz7c/eg/0MDlFajNK40/X57+zf3dBb
         2onKrHtRvUpluMnkj8e6xKVaEu4XsI7uT9Hk65ztqsEcZ3TBg4kt1RI3GAAiSyhKtAxc
         VPrtellY4g84Zy21MIV8HjRZ5to1CikrqPXNAjX+Fn/ubmEBFgRxZsXCwBGO9cnPRRPy
         WMFPUR29QOw3PwZh2c9A/AsZIaSFzt0+32MYlJEeNM/4srxzMUdxE7tfGuMdv07kgp83
         q6CdZIXQYXTpr/jjEPGqYyMb40FrzV6ajizfjjPGv7Ex+7dTSdJzK6Dg4hGKuv9IbKVk
         ki2g==
X-Forwarded-Encrypted: i=1; AL+hErGkvlUzGzMQrobWBL65LsTCtlWK5o1xzVgiml4PDLiB6uYqc2/14KFM7S7QujkNqWEYLfSbM8oj5XCfmg2JVNFT@lists.infradead.org
X-Gm-Message-State: AB4q+uF6vsEucwqBVHx2e/o4TPhRF7vsanDeu2/T0BlIDw4+6X+rY6aN
	QxUPADx+E6UDn2RbcPvrakpHvizejpzDAYAKGO2xD6LnorReljQ99tJ4oTpZOWc8ULU=
X-Gm-Gg: AZFdTZfdBUCdgDneFaIc2WppoTt/yV/xHXg5APm92wBiLyooDADKpytGSPc6QxPiSRL
	zZmb4P3Cdnr0dQoUS5awMlrMAk6iXBulTBe1FzhM4t3j7dSMFPTntn4uW2jHi0SwCN3XclNrm2U
	CXcTf+UWn5F4WVJTfznGUSyperYKcctDcc6Xa6xaLmNH9lSxhHgEK7BBu6K37M9RQRAmEUgtI1J
	WtsUjCzxU4Vxlgws2bqPGh0cq2K0T8HoslXeqcawqjO5A51pGx552W+d1wG/GClYmlzD9UQzwLU
	NY4CORx7nScuxu23dGgQcUrr/NbJvD85kDVPo0b1YxqmNkfYO90elMg5WuuDMOklSXQc7xmvVUI
	uvvtv/A+Eji394QBkTdsfF8FVZmWBMj42u7OopT0oENfoEEw9IjHwbkvB6kry8f83aUw9Peyrsi
	2Sa8AtB++66CHOqMNXFvg0AwDKZ2K6jQcb9snP2Jb6Goa3s0wox1rAuN3uCwYqX0RjOiB9qEr6h
	Qs7wggb0bVpm6On8POyetPnipQXvekd3SkUr0hvU2jHOHLYzPkz+QmiwylGjvkB0VQKPcTMdenB
	fcfZgmcyCPjkCsrxVQpBYbZEeVfLdNBna8MK6tDBLs/seaI2QpuxVJD5O6AQgJROZ/zYSyWbd/u
	mdaWrpN0NmbuCu895NmB7vooMqc0u3JyNN+IfKms=
X-Received: by 2002:a05:6402:3552:b0:6c6:547a:1393 with SMTP id 4fb4d7f45d1cf-6d2fed37cabmr8739129a12.14.1798273743646;
        Sat, 26 Dec 2026 00:29:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:54 +0000
Subject: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_002905_589068_DCEB2149 
X-CRM114-Status: GOOD (  13.00  )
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

Add support for the Google GS101 version of the Exynos power domains. A
new compatible is needed because register fields have changed and
because power domain operations involve interfacing with the TrustZone
protection control on newer Exynos SoCs.

Power domains can also have a power supply linked to them, so add
optional support for that as well. It is believed that all (existing)
platforms could benefit from this, so it is not limited to
google,gs101-pd.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++++++--
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/pd-samsung.yaml b/Documentation/devicetree/bindings/power/pd-samsung.yaml
index 9c2c51133457..f0f018d8602d 100644
--- a/Documentation/devicetree/bindings/power/pd-samsung.yaml
+++ b/Documentation/devicetree/bindings/power/pd-samsung.yaml
@@ -13,12 +13,10 @@ description: |+
   Exynos processors include support for multiple power domains which are used
   to gate power to one or more peripherals on the processor.
 
-allOf:
-  - $ref: power-domain.yaml#
-
 properties:
   compatible:
     enum:
+      - google,gs101-pd
       - samsung,exynos4210-pd
       - samsung,exynos5433-pd
 
@@ -33,6 +31,9 @@ properties:
     deprecated: true
     maxItems: 1
 
+  domain-supply:
+    description: domain regulator supply.
+
   label:
     description:
       Human readable string with domain name. Will be visible in userspace
@@ -44,11 +45,31 @@ properties:
   power-domains:
     maxItems: 1
 
+  samsung,dtzpc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to the Distributed TrustZone Protection Control (DTZPC) node
+      associated with this power domain. TrustZone configuration is lost across
+      power domain off/on cycles, so EL3 firmware must be informed of the
+      associated DTZPC instance to save and restore its state.
+
 required:
   - compatible
   - "#power-domain-cells"
   - reg
 
+allOf:
+  - $ref: power-domain.yaml#
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: google,gs101-pd
+    then:
+      properties:
+        samsung,dtzpc: false
+
 unevaluatedProperties: false
 
 examples:
@@ -66,3 +87,13 @@ examples:
         #power-domain-cells = <0>;
         label = "MFC";
     };
+
+  - |
+    power-domain@2080 {
+        compatible = "google,gs101-pd";
+        reg = <0x2080 0x80>;
+        #power-domain-cells = <0>;
+        label = "hsi0";
+        domain-supply = <&ldo7m>;
+        samsung,dtzpc = <&dtzpc_hsi0>;
+    };

-- 
2.98.0.rc2.307.g244b56dba8-goog


