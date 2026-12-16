Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BF6606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OeicFHeB;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QvnO8owQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=; b=OeicFHeBXNJWLp
	98hM8BX81xNgrciZCg8nKItqQ7bwoDsiRopY5DxhUdSQ6wNBYsGNCdFoKRsmF8myqhvXNZzYsGVk1
	/mzRyyc8nMpCMM5t6pP+yuJi1bmSPL5BpUw9ri9GU41d0JIRVMlH6yU41AgAmuUGx6iAkN2BgO8rp
	Ac/m9P/ycN4OLQTcMkXphMeB/Ar5A36SW87WPYGLy5mkNvTNMgKtQ/20YeJA75TdBkUozwV7pxNvc
	/g9qH10EOAILtBVV8e+ivhHzNwOlSKz4jced20qZ/pgVEtRs5St6S8QutJRIVxcysVExazZltjJWs
	REQwH3a0FiLrBmdDV/dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn00-0000000DWks-083U;
	Wed, 16 Dec 2026 11:16:44 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzo-0000000DWZY-3YOV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:36 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4a9be758734so1167823f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419791; x=1798024591; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=QvnO8owQqqXMwkNM1SsYTowbhs5gKHTkxs/WGWZ8vL9gm+BXiZAS1hT0daFSwb2gY5
         XR9bQPr+mcdJYaOgAmWZHnYOJRnv+vlY2q/Uu280fmR/dCOplNlht+xpWG0LGMSKlz9c
         pVsigvK2y6Zu7bJVvC+5rcGcuHDpHElmu2zeDJ/b+W9GXRHu/Af/kvguLNXbq1oFW81k
         wi7YJkZnF7jiwRrzoChPsT5X9QFTda1fwXMlqWIJyjMdS1uMYZ4oYFR2G02ORASWj7h6
         zBkb6AQLSrGstRmqcbztXJgdOGDHEt2knuChhr6T5TaLgaKRrtKt063bmzp4o263O8cG
         0mrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419791; x=1798024591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCteh3DscuwZOkM73ubzyjSu9sqgdgCwW8wGjzTV5AM=;
        b=qWRIydcYcogpBzYhqhITb4rzWAwqt5U7q2dLfmlNWLhYhhICHhK5g88O+SJjR0o1P9
         09fLbDHSPXkOvOGK77+NMYS0ViCo8KTMQ/72G7X1eQV4VDP+dUtI6XXWeO9WbNohcr1P
         I1x/KDHdxW5jktzCa05C0AVTBuXVvrM1aUgah1y4cOZahbLZ2UDCl0HKgrZ1NvT5E+/v
         FLceI6vfGuUPb0raseE7Dmj92zAPV7L1pSp+wmo0x7ALFy+tFidSg6p59+aGlRgRPaBH
         zA8pB6YbkLSt6+Ng+Y7VbPRIuFNWdY3KHdNUg8d/pP94SwayqFuEjSM+yWSCWVlVYcpZ
         3WDQ==
X-Forwarded-Encrypted: i=1; AL+hErH5HcJu6a3gxVPteCruodPGq0qUmbKota9W+ldXiQ+CGMLO/5fmP7mRT8xIFcO4AkCQ9oc3qnSbB3Pwo3ujz3QV@lists.infradead.org
X-Gm-Message-State: AB4q+uEGEamlgt4p9VMWpl1v7i4ahHfjJO2gzRvwDtXAxDsYUzQEVOeV
	D+vH6LhLRPA1cgBGQd5jrki4xrRpMUo0Q9BTx7xcPEn16h2lZ0SG8FuDehqpcp8cyjE=
X-Gm-Gg: AZFdTZcaaRq+CBj2WhHujhWEpMHd0C9yT4fjT+/0PaXn+pVjuo7qdrFd3MWSx2nLq+M
	vGL+MHVTT1HsKtBiGJtX9o4y/H23a2vqm6mnjdRKuVhW9GndGg0Z6sDkenqPp7FeR1Vo2dNHUWw
	giSZJOY+BcPcnlWPbe6YlbOWaXY5e8p5H+Ziho4z5Zg+M/VkfJEtRQonVnzqMk6X31tJbYQ3v+I
	FiZ6nOjl0yPB72ki4fy6AUvk6NtJsRTZdpePnw2IlHnVHkOwojkOErkyrpriMlWDHdW+t9KWk/D
	yKmu6OnEDlnvA7Bp0zPEnvi9dsubshrmxfQtuiP603jdhsRLZi8+WRHJbhYPGMf/MFe6UEN7Qw+
	1FKMssszcGVVkoYX/jQAKe1gjelxcxXSrzUCQslV36cjM5mrV0suBX48T5rkGbbCdBj0X1lwKDx
	QQiTZqfcPGvKF6RB/S+zeeLnK4LlQhKKrB7klFYHyRZfQG8NKf/jYjwyt8FunSc/Y7rHH2pq7lD
	39m9td5V7tAwf89bj+fCML9P00+u/oxweJgCN9mC7klSXogHbj2BlsIB9E+SIEZeORU1v5uFwnm
	xLx7q61T7HW75JgPrCdRQqNwGTWWjXmM0lTYPHGyWYSjQfU=
