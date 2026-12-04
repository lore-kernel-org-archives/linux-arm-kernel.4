Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2108C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qlUhumSN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5/uAq6P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=; b=qlUhumSNw/uhkB
	R0Ozfxu8ElsvFzuK5UAd1RcjVgyWvzwQqwVCi38iEJXuVFxZ9PxTGyGkLLLb78eaBcbe1c/SABl5Z
	qz4J/HDEaySg77Dx0Svl5e0wyrQeAOmKeaAnPbNJNGI2qJiZ5fF/LL/vgTevxgWFMLBVCzF2MMLDt
	kDrlP/2HmlmGRVAtwlV9VHdg32q10ESpFNBsG+I5aC2KGEmNGd/CKoBABgqBcO8rKHrk41ihse6ql
	xzr8H2Xd/sw5ys2CgR0wcvGXa9je2gbMMDqmusZHx+zqQ27gmcP9kMtSMsV7aNOC2kCfTuc6yCVQi
	O+0SCwG1FLq/EY5PMS3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNxp-0000000H0E3-42Bw;
	Fri, 04 Dec 2026 07:44:17 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNx8-0000000Gzvi-1LuU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:43:49 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so470023f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 23:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370212; x=1796975012; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=;
        b=D5/uAq6PLawAFCiT6NkF8imB2sz1AphFavr4sPOCd/bxGdWRtkrTnoXaMuNEQys4Wj
         qa0hK5yQ0NbVQBbC7Tt+EKrPTOPxipS/Rsdyv/KTpAKq/ol7n3x4TACsBFFYk15Ywbs6
         VjUMdQpEvmw816WlARzVXBmYd8fTQJm0XXUgPaMt4rfTX27zyZU6hiyiwPSD1RINmZNn
         HwEskBsH7B4dyDU21+TNbNvNXdC+yb+NvU++12SV78x0Xw9anwIJq9nhi4oh1WF3kbaq
         kFv3qXqVJn5AFCvZ1gJJJssKbIPYPA/2184yu/d5SVFmM9JqpuH7tXOZ65MbOOHhRBXQ
         +q1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370212; x=1796975012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgBQGL4z2/9BrUXwvBW5+wq4Zf0ZHVKEnlyMS8q4zfw=;
        b=Y/b1M2cn59NixXN2oJh2a+qc66keEQ7ZkYW73DRCxFkBG12n1NTBu8KEUK+h1Mupm4
         N+1nBK6uInXwPcgxB5teJsoo/PMOSU9PnLT4yEJpFAWadc6XXPbbILp/WHqIgCXQLLSx
         0gL35SbgXmdoR+5eCMjKBjM+VZiG5Hmi5nq/0VhDYuBVb0Mg0hW7linYAmtmMg75bFuE
         FS91R2CGEMHj7HQrGB2bWInLOIF9gXhkJoVS9dfQSJTEYyxMW2aWNawWSUhs70RWJvav
         OQgiwQZwmpscQ0a5s39+Kt7W175w4hX6H1WwLhWpGvB9Pl/CXqISZYdMJRXwpdj3jG9E
         WFoA==
X-Forwarded-Encrypted: i=1; AL+hErGDGo673L/rdRO2f/+O7zuYnGS/WQ7VrlCSkJSALF17H8J9PosgtIoBqDkxWF6Yl6jdRZ3azkoayC5du0dYmSX3@lists.infradead.org
X-Gm-Message-State: APuU4Z+/ZNfawXcz6/4HtJU1WQdZqwm3JA6Nwo7IGVvS1OX9rdDugZ4K
	w9sroAszfLnEeqtxubjuPSqcPUmf/K5EPMuUqyOHXatCFAtnKU1fOLSA
