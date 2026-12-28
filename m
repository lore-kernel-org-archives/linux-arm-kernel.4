Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78EA5606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x4pLXMWP;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=opHa+vSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=; b=x4pLXMWPa+9hVl
	T7Q8gGmhWE4dAXsEmnBeDPU/vita+AspEtp+ogqSVBDJf5TtDu3eZUmCgmj6B93dQLcizIlY+f6r5
	TGlZf1tCznEJn64u4JWGcCDIfK0LdFdyHD053V/39HemvUnJTwSW7Comc01Sk3SYoKrt7P00CzyTg
	UUZUwYZhm3ZOxUVbkUk66ax+y33+utp+0f+LShviYuohsvR5aIFg0z3HOzLR9B7jD7RIfET68Mmtg
	AX+tLUzC6j07tqhM6ND1HIHEqMzqipcNIQpuev9AMTdoUXfmhTKy86m+I5/2SQF1XuA6gCWOD8RR1
	+9gPlU/XDTCfzYrBnUoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDsB-00000002apg-3lej;
	Mon, 28 Dec 2026 16:46:59 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDrm-00000002ahr-1AOR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 16:46:39 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6de3cd256a3so695754a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476392; x=1799081192; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=opHa+vSnYhiF1L7yV2VpvOANq2gPAATowLOocJumVCpvo2JifGv91AT2a3NxJjA2+i
         EG0zNqPW8t0d15MjQwP2NNSpM5GCRYCxj1vMwT0EGA5S3zazcT1/7IB5kkQ9JgYbcpAs
         5wRet7uyCP2A2zBLxyjmjV1BTx5FevrC4w0ac4ip88HVvYije0PRiqLv3uIcn//q8Dys
         p6spTr6f/vWDytFPXFwmsSsaBEEdSrBtRbaxxIfc4gHQR0u9NcaUw62vQMASIyi7OEu1
         XEHPj7jFMrmohOuzSGFTVR0iNXwatFU5YVncrWzEI8V+GDO6E/b1NUq9GqR67dni7SPX
         70FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476392; x=1799081192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=orjJGpY7MFF7gY7HDIXLy0pcxpaTNeVvdyfcHKczen7OIRbOOwuMagMqGKfPcg+8/4
         TGDY5S+LW06xqLZyu96BnUloukwzPH1Qx8oRx6EmJhWU7PmVRCuGL2K+YoPTc26GTbRq
         FYZHtcKI/X2xkhHCJBpbXULqaYRDKtQzMqvx4/nY5dJYqVpWDXjtxsWBLOE2VXiK4JAC
         jtqBBIlxOopTdpJEr/I3q0KNGQRf3D6jbXmWDAZojIsUQgE2GTD7IiXivqNz+ipc5U45
         pBTct757HGk1XLpDGX8g1YAhZj3pURR3io85cMmnTwJIYOExr27sSbGw1Rx107GIMJSA
         WESA==
X-Forwarded-Encrypted: i=1; AL+hErHhoQp8K3bG32aR6kaUuFsP7UB7/dQXvZIoc6ikK/IOVnwN2V/kksKUUehftnj+O6pykThJVp8ZKjeXzi1UdNTG@lists.infradead.org
X-Gm-Message-State: AB4q+uFr4iLqGkHEou1okSznTgUv4qsK074NsgkmclTEG0qDQdrKSiRX
	QC3+HE7EYNBqpgyIrc1C1/G9cssO35eWtI5zCgdnrHodpU9UGurDHti0F1LhQsMluznO4q1jX2D
	tunVo1C4=
X-Gm-Gg: AZFdTZfoOS8DfBGrcDEM54SPALJqWQRWWPEcb3iP8U/Pc+P8LApAmSmo7BcdG7WArPH
	LvGiRHB6bKShTSoJvFc2yquGhm4ayI+gm81Vmx8BichVlkxlSYVk8ThwFSAl0TVEWg62PU3Axg8
	MdSIgvL3cTeBiVu15mcCn1iWYIa3m69pWq7YOvCRcXcvscahDubmOh6Fr+qUMm2tKpwJgksaxL3
	ArA8ZS6W0o3js09ALMQJR8A4eAAPPjzxIIupjFKfe3V7sbkjkbwFQrKu3uluq2d1JxmIeQrFC57
	+H0TxeP+KYMyRlHRxL5ps33vJJdR0/J9Cdbfys4cz6CuwGxBFIUa4oI49I57s7NRNa91X89zLk6
	m3FCYxQjQjXzuQmQaqjlvyaK35YXspQ7+6qpZt8FYDXWwc2cTkuRrqR2oHGJCTUCgfsdAw/DmmW
	xcI8GLhnNsJU+rMABpKOdRIudH8MPX2N5kQn9KIlJojxvfwgXwkA4R/iLsFVapGGTgIzlzK+CzP
	mxkNTDhXyC16U4F8SjDHDnyPwkhwj1SVdG1OF0YWwxjGihLxaPSjBJRSeBAS4J10qrAW3pxM1T/
	lnxzcdT1Au7loEVMYPAgCVRxzN4PstMEM6KajGXk0tOCnDxOC3KusI36q9OzOMMlrNdDE+qSRzn
	SgHECzDo/9Oildf2bXW+WNDfuK7DOooNDbKkNFTE=
