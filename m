Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703A0606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BiFk3frT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=; b=BiFk3frTdqyEd8
	/a8qQWZ6pTcuka2Ry4fsY8P5ZY6XVQ5vvmPIr6rZnqpYzkQz0wuHErZK/R67tsX94tCIc2gZR80CT
	ArfsGf8YoLtBbFZ8aCXZVTgFF7F0YVusPZilsuzBb8/Myoiq7gSWlS/23fzgAaNl9H9NHUd0rCPQQ
	w9RQWJ4ZucMM+8UDZEK6qO1brER9KGgte1uimepWAIrstkmBULjPEFF18o2nT7ofuUeMyb+8zNz8s
	aG6huYoNwcb/gW+z4lCQ8EZmWzeA1A3ywuATy6CkMicMIizfArMF0KP7Pv8hpIzJ0ox8gpy9jjwYW
	9uTtXVK19LEeXeGXPlxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhj-00000004gih-3TzR;
	Sun, 13 Dec 2026 11:25:23 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchha-00000004gRj-0JCL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:16 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826814f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:25:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161112; x=1797765912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=sQPg1cjjjZFlE4ZvEmqANKmEmx5cJzHD+64m+fpP+ocr3cvwPwTrqJl/Cgh4QhrTjJ
         rywPCyxtZfRzFu6xKd527UbynZqF+9N60KTJv9a8ySlO5n7NfDHrJvRpXM37IKP1Jp+Q
         1sXWvgHnBWYX7umUntMf/gZWBp1WJ3jrTwpb+pAaHAaj0ZfiH0kLTxhKjRfPZrQaor2r
         1cuD5ErWT4z0vl397f6khE/yLAy7KHdyU4aK7Jid/F3szP5R3i9MVfFEolh0d5e+jPLX
         9vwW6GLQ7rIEPE9QzK87kRC4y7e7e6Vse/wnD0SkrgHPevNp17QXQiA7LDDfVAIAZe1d
         9YJg==
X-Forwarded-Encrypted: i=1; AL+hErE63iCOoc5p81ENwHA2QM18SsTOgwodJdUc2gk2azmTjYFM+hZQi7RcwCz4G0PyaL55zPMHw8d1quGTPlrJNBSC@lists.infradead.org
X-Gm-Message-State: AB4q+uHS67/UMbSgadnLhOHpo/1Zh0gpfL36niWvoENC2Udfog95kUjD
	gQnofSGCVh3W7MbN2NVq9x/z6B3GwMUuO+NBBvBXiyxNRQ3N/Di6ZtQG
X-Gm-Gg: AZFdTZfgE7TeAkHH6SmQYxpTnzYD/ZqZcoktKx5j+TPVnEnZ5Ls2CY1p40QHk10DtaD
	FyCw+npTMMunYzij49r+rlZ5O8qcrc/x5d+0+EmaGHES5A8JjDOZAJoW2GG3QmccCkt2U6z2tA2
	TyNFt9K/s59DGlF+myTRz1bp11EPy6/IuL+SFSsiCZnCbHcBCFnFS3cdiNJSM9k21TfNWo/WZ0d
	q+vWFl+v4rgLclilcXY7FLa2S1+C1cBk/v606sRNMhjFtzZN/cjC5sCC2LqYdTPj25GWY+3GJQ3
	fjGgZN+C8d8z5l3mdfB2dWAihjo6QsDqUfTASxRyYzxPH87e/1U++ySYO1yfIUBCdMrUewR04cr
	MKe5l4EKAeNctpAxX82Gc6aIOG55U+EAIMOTj/f6PJoX4tqdvX8ybHqu3l7sei9urbgufmT944H
	AHJlfS+W31HLGvRejumIcdYXUxoyHdjvFvQKnRVtUinIL5MONndE8jispVtU+ZgIWgiND/DOtyv
	4LQO53GhOhFaGOMrdDzSr02s17D8zeZj7mKMFwZZqHvTXfoKKBZ8VLwFI8jFqSBm1UJKGBia7+K
	9MCGlW/ZG7D+X2YWeGzSfAhL8WKXP4frSBiZqnvG4BY20Ja/FiJj8VsA5xTnXKuiwS7ZEAH3xGU
	zZByOyNNjY6x96Tsl2P0FrAT3
X-Received: by 2002:a05:6000:2006:b0:48e:6419:ddf2 with SMTP id ffacd0b85a97d-4e5582402bcmr5342098f8f.17.1797161112129;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:11 -0800 (PST)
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
Subject: [PATCH v3 01/10] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sun, 13 Dec 2026 11:25:00 +0000
Message-ID: <20261213112510.961141-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032514_190812_B58F4C6A 
X-CRM114-Status: GOOD (  11.48  )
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

The Amlogic T7 carries the G12A USB 2 PHY with different tuning values,
so it needs its own compatible.

On the T7 each port also has a small block of control registers that
take the port out of reset and select host mode. They are per port and
sit outside the PHY register range, so the T7 PHY takes them as a second
register range.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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


