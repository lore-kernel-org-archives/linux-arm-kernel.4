Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7377606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 20:32:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wnsm5XTO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3snfmG5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=; b=Wnsm5XTObKyR8q
	1jD/WmIbkubjpVUmJAK2TP+Nbi3Q5ABzHzhcnzXJtDXHM0hHKFA3DO6KfodusiLXbWcIAeo0DPikX
	u+PGEUazvRb82QfCVONVnRdPDlZiU3pBXFsN52oEd+xDMI7Aj/N0mPzwAZ7I+991ybP/PZBWx4i2K
	uQTVjSIxhv7mIWmUxwo0m6MCbVhS7I5ySI7zsMZ154x9MDTujBVvbGwNtqBxYKhrO2BnBf74/l5d5
	FWfRGHw9hD9NwAGauAq2/l5rbardKI7ZBqGUDz4T+jRJ2xAmM1SpuecFXBZmHXOrLWMZOSbWgCQ6z
	MZVPwRoGTmKaX83/VQJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16k-00000005JYs-1C3M;
	Sat, 19 Dec 2026 20:32:46 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf16a-00000005JVT-3xX4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 20:32:38 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25534965e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 12:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712355; x=1798317155; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=A3snfmG58Rajg6g5a+Ne4Y1lw9LeYiNLS2nSvaKoTKiGkhK3+5fPxtCv+SBdIca1Ee
         CMa/f8qDxEp9TfJOrh6JiBXOV5CHUAr9GwVv8uW2YeSd563QhzBPExSbjvf39X3K99CB
         8fWSOz3dq1Opg/zDMj1koGlM+7KPZRMrpBGQLxoQ338VMFdqECUeQdMEdIJq56QCJJNL
         /79No6tRtfwbZcsm7ApWo4ov+8q4kc52UyB0dtR/HEweHhCFaslGMVkXNJQq62c7O7JH
         QXacO8v5w12Wl5e+eWza6ad2keH8ehcBY7ZdcDWPEqKiHJW1g8UoAaiIslXcY/NsD0Ul
         GmIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712355; x=1798317155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ckiWQwSQu+QALILDlK/SAGhPGsUB9/3xqvlT2RAzZxE=;
        b=GniY+ZbuioT15U0lZeMkojbu4o3GHyK0oyI6FQC5pfv9IlQHBm76RGnYBjqmpngOii
         NKKvWPeVg+LHrdCNGmN3sN5cEwOsHdkdLVtcxm8wu4GIC/X9lDp2+7VbMIBeDKjrO1Gj
         ceMtcncS8ZO8q+0n5n5EfhfHAb0+AxfihDDG7agnwM66dTPxk+yKi2YrXPJSv3CdZcdT
         OwjT459N+jfGp8X389KDfSouk9192oHEy+bRu/pb36DGuCkqfPrh5Jty3o4QMCQ902z8
         Q20/2Uftb0pssuCBTyeJgAIxujfN9F5nhavhuJb8GMNM3dZFxtUIrT7vfnnGIqdegNrv
         4whw==
X-Forwarded-Encrypted: i=1; AL+hErFUNGcZqSrpaMzSSG8e4G+LsctPHFG2ilC1bSnnIP2jI2uiQEfKhUAlqjrxS0pECaol8QjcZqx7RLyqnsGiQze+@lists.infradead.org
X-Gm-Message-State: AB4q+uFsIo0Bq10dsjod1RtosF1lfRhHcPrvuncI7oacuFXDiiXQX/hy
	2qRlNFQzVa0eis0P5vCSAid5/JZn2Vji/zKVJCV9Lh0kaow5ynCPYPOF