X-Received: by 2002:a05:6402:c952:10b0:6d5:54c9:146c with SMTP id 4fb4d7f45d1cf-6d554c91fa6mr4670723a12.7.1798476392337;
        Mon, 28 Dec 2026 08:46:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:27 +0000
Subject: [PATCH v10 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
 google,gs101-pmu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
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
X-CRM114-CacheID: sfid-20261228_084634_545878_7F54659A 
X-CRM114-Status: GOOD (  16.62  )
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

The google,gs101-pmu binding is going to acquire additional (pattern)
properties that do not apply to other PMUs supported by exynos-pmu.yaml.

Split google,gs101-pmu, along with its google,pmu-intr-gen-syscon and
reboot-mode restrictions, into a separate binding file.

Omit the following exynos-pmu.yaml properties that do not apply to
GS101:
- clocks, clock-names, and #clock-cells: specific to the legacy
  Exynos3/4/5 PMU CLKOUT provider and not used on GS101.
- interrupt-controller and #interrupt-cells: only used by older
  Exynos3/4/5 PMUs acting as a wakeup interrupt controller. On GS101,
  PMU interrupt generation uses the separate google,gs101-pmu-intr-gen
  syscon, and wakeup interrupts are handled by the ALIVE pinctrl nodes.
- dp-phy and mipi-phy: already disallowed for google,gs101-pmu in
  exynos-pmu.yaml (specific to older Exynos3/4/5/7870 SoCs).

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 73 ++++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           | 27 --------
 MAINTAINERS                                        |  1 +
 3 files changed, 74 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
new file mode 100644
index 000000000000..9974941af439
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google GS101 Power Management Unit (PMU)
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-pmu
+
+  reg:
+    maxItems: 1
+
+  reboot-mode:
+    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
+    description:
+      Reboot mode to alter bootloader behavior for the next boot
+
+    patternProperties:
+      # Negative look-ahead to disallow unsupported modes. The '$' has to be
+      # part of lookahead group to work, instead of trailing outside of ().
+      "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
+
+    unevaluatedProperties: false
+
+  syscon-poweroff:
+    $ref: /schemas/power/reset/syscon-poweroff.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for power off method
+
+  syscon-reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for reboot method
+
+  google,pmu-intr-gen-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to PMU interrupt generation interface.
+
+required:
+  - compatible
+  - reg
+  - google,pmu-intr-gen-syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    system-controller@17460000 {
+        compatible = "google,gs101-pmu";
+        reg = <0x17460000 0x10000>;
+
+        google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
+
+        syscon-poweroff {
+            compatible = "syscon-poweroff";
+            offset = <0x3e9c>; /* PAD_CTRL_PWR_HOLD */
+            mask = <0x00000100>;
+            value = <0x0>;
+        };
+
+        syscon-reboot {
+            compatible = "google,gs101-reboot";
+        };
+    };
diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..48e48069be2c 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -12,8 +12,6 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - enum:
-          - google,gs101-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -110,11 +108,6 @@ properties:
     description:
       Node for reboot method
 
-  google,pmu-intr-gen-syscon:
-    $ref: /schemas/types.yaml#/definitions/phandle
-    description:
-      Phandle to PMU interrupt generation interface.
-
 required:
   - compatible
   - reg
@@ -190,26 +183,6 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|download$|fastboot$|recovery$))": false
 
-  - if:
-      properties:
-        compatible:
-          contains:
-            enum:
-              - google,gs101-pmu
-    then:
-      properties:
-        reboot-mode:
-          patternProperties:
-            # Negative look-ahead to disallow unsupported modes. The '$' has to be
-            # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
-
-      required:
-        - google,pmu-intr-gen-syscon
-    else:
-      properties:
-        google,pmu-intr-gen-syscon: false
-
 examples:
   - |
     #include <dt-bindings/clock/exynos5250.h>
diff --git a/MAINTAINERS b/MAINTAINERS
index 5e5417a48d0b..44ec861a7733 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


