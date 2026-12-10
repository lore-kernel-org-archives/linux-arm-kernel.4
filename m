Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169BE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1kQ+CS5h;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=N+5cpg5+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J6pRE5EpQH7oobdtvMW4rc2sdt2hBTyknnk3gzCOWaw=; b=1kQ+CS5hj0IsGn
	V+PLqkEcn/MVoORmHw4LwJk3/mOf1jmlltzPxRLrY+oM6u4DCP3Nr3dKwIRsZ8r71AsqwwzH7JSC/
	3Sdu7BF/JzUgkuy/lEzDsusVPZuXSRCfGsoN34kBNqS/BRSQ3TS0OqW2N+MHJujYCp6ZXvY4BRc6C
	VpARcqox4B1GXitkEsjo16VO71gcfG9SF5y5Dbx9L/aRitp2AzCUq5VfMYYbWG6Ynd46rOoVfgCMI
	bd/CSnLlIgoQyGqYbysg5/o7Be4Z2y8sk3+sPG8JoyagOYn3R6V2EOx/MVxJxlplzbG5JdTx7Pep3
	kRlawh+pW84mnuTYmsqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZV2-0000000E8Fi-0vDq;
	Thu, 10 Dec 2026 08:27:36 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZUy-0000000E8Ep-3LZl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:27:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=J6pRE5EpQH7oobdtvMW4rc2sdt2hBTyknnk3gzCOWaw=; b=N+5cpg5+UEeRQ7aQgyqBgjuHGK
	Ptr30TDUTTo2BQecsbvtfYgikpSCLSSGZghhOgL1dz4WSXln1NU3iXRhuwxP3pNV6Y3XxMq3XDMlZ
	GKnfFqSPxhBa3oH6NLRWhUge9ujQVtJxYXD31Ei+F1S+VdUFbbG2F1aS0heffpaoTW4+Z2Zqyow6N
	yUc+wWiAg4TYuN3zVaQrOYhLutVVdyAhsSh43UMGSybl2SSFi4w3sDM5X/M1fweOUjN1x3Xi5fGoV
	VUv79PeHJzC3iSBnZjmYLmb1FenQm9RoeItKGDufWv66D7M2Oh39qA/4a1U6+iM/AhgPLkxmeAh95
	7xNZUFag==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZUr-000OsO-1L;
	Thu, 10 Dec 2026 08:27:26 +0000
From: Emfox Zhou <emfox@debian.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
Date: Thu, 10 Dec 2026 16:27:09 +0800
Message-ID: <20261210082710.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210082710.7-1-emfox@debian.org>
References: <20261210082710.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_002732_846054_A61EFD09 
X-CRM114-Status: GOOD (  14.36  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eMMC PLL on the MStar M7642 (MediaTek MT9652) has no continuous
frequency control: it is programmed from a table of sixteen enumerated
settings, each an integer part, a 16-bit fractional part and a post
divider.

The gate is not part of the PLL block but lives in CLKGEN0, hence the two
register ranges.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../bindings/clock/mstar,m7642-emmc-pll.yaml  | 71 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml

diff --git a/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
new file mode 100644
index 000000000000..03da95b40ba7
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/mstar,m7642-emmc-pll.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MStar M7642 eMMC PLL
+
+maintainers:
+  - Emfox Zhou <emfox@debian.org>
+
+description: |
+  The eMMC PLL on the MStar M7642 (sold by MediaTek as the MT9652).
+
+  The block has no continuous frequency control: it is programmed from a
+  table of enumerated settings, each an integer part, a 16-bit fractional
+  part and a post divider.  Only the rates present in that table are
+  accepted by the driver.
+
+properties:
+  compatible:
+    const: mstar,m7642-emmc-pll
+
+  reg:
+    items:
+      - description: eMMC PLL programming registers
+      - description: clock gate for the eMMC PLL in CLKGEN0
+
+  reg-names:
+    items:
+      - const: pll
+      - const: gate
+
+  clocks:
+    items:
+      - description: reference oscillator the PLL multiplies
+
+  clock-names:
+    items:
+      - const: ref
+
+  "#clock-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - "#clock-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    xtal: oscillator {
+        compatible = "fixed-clock";
+        #clock-cells = <0>;
+        clock-frequency = <12000000>;
+    };
+
+    emmc-pll@1f247e00 {
+        compatible = "mstar,m7642-emmc-pll";
+        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
+        reg-names = "pll", "gate";
+        clocks = <&xtal>;
+        clock-names = "ref";
+        #clock-cells = <0>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..4cc274b02d8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3328,6 +3328,7 @@ S:	Maintained
 W:	http://linux-chenxing.org/
 T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
+F:	Documentation/devicetree/bindings/clock/mstar,m7642-emmc-pll.yaml
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
 F:	arch/arm/boot/dts/sigmastar/

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

