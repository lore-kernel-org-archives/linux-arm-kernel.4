Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C5F606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnXIqFhX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ASv545qu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=; b=XnXIqFhXH6dSKs
	87JioLtHiP0BW7WcBwBoz7wtN/QXtHgeMIVhT3MAyEdt0uuQRy2YAbYCedXLNvzdsk33SkSZXQL2m
	PoDGWaSrsZ0FgK/yYL6Wv3CcnvrMb6qIW9dIkrnyTiP8cQdchT2RZTzMmkwnbKM/YvMyos6GDlmyS
	p6tZ+rn3gIdOhYXaa7p245lRvWZvgwK1eTAT/MyPjlR5yjnQK4G6K5elQlyBgnPV2CKugY6P0HQMT
	YjSxJfnuwjK2E26eVmGOWKxVWU6ulClLHn0ypLtMKJOP764mH2am5PjZb35Ca6zthyfYHGVkCGcIe
	EBSnD63TU49/moS5d13A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQlP-000000000V9-14n2;
	Fri, 04 Dec 2026 10:43:39 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQlN-000000000UO-1F8h
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:43:38 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cc758830601so653797a12.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381016; x=1796985816; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=ASv545quxSwwS58xatxBugeXDjDkuvtCIrxWUaV1QQFBsFMg83t8TrL9FthFYzUldK
         3wwwmL7hhAYxc/xomSMivt0th1OzZwkW6CwVtcZbBKuGxYejOfF+DDSacsX0boTyu/oK
         +R1HxUKK6Ra8fDUvUsxP5yFJ5kzwol1qJayoar3rIjuEhE7SUMUGbI3td9IOER32r9Go
         DkcdHU02KvkeBH1FzmezemsZnb9db5l7/W6Ux7uwgvEVkZiEl+/d+9L7HdwIBa8rNsw8
         niY8FGa7sXmX3HDIcEMfox0r16HSEVnlEJt0+vR31gLh1u16WX19ZP3U/HSNFzODDoZE
         wjlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381016; x=1796985816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7W0eIIPljak/EtTZzjqJwyhzSWtrV4oUPK30v6sxy4=;
        b=d3TBPUh4YAZSHwyy4YVs3or55OrCijENMJn5qFcDNaz7IxHnEQeQc/8Pv5K0W+Un6n
         mKkP3F05CHojV25TLbrBJWTlJbG6VE1FdpVzrQPt461iB/p+0Q/jghES9Zxkaqyyl/4X
         za7GA90Mcp/npSh/iM+Yxzg2Fe9h/NX9z3uhDQ4YcfLvPTfHzcnGUAgrzcx26wALqqhf
         xMJgBCSrOd6npX+5xJCnYPKZOVp3XQVS5Hth79wTBEF1BBxriQ7PI7LDWi7G0weh2z1l
         vy+JAenj7K5+d2De5G0xdN9xTP2VV3bb5S6xEC3CDPdKVsuBG7tHbxZAYmbRwNbTNY6N
         BKig==
X-Forwarded-Encrypted: i=1; AL+hErGK/J+Gbsq7W9Sd4FR7uCVOHHRuZxQIYuvWYDmy5TyZLgd4NCKLb8jbrgX9vvU368yjqC2MjiWD7whIVLFmMJYr@lists.infradead.org
X-Gm-Message-State: APuU4Z/RFQ4+Bx6Usgb8fcgWukcXPSPnhs4zod4AcZvANFJmWOc4BRHr
	WxadMwtxCnooddwgcTjQH5YsBV8A3z81D2tUymbtPklwQ5shlQmNw+ct
X-Gm-Gg: AZFdTZdJB5X6+2/n7mVfeBJ1bJcfsU27OM1Fk+8SQIdWFRVfwOZnBK7lqxbNjPb5+Cj
	dx/toj1YIrz+sV/0/A5wW4pHOvElr4w6UlMx496doKHC1tSNqCCwkIFHCjIJThkupcgKuXb6d5R
	IIyQeBCX4WSR3SfWl/fALuXVfKu56o/kCKF1xC6czIVhCgt959AN8CZhNuFRu5Qt+FuDu+GOArX
	E0KmyMMBjMKmnz8VEmp2Ut3gaMn6Hn5T2RzeXfCTAFuMVeQKsSlaQlN9yyAnRSXOhZXweb8xZjZ
	p+OWzGXD57GTxfnF4M6OGQ2b6UtNZH1C+YnUN5Qy1Yj3wfPl4zQYc4WxK+3Ml+tFr2rCkRjbWOP
	tD2RMPzsZrOlx1equttAneIZ4GaE+N4GA5tGdbqdAe8KUN9VAHmE1in52t5s6bs0eT3Lm+5XurH
	unV2meH4o9+SaWnkijvVk1eHmpBxbZ4V5KXp1id1EXvo3cm03osDfVZkHLeXCWiEXTRrPMVRIY9
	Gbg0FfZZWcEcqqMgc26xpmtrou5KT7BprrdbywyfQj/tVLAtKEa1VdN1htmsySrhX8yPxvb
