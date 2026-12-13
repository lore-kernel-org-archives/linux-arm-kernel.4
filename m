Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE64606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X4RTJjCX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhlXXvEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=; b=X4RTJjCXD678hz
	GKBcmHWY+Kl4OfQhv1y3MKCjOS94Y4hUzGFVb5SeomQ/oJYYp5ToD8usCOQ2vw3aJvB6TejvMwPI+
	LuGeJrL/qwldtRwr+MeXmR4qR0VoYRUt6V2KLtknZeGFTnSVBnrSoq9iZjP2ByWL1hzZrS/MGITNi
	Wi6gz6LHq65waBhLw4HvFQli2jyCcjFNERCfwFrwQ8eOfyt7jqR9gyzxfSyadIGOv6a34o8a3sfoq
	inlP2g1io8DkYA5QWS7YYGrpyrZ5ajXcFiWT7+0pEHxMOxE71Rf3+vPdPu8YlAmYXvr0/vV3a45Cq
	GuchcV56A1EUNtChdgBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqa-00000004izw-2ZcC;
	Sun, 13 Dec 2026 11:34:32 +0000
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqX-00000004ivy-0DWY
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:30 +0000
Received: by mail-ed1-x534.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3051215a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161667; x=1797766467; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=FhlXXvEb6BheUsG70Z3/doOowoB20cm1fKQHlsTLZ4eh7VXPYxSLRIM91daXYJ2qzV
         t7MkNnJniwAG9JKgm8azJ4nnyzE6bLuGBXmODwicPY4GIZ0YQdLW7XNiLXbIvLTfX+Ll
         V/Z5T8tNM+OQJhEYnph/efe9z/bgvMG1t40G5amwh15vc4dLZgFkkGcj1Dgt7Uzuy285
         wQ4l8rr4nntTKo8TkgQVDTIJ6Ilo/YZ/svjyjHKmLnXt951Q4QKRUwswWZv0IrSkmU4d
         tw4GSKEqkSRUCVsUiYSb1P0Thkat0MR24wK4Q/Tq+uONKJg8OswZxGr/SLknsdpOkNpt
         iv5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161667; x=1797766467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhX2McOTHpm471iuuhE06e17Hw1/6CbE/0d/P50Tr2w=;
        b=1CUKv8bbYQwbDw6jFUkMENz2ihYxMQZNmk+8WLbCogg1yb7NkW0c0DuHG6SUXg8DL1
         cuJrepNq/Vf4JQtb3S7gaMhfPlHpsium8yTignxmkUa/CcO+BLurDuI2Sjzb/ijkwQoL
         ozwuO+Yx/wHKDSWR2eBDiwkRVSCB85iUDxPTf+9Cm0YtVJKPzVBWXL3HyLwV++3cw+Tf
         dCRgDggTqhsPca2oaWvW71EtcOLggxAg3lLiHguXHvPSOsDCk8qLcnf//nVXpJYpKKuX
         ZbwsoPhNrSfx3gFliH+MUZp153aVxPmcnozXYXWnbUO+E/m0LQwVJzlwk3vRlygGH3pS
         s/Sw==
X-Forwarded-Encrypted: i=1; AL+hErETCmFClB7y0sGFti1ZJzR0vhFmWS2CV4kfyS7zwuKP6Oi24MqYHu4YBExuTJK3HoIRmXtBCHmgzAvXVPNu9H2C@lists.infradead.org
X-Gm-Message-State: AB4q+uGk2pioLkfaeNvHHW1DO6w7hXSa/XmiJmQBkgHDFiAgmcUUo0cN
	EuMU+ojS33J8Cv818ShrcvkKfoLZ5WZcKwhFG9SIXHR5fk/EFyX/j6Ri
