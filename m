Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A82606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lLsoKlfQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gS6cFtsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d/aXaEFnjNyXfTMCHWR9xCWxsIPBWhFGSm1HF6N/EOA=; b=lLsoKlfQtykhCQxkRnJNWFmnlc
	FSPu5/g60Fw13B4bx6fyDJrn4G7GaWutQrknHI32mkQpE+XYO8ag+3IuvuoO0Uu9y7GCmn5xdrqiv
	ZzEUK6/HguU66e61/nKqLh/k7lbaTzryOjNkt8dEkK6c5zlaHy2NVc2cR5VxpGDSeXUmXKnDdDCg2
	fLvEFY5RiwDmcWhcizAzGqoayrDHN12j8I1Jrn2+avXbJqzYr8SYyUP01qB/f9qlFVtW+hKfXqGUi
	xXhk9Ms+AjRFsYLkYK847cy6rB/ToMWe1ZzsHcCSnRrrboqCGRd+D14GiUCJDu9/d11yrtg4kl2bz
	pzlqoyhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ7-00000009UUE-2n30;
	Tue, 08 Dec 2026 15:47:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxQ5-00000009UQk-05Wz;
	Tue, 08 Dec 2026 15:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C397844EDB;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744876;
	b=nSXCf3Wxf7yLm4NG9t+nfVH/mZiRSDQq8mJokWhkftzwGlzgcrqHXAJ9Xi4QU85i7NaX
	 D4V4se3shvk8QGx1MRKy6oCppslN16lxPI5JqN6DW0mRFa8T/p1P9lAhyPhR///KF31iY
	 5GpQxyks9yl+kqFftxdpLXOb5+ioTNbz+ZMb52BG2dkf9V4f5+zWNdZoBgbArDTWI3Es2
	 ixYMNg9w23QeCgbhoO/fzQ6yWJPZH9OZx9KsQSi1J6ulwI5cOne7K0MURGg2bfQcFkvVz
	 oOsgOCFbfCvb8vo6ynWeBWFTsL9XMJIJ718hdlIzhqLbgeP8W2ZdxjgkWsRYavVRb0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/aXaEFnjNyXfTMCHWR9xCWxsIPBWhFGSm1HF6N/EOA=;
	b=bop2O8EllCrHTkLztkI3HcbvujR/T8cXKYeNXMNPvjxR2PAWKrMlNCCOXixHKN9dyvJb
	 xFlVL/LtqvthAKHVFMGHw1Sya8S9+0YIbbng2Q4h1MidHD81RrwtY9I2Ov/PPYSkYSzmM
	 xwo72jPqHXl6txNEfgRlkKNBUT62ycWTW1iORAVQYXtZIAULIAa0g4ItkkEdW/SxzaDuk
	 Ndagznu70KcGLS5EMB0bd/47+7ttIoGAaZlEZBKcsLrdZ0VToKDaqFThbpPOPO8xvk1Se
	 f6RsRgjOrN59+Z9bTHrbwkewIqGjdzSU7kFVPnbZXjiD3gMT58BY4zE/hAmbT+wxbbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B71D1F00A10;
	Tue,  8 Dec 2026 15:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744876;
	bh=d/aXaEFnjNyXfTMCHWR9xCWxsIPBWhFGSm1HF6N/EOA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gS6cFtsXGO1Hu35yFHghqP1hfCfcEKV7SzHEzCcYBVZlgOqOUPokkLXpDP8oZKMTR
	 /vUy9KIMsvtJb49GbSHzWWsfpkuIDTAvdHbH9COrCy2o+RC7I+0T32BqMnwmEOgJ8I
	 RswhVyPMktcRUmxn2hXtZfhTWWl9MdLFga86e253sfLtI7QWgIb4va+Di9wcrFi9oN
	 I+GuZIjoy5E9rs18XNW+r0x4a8VbJ+XYvpZRBmHvr00uh0M0UkFVbbdQlS7qFrgPk0
	 inAmpeyEHUpmwoXHoj2JBbi0Ag2puxHLQEugB9H6HTd1zNSzqKGQRM233EPZFj1K25
	 kJAdUD+NPdCtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C064513F5;
	Tue,  8 Dec 2026 15:47:55 +0000 (UTC)
From: Ricardo Pardini via B4 Relay <devnull+ricardo.pardini.net@kernel.org>
Date: Tue, 08 Dec 2026 16:47:53 +0100
Subject: [PATCH v2 4/4] arm64: dts: rockchip: Add Mixtile Blade 3 U.2 PCIe
 endpoint overlay
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-rk3588-mixtile-blade3-v2-4-be24817106e1@pardini.net>
References: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
In-Reply-To: <20261208-rk3588-mixtile-blade3-v2-0-be24817106e1@pardini.net>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Ricardo Pardini <ricardo@pardini.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4434;
 i=ricardo@pardini.net; h=from:subject:message-id;
 bh=WkUKRxmeIl6rOq2PO48mGWmf6PyJOR7hWWKBaCKyLZk=;
 b=kA0DAAoBO14/457H7ekByyZiAGsYJqmhouFSCn0SS48bbG39ZLI3tk2T8KevM0KMP+cat5tPA
 okBMwQAAQoAHRYhBKwYIwz2r+rK3EiIkzteP+Oex+3pBQJrGCapAAoJEDteP+Oex+3pzMIIAJUE
 GC6p4FzM2TeZ4Oslpz3nAhzKy1mZ5gk0/mJG+CjEwzDyp2PoxCwIxGXo+u9UdQubW8MCGwy6DXZ
 ZD9QVRr/hyiWIctbB0hZerEPwDKvlCZ25SBSGCIj2KjdEwysWJPEELAQwfGb6f9khKtm2x79I1V
 LYoPEk1/gsZaKxLvt+DATgVXJEHwnJjkOsY7N3XUb2jIkyHX1Hmoy0dfgrY52FbH+K7q49bstVo
 soo83pQhrG+6qJ1/RkEYiEY9xI4ASIzuO2LUGH739enJXeQYpcNcpFsp1pa+aPQ2I7hiGGNzEAv
 Mnhrw/juxdQgbwsoSjgKJEFLQQNhgFr34vGrpE0=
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 7e3d2a3de0ca..8736c0f50857 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -212,6 +212,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-lubancat-5io.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mixtile-blade3-u2-pcie-ep.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mnt-reform2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6-lts.dtb
@@ -356,6 +357,10 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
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



