Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C31A606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ap70uryw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpS7A3wk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=; b=Ap70urywJuNuYX
	jr2NS02pZXLtRsv2BXJiE6MBnJIDz/fliF79hcBENNFwolUwXDkTw0fvCnfhMrH/WvTPZmnUjE4SV
	uAlfLLhE7Ys2RfNWiKgbv8fYtDYRf5ypiRKTvZ0FFFqyZ8BaP07fbgmY1qd1FO4FBpBW4XQZILs5w
	a7xtSoI2k1trDpnWtsSee0On70xpc6184fGsXmLnc3Yo7ed9oKWIl6A2AulPRRoLXIYwCq77zFVHF
	z16awAUtS55aOHNuzyDpyuSAh+AYUOB0yKYiMKpWFsOXE8yFYPs++qcTG1aAoXBtCrm1kRrPKfk4k
	+RCSMijwWRXYeNhkvycg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpa-0000000CIEy-2ImV;
	Wed, 16 Dec 2026 03:37:30 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfpW-0000000CIDJ-1h1s
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:37:27 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1150841b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392245; x=1797997045; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=VpS7A3wkRTZnC3fndrOLb35zQcdjLFEQk7Qtu0mVEkyWSK0Bk5aRPoO9Cc6aI7jgAJ
         DhnlhTpcaFR9t91O0mIVDqJqRe4gZUixCmsaydNT963mgXZYVcjS87y2/+6QgnmF5jSJ
         iXnXov/qmsYsndUIx+eSOG5tK6Q+75dZGA3OG5qGSecyZs9AdUSatqrAqwXqbWqwOVxG
         51KjuszhSHAtw1B/aK/wUKa5DEje5snNxt8SMLJnHXyCGAV21saWBNWWPNGm4YdA22py
         6L1f6CJhwAwZkYrKys2AxP31jDFbqG7Rb+8Hv67ixdp7Uh41Nb+ma7+g5/JtBEQV95is
         sIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392245; x=1797997045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47T78InI2BHdze+hn12NWKJUnSgg4Kaxd+eD0bQqeIc=;
        b=xa+7D8jczwqcjfrGPjAgmwEDhMtVwJb54FtUB+8gIBFPkRoF2QBKx/KKwBRLBrzM0M
         pE38wVejXHXOsk9Bwg1cd1KQgKEOTtoh91c2SRPSmf0kB4p30bHxYRsLzSgWBn9l6JEl
         rGZE/VcRJWBDHXXWTNEdkMXjyjE9K/yQ5x/8lsHZeQPKmnseFKim3068lfAV8xI4VYKN
         JO/R9Q/hAzypZRG9tWhfQhZ6ebAsh26XN1qKRfrstvpRaODtGTuibK8W7lH10OhkIrxj
         os6+LVxFae99/Vy5LBT7FR/+1QC0nL6cxGhATj3wxEsqP/Cw3LUXRj5TlPgjiYBa+Y7B
         1czA==
X-Forwarded-Encrypted: i=1; AL+hErHCECBlNoW8fJ3JSqV3/BmQ93LONRKZOYdzPdqrqf/t6WOFBmcBH0LmzZ9Dt7tVwuds3nEDSCVt2JVSWuOiiP91@lists.infradead.org
X-Gm-Message-State: AB4q+uGxVuiUkGS7b1Tmgbos0BJxS/UFgBYEvMdmWt9rr+2emuTOyHpe
	rEzjeqELWRWN4VRauv7XMiaJTL5JptrHjJGIqbsqt5FR5EFVkvYPF3Me
