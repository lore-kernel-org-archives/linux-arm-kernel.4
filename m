Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499F0606A695
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HD3H0vnk;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=bfACoOCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=; b=HD3H0vnkV+nnTr
	tF+nTF3wZkFIIrqDVIk7nPCQWXZkzCuphfzTDaF/s6Xk6bDKNiauDblkhMeheGReCWr3k/vOszppb
	HCDBccT+H0WFUTNBDgxiH2LocRsep/M/OZIpPJ9BPYMcqmdXF4r/IpkDntbN/K+IK9UufY7/6Z0sB
	WU7bkwgnB8E8gHMDLnMzyfT6I8Y1F/bhwVnBV3Qpt2Cr54XEYwWNyLfyMXZEeV+9Qw5GaoPyOtlw6
	NUX0mrkbrOaUdyNN87IHN+gA9i+41F297v2kalNKa6jravM5npeVjXm/d4w+zfwVcpln5JJjOmxKQ
	bTVBepiruGtat6RzbH+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ms-00000001SS2-0qW0;
	Fri, 11 Dec 2026 17:25:14 +0000
Received: from mail11.truemail.it ([2001:4b7e:0:8::81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4Ml-00000001SNg-38A0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:25:09 +0000
Received: from francesco-nb.. (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 8D495234C9;
	Fri, 11 Dec 2026 18:25:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797009906;
	bh=piQNNXC5ZbSTH1D+XmsrI3EoYZ3Z/PqPgT3QJxRf3l0=; h=From:To:Subject;
	b=bfACoOCR7CDxhPdT+iETnofZAvWJT0J8E4PH+3xWwTPH252sgtTlkPIJKJ69MzN5+
	 nqMQpHjFma8nHZbI29s4UTP7+w2+9QTtxB7xq1VICXZSHrAiuv7Y8LNPY9erznU4eN
	 aTinJaV0DxqLP4uyLsx1KmfeYgwkojCQ37Lkn3kLGLS3N/D7Xm8RXQ9vyccegSGzeV
	 46UcHooQwa6kMcA41NloxU2KNMnjP8XkuS1FnjbrcezIbYNOZGnhhcVzzBtRr3v5Ty
	 BrZTNQ0prL1PPl2Eept7TBh/cuAXNc03K62eQjR5cd0ucU3ITDmr5H2S7HAY1bemY4
	 YaV+LPA9j5bAw==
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
Subject: [PATCH v1 3/6] arm64: dts: imx95-verdin: Use lowercase hex in CMA alloc-ranges
Date: Fri, 11 Dec 2026 18:24:51 +0100
Message-ID: <20261211172456.218207-4-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211172456.218207-1-francesco@dolcini.it>
References: <20261211172456.218207-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092507_967590_DF643231 
X-CRM114-Status: UNSURE (   9.65  )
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

The devicetree coding style requires lowercase hex values.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 arch/arm64/boot/dts/freescale/imx95-verdin.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
index 26ffb372dbcf..dfa0fbc6f0bd 100644
--- a/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx95-verdin.dtsi
@@ -156,7 +156,7 @@ linux_cma: linux,cma {
 			compatible = "shared-dma-pool";
 			reusable;
 			size = <0 0x3c000000>;
-			alloc-ranges = <0 0x80000000 0 0x7F000000>;
+			alloc-ranges = <0 0x80000000 0 0x7f000000>;
 			linux,cma-default;
 		};
 
-- 
2.47.3