X-Received: by 2002:a05:6000:288b:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ea5d283219mr3795984f8f.30.1797419791217;
        Wed, 16 Dec 2026 03:16:31 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:30 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:19 +0100
Subject: [PATCH v6 1/7] ASoC: dt-bindings: add amlogic,gxbb-audin
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-audin-v6-1-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3684; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=ARkz2qe14kdTUIl8XiIJtusjVMgWCLZJUnJgvRR70lQ=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdzumdyCjOfvJV07/2j2raqd91+UzI/ay/R3wdsLD
 ccb72xf1VHKwiDGxSArpsjCMv3e74JStYfGCScLYOawMoEMYeDiFICJzDvByNBi+4bxALPG34o9
 P/J++jcHThZqafbcKeYtvS5r5d7kOX6MDL+c98wT7zKf8/s/x7F5UnsmKHJ9t7G/YFG71zVP7rd
 IETMA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031632_915784_D4E1A7E5 
X-CRM114-Status: GOOD (  15.51  )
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AUDIN provides I2S audio input support to the Meson GXBB and GXL SoCs.

The AUDIN block on GXL is identical to the GXBB one, so "amlogic,gxl-audin"
uses "amlogic,gxbb-audin" as fallback; the SoC-specific compatible is
added so that differences can be handled later if any are found.

Add also a header defining the indexes of the AUDIN DAIs selected through
the sound-dai cell (FIFOs and PCM IN/OUT).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
Note for Krzysztof: I kept your 'Reviewed-by' because since the last time
you reviewed (in v4) the interface is basically unchanged:
- I extended the AUDIN register range to 1KB based on an offline
  discussion with Amlogic engineers.
- I added an header file for the DAIs.

However if you deem that you want to take another look please let me know
and I will remove the 'Reviewed-by' tag.
---
 .../bindings/sound/amlogic,gxbb-audin.yaml         | 69 ++++++++++++++++++++++
 include/dt-bindings/sound/meson-audin.h            | 11 ++++
 2 files changed, 80 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
new file mode 100644
index 000000000000..19f40ffcda4a
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/amlogic,gxbb-audin.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic GXBB AUDIN audio input controller
+
+maintainers:
+  - Valerio Setti <vsetti@baylibre.com>
+
+description:
+  AUDIN is the audio input block of the Amlogic GXBB/GXL SoCs. It supports
+  various input formatters (I2S, SPDIF, PCM, HDMI) feeding three FIFOs that
+  transfer captured samples to memory. The sound-dai cell selects the DAI.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: amlogic,gxbb-audin
+      - items:
+          - const: amlogic,gxl-audin
+          - const: amlogic,gxbb-audin
+
+  reg:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AUDIN peripheral clock
+
+  "#sound-dai-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - resets
+  - interrupts
+  - clocks
+  - "#sound-dai-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/gxbb-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/reset/amlogic,meson-gxbb-reset.h>
+
+    audio-controller@a000 {
+      compatible = "amlogic,gxbb-audin";
+      reg = <0xa000 0x400>;
+      resets = <&reset RESET_AUDIN>;
+      interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+      sound-name-prefix = "AUDIN";
+      #sound-dai-cells = <1>;
+      clocks = <&clkc CLKID_I2S_SPDIF>;
+    };
diff --git a/include/dt-bindings/sound/meson-audin.h b/include/dt-bindings/sound/meson-audin.h
new file mode 100644
index 000000000000..3003e83c920a
--- /dev/null
+++ b/include/dt-bindings/sound/meson-audin.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef __DT_MESON_AUDIN_H
+#define __DT_MESON_AUDIN_H
+
+#define AUDIN_FIFO_0		0
+#define AUDIN_FIFO_1		1
+#define AUDIN_FIFO_2		2
+#define AUDIN_PCM_IN		3
+#define AUDIN_PCM_OUT		4
+
+#endif /* __DT_MESON_AUDIN_H */

-- 
2.47.3


