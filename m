Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06304606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qk9gti5f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=; b=qk9gti5fbvm7uB
	3z+SK7Jd6B7y/NYyc6hNAScccKiAY3hRGrZVRxbYjSz0qUPViA3KrSDWQR1/PhYYqVKvZO3pj1P5/
	0cersyWqIlO9dUWEteoQqvAYVRvtikzNx6QisSvAiikFUvYtvUJ0/UpsJab+LRp+Bb9az9FxhsVi+
	nmf3ZysnnveU/TouiWjjEuYBbbqIyYpCSxaYbXXUuxYrkLSaBcQjI8ZZ+DU61B1hvHpIvMem6NwvZ
	JGAgFG6JRMeJ6Xkv3FiJpizyaQ5kX5whkOyt8wWbbxCvDK5Wq5Pu/bh0vqr21k8uCMh1ehjkkrMzG
	14cJ76WN7YrrEPBY0egw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNx-00000002qV9-1qeU;
	Sat, 12 Dec 2026 10:31:25 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNb-00000002q6u-1OCn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:04 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so1385105e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 02:31:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071461; x=1797676261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FpAlRBMRDKSRi0uz7D/mc6epSaVKTXJzb+zYJVd1eiQ=;
        b=WmpC2EEbAhAN7DhEdLDAPMt9H4rwYbQdykZgBS8ryodVBwNuDrkJDNtTlf9QQ8pqFr
         QeqQsJWhqdE9G4BHkHRd4GHNDLxWKN4huIFLE0+nl1pwQL5lniLEd3Qcx1+nHQckvAWO
         tohjCiDRyug2qcCzTTBwjXY4ylcctxK4pmQpI9q36MCbuHO30hl629c45xYt+u3qKKzA
         jUvQP9xw3PynNqtX2GGmz4JsTEk+rNpidGrXDX4v/+YWSt9iAFODaTu8Z3xViP9bmiRL
         XVxnC2JyoFJEk8vvCZl0Z1O9IERo0Ew8uFZBmkcHAKlJunARXFrbRlVhyeU/aLQfwxvg
         +uTw==
X-Forwarded-Encrypted: i=1; AL+hErHBSrQ4tsE2Fsd6l4BLcDWOBkevUtSuPalh4UYiCft6xIQuTh6zkd1hK8pUAo5K+zTrKjlJ8rmUFWkmFKfk9Tbp@lists.infradead.org
X-Gm-Message-State: APuU4Z9yipyr+n6LPVDmQZKAYwDildWqk3c00PCZ+mA+5doX4sLf1WKV
	uSGLGSh4HZAFXqLiMrXbdTQj/hEFJ8mOGTkUMHhC1xVwXNEC1eft+zj5
X-Gm-Gg: AZFdTZfPtY4n1VYMa5d5+jfo/3bC3jFlKl6E8FyjL/V9EWY123x6lsYSnnOxkhffXyc
	yyNY7hnoKeNxOG7nZIMbZnkmt6CPoIXaWWQxzv90z02dFzhiMOEo+9puUEEIZxQhqjQdPfxrXNs
	bTzOOLuCfVXRCUgjY6a9joMZPn2W1wxI7tXjDktVqNbNB7iscHlWhpatEqJoYoWQ45zs8aHOCPz
	g/efob4n6GHbg2r06uVRVOpTBdYc82blTOR9YeJW7T4uW8/mZFmmQhc7vWSxgGJUYjZ5W2Nen/4
	VaQJfbaIhIykrPp6d03Pd7hcvhZaoPJlkcGg0/MhlaN6uv8zQylVRw+PMlpXu+W9YZ21yypdhMi
	oXOqf1XVgNDrQqRjrAm2tE4N1GRQDYXC8mUKp0KPbuwweDW219WlJBHyJadTVrreV96pYnv+F8o
	RjAzDtz78DpJA76sI3uyBgvjgYqQDkSBmmeGMAEn4m7NXp+RlnZnVw+4CpV7FxdPq1kbMbknbFm
	alvwWEG2mNAif0oevb5hBrTP7vgtgt/NT2Kd3NIlTqkVlQ0qCaZhTHNqCHJnMqlHuuMQRY0LkvS
	sXxS57wFEiW8ftXNTR37U96IYlEWT09Eu6wVDZUwZSh/EHFdNQfQHz3xynXsJl4iRh420R7wUDT
	1rUioOHIdUHj8tSHScm+tiYrO
X-Received: by 2002:a05:600c:1d0f:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc34d69683mr20398195e9.34.1797071461418;
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:01 -0800 (PST)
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
Subject: [PATCH v2 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
Date: Sat, 12 Dec 2026 10:30:49 +0000
Message-ID: <20261212103055.170862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023103_471157_D0F1D8FD 
X-CRM114-Status: GOOD (  13.39  )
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

The Amlogic T7 has two USB controllers that are not described. Each one
can be a USB host or a USB device. In the host role it is an xHCI that
cannot use addresses above 4GB, although it reports that it can. The
driver must know this, so the controller needs its own compatible.

The binding allows both roles, so that device mode can be added later
without changing existing device trees.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/usb/amlogic,t7-usb.yaml          | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml

diff --git a/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
new file mode 100644
index 000000000000..a84e1218d1c7
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/amlogic,t7-usb.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/amlogic,t7-usb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 USB controller
+
+maintainers:
+  - Neil Armstrong <neil.armstrong@linaro.org>
+
+description:
+  Dual-role USB controller. In the host role it is an xHCI.
+
+allOf:
+  - $ref: usb-drd.yaml#
+  - $ref: usb-xhci.yaml#
+
+properties:
+  compatible:
+    const: amlogic,t7-usb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  resets:
+    items:
+      - description: USB block reset, shared by both controllers
+      - description: controller reset
+
+  phys:
+    minItems: 1
+    maxItems: 2
+
+  phy-names:
+    minItems: 1
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - power-domains
+  - resets
+  - phys
+  - phy-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    usb@fde00000 {
+        compatible = "amlogic,t7-usb";
+        reg = <0xfde00000 0x8000>;
+        clocks = <&clkc_periphs CLKID_SYS_USB>;
+        interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+        power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+        resets = <&reset 4>, <&reset 6>;
+        phys = <&usb2_phy0>;
+        phy-names = "usb2-phy";
+        dr_mode = "host";
+    };
-- 
2.56.1


