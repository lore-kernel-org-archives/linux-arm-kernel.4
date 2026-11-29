Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B1B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PxmJfc7G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z9Z3fjHHlJ0blDSv+Sl8/GTMfNxhD1Pr9xRbM9ZlhP0=; b=PxmJfc7GblIwCI
	A4nB1V8639a42wUAV7VVTGjrz2E5+dv06zdTVzmKfYWFAfN75q4Hb6pX+dD6teg+tYoROXjPpZ9BB
	TqjtU1qhgNRCULUM1fxLa4TGhUaEJcKNEhxOC3BVzoDgYMrOOHm2VaRfu6/cZwU8WEYZDdz7frQdU
	/6tfK0hiKgHV/YxjILXgVlW0JbVHjzsJRMg8LB+eoGJpPdAG1otfg66iYTDn4kDx1IXRpRqNrCWUx
	5Ee0ymOF2HK/cjX8jJ5dufsOFBE73Qy0XFdxNepxCncfJSFdPlyabkHzZTpVbbIRAZt01p+3B1iBA
	q5/G/1IOAz3BRXs0EFVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCk-00000001ji5-1zZ3;
	Sun, 29 Nov 2026 09:28:18 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCg-00000001jbE-1gpV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:16 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso72425395e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 01:28:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944492; x=1796549292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9Z3fjHHlJ0blDSv+Sl8/GTMfNxhD1Pr9xRbM9ZlhP0=;
        b=cR2es1Fh5azFa6K3sb/0YWkiCv8aX+IMT5fXTyYPG2VnKRn++HWt2vIz7ZCXUJbhn0
         vqOL8t7+6xhTbbo9htcNqdHya3cimUQuFC9dvi+YMhgpzRf3uauW76L/CG9KSgCAdtMC
         dIHkHMlsy3EuEHg0Pg++PSOksefYCuckSRsF5TI51T3QQt0UZi02PHokmgaVLqufV60T
         HnN7Z6P/Nj6DRW1lhUDBSAdGvzKI8OsVvqVnFWjQ+F+qqb+j7aAHAgyxNOUhDtgboP+n
         CfuBVZDeu/JoKfiO4NB2z/eRlzn1ySYpF0rAQWsNxgS8qq9Z76epnf2FtvfLVOEGYEco
         BaCQ==
X-Forwarded-Encrypted: i=1; AL+hErGGOgYmAs/nrvnzFwAXYPgJG9/+uMcQicfjG6FVlPJ3RHC0ZP7YF3W+IKEh6FumSYEEsQcAvYh+U1Ccj+5w/5j2@lists.infradead.org
X-Gm-Message-State: APuU4Z9IEnItfYEDXgBW89VS+eVfkf8NiNC20+vUiT4+K2w5G1ZiK6WN
	gVE1007lNR5hk5D4xvtBLkPIfAPzaUTbHxfi3tQnl+rP9piY6V9M1aiX
X-Gm-Gg: AZFdTZdVIGtFJ0AE5gER0y69E2VS1UiCZcCPwBf0XpB8gJ2hi27+kCICFEjgvcj/8Q8
	V0uuOqxsv38225ViuJpKN4cQzEIcIEJj0Wv+8fCUbnfwpe/J2BNs48bMRezJk1x+fI1ej6hkO4e
	Sk2T9gxSexN+T3r//z3RaJkST1IVVNKNF0Wf/4Ifxh0MMTnawRMMoyLiPqhL54JJSBu39u9wSGK
	J3cU9FHY7JXLbx5voA3Hp/ObOQg7ZPMx2O2lpkJ/aYEhZVt8aTlXPz0C4gZsVB9L6nOYNCa9Yhn
	HsBJ6RsJp/HBw3FFpKFIkPAiZ2VDmmkmgrNh9MS3GeD1dxbXNhR87wCVCmyKC6n9CIH32hwvtQk
	E43JSwdMKLsCdnMRqQ6G+NAGT/AiDf96NGQtSUiieqalzEq2uFlKecmoPBY1HmOj6gydgwut8ft
	Mv/Aj3STWFtX2pmThnh7pfVQJzTJpo19vgdKiwTl2MSx/ewcHuGWtK1JUpcVzKuHDt3XLAPMfvR
	2JdGa8MDRkeMgz/HMX6wa1HqsdTqhjL+YZ9TgukfIDgO/7wKBa9Nbzj72/HU5d06Jb4CLnIDHe1
	DaJoKXQvSv7pGo27D6QYQIk02+JHeJX3ySIuntwNHxEW4V1ByRZAJBubcIiWmJl0HjiY8jVTbrh
	wyBESoTw9wbIt3if/QzbqEP8P
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr654712925e9.24.1795944492338;
        Sun, 29 Nov 2026 01:28:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:11 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 29 Nov 2026 09:28:02 +0000
Message-ID: <20261129092810.146043-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012814_472624_DFE6D76E 
X-CRM114-Status: GOOD (  11.54  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,g12a-usb2-phy.yaml   | 53 ++++++++++++++-----
 1 file changed, 40 insertions(+), 13 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
index 54058d2e6053..d80821ab8eab 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb2-phy.yaml
@@ -16,9 +16,13 @@ properties:
       - amlogic,g12a-usb2-phy
       - amlogic,a1-usb2-phy
       - amlogic,s4-usb2-phy
+      - amlogic,t7-usb2-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: port control registers
 
   clocks:
     maxItems: 1
@@ -54,18 +58,31 @@ required:
   - reset-names
   - "#phy-cells"
 
-if:
-  properties:
-    compatible:
-      enum:
-        - amlogic,meson-a1-usb-ctrl
-
-then:
-  properties:
-    power-domains:
-      maxItems: 1
-  required:
-    - power-domains
+allOf:
+  - if:
+      properties:
+        compatible:
+          enum:
+            - amlogic,meson-a1-usb-ctrl
+    then:
+      properties:
+        power-domains:
+          maxItems: 1
+      required:
+        - power-domains
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb2-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
 
 additionalProperties: false
 
@@ -80,3 +97,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <0>;
     };
+  - |
+    phy@3c000 {
+          compatible = "amlogic,t7-usb2-phy";
+          reg = <0x3c000 0x2000>, <0x3a000 0x20>;
+          clocks = <&xtal>;
+          clock-names = "xtal";
+          resets = <&phy_reset>;
+          reset-names = "phy";
+          #phy-cells = <0>;
+    };
-- 
2.56.1


