Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE7A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tOipFWVj;
	dkim=temperror header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=MoEyIP header.b=TXGz/bI/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mWucQTu1TaBmJMfiM3lszjkz2QiHt7bmlJiqMOG/ycE=; b=tOipFWVjvf7S2I
	FX/i+E3Ky/fYsJPqGXETLAm2Os+cljqnBJ5PjYH2y6GJxRzy/8tqy2S1sdjLNkBGb5EwMda39DkqX
	kamDnf37QCsU2HelvUuq9le6HfIy78ddhCgnNUBuR9bo1sMA7HejMwQnzRI4+KTrLuDLp7W8fegXK
	JdyG82AUt5YHyGHMl7UmIUrAe0XfV8+NagYtNjPB3jprHV/jIDCru4QM2MEH/BOKG1ivH2yVtRcwm
	93zfPxjh4C0w7Dik7pYXwsGs8Zg9Psp1dlIvUpKxOlUVml8kzcaPpmczgtTxBL5K/IDLZOfwl487S
	fDO/LU/onkawh810Zonw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0rW-00000004XtD-1H3T;
	Mon, 30 Nov 2026 12:52:06 +0000
Received: from esa3.hc555-34.eu.iphmx.com ([207.54.77.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0r4-00000004XlA-04wQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:51:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=mobileye.com; i=@mobileye.com; q=dns/txt; s=MoEyIP;
  t=1796043097; x=1827579097;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=BAc8zF8qWs4khX6bfZ1lpkgoCKvNp2qOYJSfFJ8kldI=;
  b=TXGz/bI/P4FDydLkZGeANHQ4mysk+gHdJI2lZ+c1yEoxEY1RhvjdL0Vb
   pwywNSUpEC9E2WqpW3gdOZg7VTIVUUyGoOVCOBlStpuEbw9CfIfSVsjfW
   JNpqIeu21Xjwyyf2/9gp1BAhxcyM1JfjA+YMKy/57PFAKFgLZBFyWYaAd
   plPrpUDrt20/rJ1L1QHyuaIb5vUfCZQnMOlLH87Z1EfbNJ1zJioT0ZZU7
   9JkN6QMYbrS0eLJqDachqUeMjlEgWs1HTl3V73HCfyzAZmmyAnJCTMquZ
   J/UjsZ1pRT2nfiqCTC0VF8mbLOb/jFIGZHqACAWelwxA7R7fxU4p+5OmL
   Q==;
X-CSE-ConnectionGUID: 0toOlNhlSvatwQeS9uCJSQ==
X-CSE-MsgGUID: NXgWqSI1TL+cGvybIjYuJQ==
X-Amp-Result: SKIPPED(no attachment in message)
X-Amp-File-Uploaded: False
Received: from unknown (HELO ces04_data.me-crop.lan) ([146.255.191.134])
  by esa3.hc555-34.eu.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:51:34 +0200
X-CSE-ConnectionGUID: e0Kh59FsQwC8oZUNTzII4w==
X-CSE-MsgGUID: cebiU33gQQuEbV5d+2x+XA==
Received: from unknown (HELO epgd071.me-corp.lan) ([10.154.54.3])
  by ces04_data.me-crop.lan with SMTP; 30 Nov 2026 15:00:02 +0200
Received: by epgd071.me-corp.lan (sSMTP sendmail emulation); Mon, 30 Nov 2026 14:51:33 +0200
From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Date: Mon, 30 Nov 2026 14:51:10 +0200
Subject: [PATCH 2/6] dt-bindings: perf: Add Arteris FlexNoC interconnect
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
In-Reply-To: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045138_343701_ACE313EE 
X-CRM114-Status: GOOD (  18.04  )
X-Spam-Score: -4.0 (----)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a Device Tree binding for the Arteris FlexNoC interconnect used by
the performance monitoring driver. Each node describes a single service-
network register range where hardware units (including packet probes) are
discovered at runtime.

Document the optional "arteris,counter-bits" property for counter widths
that cannot be read back from hardware, and the optional "label"
property used to name the resulting PMUs.

Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
---
 .../devicetree/bindings/perf/arteris,flexnoc.yaml  | 74 ++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
new file mode 100644
index 000000000000..ed8f68da7062
--- /dev/null
+++ b/Documentation/devicetree/bindings/perf/arteris,flexnoc.yaml
@@ -0,0 +1,74 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/perf/arteris,flexnoc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Arteris FlexNoC interconnect
+
+maintainers:
+  - Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
+
+description:
+  An Arteris FlexNoC interconnect gives run-time access to the registers of
+  its hardware units, such as observation probes, sideband managers and error
+  loggers, through a service network. The units are mapped one after the
+  other in a single register range, in blocks of 128 to 1024 bytes, each
+  starting with the same identification registers. Units are discovered by
+  reading those registers; a SoC usually has several FlexNoC instances, each
+  with its own set of units. Packet probes with statistics counters are
+  exposed as performance monitoring units.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - mobileye,eyeq6h-flexnoc
+          - const: arteris,flexnoc
+      - const: arteris,flexnoc
+
+  reg:
+    maxItems: 1
+    description:
+      The range of unit registers of the interconnect. It must not extend
+      past the last unit; registers in gaps between units answer with a bus
+      error, but the range must be backed by the service network.
+
+  arteris,counter-bits:
+    description:
+      Width in bits of the statistics counters of the packet probes of this
+      interconnect, which is a build option of the NoC that cannot be read
+      back from the hardware.
+    minimum: 8
+    maximum: 32
+    default: 32
+
+  label:
+    description:
+      human-readable name for the interconnect node
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        noc_ncore_ccti: interconnect@d1d00000 {
+            compatible = "mobileye,eyeq6h-flexnoc", "arteris,flexnoc";
+            reg = <0 0xd1d00000 0 0x1000>;
+            label = "flexnoc_ccti";
+        };
+
+        interconnect@48419000 {
+            compatible = "arteris,flexnoc";
+            reg = <0x0 0x48419000 0x0 0x1000>;
+            arteris,counter-bits = <24>;
+        };
+    };

-- 
2.43.0


