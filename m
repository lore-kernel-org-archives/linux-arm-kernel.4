Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264EA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xz848rnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=; b=xz848rncl2PRz/
	0a5D5QqslNWsBok2xwDrNWlJToefTdAxew8Yqbv/hbFXZVY3WgTbsR++HNP8lOYv2Lidnd72bun9Q
	CYuKJlAWdiqpbqQaNdRziLyIyK54J3v5dt5iOZ2BB3jryV4J+y/9f78jveiY23AtnIhSVd5zI6TTh
	N1b55qGSjQyXYLp12vzLd4Y3JWdBs3v6JQlDD79jUAsjqITCWcjUt6+jg5SBHly8y8YDr5uVtfV9d
	Fnam7rnC87q9GJOayT08m1ojP04bXAr6bJ7843UfyoLw8Or5xGWy8ypJ5F8TQw8A94d4Z7L/S/nX/
	ar8VwIMVh3PiBKehxcYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKO6-00000002qkH-0WGM;
	Sat, 12 Dec 2026 10:31:34 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNf-00000002q9G-2AXf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso14556625e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071466; x=1797676266;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gs/MgbM1SJtgy9oQWt07dKNf5OIHm9IRntWxOlqmLxA=;
        b=UPyCyK63XHtmpTcxPw9yrNZH83U3snlJv02YJQj7Ej2a3vAOm2FJWMhdHQGca71+W2
         EFRbGTZ66EtTYGQqQicjeIHG+spwRRQd8KyuDW5qtva76/on5blkX2dpCIz6VrwE9hJL
         XVitLhEOM0vZ3kDTb3QjTojLnnqTmqxT6k6G3DesrwxvEH3Vi3A+Rl4kIUZTdSBzhlY7
         iJgzaQNCt39gNAkRXtgOVJVpF5hLLAAfu9kcbyMhTgxbjgEbQYYRxU5hgI2WI+OUonfW
         aptPHPXxkWbcE0wLjSzTNu3gavYKpxlnWbv5Gz11TGzRBjCryD+D6pibfg9ILMT5fCBx
         +KvA==
X-Forwarded-Encrypted: i=1; AL+hErFui5NFPc7t5MJiYaFF3vHoiF4xeYz5y/TZ81BCU5+LHNjMnbKAdCnLB6WJ9gj7mauS0jka+UEqjMluH4R4LmqF@lists.infradead.org
X-Gm-Message-State: APuU4Z9vNx91jlBlZLYpOfs3xvuQcO1g+cm+ch3qOf0Lpq22p6DyM6Cu
	Ph6eu9INQ5ywPnxw+hk/vRkc1dTc/M4/90CWlMDcl1pd6PdKKuqYecq2
X-Gm-Gg: AZFdTZccAYD0MtRVRsbAZCfEUzis2xynB3v3Rgxka1HHFk0n2YgdITHTESufhpikmqC
	SruGSvlISpUQPpQDC54jRiJfi/vpUYnyfJD30Z7ATzxIKUgTrSGd5N0cgY7+ZV8w30yBRQ5rfSK
	hOucLIW+HWSw9ogek2s7oku9zJaLgn4MjmLlw6Hbkm0GCxUmuvk1v8tYeYOex+9mFZaT08z0n7X
	Cw/pGPZI4SiW28/ibq9nEYtL23GwYKrjA93uRy8vlN3KN06s8dd0ArJ9d1bBekkx7SpgKt1GLhE
	4vUVofvar0Q+bAUv3VJT6OpoAB+gSFrZwCGJwnX9BMXFz2NYGQOPeXGcbaI7bRqTm70SwxXRXBD
	Rzx8MdFOloC2VFmh5laYwhDU0IZuUF4YGUsBVh1xiNDKl2VfAr6kHjdwG7huCVLJMeuMs8J1Hrt
	aiV/XOH+Db2BbEnEjbs9n1B0AhgWTk+79w/hSyYBHFh81axO9qD+NmbhzDpLVEE2T62ggihwTEv
	4DCpMGr4D60Mdp0mM3BjD4+lyqHXOH0RimuLWqz0O++knUu0O/02BS+BGgOv98qAiTPZSecaGdT
	4c3BBs/fNWYnldrLGIhSiAPNNKvH8JytK4ewnON1Qfx6RmluBNzGw6PYRdXKcizwEo1owFkfXcQ
	4K3DNaQ7zDwO2Zp2lipaN2EuT
X-Received: by 2002:a05:600c:4e8f:b0:49f:e8bf:8f9b with SMTP id 5b1f17b1804b1-4bc34ce126amr23453745e9.4.1797071465827;
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:05 -0800 (PST)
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
Subject: [PATCH v2 7/9] dt-bindings: phy: amlogic,g12a-usb3-pcie-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:53 +0000
Message-ID: <20261212103055.170862-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023108_687885_D9DD5A2C 
X-CRM114-Status: GOOD (  11.72  )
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


