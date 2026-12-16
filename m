Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1428606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=atwR0ScO;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WkwBOTVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=; b=atwR0ScOs6iShstfkY+kjBAtu0
	YYB0lMCw639TPJZbcBfmMxPJPhtw6rU0tRw831N3ttLtZz78XkBI29SmqCVkFNhn+1ykkyHr7oXmv
	unWVyFpGK6Y9Pl43fdyKKUmSn+4euU2BvBJYi+KGx1mdQwiAe480+jsuR00pDFavaRO+8D1GSkFVC
	ybwLFp7V2XH9vyfcjPLUXH40OAppvahv7vkOt/HtyD1yD1X7FdHZpKopj3ZObHlS9c4hgc2S5MxFy
	f+X1KRX6CgEKKqj9A6PZcuNZn+3QwZjBooHfiJ/aMdTzio8i0boCpTpUcILdfS5biYsai85D25gSW
	xeGoL4og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYO-0000000DBHW-1gkG;
	Wed, 16 Dec 2026 09:44:08 +0000
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlYJ-0000000DBFo-2KON
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:44:05 +0000
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-8643c9b5b74so1436409a34.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414242; x=1798019042; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=WkwBOTVJHj1XUhBvTGJKdnCFhgS4mGaBmBX0h8Hk/DlaXy46jsOWRuVT/FzxNCL8GJ
         paDPqNs/0qAUKbyq1awO+Fq7Ug0YfKUA+D9VbMLM7jQkMp1p/j1ZGtFuZqAajPBo5Cx1
         pi2WBSLxwmO2LvUq8n1b7BavYjpi4BiKvU1U1m0G/Jsd0Rrqjx7TpqVj97W+eBs4CEI3
         7Aiy2rJppegtljlObY2sKcKsnvNCdh2HAMDAIALKEP5w2DDF2QqBnXmwlWMHtP4Gj546
         l6MhFRv8a6zaBtb4YVEr46B+LJSIPkAquq4fV8U2rF6pq518QP1jfzQ6PnQVggWhg3sk
         KX1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414242; x=1798019042;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=ZK1ZkLkjYtewoHNWusTlNsBhO16lFYh+u03pO+BH6PF7gpmBtzD5ZB4PpgTbbjEIxJ
         ydyYeU0+FM6Mz5+r1GJ/uaNZA90cY3GFchAdr1xX0O09KhNgmKT0hqsKl7edfC7kTZKA
         szueYR6OBNUSW1kZgQ11PHlgkyO6klkTa8kx0r8/qz6nFXy+rMBgrLT+Pjuxb/dwapJX
         oMIfGvTiz8JgCzJan+TwKV1oHReKuZnAqoS1t4G2pM17N4NyD8hOSThiagX6xhhfgE2r
         NETbrskyqzFShK2iHE3+y+hDHkXQOaDRXTPAtx6/5NQO/hj3uKJA6PYRTK55UK8Dv+HE
         5uwA==
X-Forwarded-Encrypted: i=1; AL+hErHuCsc75762qTaPWL7Z81g9t8Mm9n/vOubcM1huAwoshmIIAZBPHnRWc7qa3Ru8CZQLM33KOoPkN4po1QAHDMAI@lists.infradead.org
X-Gm-Message-State: AB4q+uEjo2RyOYKnQlrXRTY2haXvAHwReTNZR4v2tHBUxuADZB97SJ2/
	py9iT+t9s/DpTYSeVoZN3BwGn+gZvSVzZlLWDtr8O6d9FJnHWrRa4EyN/oD/PytG32L/o+LtQWD
	Lnjav5bRqUy5SCDeRq/PPzJKsdOuGjXf3RA==
X-Received: from jabeh26.prod.google.com ([2002:a05:6638:299a:b0:61f:f104:408])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a78b:10b0:71b:c012:423a with SMTP id 006d021491bc7-71f6d8563f8mr1182797eaf.84.1797414241539;
 Wed, 16 Dec 2026 01:44:01 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:42 +0530
In-Reply-To: <20261216094143.440240-1-vamshigajjela@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-2-vamshigajjela@google.com>
Subject: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014403_604578_C36354CC 
X-CRM114-Status: GOOD (  16.87  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-33.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the device tree bindings for the SmartDV Technologies MIPI SPMI
master controller integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga").

Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
---
Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
- Make "resets" optional (not required): Tensor G5 has two instances of
  this controller IP: one exposes a reset line to the AP, while the
  other has its reset managed internally by firmware. In v2 I had focused
  on the AP-reset-exposed instance when marking "resets" required.
- Add optional "interrupts" and "power-domains" properties.
- Update example node to spmi@3a1b0000 (reg = <0x3a1b0000 0x200>) and
  include interrupts, clocks, resets, and power-domains.
- Also list google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
  MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER".

 .../bindings/spmi/google,lga-spmi.yaml        | 68 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml

diff --git a/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
new file mode 100644
index 000000000000..8098f79eb777
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/google,lga-spmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) SmartDV SPMI Controller
+
+maintainers:
+  - Vamshi Gajjela <vamshigajjela@google.com>
+
+description:
+  SmartDV Technologies MIPI System Power Management Interface (SPMI) master
+  controller integrated in Google Tensor SoCs starting with the G5 generation
+  (laguna / lga), supporting MIPI SPMI Specification versions 1.0 and 2.0.
+
+allOf:
+  - $ref: spmi.yaml#
+
+properties:
+  compatible:
+    const: google,lga-spmi
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    description:
+      Controller reset line. Optional for instances whose reset is managed
+      internally by firmware rather than exposed to the AP.
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi@3a1b0000 {
+        compatible = "google,lga-spmi";
+        reg = <0x3a1b0000 0x200>;
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&spmi_clk>;
+        resets = <&spmi_rst>;
+        power-domains = <&spmi_pd>;
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        pmic@f {
+            reg = <0xf SPMI_USID>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index eaeb60c1e1c2..68d515a382d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11161,6 +11161,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	drivers/clk/samsung/clk-gs101.c
@@ -25243,6 +25244,12 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTDV SPMI CONTROLLER DRIVER
+M:	Vamshi Gajjela <vamshigajjela@google.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Steve French <smfrench@gmail.com>
 M:	Steve French <sfrench@samba.org>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


