Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077A1606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 17:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bMwzjZeF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdDKqsS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=; b=bMwzjZeFi1SlQD5fAZOCYkj0Td
	KMZjOm06LiTenvf2YmuUIz2hqTwSCatZVVSNpB2VPCTA3MxCBGX3qJjfAUNqLsYvqAlqBgUS//MAF
	Chfh16OSg7KobDm7jXDXq1TjAO+vvnN1TFizmoB7eeASoYF/4ipNlrCWPwXWohMlZvJknC3THW/yq
	l5zV/omuGyFGbCJRhTvOb5MoD/MfoEPha+iWDGmLNkK0DtOYNUDa63/KM0rUFDdMhXBHfdkJ1jZ09
	WngbzJXC+7pLLbV0w6y9wZbwk3h+a9rSDd39mkBac2vxZda3tREH1Fh+12lOOU/rMaIv5a/gxzrbT
	OuvdYknQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBz-00000003sJQ-48Me;
	Sun, 06 Dec 2026 17:38:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaGBu-00000003sEq-0Kth;
	Sun, 06 Dec 2026 17:38:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 83B5B60F09;
	Sun,  6 Dec 2026 17:38:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796578704;
	b=1cw+QXLdyUsfz5Dg1LlQRvLLHRbHgkKhsAXqPley+eqMs5TGtEOnGV/Gj6Shfbg5bZOI
	 hO4UKMcMZ7tGuOjqQQCWR7Wss6T52+plytIOEUi8mw7N7ilYpL1FF3clfMUABPhi3eSWW
	 b/Z1rQXKKQkENn5XEchxiub15N499JGwR++HzlIRUcmjpWokBgF3XcDeT4L/AtmFqZ5sK
	 /kvRt3zBQK3f7feof4KS8CdPomk4JeJVkjbsk5uKVnCbXtxU4BeEpgSr3REvqpqZNy5dj
	 LjvQ+9wnt40RI8itaofz9FSY9JIdZIF/6s7CEE/4aBdvASWRmiK9ARnU0Ywj2xJu3CA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796578704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=;
	b=hRQkUTcHclFj1WefNB2xAIQB5inIEMp39TQxF1pIsCxjVJcas3QblCURVA02GK8ch0dA
	 2k2zywO80FLfziSpcNYBvZUl/x9v61/ezLCU55P6S1Awwqc3RHWkxhgsX5vygAVhgmbz+
	 GSDjtOHBeitWAIpa6HTIQuYSeNRQuYAl0VTRI3QnPH64z/vZPjLvS8VPNBP5pUxrBIBYd
	 C60lq7rqGvYl3gcMLnzcP208JCGhljsMz9MtNnIgdqS2t1AK37hpdJu2aqTmxWA5Qv9AZ
	 hOOs8A697vYVDSinLO8X2JSoY4WRoE3910lDGttb7NG4CFBdlRzy9SGOO1pBRMmmDSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 438AB1F00A17;
	Sun,  6 Dec 2026 17:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796578704;
	bh=musg8aSf9m04LTsngSXW27HNGHLsvKykCaZ/41PhULs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VdDKqsS2T9OgZ8p4w9wx9fS9F21cB1SoWgDFxTS5yqdMRjg9msG+BZR4kU6Qttngh
	 8tgrm12SJfnTUFQjlJcbz+U/xyNC9kDMVUjCHdvZk0gBENLaCqFNx6IdSP+Fkbn++S
	 ZXuoqRjpGaOZMp24LzrlEx1gukg0qvFzmW6EE4cBKwOThxVP/W+FCySCB8CAHj9gIO
	 OafF36bmBzgh82YjXf3dzt4V5EXdzVf2DkKmFguOV4Y7PgOgjeZsXPuRZmS4louisY
	 DYP2JzeGOr7ciVqL7iRtuWsyiVbBnjWXJgLGFQr+d1q6R9u5DccCGjM9+ymGUpcL7W
	 PwqtazyEfMAHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C060F50834;
	Sun,  6 Dec 2026 17:38:22 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Sun, 06 Dec 2026 18:38:06 +0100
Subject: [PATCH 4/4] arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe
 endpoint overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-rk3588-mixtile-blade3-v1-4-49e5e73f3968@pardini.net>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
In-Reply-To: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4434;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=ZseBKSRDS/ij38M0wZmHouACJ96WCl/NAPrTFuQV9Fo=;
 b=owEBbQGS/pANAwAKATteP+Oex+3pAcsmYgBrFZ2MQ0zFxNKeTlcja4YihgpZJJLuBYWGNE1iZ
 bhPMTjoQ36JATMEAAEKAB0WIQSsGCMM9q/qytxIiJM7Xj/jnsft6QUCaxWdjAAKCRA7Xj/jnsft
 6TJhCACkEjwxvEmcMyzCeMvAsQrJ1t4UA3CIVKMavB6uKg+UE5MslkHi8ZtNmj3nfk+2HZtGKQ+
 +RKRUvzw2oy1Fv2KauX9f39tUYTNlYHeJLNLImapc6RP+gS9h+vqYmf8pZQqGaXTuUCg3a6NVIb
 PY7wOXi8BuwUZbupXSnF3ySpB+FGScRRoOMqbbeycG6++Qowwgu3GC+QHo61GI2tfqeiMLbje2p
 SQioG50gdKIwI/oXyn0F5KNUlL+AOFwrrteM8CAXOk9yAiKVc20yCL5fnRuys4aFwpzoBqr4F2k
 3vShc1OewY7uOX/exJMsTIb1RiH4DaT09E98hUs9VUvLdTXL
