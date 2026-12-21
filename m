Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DBC60726F7
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 18:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XisARUbi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbFO5sJ3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=; b=XisARUbiAeVXrc
	EyX+E4vL+ces0hRhff+JqN0OM2vLUlwIr5wY3yyXKNy2VNi7+Bo2Ey5fdIdg7RChmdsDdIN/e3TSG
	rlXqyzNW1rYjnTpPAV3ISlm/Zv/C5glqI/ca/XoUlLtj3dMeL2FforG0EMpJzToHFIFBq8S4cPvDD
	ehaCT90sbjfDmdgLwa/W8mjUCEqwlAs7wRcDVTqxy0oxHi0GTWlXbJHkcFdnammfpCVRubBRrCpil
	eNJnJN5gRkHTQKrADJZK+iVW3TJwG98G0EUQ2AE9wSZdct9mTyNasBOypHjQjENKrxa4lTBMReW8g
	RDI3V0v5m19d2E91c9Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghs-00000008boJ-23v4;
	Mon, 21 Dec 2026 16:57:52 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfghm-00000008bl1-0BtV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 16:57:48 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-734e9f2ab98so607138eaf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 08:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872265; x=1798477065; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=sbFO5sJ3sWh5bMkD0Nd/9yzacR++lizmwF5kdGUgKGU2SUt3XctT9aCZZfxwvqrzAE
         zhWD3MvxuEV+j52PsBGaxSfTj1t3NFraHmt3Rq7VK1k/AUZbqINKdQ4qL9FXWEC2cZEW
         5LodPpuicN04bKZAgPlBNV8ajFh6/l8l0j8ocIHAvTqksr04TnLR5jqkeGVtrWK4t04F
         UVuPp7+FnPVozFR09JOiILyKoUHSWLNurc/oIurA8fpNeHJzKMHJwaqfzciKddS9T+Po
         qdsOPDGi0oKbBPfNlz2jIandTjPe5H8I5m9a0QRTfwf0blhg2r/NIhdOEe7Vk/25Sqvo
         yx9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872265; x=1798477065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n8E00KM15RTQcpCON6TA/g9dJOQbEYiBwI1vtW2XUrI=;
        b=Hk63O0GUBprhu3a6VIlpMmgNcIaRIWQAh7d5MIXVAgfrc0SKiwxrVRAOiDT+hbWejD
         nG5Zuo26vbCX/CYvVC2whMqIF4NRmdHBrL6cKdh2ZT1ON7Ai2GUl6ojKgWe0kpF+Ipyz
         Ph2QOwvzos7ubTW1KAGJCQtATc3svVt7dIiMTI80ig/pr8MoMsx0ptTBqZ8h8HVH1lRJ
         Ev1m8jje+O6ZKb21tY3M8sYe5IviC8RaU5LiTMiC4U6FB8ZMmPs5hUuAtFzlmn3lHeIG
         mFZg99sa9HtPMG/+kwzICpZHwrGbLMYqK9EJe1/HfxAGOLSuedgUW+f+HmsCoTq5ODV9
         pwhA==
X-Forwarded-Encrypted: i=1; AL+hErFouR1vMxxIcSjdS/n2HhPYm+lvqHsaehf7mP/hrlu0B7vVhfzCWIXgTD0IIX1/XKee34VLT993hGcpaf6I7C9Z@lists.infradead.org
X-Gm-Message-State: AB4q+uFR9DXtAPOPkkhd+sbPwHqxPukhhqcErGMzJjFd3uIAhQXqp7cK
	Cym3XbjNmN0AWRt0ZMj6F1pPveo2h5Cdo+DD+//fSR5WcZmgLVcAW+Cd
