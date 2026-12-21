Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7B760839FA
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iMVnG0II;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zr1klUgm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=; b=iMVnG0IIetCvhr
	i4Ghu+PDbA4tghdt57gWlQEWCs5n6XnuQJKG0PdI1ZielGga41PWG4HyhmGYDehY8SUoVBzADXm4S
	Vi8RNrXWSri7xac5TWBx2gXYGPhYjrP53RcwSDhofWhqU+hm6Z0rO1CPE05/f8cbETDkaUloZPWyT
	Jp7J5fPYfXhjKeeQgZ6lGsxDx8lOqPx5YssfLASHM/pp2kjfEzjNmLAOs9T1E9GK3YvzfI12SvmrU
	y4PLEay/NWhEJJ0a/j/MKmYExkuzK0Rfrwr3RM/6EnwJLPgToju21olTCms+KTGs7f0alPBWVuDC8
	uwY16dYPktJxuAukmmkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghs-00000008bns-13ns;
	Mon, 21 Dec 2026 16:57:52 +0000
Received: from mail-oo1-xc31.google.com ([2607:f8b0:4864:20::c31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghi-00000008bk0-2x4M
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:57:44 +0000
Received: by mail-oo1-xc31.google.com with SMTP id 006d021491bc7-6b1afdf5196so1740356eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872261; x=1798477061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=zr1klUgm6ND7C8gS7pdfKIQlNrUPsl+PWuGbTwbWKl8jFzq6zj7OctI0IILWx7wzY4
         NrNPvhhU1URTI6P2sd0kDqYOfECiaBAk2oMHKic4G+2S/dlRKZc95myeJO52mgUTomOw
         tk7Xie+yLnJJc2GmVMH9H/+f5IIdXW9WQWWNZ9UJuShQJAl9kbp4+RmURyPfX00MceXW
         XzAhMy7eu53WKQtm+d6LogdSMvUBgg5IjxFdtcuA058rduaveBekSgEuE8unEkL3gcZ4
         N0mdmLxpr5wAdzp3VYI6yoySMTc4J01R0WU5ivwg6If69e27/tcP/JZUY7llePvB4cST
         RPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872261; x=1798477061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ihcRcF5rY8PERCQ1lvMVGuD5PWVdeDYRCIoF6g1x0E=;
        b=jsc8h3KXJXr8scNPGAe1q0AH9wiiG4myjmI+eoC6l+gP7gevEi2WjfAeQAia1Fx69n
         xeYLnHZZfVFXRSlNTeXtVe7EOdw9wnkvWuStI6UQ9ZPc0XmYVxAh17qzzHwlC1xmg8el
         YWe8RygD3XOzCX8JHar+ilS7jwdLEPyVD6vL1cMWhEDNoMKbg0zryTv915vjPpL5MqTw
         QZbP4/uASKtBgG8ANR/18KQPmkm0DGQt5hW/vO556Dbg/xJ5HFKYsZFU49FE/hoAHr7d
         SOVjFUdRz9CrbhNydDg/qPBT5AO0aQlxnBmrdb8xPTudf6YFaISUnA6QbEejLNZYLrZx
         vOpg==
X-Forwarded-Encrypted: i=1; AL+hErHMdlvSZlwnRziS1wfH9JlB4h5MguEnd+perQ2kLQfPF7J9LeyyQFemDz666zAnZNcHlw1eljDY1RvwNU6jBBwm@lists.infradead.org
X-Gm-Message-State: AB4q+uEWmVbjvLG+mPVd78WZLXiEGkx6gOGlKrnTxKpS0I952x8M0Yek
	IJf8n68TYuXSwj+GS8VwmbvjpZzpg2LtaGLVMLKZMLA1Sy+j0tyPXP2W
X-Gm-Gg: AZFdTZc4+eJtFXJsxj2SQi/AbTITT0RtUHjWu7vBQN0U1HKZZA0kgXSdN1wOKNIp3Mt
	Eya3oBB6ABttWjhXRVCYuvuKcUu3BjEpuSPgREwa7W7phSWTTLk3K4jLuRuv51LKFXcLuPX47Xt
	y5rwzNyjgOw1DGMKl5130LiCY6nKRABQr965/KAA9kNW/47OBz/X9w8LGOOj7u9NRVKJe2ZIAFa
	Q03XQKfkYgRA0IRXh4lYC6saQVSH0UglCA1XBYZtuC4UJ53vhF4sMPedBJsCyR50+oti4jCD2jo
	s6ROqy+9BhGC6mR4XAACPpdYFjSvKtTSWNub5ygSfUD4WRlrHjecDjyi7ghKSgZPHSHPtVI/yAw
	WmKqFRsPYAGSV3fPq8umOLKtuNX6bFvybFbfadDdPG/4Ywdb33nHcxu08HxwiHV4nsSsZeJbPIJ
	nPLtNgFxjLSrs/nWoCzwKiP1vBtpyxqvKBQxJSkTKHU0WyWdon11+SGaxFq1kryQPyNVH2AoE2Y
	XJ3FD/dukXoOUspGr+i7sLAbv19aSMKILWVwmRnivyhfa9DfXEOd5VSxwzN7MN4Z4PMgE0G/mPb
	bFFU+7ZpLX92DhJ5ubC1a8WHU2u6aVXXNLNVM9An3WSK1Dv7pm5peffNECQtauTCniwh+6hHLoq
	BKuyjnp6THGeL
X-Received: by 2002:a05:6820:1356:b0:721:7aa6:b09b with SMTP id 006d021491bc7-72ee187ed33mr5557397eaf.61.1797872261448;
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:41 -0800 (PST)
From: Tim Michals <tcmichals@gmail.com>
To: Jassi Brar <jassisinghbrar@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-sunxi@lists.linux.dev,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Tim Michals <tcmichals@gmail.com>
Subject: [PATCH v4 1/7] dt-bindings: mailbox: Add Allwinner A523 message box
Date: Mon, 21 Dec 2026 10:56:55 -0600
Message-ID: <20261221165702.2096171-2-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_085742_776498_15D14BE0 
X-CRM114-Status: GOOD (  21.10  )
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

The Allwinner A523, A527 and T527 (sun55i) message box connects the
Cortex-A55 host with the HiFi4 DSP, the CPUS power management core and
the XuanTie E906 RISC-V core. Each processor has its own register bank.
A sender writes a message into the receiving processor's bank, and a
channel has an 8-entry FIFO in each direction.

The host bank has 12 channels, four for each remote processor. The
binding lists all four banks, since the host writes to and reads the
FIFO status of the remote banks, and lists the bank interrupts in the
same order: the host bank read interrupt and the write interrupts of
the three remote banks, which every A523 has. Each bank has its own bus
clock and reset, and an unclocked bank drops writes, so all four are
described.

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop allwinner,tx-done-irq: it only chose how the driver detects TX
  done, on hardware every A523 has (Krzysztof, Sashiko)
- The description covers only the hardware: the text on how the host
  side uses the banks and the channels it exposes is removed

Changes in v3:
- One compatible, allwinner,sun55i-a523-msgbox: the A523, A527 and T527
  are the same die; the A733 entry is dropped
- reg, clocks and resets list all four banks in a fixed order, with
  clock-names and reset-names: every bank has its own bus clock and
  reset
- interrupts and interrupt-names are a fixed list (arm, dsp, cpus, rv),
  all four required: every A523 has the four lines, and
  allwinner,tx-done-irq only selects how TX done is detected. This
  answers the v1 question of how an interrupt can be optional; no
  free-form text (Krzysztof)
- Remote bank interrupts in the example corrected to SPI 181/174/205
  (T527 manual, Table 2-15; checked on the board)
- reg: the DSP and CPUS bank addresses were swapped in v2
  (0x07120000 is the DSP bank, 0x07094000 the CPUS bank)
- Add allwinner,tx-done-irq
- Description rewritten to describe the hardware; "schema" dropped from
  the subject (Krzysztof)
- Samuel Holland dropped from the maintainers
---
 .../mailbox/allwinner,sun55i-a523-msgbox.yaml | 136 ++++++++++++++++++
 1 file changed, 136 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml

diff --git a/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
new file mode 100644
index 000000000000..f661f701394f
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/allwinner,sun55i-a523-msgbox.yaml
@@ -0,0 +1,136 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/allwinner,sun55i-a523-msgbox.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 Message Box
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The message box on the Allwinner A523, A527 and T527 (sun55i) SoCs links
+  four processors - the Cortex-A55 cluster, the HiFi4 DSP, the CPUS power
+  management core and the XuanTie E906 RISC-V core. Each processor has its
+  own register bank holding 8-entry receive FIFOs, four for each of the
+  other three processors, and a sender writes into the receiver's bank.
+  Each bank has its own bus clock and reset, and writes to a bank whose
+  clock is off are lost. A bank's read interrupt goes to the processor that
+  owns it; its write interrupt, raised while the FIFO has room, goes to the
+  sender on a separate line.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-msgbox
+
+  reg:
+    items:
+      - description: Cortex-A55 host bank
+      - description: HiFi4 DSP bank
+      - description: CPUS bank
+      - description: XuanTie RISC-V bank
+
+  reg-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  clocks:
+    items:
+      - description: Cortex-A55 host bank bus clock
+      - description: HiFi4 DSP bank bus clock
+      - description: CPUS bank bus clock
+      - description: XuanTie RISC-V bank bus clock
+
+  clock-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  resets:
+    items:
+      - description: Cortex-A55 host bank reset
+      - description: HiFi4 DSP bank reset
+      - description: CPUS bank reset
+      - description: XuanTie RISC-V bank reset
+
+  reset-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  interrupts:
+    items:
+      - description: Cortex-A55 bank read interrupt, messages for the host
+      - description: HiFi4 DSP bank write interrupt for the host
+      - description: CPUS bank write interrupt for the host
+      - description: XuanTie RISC-V bank write interrupt for the host
+
+  interrupt-names:
+    items:
+      - const: arm
+      - const: dsp
+      - const: cpus
+      - const: rv
+
+  '#mbox-cells':
+    const: 1
+    description:
+      Host channel number. Channels 0-3 reach the CPUS, 4-7 the DSP and
+      8-11 the RISC-V core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - interrupts
+  - interrupt-names
+  - '#mbox-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/clock/sun55i-a523-r-ccu.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/sun55i-a523-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/reset/sun55i-a523-r-ccu.h>
+
+    mailbox@3003000 {
+        compatible = "allwinner,sun55i-a523-msgbox";
+        reg = <0x03003000 0x1000>,
+              <0x07120000 0x1000>,
+              <0x07094000 0x1000>,
+              <0x07136000 0x1000>;
+        reg-names = "arm", "dsp", "cpus", "rv";
+        clocks = <&ccu CLK_BUS_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu CLK_BUS_R_MSGBOX>,
+                 <&mcu_ccu CLK_BUS_MCU_RISCV_MSGBOX>;
+        clock-names = "arm", "dsp", "cpus", "rv";
+        resets = <&ccu RST_BUS_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_DSP_MSGBOX>,
+                 <&r_ccu RST_BUS_R_MSGBOX>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_MSGBOX>;
+        reset-names = "arm", "dsp", "cpus", "rv";
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 181 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 205 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "arm", "dsp", "cpus", "rv";
+        #mbox-cells = <1>;
+    };
-- 
2.53.0


