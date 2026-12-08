Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBC1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 06:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hlQ2qilf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=um3AY/vz+omwxLnbe2cNexms+o9xUZamz2z3BfssP7U=; b=hlQ2qilf4pkt1DIdOGxEsTJw38
	8OWp/LkwdbaUjerOdsWDAsGVmuKvN4s9pbWQZq0LkBlZKFYuc98/Q953rT5SqOxDDEvKsknJYdCVB
	cbQhpjC1tOV8PIed+mg5bI+gBiz1jmMBQxqgr7lfwhUi+wMWuQbuVuq6DYQPiBOmhPVO0dn45C1cr
	aEBK1iu6JZt2WVa6FOmQZnleiLxGoAJ+Im5T8DUDEy+Wcb4X68eCvsLxy0HnKYep0jFSMTxdAjyp+
	pBDhiAMnWQrr1SbOuuowZK8kIo+FefrjgsgK5CacbXgLKMMcYiF4Fm8fHg13EApmVBbWsXqG0mwXQ
	PQGZxS/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoxQ-00000008Jim-23h2;
	Tue, 08 Dec 2026 06:45:48 +0000
Received: from [64.106.246.77] (helo=mailsc.amlogic.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaoxI-00000008Jca-1t6b;
	Tue, 08 Dec 2026 06:45:42 +0000
Received: from rd03-sz.software.amlogic (10.28.11.121) by mailsc.amlogic.com
 (10.8.11.35) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 22:45:36 -0800
From: zelong dong <zelong.dong@amlogic.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
	<khilman@baylibre.com>, Rob Herring <robh@kernel.org>, Martin Blumenstingl
	<martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <linux-amlogic@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-can@vger.kernel.org>, Zelong Dong <zelong.dong@amlogic.com>
Subject: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9 support
Date: Tue, 8 Dec 2026 14:45:11 +0800
Message-ID: <20261208064513.857997-2-zelong.dong@amlogic.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261208064513.857997-1-zelong.dong@amlogic.com>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_224540_583741_1A4B727D 
X-CRM114-Status: UNSURE (   8.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zelong Dong <zelong.dong@amlogic.com>

Document the amlogic,a9-flexcan compatible. Besides the regular
controller registers, the Amlogic A9 controller has a second register
region for the top-level registers, and it needs a dedicated "core"
clock in addition to the "ipg" and "per" clocks.

Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
---
 .../bindings/net/can/fsl,flexcan.yaml         | 55 +++++++++++++++++--
 1 file changed, 50 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index f81d56f7c12a..7149d6d1b2b6 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - amlogic,a9-flexcan
           - fsl,imx95-flexcan
           - fsl,imx93-flexcan
           - fsl,imx8qm-flexcan
@@ -51,7 +52,8 @@ properties:
           - const: fsl,imx95-flexcan
 
   reg:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   interrupts:
     minItems: 1
@@ -62,12 +64,12 @@ properties:
     maxItems: 4
 
   clocks:
-    maxItems: 2
+    minItems: 2
+    maxItems: 3
 
   clock-names:
-    items:
-      - const: ipg
-      - const: per
+    minItems: 2
+    maxItems: 3
 
   clock-frequency:
     description: |
@@ -152,6 +154,39 @@ required:
 
 allOf:
   - $ref: can-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,a9-flexcan
+    then:
+      properties:
+        reg:
+          items:
+            - description: FlexCAN controller registers
+            - description:
+                Amlogic top-level registers (version, timestamp, DMA and
+                glitch filter control)
+        clocks:
+          minItems: 3
+        clock-names:
+          items:
+            - const: core
+            - const: ipg
+            - const: per
+      required:
+        - clocks
+        - clock-names
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        clocks:
+          maxItems: 2
+        clock-names:
+          items:
+            - const: ipg
+            - const: per
   - if:
       properties:
         compatible:
@@ -223,3 +258,13 @@ examples:
         termination-gpios = <&gpio1 0 GPIO_ACTIVE_LOW>;
         termination-ohms = <120>;
     };
+  - |
+    can@3a8000 {
+        compatible = "amlogic,a9-flexcan";
+        reg = <0x3a8000 0x3200>,
+              <0x3ab800 0x3c>;
+        interrupts = <0 82 1>;
+        clocks = <&clkc_periphs 1>, <&clkc_periphs 2>, <&clkc_periphs 3>;
+        clock-names = "core", "ipg", "per";
+        fsl,clk-source = /bits/ 8 <0>;
+    };
-- 
2.47.1


