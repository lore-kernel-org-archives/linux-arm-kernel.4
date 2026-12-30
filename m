Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7449606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iD2F93ql;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h8920yta
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=; b=iD2F93qlxp6Wt8
	cDbcSKCcciuovkFhkMyyeFtP23qrjd/sLk6NMDiZtk+7GoBCl9xNKs5pvYDGcrGpXEcF2OCvx85KX
	mgrxE6SX+2v13lDH0Tk3P7U2MFd3t+n7xxCrX3Lfk30H8018t1LMPItT0tmcG/0bFW7l+fn3wBmbD
	65Dq+2EcGVOaPIX/Z2eWDGTHGpRHXNowtRvsM16iRDrP+obSzihKVoaqbHNlI2omwsoJmc4Z9wVk6
	VfxRtv1aDHpmg29wIjjZxioD4N/dVOWCPwjJ0ygNyZZvPuJgkGQ8TCwFD+bvHdZ6fbh6Qm2VuTE8j
	PiKJTzSx12echXL8dqXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC9-00000005SQz-1Y59;
	Wed, 30 Dec 2026 10:46:13 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirC5-00000005SNb-3mK3
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:46:11 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6de557d8bbcso2990446a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627568; x=1799232368; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=h8920ytaJxxegDRTPBeYDeOxBhnG2xDV6qLi8ItWDXnNLha2JpTns6nkJl5KZxWvsJ
         dewjChwC/rLLLqHhffHN/novXUt+m+GVe3Ed35w3ax961FYIrBz1UgSmiwN7AIU2wKf2
         UkWSJRGPluu61PYcZGXGdIYzrRd0o4hULMx7dstdJqXwX3QgQbkh4HTC8ElTiNQpsCZ7
         y9XqLYxBcH2KQeBOqDcm0WXY8b9X5zDL4aBlxu13prhCUGeyn0G5amwl2e2B6m++/Xqq
         os/R0P/SeUcrLaGwF5Qf5bL9ZMvJhF94lj27n90tkpitbIoUNirZ3t+8ipumV/1DHRdQ
         ZLRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627568; x=1799232368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW7fsBNDXwURmNyqr8Or/0qq/IwA8z54jX7xY9tONAk=;
        b=yHXJYepROR8o3MXGBtc+o1OEdUrKQv4CVTs/j66JCdu9iB9UiYUYrvqinp8CY5Tt44
         Ip0AWrU/y+lC8SyMj7AQ6eqgOCkFuQa/S0ydoTRXfTbt6x6Uz7RNVScMpigiOMb+3AdJ
         B653Rni953rzYXyBmwdpPywnltAg+HbshvXLhzuD4h0gr683KFhvWte2LxddM+CFnbcV
         9N0HUZRD0xFuSBsuqTO1Nufpx7Offf5P2NZvJWYyRMkmqNO9f6FUM5LUHcp+bT04iaz/
         H+dSAVdxOU4eEr6xDF/qjSXNJ9KeIYZVOGvP1HqoCcOI18vruDYPWDVb++/pCGhEw8H6
         njQw==
X-Forwarded-Encrypted: i=1; AL+hErHkEFEJV1ieICnDh/GdYv5U2CIslEoDIbEd3adoWhfx9lMwglVo9/b+paY0knmjdzDkQcUA0jJT0Wc3y6pUqpwz@lists.infradead.org
X-Gm-Message-State: AB4q+uHyktVT7sVoM3KTq/H/JX/Gg0cpaheOHMRnUscsIrXQrpb/Cf9p
	JHpEaz8mdKNnzmGyfZ5luGaLZW3xqe4QxQqnKlJJTa6zFnfW2KsUrkBNYfUCo0Iu+nY=
X-Gm-Gg: AZFdTZdnrJ2G3hnVMZhq3qmclEphGNeGcV4BQdpZa9GFncyCQ4TlSTljB4nxb3nVEh/
	d/5j9qIUV+p91/dQotwARyZfW6yPY2anYAu6qbDLtu3GYHFRD2/002jU/Y65XAj45RhBME8Aem/
	bZRjEFuwFIKbH/prlk551G7fWekNHn5sDSgnHL4z26vY9nRkvDuwpOmxFcURJTrtfTKNI5jHBmU
	fWqLG7zXgbimrKvwKiSnCuSGGoOOmqMRkIi36juopO90S0kqzATjWR3HfiU2PmsnGfxHQyNaH3k
	uw6ChVsXgpxZ4ZUFXM59mgylcOVWzdMEk+j8rp1XSBZH2aRuHOrDi2MxpsR5UWrsuG4yKAMGo5Z
	Y9zM9JwNC/bd7icCccgoTOM6wBA6wQKvFJZ+8eWKBI06CmhdhaFFNENgAPpbAJW44U+ejTk73MG
	QFZnw/XgVeoxf1KqIuYdKcZOzELZugrdmuW5nS7sq8C513RK3De6BapvTgZoVoth2t/ASkF5en1
	v5J+sh4BCQkEEQR/HfBNs9qYLx7jp3+RUSxPKePXMr4bqGwSOHi8qYZQAoW7qR7vA91OWpGM7Pp
	VGF6tJjkQ9cBpHyB2fezKwm97tkYjsyrYUfkl84LUMFvU4Oo1dscfSKxn5Xg1TyxJpH7nL05WSQ
	TOEgQ+lx0ayZ81+A139JjCrJmBNPrqc2Dv146WG4=
X-Received: by 2002:a05:6402:1f87:b0:6c9:e94:a9e8 with SMTP id 4fb4d7f45d1cf-6d2ff4efaa0mr13603664a12.10.1798627568295;
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:02 +0000
Subject: [PATCH v10 1/9] dt-bindings: power: samsung: add google,gs101-pd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-gs101-pd-v10-1-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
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
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024609_969101_547E93E1 
X-CRM114-Status: GOOD (  13.17  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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