X-Developer-Key: i=ricardo@pardini.net; a=openpgp;
 fpr=AC18230CF6AFEACADC4888933B5E3FE39EC7EDE9
X-Endpoint-Received: by B4 Relay for ricardo@pardini.net/default with
 auth_id=588
X-Original-From: Ricardo Pardini <ricardo@pardini.net>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: ricardo@pardini.net
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ricardo Pardini <ricardo@pardini.net>

The Blade 3 U.2 connector carries the RK3588 PCIe 3.0 x4 lanes. The
Mixtile U.2 breakout board splits them into two x2 ports on SFF-8643
connectors: J2 (PHY lanes 0/1) and J3 (lanes 2/3). With a cable from
one board's J2 to another board's J3, two Blade 3 can be linked.

Add an overlay for that setup, loaded on both boards: the PCIe3_4L
Dual Mode controller, the only one with endpoint mode, runs as a x2
endpoint on J2, and the PCIe3_2L controller as a x2 root complex on
J3. The board whose J2 holds the cable is the endpoint. PERST# for J3
is on GPIO4_B4, CLKREQ# on the U.2 connector, which the breakout board
uses as PORT1_RESET.

As in the ROCK 5B endpoint overlay, each board uses its own reference
clock (SRNS) and the PCIe SMMU is disabled.

Mixtile's U.2 documentation labels the two ports the other way round;
the board (pages 12 and 18) and breakout schematics agree with this
overlay.

Tested Gen3 x2 with pci-epf-test between two Blade 3.

Link: https://damwold5pt25n.cloudfront.net/blade3/file/Schematic_Blade_3_v1.2.0.pdf
Link: https://downloads.mixtile.com/blade3/file/BLADE3_U2_Breakout_Board_Schematic_V110.pdf
Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
---
 arch/arm64/boot/dts/rockchip/Makefile              |  5 ++
 .../rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso | 56 ++++++++++++++++++++++
 2 files changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index a9ba38d8ff42..82e1e689d2a8 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -207,6 +207,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-lubancat-5io.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3-u2-pcie-ep.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mnt-reform2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6-lts.dtb
@@ -345,6 +346,10 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
 rk3588-jaguar-pre-ict-tester-dtbs := rk3588-jaguar.dtb \
 	rk3588-jaguar-pre-ict-tester.dtbo
 
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3-u2-pcie-ep.dtb
+rk3588-mixtile-blade3-u2-pcie-ep-dtbs := rk3588-mixtile-blade3.dtb \
+	rk3588-mixtile-blade3-u2-pcie-ep.dtbo
+
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
 rk3588-rock-5b-pcie-ep-dtbs := rk3588-rock-5b.dtb \
 	rk3588-rock-5b-pcie-ep.dtbo
diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso
new file mode 100644
index 000000000000..54c6e0fb40fe
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3588-mixtile-blade3-u2-pcie-ep.dtso
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Mixtile Blade 3: split the U.2 PCIe 3.0 x4 into two x2 links for a
+ * board-to-board link through two U.2 breakout boards and an SFF-8643
+ * cable (one board's Port A to the other board's Port B).
+ *
+ * - breakout J2 (PHY lanes 0/1, PCIe3_4L Dual Mode controller): endpoint
+ * - breakout J3 (PHY lanes 2/3, PCIe3_2L controller): root complex,
+ *   PERST# on GPIO4_B4 (CLKREQ# on the U.2 connector, the breakout's
+ *   PORT1_RESET)
+ *
+ * Load it on both boards: the board whose J2 holds the cable is the
+ * endpoint. Each board uses its own reference clock (SRNS).
+ * This takes the U.2 connector away from NVMe and the Cluster Box.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/pinctrl/rockchip.h>
+
+&mmu600_pcie {
+	status = "disabled";
+};
+
+&pcie30phy {
+	data-lanes = <1 1 2 2>;
+	rockchip,rx-common-refclk-mode = <0 0 0 0>;
+};
+
+&pcie3x2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pcie30x2_rst>;
+	reset-gpios = <&gpio4 RK_PB4 GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply = <&vcc3v3_pcie_refclk>;
+	status = "okay";
+};
+
+&pcie3x4 {
+	status = "disabled";
+};
+
+&pcie3x4_ep {
+	num-lanes = <2>;
+	vpcie3v3-supply = <&vcc3v3_pcie_refclk>;
+	status = "okay";
+};
+
+&pinctrl {
+	pcie {
+		pcie30x2_rst: pcie30x2-rst {
+			rockchip,pins = <4 RK_PB4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+};

-- 
2.47.3