X-Gm-Gg: AZFdTZfpSpflQfU9bFT9CQpGRRpjbcXwK3FdBv1wMmUthJPc/tFsQWNAE+bjiO6IVbD
	T6t0o51A7z/IoKp+lGdOGI2wcvCLcGD1N8GOqxRVTEQ1WdJ+kipQdApGmSY/NoOEAFVvTsgogKJ
	NKFbsjm2aCU5Snfd4+mPEqALk4vKnLGc8lBRYOsOwXsli4XXMUlB8ruvuYMU6hHTARjUmkET9EN
	QwgpPafSEat32EgUK0IUmFXrAnOUcFm5aWhyyIK31m6xnE3b5Vyyt51+lQSB1kyNv9vrbSY6LKK
	rcCqnsP8rj2e6d3Ac4/gLf7MfxXnqUbjX01IwGFyFt289rgjE4gzGJHQx3ebJDI3UNp4Lfy4cSh
	qrOoWkmM/Edaf+BxdC2EBvrV5TLsFgdYyIGAbG9gY0P7AgQYMeAzVzBvoVpOZTUq1iXuEa9sbJn
	i/SZVLcGf9Eq0LiGorqXarH/GakJoNRj2Jm7OM+zDmqo7GRioXNpP8Aqstf+zFjkapJyLAZo182
	jmZc8cLRDtQx63dxIPPkq9pEj83pm/bxLtc9+ojkCrqOmRzeVn1oJLk118DwsO0DoIHzYO/grUK
	THGt51ZVdBwSE7mGHi+JstzchYyLhN+5tVwcc4xj0/7n7OkMUipypszCPSjDSarwkjtWFiJOQCP
	xaNGM1rZW3PfbxKgfZDKCEvBhP3le+nNQVqJDV2wAJss=
X-Received: by 2002:a05:600c:474e:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdb254e359mr48938425e9.17.1797712354882;
        Sat, 19 Dec 2026 12:32:34 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] ASoC: dt-bindings: Add Allwinner A100 audio codec
Date: Sat, 19 Dec 2026 21:32:04 +0100
Message-ID: <20261219203215.343285-2-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_123237_051574_529A2534 
X-CRM114-Status: GOOD (  15.76  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The audio codec embedded in the Allwinner A100 and A133 SoCs contains its
own playback and capture FIFOs, serviced by the DMA controller, two DACs
feeding a stereo headphone amplifier and a mono line output, and two ADCs
with differential microphone inputs.

Expose the FIFO interface as DAI 0 and the analog codec as DAI 1. The line
output can be wired single-ended or as a differential pair, which is
described by a property.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml

diff --git a/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
new file mode 100644
index 0000000000000..a4e0aa56a3eb5
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/allwinner,sun50i-a100-codec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A100 Audio Codec
+
+maintainers:
+  - Alexander Sverdlin <alexander.sverdlin@gmail.com>
+
+description:
+  The audio codec embedded in the Allwinner A100 and A133 SoCs. It contains
+  the playback and capture FIFOs as well as two DACs, two ADCs, a headphone
+  amplifier, a line output and two microphone inputs.
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: allwinner,sun50i-a100-codec
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Bus clock
+      - description: DAC module clock
+      - description: ADC module clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: dac
+      - const: adc
+
+  resets:
+    maxItems: 1
+
+  dmas:
+    items:
+      - description: RX DMA channel
+      - description: TX DMA channel
+
+  dma-names:
+    items:
+      - const: rx
+      - const: tx
+
+  "#sound-dai-cells":
+    const: 1
+    description:
+      The cell selects the DAI, 0 for the FIFO interface and 1 for the
+      analog codec.
+
+  avcc-supply:
+    description: Analog supply
+
+  cpvin-supply:
+    description: Headphone amplifier charge pump supply
+
+  allwinner,lineout-differential:
+    type: boolean
+    description:
+      The line output is wired as a differential pair (LINEOUTLP and
+      LINEOUTLN) instead of single-ended.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+  - dmas
+  - dma-names
+  - "#sound-dai-cells"
+  - avcc-supply
+  - cpvin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun50i-a100-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun50i-a100-ccu.h>
+
+    codec: codec@5096000 {
+        compatible = "allwinner,sun50i-a100-codec";
+        reg = <0x05096000 0x330>;
+        interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+                 <&ccu CLK_AUDIO_DAC>,
+                 <&ccu CLK_AUDIO_ADC>;
+        clock-names = "bus", "dac", "adc";
+        resets = <&ccu RST_BUS_AUDIO_CODEC>;
+        dmas = <&dma 7>, <&dma 7>;
+        dma-names = "rx", "tx";
+        #sound-dai-cells = <1>;
+        avcc-supply = <&reg_aldo1>;
+        cpvin-supply = <&reg_eldo1>;
+    };
+
+    sound {
+        compatible = "simple-audio-card";
+        simple-audio-card,name = "sun50i-a100-audio";
+        simple-audio-card,widgets = "Headphone", "Headphone Jack";
+        simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+                                    "Headphone Jack", "HPOUTR";
+
+        simple-audio-card,cpu {
+            sound-dai = <&codec 0>;
+        };
+
+        simple-audio-card,codec {
+            sound-dai = <&codec 1>;
+        };
+    };
+...
-- 
2.56.1