X-Gm-Gg: AZFdTZc5/9DtdGoCRlPy8+WlrbIiqzOaPnRvruCjU1vFA7W1VtjLQHxMpUNbrrcPyUL
	u0N+obeQb0fDgXFIbl25V0fbzb3mhv9ydFIsqP9NxFv6BYn/lNJMlvBa/Ngm++F5sJWX4oq2kej
	LiDNJarMdiX1CbejCRP+nB/xpjQOzOWEA05DoSnQwU/uDcThrHs4r67Z2K7JczQudfiO7ovcj36
	/hqvyivXHF3DISgxukDgD1b2jyI+zBdX24GbSzb+QYwgTsSERnJLekO9iVEPLtwkSG3XGmWEIMU
	aPfO7jAtU27NnEZqEoR1xNYzlx52xjEIY4QtDpFD3/VOsXdH+p5/XRBvioPtg+qEOu9bhNnwBi/
	bd3YqiKSfGTq1ncgXkZV72cuR9UibHwPk6nBf5VjpqfKUY+7hm+/TlJ4kWM60HvxBuuC56LIPoD
	1axY9+plx19+jT4MJFg3e5FQEvS8NbtKCH0Cubzpq8ydh6uBygF1zlhQNkZvT7Dp8OEb+imBWgz
	jBGJSXF6JhnqB2c95IK8OoS5ZGJtbyI2MqYLIhwi8zgGFHGfKYaAJXIx9XPKa5XoIIKnJww4Twi
	5rEczmTEyPTP1pi94wUDeEtu3Ne9IRfCNErBJeyI7uvDht2S+1KziSqcR0xkIH49FlFBJ9j45yH
	8nFMKNM8h0LvyNna6KJ4BJHFgklu+TMLow6jmUUrS5tgRq7u0R5zlQzIIeqoHm/8bCQ==
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr18019875e9.30.1796370212247;
        Thu, 03 Dec 2026 23:43:32 -0800 (PST)
Received: from thinkpad16.ts.appmire.be ([94.110.48.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm129692405e9.1.2026.12.03.23.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:43:31 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Jeroen Trappers <jeroen.trappers@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: thermal: Add Apple T7000 die temperature sensors
Date: Fri,  4 Dec 2026 08:43:26 +0100
Message-ID: <20261204074328.3741080-2-jeroen.trappers@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_234337_107655_7A1995A8 
X-CRM114-Status: GOOD (  16.59  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
nodes of Apple's device tree, in two independent blocks with their own
register pages and layouts: two sensors in the power manager (PMGR) and
three in the CPU complex (TCC). Describe each block as its own thermal
sensor node, with a compatible per block and the sensor within the block
as the cell.

The binding was drafted with an LLM coding assistant and reviewed by me.

Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
---
 .../bindings/thermal/apple,t7000-thermal.yaml | 57 +++++++++++++++++++
 MAINTAINERS                                   |  7 +++
 2 files changed, 64 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml

diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
new file mode 100644
index 000000000000..1d969a8fbab2
--- /dev/null
+++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
@@ -0,0 +1,57 @@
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
+  The Apple A8 (T7000) has two blocks of die temperature sensors, each with
+  its own register page and layout. The power manager (PMGR) block has two
+  sensors; the CPU complex (TCC) block has three. Each sensor accumulates
+  samples between a start and a freeze of its control register; the result
+  is a signed fixed-point temperature in degrees Celsius, converted with the
+  calibration the boot chain programs.
+
+$ref: thermal-sensor.yaml#
+
+properties:
+  compatible:
+    enum:
+      - apple,t7000-pmgr-thermal
+      - apple,t7000-tcc-thermal
+
+  reg:
+    maxItems: 1
+
+  "#thermal-sensor-cells":
+    const: 1
+    description:
+      The sensor within the block, 0 to 1 in the power manager block and
+      0 to 2 in the CPU complex block.
+
+required:
+  - compatible
+  - reg
+  - "#thermal-sensor-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    thermal-sensor@e02b000 {
+        compatible = "apple,t7000-pmgr-thermal";
+        reg = <0x0e02b000 0x1000>;
+        #thermal-sensor-cells = <1>;
+    };
+
+  - |
+    thermal-sensor@2230000 {
+        compatible = "apple,t7000-tcc-thermal";
+        reg = <0x02230000 0x1000>;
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


