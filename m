Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE8A606A6BB
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8dcTBse;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=uNki/5X8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=; b=I8dcTBseEzKqnE
	5NJIL2lX57183sOaztfRkUEtvsdm1I7SwVKbGZHnCxUHbtM0P4I6Km9P3juDYYUgVlgnCDweMrF0Z
	f0o3+rlYsrhlirEKlryhIP8cDR3ng+VHZYH3CjSZydK4YJBg9Y8tM+7UXYV7Acd7rA63kGb9Kd2Go
	B2BGgndthtQkb6Qaq/9XDDQ+yXN1bW09cI2Z4O7MV+8poy5NvgD+RRHcHY41FnCHPFjZ5pZt6Gpu0
	s0PV/1EofrIDnWIqjM/FcFBATia9If0JbOR2Tcnde90t7zfc3Qm6WrP3tJri82O8Exav2ptYVr4xs
	H+/duqSpGMz+4+ivcqAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ms-00000001SSO-1O4G;
	Fri, 11 Dec 2026 17:25:14 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Mm-00000001SNv-3G8C
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:10 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 44A84234CB;
	Fri, 11 Dec 2026 18:25:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=3BaHiikGK9zSen1HcPpVWUvfdSYxkM2vt4FHnwQv/qg=; h=From:To:Subject;
	b=uNki/5X8kjFpQlS8SNLUYmXTTpIL4K3VfrZwyNOm3lJkjesZelrZFT3+zp97f9w/F
	 lCOx/gtlt/C5qGNlBzL3hLBJza9CkLPmoTsdobSY7di49pxSHZjts/JFXZqeF5E2cX
	 KJmU3LtnpvFv2Wv+C3gXOYG7IT2srDB4MA/UV5fuVnfvjGPTT954efOVjxtvs5OhbR
	 XnRPLKpvaTl1YI9L7prpkCFtXo3Yqu4ZxVB3egjQHS28Xa4DAyrBtDGXvWtvttWpiY
	 3LsCtefJszt6rMbA67PQXyUbc7uxV1parERMIaE1XFktF2Aaxe18q0acmAfAlRaM8r
	 O3F4+nABZholQ==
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
Subject: [PATCH v1 4/6] arm64: dts: imx8mm-verdin: Fix CPU core name in UART_4 comment
Date: Fri, 11 Dec 2026 18:24:52 +0100
Message-ID: <20261211172456.218207-5-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092509_003853_6323196D 
X-CRM114-Status: GOOD (  10.37  )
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

The i.MX 8M Mini has Cortex-A53 cores, not Cortex-A35.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
index b4812dbab9f6..0609e3e7f5f5 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mm-verdin.dtsi
@@ -776,7 +776,7 @@ &uart3 {
 
 /*
  * Verdin UART_4
- * Resource allocated to M4 by default, must not be accessed from Cortex-A35 or you get an OOPS
+ * Resource allocated to M4 by default, must not be accessed from Cortex-A53 or you get an OOPS
  */
 uart_mcu: &uart4 {
 	pinctrl-names = "default";
-- 
2.47.3


