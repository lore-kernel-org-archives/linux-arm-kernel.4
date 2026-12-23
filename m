Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261EA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UaRqVW7A;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=zv2h9fxE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=; b=UaRqVW7AZoICr7
	yVr3Djbd/idnJBQjxHwtV69c6vMYZcaHeLmV0sujMCbi12tYCFPW05HRfNd5bCULehT7dvRzaPG1B
	MMAcBrBvIbLC10cebZlSUmajWfTACOzc6jlXyf4MAG/L2DM5YafyMpzj/EQHw60dlKZRuZ94ZijVS
	Uo9IE29Urzn9RfRr1t0fQxJ6o0m3JV+MoS8UCYPQo4F6+oG8XNUm1aqij0q8jaySpusOVxilobsWM
	rgP18YdKs7ZikhCcJDGVs2thAOsteMlWoCn8luivDNZ5m2a/PzaA4wHJENprtMAM3csrgwBdnHTK3
	mRSN89+DcdMROjblcg3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnF-0000000D09S-1yc6;
	Wed, 23 Dec 2026 10:42:01 +0000
Received: from mail11.truemail.it ([217.194.8.81])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJnB-0000000D06T-1U8c
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:41:59 +0000
Received: from francesco-nb.. (xcpe-178-82-167-143.dyn.res.sunrise.net [178.82.167.143])
	by mail11.truemail.it (Postfix) with ESMTPA id D69BB213A8;
	Wed, 23 Dec 2026 11:41:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1798022510;
	bh=KF05g4Q5qP5tPIvryIbwiTKZyrmfOuM7LnRLMUS+9Go=; h=From:To:Subject;
	b=zv2h9fxEQqAtOusMyYwRwXZAYUApfaTBGcRzV87zv7QLuFwWTIq8U1OWYIBE0rvxq
	 sMDWlgXsmaZlLsiJJg3OqrEmHBUVom9w4+S55XkqW3Jjxv/ZwN88X3uHPR55rzNrRA
	 jkuqA75xPrz8rtL9zMcbZEME7uAc3mx1MYYe+h1ZjlH9yJJuwors8vCv3/wqDht1vi
	 A3TZWQc5RuCTs1cJ1ow5iZmZelybUkVN/H68fJEVrnM4LEhh5igwre7UFeJJh0lqGm
	 7f3ISQOmcdjoK5jyQ2+LCS3snA1uPetIlfRJuwRApgCuOB6mcqfzYYZt/ef6fM4V/G
	 u8OHidx63uyxA==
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
Subject: [PATCH v1 1/3] dt-bindings: pinctrl: imx8qxp: add ENET and GPIORHB COMP_CTL pad macros
Date: Wed, 23 Dec 2026 11:41:37 +0100
Message-ID: <20261223104142.130916-2-francesco@dolcini.it>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223104142.130916-1-francesco@dolcini.it>
References: <20261223104142.130916-1-francesco@dolcini.it>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_024158_262712_95591702 
X-CRM114-Status: UNSURE (   8.59  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Francesco Dolcini <francesco.dolcini@toradex.com>

Add _PAD macros for the ENETB0, ENETB1 and GPIORHB compensation control
pads, as pads-imx8qm.h does for its ENET ones, so that a devicetree can
configure them by name in fsl,pins.

Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
---
 include/dt-bindings/pinctrl/pads-imx8qxp.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/pinctrl/pads-imx8qxp.h b/include/dt-bindings/pinctrl/pads-imx8qxp.h
index fbfee7ecf844..35474d15f93e 100644
--- a/include/dt-bindings/pinctrl/pads-imx8qxp.h
+++ b/include/dt-bindings/pinctrl/pads-imx8qxp.h
@@ -747,5 +747,8 @@
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_QSPI1A_SS1_B                     IMX8QXP_QSPI0B_SS1_B                  1
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_KPP0_ROW3                        IMX8QXP_QSPI0B_SS1_B                  2
 #define IMX8QXP_QSPI0B_SS1_B_LSIO_GPIO3_IO24                       IMX8QXP_QSPI0B_SS1_B                  4
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB0 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1_PAD              IMX8QXP_COMP_CTL_GPIO_1V8_3V3_ENET_ENETB1 0
+#define IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB_PAD                  IMX8QXP_COMP_CTL_GPIO_1V8_3V3_GPIORHB     0
 
 #endif /* _IMX8QXP_PADS_H */
-- 
2.47.3


