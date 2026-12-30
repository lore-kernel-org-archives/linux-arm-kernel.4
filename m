Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC2A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7vIvCmA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dDaZauy2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=; b=j7vIvCmAbAcJJR
	fv25RVPTIKTyFSOcYZLXCEQUkWDinzg1G/JZYMxzRziSvGQh0o1/4pbF1GSwnorUsJvxMIkvg0Vmt
	IhfpfTbnHumWO8HbYbwzQZosVW/JJ/a3VlPTWaM8kLnLNSFPFwNU+LYkO78zM0rioecoUd+LPdwcF
	JRlbxYFgcvR6BciVTJvTthxo15rryrpYW32e3AJqApCq4Lmlkm1bY+QpnuHD6YafX7hpzv9BUVbfS
	7JQCpcIK0gp+39Jl269Z0Jdr2k7d4ZLWuXKtsVpmBMR9lAV3qQXgqHsGpLkdj1x8cpBLElLMxsncf
	nPfqrvOcuUShG70cty5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqPV-00000005NUp-0VEI;
	Wed, 30 Dec 2026 09:55:57 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiqPM-00000005NRh-3q1F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:55:50 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce48c455f41so1504467a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624548; x=1799229348; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=dDaZauy26A/K+tF+bq5pYS4d9R/S6HzSkeRZpZfpNHUCzI/79VK/aUwEvXeXDOZevw
         mSCOXKuap+8efyrMcLoY0t/9StyNQrlTRCwCL3CILgoH4SIYMhq5ESMQjfSmmjbe6piN
         EOv4nZMg0z+fIRBUYtLbW+eK0kbcLb34DO4HRl26pzfyJr3tygofr2BwnNZG01kIDJGx
         +B9BSYIOkBcTy297s08nI8Ay5K492j6WYOROEikXr7pi5OgHsjT2+XNMoihnYMp4mt6l
         MKKW1XmBKB1CpilYPYsB+fF5RocLxLe8f3zcPlk/C/T1LFaLMLZH1rbb/QXchBDS+fpb
         4Pvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624548; x=1799229348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=f3KdwKDIQEcDgXH6T0UiOYlvuwy5Zo1OhgkORxQhIfGXlZKEX/8nYw7+FAkcpZT2UR
         UMZB+dnC706FmYOcLKYesuGIjlIqzjzQCZYWHoYR7Ty3iWTUrbuCD3y07MtlJoNbM7cz
         DWqEnAR9pccB4U67VGRe5rqCefvapXJpXpM+QVdSbskUgGPPzv9I3/EiDYNop67aG0SW
         qAp9a3tODaBsaOgBDzmuhOWOQddPsDQjaqyPo6JG/c0i1lb/paIGe1PJpTZHLmgberar
         tMPQgp6RtpHKIPb+uAqbMMMTGhpUwaWsGeqm9K5ms5yyTBn4am14L+bwhEYCupT1N57o
         IxHQ==
X-Forwarded-Encrypted: i=1; AL+hErHMPMTFHA2UhtqtIu3nqTI/mZBd/z0VvoBKczRHaPTC0/jC4LUaFh5486NIBT5/aSLYc8uMiulZ8Asf4MZG8dwV@lists.infradead.org
X-Gm-Message-State: AB4q+uGb7ddCz3retuI3N0C8ku7sF0SZQocgKoHrMt7zehBkvqp4vwqu
	750BL/mCnrJHLGe5P7lZfypULJhIl53U9jnwp4g1E/BopfQaYY/Ey8Pe
X-Gm-Gg: AZFdTZcI74ot9Zi6PLZzHnuJbyObpqXvD0F7c7GJBQKO9dIJZ9WVIkAHQfSnmpOzdDt
	J64xlPFXqV0Aq756/PITiNJ5qarggXG4Jj1YlEmvKn458DGDTqJGzaMxWSjerx8QWP6cpEiLcuZ
	9iCKD/weEMTGdCCwQvSUeJHwmXhkSqSo/Ij3E2eVjxXeiCMYCZ4HTF6XUtbtJMhpe4UiQEZZZno
	frJiO6Ncbyrv/Jp23GIPiN6YSnaDVltPz5VYqa8FpyJBs2zocogYGRIvZXU4AypNFgZSdHmgUK8
	bvgQIwvIFWXvijztp+tRCJuHRMDsNu0E/GYJy63xFVdHo0lSi+/bCq4sh4JedH07ieygWJX0Ii5
	CmTfs0nWi+F5mcUTirEBdcLY/DvGn/BqHIjvxSNbumwr/5WUQhCr+X6LY88TFcMNokYjorb4HyT
	X7osLjgJ0NVE/mTaCluGQ6ti0Tk4atj9RiwutGesrpxg1IN1DxTRGEZagKwQHJ3+tmCr2JEOwfE
	51wPy6MxPcZHkN2AaUBjKthAqKWD0XY6ceBz0Hoqyqfcgf49+1rsXPhM/McrRaHBaTc2qt/Cf4C
	JU58M5bJUIXW79vYaJ4o2gLIzLgRpw4QbGHEkFCeuJG3TzGeIybS2XgbeBoWl4xP6iWFvpjrGIS
	QCxItBLJt5xd7ADf4t2SpfESZ4WA=
X-Received: by 2002:a05:6300:218d:b0:42e:5291:126a with SMTP id adf61e73a8af0-430e05cff87mr25060170637.65.1798624547878;
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 1/2] dt-bindings: input: Add Nuvoton MA35D1 keypad controller
Date: Wed, 30 Dec 2026 17:55:36 +0800
Message-ID: <20261230095537.99535-2-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
References: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_015548_959210_9DE2FB1F 
X-CRM114-Status: GOOD (  11.74  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns
and generates interrupts for key press and release events.

Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/input/nuvoton,ma35d1-keypad.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml

diff --git a/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
new file mode 100644
index 000000000000..ff4f94166f0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/nuvoton,ma35d1-keypad.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 Matrix Keypad Controller
+
+maintainers:
+  - Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
+
+description: |
+  The Nuvoton MA35D1 keypad controller scans a matrix of up to eight rows
+  and eight columns and reports key press and release interrupts.
+
+allOf:
+  - $ref: /schemas/input/matrix-keymap.yaml#
+  - $ref: /schemas/input/input.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-keypad
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  keypad,num-rows:
+    minimum: 2
+    maximum: 8
+
+  keypad,num-columns:
+    minimum: 1
+    maximum: 8
+
+  autorepeat: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - keypad,num-rows
+  - keypad,num-columns
+  - linux,keymap
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/input/input.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    keypad@404a0000 {
+        compatible = "nuvoton,ma35d1-keypad";
+        reg = <0x404a0000 0x10000>;
+        interrupts = <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clk KPI_GATE>;
+
+        keypad,num-rows = <4>;
+        keypad,num-columns = <1>;
+        linux,keymap = <MATRIX_KEY(0, 0, KEY_1)
+                        MATRIX_KEY(1, 0, KEY_2)
+                        MATRIX_KEY(2, 0, KEY_3)
+                        MATRIX_KEY(3, 0, KEY_4)>;
+    };
-- 
2.43.0


