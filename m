Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D53606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gInyfPaL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDQMUAUr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=; b=gInyfPaLIrMvIE
	7gC7gxkfkwGVKd9nALp/4XwZ6LjqlP6d122/lMqTJI6G9XrcfnJ7rtuY/Qt50xKoxeK8PhdDX3kDX
	FNbcF+DGG/ECnTUKO5FFnrsDtYBh50gQVL3kCm+X5S4FhW+qBRQZ/2lbRL9e/c7L7ozTgdHaJNp2o
	Omh+SVwgoOfn0tTGo9XBxhS1vcOXlr6SQM9UiJBawOiGZaaP454HWxiyNVzBxTIJHVN8dFtbpZQES
	SLj5GUGp0+WD/HebPab7k8q2IH/OE/SNRdA3pHyi44KnpM4VCt3FbdGfzMCA22a/wP5DQWAkQI+P1
	2SEW+KrUqZrT+eju3kjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczT0-00000006JAM-0iqx;
	Mon, 14 Dec 2026 06:23:22 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczSv-00000006J8l-2rwc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:23:19 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f04f61282dso14837005ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 22:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229397; x=1797834197; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=HDQMUAUrfWMu9wXhor2sDqlk/yNwjinkzaJyFXU5amdMeoJWwWwzltjsjihPZEAhMZ
         bzUwC/8hVaS1OQoivmDoLXJndrYQTevXOHZhKxT9uKsgTgmGHxfZ2hoGGxZYqqYONmbJ
         4ZcgWKU6239ypPYpjziv16aUYse7fuk1ErrFVn2f2533VsB1EuuatXP0CuZoyKKSmIfU
         gZGM67IdRuRuREXWOYEHfGEgUtNBxeuXEYu6d7kAfV4p2Ol6VcTiz2yjawtAXBLgAxIO
         iiCqiN/7gEItA98XUHWnrD9Z+fof7Y6xixsDRuA3nbAYspPkcrhhJvDKtiNvUPeP/41A
         A52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229397; x=1797834197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tjBxBXExyy9WLefYOQ4nHcOgOQ5o+ZNc0xlxhA3bZ8E=;
        b=uVAKUlpdBLF829er/K/3PazxcDd1/g0yJFKacwTYGxK/FbcYvfuZihkljFWw7190Yh
         C/GweluWMcmcGHdN5a3IgFOyAVzbaIm6oEnjUfZLFodKYr5CQW1/Ib+HXEp4im4L2+bI
         vWEeXDCNWDIf/OQGgFU31N3wWyFJFOxM0pCMC3uMBtLe/ARJ8TKGSDgZHl9pNBB4jpmu
         talbF63toTTF20oFUlg+sW7BD8TV1bLDLHKu7KwISaJ4kj1d9V0G6dsqeRq53zutjVZq
         7fc6cYEZ0YMQXSDywVlCb2tOzbW5YbomIu6qIuJEt5s+cn31hqP/qMJ6kQP9w62I2VvZ
         6VqQ==
X-Forwarded-Encrypted: i=1; AL+hErEzBfkeKjcb1B93dr/qFqXQ6nfjGds6uPrv9685JN27tWTtUd9XqsxRc2N5PmRr2dA2xa0ctJQ4uw44gVuUU0dB@lists.infradead.org
X-Gm-Message-State: APuU4Z9FZEH2w2uWbjquxsRpVBSJxsJEp4oKvVGhT3zMl2RuVdYndOIO
	SsbNJoXMdUbZcVZVVoWXynKhjNaAdo4gExljg5IyEHwZW+gbwRrS2+ZR
X-Gm-Gg: AZFdTZfm/cjpvlxdODHkShQya62Qd26L4QYI/wQKV9nt9gOnLcvx+17aj0VuxT2exHG
	hPt2RvMIoftdtq3D3V8KYm+Fl4nBt+DeGBqKFsnVi13P25AizpBVYrBGghcXYHgM+or7Nzi5w47
	oUG8o5JhuEx4eW1iozoHXEyGAClMKvrOR7DIREl+EslYthcm4GiSeQFjeQ/RucWd9GnLVflmfgZ
	oJR0Un5aNhrkGiuDJXEdC5v3CglBjTi4LyOwrzFNmrDV7omKf9ZRVnEdXPkW2+bYez2KFHAbkD3
	DnD1yy8+zhv4f9lll6jE9YXjZltcYbQcbGlEZoSFioEeorXyQwNqM68jj6lOTzRq9PjqeGDVovk
	lvoJTFWbpFd0aMQFQEhGmhJjxBLaFcvblprN0lX4uMC820b1mNJ72Yb7kQw0moiMpFIdGdAMX4r
	T3e/iK8W8zrjIGeXQi3ASCQANbdum94RB5ju27nI2ObIoHE2WL/lOXwPxe9bTIzh8YJO+w/0juW
	5j77AqgXWkfdmVlwsvdosddBVe92YKCQrHc1Wk6hL/ZHqEGeRByIz1g84OhUBoeyWkIYzjPXRq1
	tu19bvkWddFutUz0KVcCdU5aOyt4GNQ00Vmh482pK1XHX5IEhn+vJFOBlKuxKCRHM7nApQPlPB5
	SF8oVf71nkC1srBk=
X-Received: by 2002:a17:902:ccc8:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f4a91f3325mr39065315ad.7.1797229396655;
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm32261725ad.56.2026.12.13.22.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:23:16 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Mon, 14 Dec 2026 14:23:05 +0800
Message-Id: <20261214062306.1936887-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214062306.1936887-1-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_222317_727258_6FF2ED47 
X-CRM114-Status: GOOD (  12.03  )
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..d05971662a5d
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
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
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clk PDMA0_GATE>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1


