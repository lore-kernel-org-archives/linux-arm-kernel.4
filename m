Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08B1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfuoFs1s;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=0U1H9bjR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EGDXwiyIlIBgOBy+n+To9MS4SLw83pg4zSkuIhFUQZ0=; b=jfuoFs1svt2cVQQS5X2QTvfqG+
	VhSZVfMzLuYoLnaP/gXMsH+uZwb5KRAxwEd8UOW2gX0Fvl13rnbo6xbEJAA3SybTlct2+F2VS2giA
	a2ow3rBE2wffqW8bkS9mKfvPIXOzFN9uCehfebVwNOQcY2RG0cY9VFSX8I9F+7bJ2HA0wETUzZtBp
	LJGHIQdJYlQoPBSTWoGQXepALvpy9PxEgi9YjWREt+ULpcHl+soE3tTZhZusWec++X2n21TyB7x1O
	E/TRRfKI19269EQOE/hIDVloZKcMLFO1EysP+MhRD964MX+cPpIMsATGrvaNYU07KmuhIQLaio58G
	1RQlpjpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0MW-00000000lmE-36hX;
	Fri, 11 Dec 2026 13:08:36 +0000
Received: from xs1.mindbit.ro ([80.86.107.70] helo=mail.mindbit.ro)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0MU-00000000llr-0U1t
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:08:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796994507;
	bh=JxLmIPCsZTadHP9Y+T1mlL6w+bpNkvVah0XrDu3X+HE=;
	h=From:Date:Subject:To:Cc:From;
	b=0U1H9bjRNXZ/HVNEiSMLTAVbti/QR3i1SKFRKKg6QK1vrkVTEykkXifQrM2cX4mH1
	 kWSxtLDNnhfwzKrMoxKS3mKJe5h+ncihak1G5lpGum+ixX9LfmzvULmaOrV4B9+ybE
	 dHryf6ynn0ZsoemnbZdDiLS39vX+ytYQ9rA4kUaZtrfNNNJ9vhZ9VMf42YksmX4u0o
	 m3f9nd4ZsXkoHjOF8ZqL0nhGzWaQUTDf+MU2iGjIUWNEZv7sQFktJYXL+51uSr1klZ
	 rAJXKGhgNcKx6djImh8s1b5D+oKggkJZ6wVqun7j/OZel81jgoKk3Rb8PVukgF09hS
	 b/HXg7dqaakgg==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 6381D1C01E4;
	Fri, 11 Dec 2026 15:08:26 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Date: Fri, 11 Dec 2026 08:08:11 -0500
Subject: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
X-B4-Tracking: v=1; b=H4sIALr1G2sC/x3MPQqAMAxA4atIZgOmg3+r4AFcxUHbVIOopQUpi
 He3OH7Dew8E9sIB2uwBz7cEuc4EyjPQ23yujGKSQRWqJEWEcsT6cMj3jk4L4+rkwrLiZSHbKNN
 YSKnzbCX+2xGGvoPpfT8hiK2iawAAAA==
X-Change-ID: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050834_353316_F34F956C 
X-CRM114-Status: GOOD (  16.27  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
property") added a root port node, including the "reset-gpios" node,
which is now present in both the pcie0 node and its nested root port
node.

With more recent changes to the GPIO core, the pcie0 initialization
fails. Because the same GPIO pin is referenced by two different nodes,
the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
which fails with -517. The error is propagated through the return path
of the whole initialization stack, making the pcie0 initialization fail
too. For the record, this is the (failing) call stack:
  gpiod_find_and_request
  devm_fwnode_gpiod_get_index
  devm_fwnode_gpiod_get
  pci_host_common_parse_perst
  pci_host_common_parse_port
  pci_host_common_parse_ports
  imx_pcie_host_init
  dw_pcie_host_init
  imx_pcie_probe

Remove the legacy "reset-gpios" node immediately under the pcie0 node.
This breaks compatibility with older kernels.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
I'm sending this as a RFC because I'm not convinced it's the right way
to fix the issue. Clearly the "reset-gpio" was kept in its original
place to preserve compatibility with older kernels, which is now broken
by the fix. But I don't have a better idea.

One thing that comes to mind is that perhaps the GPIO core should not
set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
one is a descendant of the other. But that sounds more like a hack and
it can easily create confusion and/or problems when that scenario is
intentional and the GPIO pin really is used by both nodes.
---
 arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e4985e187d7a2406f5fa 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
@@ -819,8 +819,6 @@ &pcie_phy {
 &pcie0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_pcie0>;
-	/* This property is deprecated, use reset-gpios from the Root Port node. */
-	reset-gpio = <&gpio2 7 GPIO_ACTIVE_LOW>;
 	/* This property is deprecated, use power supply from the Root Port node. */
 	vpcie-supply = <&reg_pcie0>;
 	vpcie3v3aux-supply = <&reg_pcie0>;

---
base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f

Best regards,
-- 
Radu Rendec <radu@rendec.net>


