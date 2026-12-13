Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137E6606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Hbo2S9f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=; b=0Hbo2S9ft4yTqF
	CHuAqnQUj67KT2ymPWQtQF6ET1qSi41z4CXIxSAPGSUSQNVhzhItLCXm9+mW3JjAXOqs4SZurcQgE
	iVXUHNtmV3q9Vu7msx7+VhG9Nx+v4JRttF270iYwrxfqz/1ino4OFaNTxAbY/Se5cdwEJdptho5uJ
	3lF+VaTEeYvyxbFtQFveWVMisUeRY/K3GdQbSxx4+6S+CI+/7+zPCBd2xhteTR8bdxQmePrxY84JV
	S2+y+uaNOEelHgFo/fz1KghcVT1ASb/+2IqysX3NfnZoq5IY6IUyWZ19Gb6uMYmIIdEOhg4JSYl0N
	k039WKVsZZPHaqizbtvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchi5-00000004hEg-4Boj;
	Sun, 13 Dec 2026 11:25:46 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhf-00000004gY4-0QcH
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:21 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1662569f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161117; x=1797765917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=VUgBD65snLBbH4Ew4sqF2aJzUiY/LIMYMn29fGUJffXBwYYvPaEHy11ZLZjibLbV81
         ny6NcYvvFfHcj7kRbS15qBy0pG8sqEovusqyJtzLWGbwB8KAQWG+e1aHvUkyjE0pEJDM
         JKw/20t4OdiAv4OPlYLs/l4PCx1ApufzpU0gad28yJYZ6FiAmucaCZlosPTXX18GHJT2
         9/EmdBZ3oS2e+FFUwEOBGCRxQ/mAotoFHBmry2dskMGfdpOViQXhrFKoTDs7tmnYWU4W
         ogp8DhB7VvVcf+i8hbYjxUopXjeZSGWRlV+yb5r2UX/MLaG+6BOM2kqY2Ff1OGFwbetL
         lIsw==
X-Forwarded-Encrypted: i=1; AL+hErEIAvjyA/t3d+CrDxE0yYDCkihhulPLm7RUXrD3hjGx86hH2N3IzKxrF6pF5aDZo10G9Bfhl9IHbxiostZ6k53U@lists.infradead.org
X-Gm-Message-State: AB4q+uE0XBJOz8ODlEOC2M4B67uueYCNy0zH74D0eI6gRtdq0XJ/f+rN
	0/ZWgOGECJWawMkYZecamfOg4r67WxOwMXtJT8bo3+mpgImtE57PvuLp
X-Gm-Gg: AZFdTZehB4RbOw50aczPH0RcIu5zOc6mNnDBcUYo3OKF9zfbe+bTQO/m+HSqyG2Mf1v
	VhjnT1iS469X8xWl/kUNR0nk1uwyiQYrv7aHMsXEJjVtPPja799EzI+9otUkveaeOBeYkib4Ve7
	NVBByIIuOIyioBoskbtdDQfjh+bT/sL9G/ZHtFLZX6qCxyS906f+teA7nbDrkhWTP1+Gt0O893N
	Wz56KkKY4/TJFY0jy15xW3lQGZbr8f8UDmSAjeEPk6JZfQOkR5yTWgpDjSWhG0oClRMZijeLV+j
	yOLYWCvdcMHR+0EbPo+vQYqSENXtK40pOvH3amAZmN8qs0YFfwgCnmZdbmFs26h8AMJ+MpXYoqn
	2T+902zYfkBmZUl/6mPLDyZdMukvuoUO0R3rzSPp3NNenI6nO0QpraJx+km+nOEe7r6jbem/PxA
	Mi+hrQ1txRXW42Czd/dm6re6I9bp41Ws6t48dISUIyPlyoh4qtqcNR34k5Jg3i8RzS5hsghWQdK
	KmiZjVSIxjBFGsFOCnu7vx/LP5r0pZZl2AGhjJXEo5N6I6j/7I1FJKEZtW57unBfgZjcV52lodB
	tyE+ukba2LS1EyxilnlcBd0144cgJKXEPezkszoRV3mHqSI+UCAyOzdz6iRS+Zz+M/3Tze6pFM+
	eGL4LRJ2Hab3S7ec3uVimRePE
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4e4e6d753a7mr6179558f8f.45.1797161117117;
        Sun, 13 Dec 2026 03:25:17 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 07/10] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:06 +0000
Message-ID: <20261213112510.961141-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032519_196219_938B8E98 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has the G12A USB3 + PCIe combo PHY, but it is not
described, so its USB ports cannot run at SuperSpeed.

The T7 PHY needs different settings, so it needs its own compatible. It
also has a second reset, for its register interface. Its USB 3 lane is
tuned through USB control registers outside the PHY range, so it takes
them as a second register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic,g12a-usb3-pcie-phy.yaml       | 46 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
index 1a5a12adb72b..63ac68fe0efe 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,g12a-usb3-pcie-phy.yaml
@@ -14,9 +14,13 @@ properties:
   compatible:
     enum:
       - amlogic,g12a-usb3-pcie-phy
+      - amlogic,t7-usb3-pcie-phy
 
   reg:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY registers
+      - description: USB control registers
 
   clocks:
     maxItems: 1
@@ -26,11 +30,16 @@ properties:
       - const: ref_clk
 
   resets:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: PHY reset
+      - description: PHY register interface reset
 
   reset-names:
+    minItems: 1
     items:
       - const: phy
+      - const: apb
 
   "#phy-cells":
     const: 1
@@ -49,6 +58,29 @@ required:
   - reset-names
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-usb3-pcie-phy
+    then:
+      properties:
+        reg:
+          minItems: 2
+        resets:
+          minItems: 2
+        reset-names:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        resets:
+          maxItems: 1
+        reset-names:
+          maxItems: 1
+
 additionalProperties: false
 
 examples:
@@ -62,3 +94,13 @@ examples:
           reset-names = "phy";
           #phy-cells = <1>;
     };
+  - |
+    phy@62000 {
+          compatible = "amlogic,t7-usb3-pcie-phy";
+          reg = <0x62000 0x2000>, <0x3a080 0x20>;
+          clocks = <&ref_clk>;
+          clock-names = "ref_clk";
+          resets = <&phy_reset>, <&apb_reset>;
+          reset-names = "phy", "apb";
+          #phy-cells = <1>;
+    };
-- 
2.56.1