X-Gm-Gg: AZFdTZf8q4Som9IZ0xSSR0b2kFRsuFuBjSXoB6qBC1/vQ1lou5mw90GB1c3xks2SImR
	9yzrV2YOwrUnnf3l3DGa7u8qI8lqeLz01Zq0RXABT15HfUn5Iuq8Z6SZ7AaY1lWtzuJ5d+7NYk/
	kuQI/eTQg06z2QiY9vZMJtsDSLYiaM+X1W4kL7fQYsY4jZd5Bvk5PHf/m3TfwaeOS17RRfOq5P+
	VoXHllM/jBTXTTAsBd1jhm2ApVRsjBCY/AD2BwIrQQCWGkasBwdJ6fnUWYcerKIyCJR8kJd+W5r
	4AXZ4oJIY6iUbVEONuZAfpO7ZHT1a9WCgyZdOlbBldlaHz7m9Nudcio4CkAMbiif/sOFcmg0tIf
	bljxp/qQDAUXHhfqktZJccYRBDVtz7yCdzzEgMv38Mqe7U1s0e1uVRdhpwM8isLglAGZUxADds9
	K20mnWGskVZIF1Uo4ARNbDjGhnULBRnEVHJcfh7zkM/Ajv6+AasN3QUuoacV04UhtZLjemafwN4
	lgD2GOSKIYXCeBiQk3Q2QuByYYgyALzeEuYMhnpGKauPhgxVokBNbBUSAKW9jyCkxNVc/1+q2Zq
	8N9cWqqoPjRxKW8oLfnMtl9RW2BalFiILHn1PDEGmrdw70iEJDKvylrM6QqUEGOncWwCprqhn6x
	cGo+LBxCnLqkf