X-Gm-Gg: AZFdTZe4u7Gxltk7yJIu8PoQh1S6ySXcMPAJFkkSxajBtPFG+Sk1ZOCLvKfo+d+EQMk
	xq0I548PCBTmiMyVg5OstRQjCnVSrp58iCYcJ8Yge4bMjICUbGG5tLuoiCaupTcOgqzHt/pqgUZ
	FXbBDhqluHbhOy9vo4Mj+FyIRQF+fVVcp4O57HJZQ/2DppArv0/7+HRJI1glzUVO3qUIBh1fXdc
	eyKi1aQWekfcrA7cOgHYp9VPNmT5kiaFlLbN1aOnk6bHYDN7FrJxY3Y+B+fxJL/85t4ixd6M9B9
	cSw14p+nK1+PbcYQUYsSl1/BDruMWzfg25pKkDCjBY63GbAU/tJQZsNiKaRkV1S5xAQo3aby3NX
	rtg8XVyjTDvyyJdm5flVPP29mANiNM3YX9SwLODTzDqcH3BZ74UsXlQf0GQnXtge4o0/AV27uDs
	avWywYGaArJaE6sH5ggzn0cCgt4grA8Z2CyTvBHwg6AnbC3xb/zJCCMg0guchyGL/iJ4OZANq2I
	pyElgvYyRfPQ+QrgIVUeK7/XZ6SEP9cq/f87ifLv75PxJvI+TBwNGZ3rQ5wphEOxIT2U9eQjO0J
	ef8RvP7y5lKkcnXwsRIgcHI06A==
X-Received: by 2002:a05:6402:2351:b0:6c3:a4be:d6f1 with SMTP id 4fb4d7f45d1cf-6c3c78ed8ebmr1429305a12.26.1797161667073;
        Sun, 13 Dec 2026 03:34:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b1dcsm992329a12.7.2026.12.13.03.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:26 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 05/25] dt-bindings: bus: brcm,bus-axi: Add BCM47622 WLAN subsystem
Date: Sun, 13 Dec 2026 12:33:40 +0100
Message-ID: <20261213113411.2139181-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033429_124211_F59E31F5 
X-CRM114-Status: GOOD (  11.96  )
X-Spam-Score: -1.9 (-)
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

The BCM47622 has two WLAN slices. Each one is a small AXI bus with
its own ChipCommon, enumeration ROM and power domain. The ROM uses
internal bus addresses, so ranges is needed to map them.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 .../devicetree/bindings/bus/brcm,bus-axi.yaml | 61 ++++++++++++++++++-
 1 file changed, 60 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
index 14a59b4828b6..6aea7898e817 100644
--- a/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
+++ b/Documentation/devicetree/bindings/bus/brcm,bus-axi.yaml
@@ -26,7 +26,9 @@ description: |
 
 properties:
   compatible:
-    const: brcm,bus-axi
+    enum:
+      - brcm,bus-axi
+      - brcm,bcm47622-wlan-axi
 
   reg:
     description: ChipCommon core registers
@@ -47,6 +49,9 @@ properties:
 
   interrupt-map-mask: true
 
+  power-domains:
+    maxItems: 1
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -57,6 +62,30 @@ required:
   - "#address-cells"
   - "#size-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: brcm,bcm47622-wlan-axi
+    then:
+      description:
+        WLAN subsystem inside the BCM47622 SoC. The enumeration ROM uses
+        addresses of the internal bus. The first entry of ranges maps
+        them into the CPU address space.
+      properties:
+        ranges:
+          maxItems: 1
+      required:
+        - ranges
+        - power-domains
+        - "#interrupt-cells"
+        - interrupt-map
+        - interrupt-map-mask
+    else:
+      properties:
+        power-domains: false
+
 additionalProperties: false
 
 examples:
@@ -100,3 +129,33 @@ examples:
             #gpio-cells = <2>;
         };
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/soc/bcm-pmb.h>
+
+    gic1: interrupt-controller {
+        compatible = "arm,cortex-a9-gic";
+        #interrupt-cells = <3>;
+        #address-cells = <0>;
+        interrupt-controller;
+    };
+
+    pmb: power-controller@80320100 {
+        compatible = "brcm,bcm47622-pmb";
+        reg = <0x80320100 0x20>;
+        #power-domain-cells = <1>;
+    };
+
+    axi@85000000 {
+        compatible = "brcm,bcm47622-wlan-axi";
+        reg = <0x85000000 0x1000>;
+        ranges = <0x84000000 0x85000000 0x1000000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        #interrupt-cells = <1>;
+        interrupt-map-mask = <0x00ffffff 0>;
+        interrupt-map = <0x00001000 0 &gic1 GIC_SPI 47 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&pmb BCM_PMB_WLAN0>;
+    };
-- 
2.56.1


