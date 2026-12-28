Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35B0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HbR+g1W8;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=P1rZdgXB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=; b=HbR+g1W8wBUp2+
	pr20dNKJcJ6A0OLLrfUbQeUV0nVdyTN2xNv/VTaAxKPZ0Eab3tlntgt8Y3yxfrCzZU1sTIQr3jT/L
	DXI0bnhhWOH8E2YsMIpM7SL0Nzpd/X04JJaAGMXrXCEu7POYSDUVhmRo1Ymxn6ewlOTdCNU2XTKTQ
	4hn1V8Vi3x9uCyeiwN9nGsgm0XtzLuIQTr6jC5zX7LyVBBBotw0DkdGeJmzYf24sPJOj0WHKhdARs
	TFSiAVMrJ2AnniL+t2JHXwb/VtfkpsEAMmsqpmsbX4ZVkV/q4mRPdCkUAybfTWDqY75rNAQyTCPqb
	i9p8GEGByZZt1Mnxftyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDrr-00000002ajP-2Dj3;
	Mon, 28 Dec 2026 16:46:39 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDrk-00000002ahA-1qvf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 16:46:34 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so3344956a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476390; x=1799081190; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=P1rZdgXBUqFnZ46jQB/Ybu+kjK6JP9XaYD5oQCFA8I4QFX4mOR6RRu1iWWrj2LUaMF
         e3YtJ1bPaRcX/2+jjrlvUcjjTerzpjXlP7RWfSKl8EOif9o/mcw0LfIoFiWLSPcKjd30
         +XOVl+rZWd0JVXZQiEjF0OyY49gqayHJcD52kbkBwZNnUEZuDUBivl0m5dUvV/8AzJ2D
         69Ni0mTMX9vPDMC+dtMkpTCzQf18t8GP0N1u5Zwd291RrU06UpypYc97n1DyQCsjJZQG
         9Do/k12SX6DbX2pIUP7ZGFL0DyXUjRewyy7vdBWVH1q+US3NM43/QykrC/Rm8auEcOpQ
         OzVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476390; x=1799081190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=26onbcquiHMI7Wo6/ajHBBDtF1wwNo0Bg5ADZ/gkhSj/rm9PnbWRK0rU1FRjeSZveK
         dIRloWyDLeJdfUxamgmlERRctI9ydsjxmbey7EAbTRA3DUq2TxsTIqy4dLcb2P9oeYce
         bTtmsrQ4MlYKiQFluTq3bzB9RK1dgOWraXugmCA4FBRrnQK9SOgBrRLgN11XFyRBAdXs
         d0dnhHg80LOVHLerhYsTkUNsWmQdE8cHM3DwBKrFzm9wyDaC4leD8+iUQvwuudUbWyxL
         JGXOA5w+kAQ02tv2Xr8Wv6V/3wiaYaTlUJILdSGCchqzQo8fKKvB51Cpcgnibo5/xU77
         XGpA==
X-Forwarded-Encrypted: i=1; AL+hErGOzrNXZDQUu6z0zM++NaCGcNHws+UlAQ12JpjdqstpO2DdNkm0jRdKWDvHwO5ScHpLYdMrkhbzZjMQoAaidbzA@lists.infradead.org
X-Gm-Message-State: AB4q+uGO7DKx/Fgn+W+5+SsojKJ/kmoKPpEWE/QOm/5HHAM0uTo2PMeb
	+n37jY4yrAb+k9pzrKy4z3rkPFMvLx5wbNP3fXqpNEVBQhGLr5hTAGdOhTqBW9hi3Qc=
X-Gm-Gg: AZFdTZf0Aye8FAu2eyQ0FIvLg0eleXStR4oeb3Fn9VoOfg0FPm15mRTNd2FsXuhadEi
	s8VPxRZiNYpPgxgtBhjXC/YT2E+xqSqEtqC1umowwneTniGEdjzCcdk6DJ4wwwe5o/6w7XU3z8Q
	nG43xAm25sZDMGzgvYIXNuGwBpvTqDzA06xGSS9wyhJjKzo1txFBi3xbD+TXfklhGCux/2VyU1P
	+IVe19S/r/9vkU3hI63UYhYqUGeDSBjedY4fRnDWsqQBMaMLpEWAgB9HuG7QEr5d7Wz/m/5wRhq
	IgSeF2rs0PvxikaCke0tQIaCttpSvrSlR+vqVaX2IXqQSwF9pr6qWNfpPu6wxaCNpPPBkYs18Sj
	K/HyXd8F5bRDQ/1rDbQgG5w9XMhDGUy6fi2FFYn8RKwarbC8HBbtzYZ+v9NCqBDRGnE0RGbQZPd
	y45/iwh4h+j76gAgbNv06fBj31wwkioGgqf4Y1XsVKcC8ZwyGggCrGpUQz2gbQB1Ub4kUM/5yjW
	pHeFjQ9FD609ciTFuB7XOtrBQY9jVW3M/zFlWRhTFuiPAorAHO6brAnSDgNyxuFXTRxGAOXdEdm
	7mYjvrD5bf4mzjJKhF7ZayR9OE8Iet19CXDl4YjsjbjxLMP5Cx6N22VMLflw6kJEpAbIGqOY2ap
	ktLXpAVX1sE64xtbIqTLzr051Jo1SDR8oIQHiKFc=
X-Received: by 2002:a05:6402:3643:b0:6d2:5323:921e with SMTP id 4fb4d7f45d1cf-6d300084ebamr9616318a12.39.1798476390524;
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:26 +0000
Subject: [PATCH v10 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_084632_499113_7EC32285 
X-CRM114-Status: GOOD (  12.35  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


