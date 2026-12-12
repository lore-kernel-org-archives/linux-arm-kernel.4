Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36FA606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fZx4BUMO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=; b=fZx4BUMOH5/y0I
	2U9awe5pAzBSVj+MLp+K3/IxRqyPewIaEo0byNcQLgkQqRArGLBiVOZ4cbxEByK6Kyj/BMIp2192n
	5H2XYaVvWaHo1HlFWGXmB7l+aurxsoIaaUfJi7LzC65X6Hyrkf8UXtdyZaqKzxxrGjB1JeBRQtg9E
	ynteLRbCMleIBc1kOi+Ihs7+EXUllZQN8XQGXmaaOKSNO0n9VcV9E/iVx5SKtWDGYGXZeuENAnghd
	8pAmE/iCvlxE4SLKJNHKHGnw5QeHl6I14++Qf2kvabQQBMgGljtwuaLGtYSQUJTkcpWoZBQEsuibr
	pXKlBE97/AI6OhS3wB6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNi-00000002qFi-1hmT;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNY-00000002q4L-2rSf
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:02 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso14556115e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071459; x=1797676259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGIeRZpY7Ph8f2PfZhuxV+fR7VSIHUelo4zIKWG4gOQ=;
        b=I3MdrW5mvvm9BZKBgLkjBm/rmtdPVZM3Xmo1IS+cHi9zD0fSe0HGwDXMC9H9C+WyzP
         bhfMfD0O8osE5mqbHTOIW+tJhPGwcOYlbBZ/NLUSabty7/hd6vXNZrEE7rMAcPhyNLeT
         +8D5y8o9noYFfQm3FNIr3HwEhxHHMlTtfyUhF4644yOpcXZxtgocZKdDtggMQYhmSGsM
         QGQS67D7k2F38FhDRlLWnDM2kmrMY0qjXo1+SA6f/TGZjy1+8BIk0bpT6oAEbUckyN1n
         Ba3d81NjNI7BQHD/NME3kL82NZjQ4vfZTQgBS5V+sehrPBJe4refcLYVxv5dZ49AaJf2
         IWWA==
X-Forwarded-Encrypted: i=1; AL+hErEFoPUt6eZUtypKhNEt4n/7hfbedjjIzmYL56rQ2nMFHDWX/vbanBJM0wvLlmrXLq6bKEM5SsyTyZPFSCRIAP5U@lists.infradead.org
X-Gm-Message-State: APuU4Z++dteN1Bal9dQBXXM29vWfjWwMd1H/1C03rLCfXE8tvq5q1rvR
	i53hI26imMp+pWN5k6N+dimJm+iVoroAfMAxNFHnMTNnC9OJEZ4bJbMG
X-Gm-Gg: AZFdTZf0I2c/xw+NVyNbi1AkdASdGb+ktcJsbTwjoqFaHAc43ZgkdFfs6KFpYCcHDnq
	D4+35VI5ekA5g5vGGp04VjVSO6SacR2Adx5GnHoisjPWGOjp+qjyR2wCmRsTtly0VOvUuZrzUQ5
	QElqxWZTs2mx+MGqHXkbgzhzVd3NLjB8DbPuVLzdlpGtHM8HyZpcU7Oy/ruwaoWg3ISzCxqilFe
	PNOGvDfBWuOhCmPGzhw3z3E72xORKk0CcDgsDHpTV5tjmtmJyLnDlKKNoNnQOD9p7bOmGN0Cvbh
	gv6NYwu3kd/5T60m5aUqOF3bsaPl7JYVtKcsUOQxUSBMD1y4nomKQiXQgRTbQle0ls1cuQTEhm8
	o6QPmQ3NwCuxVqTm/GDVl+fXngGQS/q+SAIYpyeIRGM27dHJ5Kk5l+1CebuUH7Skoj7KT70db3n
	tfCpY/DJ6fqYqmfqR04DqcVZ1H1AJ43QCIXKJ/ghsXv/ZhN5U/3O+Qns9zVO+wD37Ftw2fSTKUa
	JYsMQQDk5TAeAraGuk1L51oDVvBcojY48cI407U5Klh3KU8IRSp5//EbYArYhF8kvxUh1WL2zX/
	zNa5EzHPvlzJhkpdGHnUwCZDln5aFLnTKVcXrxxwtkq2cCZtAG4bj0lrraacpRUtx00eCN9hIV1
	9aiNGIWTUdDsnq2mTGiefRS4S
X-Received: by 2002:a05:600d:82d0:b0:4bb:d924:fc00 with SMTP id 5b1f17b1804b1-4bc34d95228mr27131395e9.33.1797071458935;
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:30:58 -0800 (PST)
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
Subject: [PATCH v2 1/9] dt-bindings: phy: amlogic,g12a-usb2-phy: add the T7 compatible
Date: Sat, 12 Dec 2026 10:30:47 +0000
Message-ID: <20261212103055.170862-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023100_780104_79B26FC9 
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