X-Gm-Gg: AZFdTZcrA9eNkvYGlOP3qgHH0vXyM3tXBGq2dP6Zt5Q/nNezezB9vXbaaTsqL8+D00a
	CI7ZbLDzt9qvoMYkOqKPOZMK5WkbQMnUvgv6FbCCUefpeM5+p4SPf1vclVtx1pp4fW7bKfrfepA
	QdEXok2seY2DUBvinzdrmLb3ahJmrN57hODo6P3S6D0JD4nfq4Z/9+hYKsBZ+RAkxzMNl1k+gml
	sFhUavHHNpXxkejXO+eewuCdoyVnCzmGgOYT3RL938Kw/J95QujLpZQtlY7qsS5ej7T0BnZjIRD
	V1+FpY8oQP7Z0aietYS7C8xHY6oKQY8XJZYNPPhmtM12bJKBeP14Rtem4j4/JKG1Kge+EiCqYVV
	zYVtEsg9NSkaw/wa8cAryC6MIzVSw4Y2zJhAjYeeNKTqNqjgZCKRZqrPTyE1BNFw6woI+6pFDHo
	N2nslFMW6Kzh4wvKj+NZtyvFSbf6kE8zOSbNkhP57BdRsaBb+gWscgEV474bEJmXypLXfWBMm0j
	iTHF89PZKzUkRzwAFtWJGk03pQ7iPwFUpHFQC4z9p3uxOcoGN1ORHOovH6yBh5mlKKieX/6FRrC
	Gsa4sANrbbTRHiJJRg8vAlhQ5oWfsOGI+iLC1hFPeTL+ed/1zGN0BBR1KYmR8FWV4G1j
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr730347b3a.41.1797392245385;
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:25 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 1/3] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Wed, 16 Dec 2026 09:06:57 +0530
Message-ID: <20261216033659.46486-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_193726_468685_39944DD4 
X-CRM114-Status: GOOD (  15.04  )
X-Spam-Score: -1.8 (-)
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2600 Secondary Service Processor executes from a DDR window
configured by the system control unit. The SCU also holds the core's
enable and reset controls. Require the SCU reference because the
processor has no separate register block for those operations.

An enabled processor needs a dedicated DDR reservation and uses the
SWVIC controller for queue notifications. Describe the transport through
mailbox references so the SSP does not own the shared interrupt block.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..cdef0b55270c
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3. Its reset,
+  enable and DDR window registers reside in the system control unit.
+  The DDR window maps the reserved memory base to device address zero.
+  The software interrupt controller carries notifications in both
+  directions. The DDR window registers do not describe a protection
+  boundary for untrusted firmware.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. Both the
+      base and the size must be multiples of 1 MiB.
+
+  mboxes:
+    items:
+      - description: SWVIC doorbell for queue 0.
+      - description: SWVIC doorbell for queue 1.
+
+  mbox-names:
+    items:
+      - const: vq0
+      - const: vq1
+
+  firmware-name:
+    maxItems: 1
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+required:
+  - compatible
+  - aspeed,scu
+
+if:
+  properties:
+    status:
+      not:
+        const: disabled
+then:
+  required:
+    - memory-region
+    - mboxes
+    - mbox-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    reserved-memory {
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+
+        ssp_memory: ssp-memory@99000000 {
+            reg = <0x99000000 0x02000000>;
+            no-map;
+        };
+    };
+
+    syscon: syscon@1e6e2000 {
+        compatible = "aspeed,ast2600-scu", "syscon", "simple-mfd";
+        reg = <0x1e6e2000 0x1000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges = <0x0 0x1e6e2000 0x1000>;
+    };
+
+    swvic: mailbox@1e6c0000 {
+        compatible = "aspeed,ast2600-swvic";
+        reg = <0x1e6c0000 0x80>;
+        interrupts = <GIC_SPI 182 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 183 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 185 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 187 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 188 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 189 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 190 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 191 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 192 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 193 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 194 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>;
+        #mbox-cells = <1>;
+    };
+
+    remoteproc {
+        compatible = "aspeed,ast2600-ssp";
+        memory-region = <&ssp_memory>;
+        mboxes = <&swvic 0>, <&swvic 1>;
+        mbox-names = "vq0", "vq1";
+        aspeed,scu = <&syscon>;
+    };
-- 
2.47.3


