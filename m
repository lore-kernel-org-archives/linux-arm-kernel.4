Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63372606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nn58tmDW;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TYuRy+i0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=; b=nn58tmDWZ2dCWj
	Q8sHsIy93SqIqpc9eCH150iYq6F6urySXiaHfLcPAA9OzfZgocFH3GahdpI/rjL1jsIlB4Ej0pA4+
	omgrzmDniVXLc+ImTCSlTS+D8DP0KAM2X+rfKhOQQYVLbRNF1eCk/9sVwNFK/t/4GJ13X54+O1HaZ
	MwM/oR7jM93iEhJ/v9LLuf6ITkYwoKiZCQnLtk5Pn2xFkQ++R+rb8TVt2Iet3Yqt38yxKiM4B0KN1
	gKwcWMzmQ3fajogHVU2nDnuupsSxj4Aym4ABwjmFID3OgaJGq3PU7DtfMpjUrPmAQMTooz3FQ/erL
	vJH9v8T2vPjOfrJr8bIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5t-0000000HAxe-0g6x;
	Sat, 26 Dec 2026 08:25:37 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN5f-0000000HAsl-3IK5
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:25:25 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c56c8410f28so749985466b.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273522; x=1798878322; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=TYuRy+i0KXJY1vPQqYmfOnHxH5HN44DpIdIKZF31jNzXXcZ0tqQ3GFKXxzNNuHu4U+
         cC1QLn3QW8UigO4pEbZxxaddlr88E8fHUzIYMFoMiD/A56ZNRBMRZqLbr7e+pFgCLGa0
         QYPuVapgZHoDxMyKiRoRxLRFNl94CReztZ0rgkJ9frjAHUKfZp21Rs0naIeFwJcjj/DY
         ivnr2DBLb8vzMytuLxmqrmVy/JkEJJN5TquKOU2UiCaDTqtv7zr2mLN4I+CK/g5xZ1Og
         CAbbyP4RrmpjeMP/QK6In2QyenpzK0RmJnKluMTY7cyhcQfbHznnUtBVzEBJMxoc87/4
         SvLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273522; x=1798878322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=aWPvUpFpRDeq9Wb28X/X9DHIHY1tTTdYwUS6JlQ8sS1bawGPQAT+Oo89v4wVJzF1WV
         kDrskXhndsZ/VBScnpihaiQaa+wrwYLf3Kz3wEKjpAwyq8hy4hzmOYgOUUP7dcjCUgbr
         zx2Y/4sgiXYncGUl8b5sXO6XuCabcu/COeP+Oagb7w8Ux5rAwamptLiEvCgPPLHSXsFF
         bBDu7I1uKWVu/iJw5HufNg/KHJlXcNU8ssmzPABGXBCHxtGgiJ+bJ8EkftrDUYwnoavG
         4XyMe/83zPAqJIqQLEipyQU0f9MLSLZ1N/amfYlmUD8O85RmAHs0nSA5+lLk9re9TRCb
         fc1w==
X-Forwarded-Encrypted: i=1; AL+hErGQy4gco/mtw1x7kznIgS4c2yflAEYtG6t/chGNDdI7GGsmIJalM89VxR7TqodNyLtLMlcgbLPoLhxecsg/QG91@lists.infradead.org
X-Gm-Message-State: AB4q+uHroH1LAQPFII4ZqVCFm74q0GH28yCLGUWiN0I/bDp8uAgt98Lx
	ddHXQK4u3sC2A9PNiQnt/mT5dc+/VU6hTcPI+DPJwj7On0u8UOIeY65Bv1FO/qCm+Zs=
X-Gm-Gg: AZFdTZcqSGWIQMIZvBGo0otZ8hKQmYkwe574bbvf8i1VMc1VMcQd9aAfoH7Qrsss1b5
	x5J29AUDxOmUMEeR7fNbx99df3i5NsUfepBhG9Ur3n8dj26+IuCz1rYCJfD+gA3UfODbR/vz1BX
	UgIyMghBuvCRS1HpvYM/Ya6cNRJcgIioDTb6yyL2iNbSumeKdwue0x/kYQWdYhCKZDJZ4SiqPSP
	8fcKYC6KLEN2ip1iWjl1KX87cSFs3wZ9SiL/bRoalsNtpJcZ9jkI3jsNv8Xm1+6C8dOLIbCefjW
	Xlrq1077MmU0bqSmYvcHZTp7Bxu2SlMod4Cxno0x3rl6GWjlOWd0GKJYpuv0Fmts2iXFsOgNdgs
	78xUrynRyDI/8VlpujjtuFFIN+Po+WtdLtVVckLVGqrtJtBX4epOkX99igBQ93Q8Ji9znbHKuYW
	rG3FJvT9SpLAM8cf1U0Q5S0SSZg26Q7xVRXRRPbKI4RJqa6DEdN8gnD9Kwjr/Nev/c45useJkeR
	xrnh2sZ2MVZz/hX4iO53D1FmVKIpE5VBLBGb4Ly97FDXln1gBog/pvy8zF1bpdtwt+mIlEODUvh
	MtLCNug3wo1ptWUBGcip4Cj35nXqiKmoZkBAJwc3Gy7taaXr7mHj5tU4h+7KP8L+MS8OZSWSb8m
	3NXss0+C03OnP/W4FIK59/bWmyDdNvLtkZvFmZ+hLMyWxWlNXcsd8FimOTpWP
X-Received: by 2002:a17:906:9c93:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c59e12c0d32mr921874866b.17.1798273521920;
        Sat, 26 Dec 2026 00:25:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:10 +0000
Subject: [PATCH v9 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-1-838d7d490cd5@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_002523_886401_A093EE20 
X-CRM114-Status: GOOD (  12.17  )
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

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


