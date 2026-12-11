Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07B560A2613
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MnUk70Vq;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=XyfmesQM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5Dq8Y+NtojVV/SeIJM/lDi9jE4YTvUNITYESeoxBzB8=; b=MnUk70VqhOa/d6
	XqzZAH6+esAGM2KkJ3deATf/4TCqc0u+YM8fvhamDp6bj1z4DJPFAUWjNw8jtxzG7kVoefSic+8/I
	fDktqTDH8U9pdgSkCZC7SIHjQVKLmWESfRLgRGmPLviLVOe4KshKI53OaxtRUE5vCWUQtv0knNr9E
	j5JzZk7ub1ge/Pk7SYh1ZHx4wJG+OuMJa6UqwJxwApImeCPibGjrmcVcCZyRuXZRnp1jPx80ow0nv
	uccXSNnkGATNc7qFoOtGpPNZF7AxbVrReL4F8/NEVx6FxsLLVuUqUs8SIWC2XZnCnnXMrECq29jlU
	p3mpxy/60xXHf+XkVsdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ms-00000001STa-33DD;
	Fri, 11 Dec 2026 17:25:14 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mn-00000001SP7-39YD
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:11 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 94251234CE;
	Fri, 11 Dec 2026 18:25:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009908;
	bh=5Dq8Y+NtojVV/SeIJM/lDi9jE4YTvUNITYESeoxBzB8=; h=From:To:Subject;
	b=XyfmesQM0+vHKqOWzMadaTmVsUeU4stuQBK00wImnv9rpKN6wq9ZsMllp3x/p1Ng+
	 RrPFNOaAyhWGIrEKhZzNZ3pDdVPEHKvz0xSMBsutwzeXvC7qHn9kk83uY5W9fUkKjx
	 F/VTbndrcuOgb/WVmsMfk80NF5ihAENUC/IkkZqygAx0Q7UYi2pyaTegGAl0NuhSkC
	 lVMRoMewk7Qjc6PqDjy5x7nLYjhBbiWYcmW1EhjZTs2jwqKugvKCwQld23RLkOCAdM
	 S6oIgEMlGxjSNzwVB/WRLgPT0dpaX5M6FVkUtxTi8VbtudCbMhevZkuGt1SEMTFqzC
	 QNH5g069KvoSw==
From: Francesco Dolcini <francesco@dolcini.it>
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 6/6] arm64: dts: imx8mm/imx8mp/imx95-verdin-ivy: Drop unused mux.h include
Date: Fri, 11 Dec 2026 18:24:54 +0100
Message-ID: <20261211172456.218207-7-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092510_548524_321061C7 
X-CRM114-Status: UNSURE (   8.07  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

None of the Ivy carrier files uses the MUX_IDLE_* constants from
dt-bindings/mux/mux.h.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi | 1 -
 arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi | 1 -
 arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi  | 1 -
 3 files changed, 3 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
index b64751aa31d5..aa637065ed3f 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 
 / {
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
index bf021e85cfc9..4fb3bdb76c08 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
index ff31f7c48cfb..8793dae41eda 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin-ivy.dtsi
@@ -8,7 +8,6 @@
  * https://www.toradex.com/products/carrier-board/ivy-carrier-board
  */
 
-#include <dt-bindings/mux/mux.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/net/ti-dp83867.h>
 
-- 
2.47.3