X-Received: by 2002:a4a:ec41:0:b0:717:da:ba40 with SMTP id 006d021491bc7-72ec6a37acbmr5172847eaf.26.1797872264825;
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
Received: from hp ([71.12.40.102])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e683e5a62sm5685590eaf.7.2026.12.21.08.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:57:44 -0800 (PST)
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
Subject: [PATCH v4 3/7] dt-bindings: remoteproc: Add Allwinner A523 RISC-V remote processor
Date: Mon, 21 Dec 2026 10:56:57 -0600
Message-ID: <20261221165702.2096171-4-tcmichals@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221165702.2096171-1-tcmichals@gmail.com>
References: <20261221165702.2096171-1-tcmichals@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_085747_510056_358A5F9B 
X-CRM114-Status: GOOD (  25.58  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Allwinner A523, A527 and T527 (sun55i) contain a T-Head XuanTie E906
RISC-V core. It runs from a dedicated 256 KiB SRAM and can use a second
256 KiB SRAM and DRAM; a bit in a PRCM remap register shares a further
512 KiB SRAM (SRAM A3_2) with its subsystem. Its reset vector is set in
its configuration block.

Describe the configuration block, both SRAMs and the remap register,
the bus, core and SRAM clocks, the configuration, core, SRAM and debug
resets, the RISC-V and SRAM power domains, one message box channel and
the reserved memory regions (a pool for virtio, DRAM for firmware, a
trace buffer).

Signed-off-by: Tim Michals <tcmichals@gmail.com>

---
Changes in v4:
- Drop the crash interrupt: the A523 has no line for it. Reported on v2
  too; v3 did not remove it (Krzysztof)
- memory-region: the description says why the regions depend on the
  firmware, not on the SoC, and so why the property is optional and
  only the virtio pool is required when it is present. Firmware that
  runs only from the two SRAMs and does not use virtio needs none, and
  firmware without a trace buffer needs no trace region. v2 and v3 did
  not say it (Krzysztof). It also says which layouts are not supported
- memory-region-names requires memory-region
- mboxes: the description says when it is needed

Changes in v3:
- File renamed to allwinner,sun55i-a523-rproc.yaml to match the
  compatible
- reg and reg-names are a fixed list of four (cfg, sram-a3-0,
  sram-a3-1, remap), all required (Krzysztof); the SRAMs are named as
  in the T527 manual (SRAMA3_0, SRAMA3_1); the description says the
  remap bit shares SRAM A3_2, not SRAM space 1
- clocks and resets are fixed lists, no minItems (Krzysztof); add the
  debug reset. The msgbox and parent clocks and the msgbox reset are
  dropped: they belong to the message box node
- Add the RISC-V and SRAM power domains
- One message box channel; mbox-names dropped. mboxes is optional: a
  user can drive the message box from userspace (UIO) instead
- The crash interrupt description says the A523 has no dedicated line
  for it; it is the only interrupt, so no interrupt-names
- memory-region[0] is a shared-dma-pool; the example has the memory
  regions
- "schema" dropped from the subject (Krzysztof)
- Jernej Skrabec and Samuel Holland dropped from the maintainers; the
  MAINTAINERS entry moves to the driver patch
---
 .../allwinner,sun55i-a523-rproc.yaml          | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
new file mode 100644
index 000000000000..372665b3aab7
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/allwinner,sun55i-a523-rproc.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/allwinner,sun55i-a523-rproc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Allwinner A523 XuanTie E906 RISC-V Remote Processor
+
+maintainers:
+  - Tim Michals <tcmichals@gmail.com>
+
+description:
+  The Allwinner A523, A527 and T527 (sun55i) SoCs contain a T-Head XuanTie
+  E906 RISC-V core next to the Cortex-A55 cluster. The core runs from a
+  dedicated 256 KiB SRAM, can also use a second 256 KiB SRAM and DRAM,
+  and a remap register shared with the HiFi4 DSP shares a further 512 KiB
+  SRAM (SRAM A3_2) with the core's subsystem. Its reset vector is set in a
+  register of its configuration block, and it exchanges notifications with
+  the Cortex-A55 host through the message box.
+
+properties:
+  compatible:
+    const: allwinner,sun55i-a523-rproc
+
+  reg:
+    items:
+      - description: Configuration block, including the boot address register
+      - description: SRAM A3_0, the core's dedicated SRAM space 0
+      - description: SRAM A3_1, the core's SRAM space 1
+      - description: SRAM remap control register
+
+  reg-names:
+    items:
+      - const: cfg
+      - const: sram-a3-0
+      - const: sram-a3-1
+      - const: remap
+
+  clocks:
+    items:
+      - description: Configuration block bus clock
+      - description: RISC-V core clock
+      - description: MCU public SRAM bus clock
+
+  clock-names:
+    items:
+      - const: bus
+      - const: core
+      - const: sram
+
+  resets:
+    items:
+      - description: Configuration block reset
+      - description: RISC-V core reset
+      - description: MCU public SRAM reset
+      - description: RISC-V debug module reset
+
+  reset-names:
+    items:
+      - const: cfg
+      - const: core
+      - const: sram
+      - const: debug
+
+  mboxes:
+    description:
+      Message box channel to the RISC-V core. Each channel has a FIFO in
+      each direction, so it carries notifications both ways. Required only
+      when exchanging notifications with the host.
+    maxItems: 1
+
+  firmware-name:
+    maxItems: 1
+
+  memory-region:
+    description:
+      Reserved memory shared with the E906. Which regions are needed
+      depends on the firmware, not on the SoC; firmware that runs only from
+      the two SRAMs and does not use virtio needs none. When the property is
+      present, the first region is always the virtio vring and buffer pool,
+      a shared-dma-pool, in DRAM or in one of the E906 SRAMs. A region for
+      firmware code and data in DRAM, and then a trace buffer, may follow
+      in that order. Firmware with a DRAM region or a trace buffer but no
+      virtio pool is not supported.
+    minItems: 1
+    items:
+      - description: Virtio vring and buffer pool, a shared-dma-pool
+      - description: Firmware code and data in DRAM
+      - description: Trace buffer
+
+  memory-region-names:
+    minItems: 1
+    items:
+      - const: vram
+      - const: dram
+      - const: trace
+
+  power-domains:
+    items:
+      - description: RISC-V core power domain
+      - description: SRAM power domain
+
+  power-domain-names:
+    items:
+      - const: riscv
+      - const: sram
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - power-domains
+  - power-domain-names
+
+dependencies:
+  memory-region-names: [ memory-region ]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sun55i-a523-mcu-ccu.h>
+    #include <dt-bindings/power/allwinner,sun55i-a523-ppu.h>
+    #include <dt-bindings/reset/sun55i-a523-mcu-ccu.h>
+
+    remoteproc@7130000 {
+        compatible = "allwinner,sun55i-a523-rproc";
+        reg = <0x07130000 0x1000>,
+              <0x07280000 0x40000>,
+              <0x072c0000 0x40000>,
+              <0x07010364 0x4>;
+        reg-names = "cfg", "sram-a3-0", "sram-a3-1", "remap";
+        clocks = <&mcu_ccu CLK_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu CLK_MCU_RISCV>,
+                 <&mcu_ccu CLK_BUS_MCU_PUBSRAM>;
+        clock-names = "bus", "core", "sram";
+        resets = <&mcu_ccu RST_BUS_MCU_RISCV_CFG>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_CORE>,
+                 <&mcu_ccu RST_BUS_MCU_PUBSRAM>,
+                 <&mcu_ccu RST_BUS_MCU_RISCV_DEBUG>;
+        reset-names = "cfg", "core", "sram", "debug";
+        power-domains = <&ppu PD_RISCV>, <&ppu PD_SRAM>;
+        power-domain-names = "riscv", "sram";
+        mboxes = <&msgbox 9>;
+        memory-region = <&riscv_vram>, <&riscv_dram>;
+        memory-region-names = "vram", "dram";
+        firmware-name = "riscv-firmware.elf";
+    };
-- 
2.53.0