X-Received: by 2002:a05:6a21:888e:b0:3dd:a197:ede6 with SMTP id adf61e73a8af0-41562918c07mr1538128637.53.1796381016407;
        Fri, 04 Dec 2026 02:43:36 -0800 (PST)
Received: from archlinux ([2605:e440:15::152])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce12a8d1edfsm399280a12.29.2026.12.04.02.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:43:35 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Vasily Khoruzhick <anarsoul@gmail.com>,
	Yangtao Li <tiny.windzz@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Philipp Zabel <p.zabel@pengutronix.de>,
	=?UTF-8?q?Juan=20Manuel=20L=C3=B3pez=20Carrillo?= <juanmanuellopezcarrillo@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: [PATCH v7 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1 controllers
Date: Fri,  4 Dec 2026 18:43:02 +0800
Message-ID: <05f62012c04954682f3090459e680de14e6eea37.1796378254.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796378254.git.iuncuim@gmail.com>
References: <cover.1796378254.git.iuncuim@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_024337_344639_95B78A56 
X-CRM114-Status: GOOD (  11.83  )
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

The A523 has two thermal controllers built from the same register block,
but they are wired differently and are not interchangeable in the device
tree, so they need separate compatibles:

  * THS0 has a single sensor (DRAM) and is addressed without a sensor
    index, i.e. #thermal-sensor-cells = <0>. It uses CLK_GPADC0 and its
    own interrupt.
  * THS1 has four sensors (big CPU cluster, little CPU cluster, GPU and
    NPU) that are addressed by index, i.e. #thermal-sensor-cells = <1>.
    It uses CLK_GPADC1 and its own interrupt.

A single compatible cannot describe both: #thermal-sensor-cells differs
between them, and the driver also needs the sensor count to tell which
calibration fields in the eFuse belong to which controller.

Both controllers share the bus clock and the reset line, and both take
their calibration data from the same two nvmem cells.

The calibration data for both thermal controllers (THS0, THS1) is split
across two nvmem cells at different offsets, requiring the two cells
to be read and merged. To maintain backward compatibility, the name of
the old cell remains "calibration" and the new cell is named
"calibration-second-part".

Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
index 3e61689f6..792081af5 100644
--- a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
+++ b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-ths.yaml
@@ -24,6 +24,8 @@ properties:
       - allwinner,sun50i-h5-ths
       - allwinner,sun50i-h6-ths
       - allwinner,sun50i-h616-ths
+      - allwinner,sun55i-a523-ths0
+      - allwinner,sun55i-a523-ths1
 
   clocks:
     minItems: 1
@@ -47,11 +49,16 @@ properties:
     maxItems: 1
 
   nvmem-cells:
-    maxItems: 1
-    description: Calibration data for thermal sensors
+    minItems: 1
+    items:
+      - description: Calibration data for thermal sensors
+      - description: Additional cell in case of separate calibration data
 
   nvmem-cell-names:
-    const: calibration
+    minItems: 1
+    items:
+      - const: calibration
+      - const: calibration-second-part
 
   allwinner,sram:
     maxItems: 1
@@ -107,6 +114,7 @@ allOf:
             enum:
               - allwinner,sun8i-h3-ths
               - allwinner,sun20i-d1-ths
+              - allwinner,sun55i-a523-ths0
 
     then:
       properties:
@@ -132,6 +140,26 @@ allOf:
         - clock-names
         - resets
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - allwinner,sun55i-a523-ths0
+              - allwinner,sun55i-a523-ths1
+    then:
+      properties:
+        nvmem-cells:
+          minItems: 2
+        nvmem-cell-names:
+          minItems: 2
+    else:
+      properties:
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
+
 required:
   - compatible
   - reg
-- 
2.56.1


