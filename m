Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BBA606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Roz1blzU;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=TqYcDA2c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=; b=Roz1blzUIYgizCvq/4BBb082BI
	GimmsdcIUNhXAg8KGyZug/6PRJ1ChSfyuGmG2nT6+lzTzBxjJHfPUoSnHFhb2G1VhGoZURvZ7GcrN
	oizf37uy4n0Ul5vlTwYPsF6vk75Xbooyh8xfNv+8nKpVXLepvE3FyA+DaeTkkWcYMnw+aRCqP+4XO
	rfMpNelO/ltf/oPxnyL2lgJNc1xKm4/69RxMV5i/9BjYOkV0/k32aJ6pJgs3PhcNX8leOtp4Pfv2G
	wlc3hKjrpDTZpkaCU63mQN1TExZPpU9kFoxAiFtE1KTdZqDL3GSQ1BNe6mtuKuVlqXqeGEQJJwMLE
	FQVIP0kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJng-0000000D0H4-0A8U;
	Wed, 23 Dec 2026 10:42:28 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnB-0000000D06K-1XyF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:42:01 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id 18AD220980;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022509;
	bh=zKKe9kfqycUr8GJPgBbCsTjhhTe+UOuCbTr0dcf87gs=; h=From:To:Subject;
	b=TqYcDA2cjmjkuyiVT1r6qEfG/focyf+ooZop6Vc7GTqasfHTYKkuK71kqFuJ7SZUM
	 2ctWEOvqtWVc7SQt7NSlvtd960/w8atbC2lbR8Iikc/P3WKY5iOs5cm+Ll6tfk7d57
	 7WO0CQ1ze/uTsZb/hTk8sSOFsVcA4YRE+R+abgWo5WMKsVw336YRfocRWdAkmppkWC
	 WJXmZ3iVM4W9FuEiSqTOxvtWr0SYnuFcXQub6YuJNRZqOopoH00C4WD4+ZTrkkzGVA
	 zWHhhoQ6YY7sZQuQIN6yLKCP6yl7eoYV6T9YR523GhH+9iTZhKEQdxXvZCprV1PJ+a
	 Tq2gEYXaIyHWQ==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v1 0/3] arm64: dts: imx8x-colibri: configure pad compensation
Date: Wed, 23 Dec 2026 11:41:36 +0100
Message-ID: <20261223104142.130916-1-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_024158_279658_6256566B 
X-CRM114-Status: UNSURE (   8.95  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

On Colibri iMX8X the ENET0 and the ESAI0/SPDIF0 pads are tri-voltage
I/O supplied with 3.3V. Their compensation control registers (ENETB0,
ENETB1, GPIORHB) reset to 0x14b0, with PSW_OVR = 1 selecting 2.5V
operation, while for 3.3V the i.MX 8QuadXPlus datasheet requires
PSW_OVR = 0 and COMP = 0b000. Linux relies on U-Boot to set them.

Add the missing _PAD macros to the binding header and configure the
registers in the Colibri iMX8X devicetree.

Tested on a Colibri iMX8QXP on Iris carrier board:
- the three registers read 0x14b0 after power-on reset, before U-Boot
  touches any pad;
- with ENETB0/ENETB1 forced back to 0x14b0 from U-Boot, Ethernet links
  up but passes no traffic with the current devicetree, and works
  with this series applied.

Francesco Dolcini (3):
  dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad
    macros
  arm64: dts: imx8x-colibri: configure ENET0 pad compensation
  arm64: dts: imx8x-colibri: configure LCDIF pad compensation

 arch/arm64/boot/dts/freescale/imx8x-colibri.dtsi | 11 ++++++++---
 include/dt-bindings/pinctrl/pads-imx8qxp.h       |  3 +++
 2 files changed, 11 insertions(+), 3 deletions(-)

-- 
2.47.3


