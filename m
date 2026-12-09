Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EA9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cNhg9a8d;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=wbSA1PN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=; b=cNhg9a8dry8ekD
	JcOcxdqLHoHkGFEH8I8i1bE4cAiK7/j2x1n2h37Q2KkE2dyP9jxdpoufm8vL4Dtl7NGJ2yBk8KEJ3
	9u+2dErt3HDzOLY8FJ6Jmu67jmMsgV3khKeVs295zewTrZqH7q+eH73ZIGwYlO8sYFdpvOPGvM/wX
	Co9yiNPhQ2r2yBNo+pRmhLnUfqKOy1rkpa4LHECRSryic/rMthXANe0J+TvrsuNzRVsXS4UpJ6jj6
	qARcLoOvqmjhyrvwifAmT0eCvpdLvQJeBmk21Vp/PT9BbV9sPeMEWz58OIq+Qbyv3OAvmSB3hWJqW
	r8q2H2dFI9OjC9RIp4WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOht-0000000DIXy-1R69;
	Wed, 09 Dec 2026 20:56:09 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOhr-0000000DIWK-05zS
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:56:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=BWsmmcxtMeQa3VI1aQoih0UCAvCM2kYQW/p4BzaYks4=; t=1796849766; x=1798059366; 
	b=wbSA1PN7A7SO+2e8QMvxkDv0xWzj8YdqBmmoLN+3S+4jDY6g1Utep401ZBgDGBuoytYIXRz13X/
	NXKQ4mUjSDHgvusFwAMqV9RUXA+9ZPpS8ymM4db8ono8Fm2trwkHTJx6Qf6cg7Utwd/xWmVtMaUYy
	L+6OkplEABkcU84tyDq2KL2WSZJVlYavdk8i3SF/ioPmTYhVmDvy6dppYIGueItcyw/NrQzOp9g6e
	EWpxYkrFZp4Wlk/lSBQu908UTs9hbTv8kGvdwMiCUTuryfgsOSidJlu9OV9qEFTnMheH/t8ELoJYb
	uAJ7jjT4xgagAnAioIjs2DW4EFm0TtdLivJw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:49 +0100
Subject: [PATCH v3 3/5] dt-bindings: timer: fsl,imxgpt: allow to use 32K
 clock input
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-3-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=6eOpv2hsNxOslA2qvansLJA6yeNRBMJmJI+2VAtRs9Q=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcAxKLwtDixrX+nFQ4/zNMLv3n5bdrcbs8pxE
 PCfhGHRq/aJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnAMQAKCRCEYUX6QCjc
 8WKpD/9+PWTJSYlp9eMrjM8zZKRXUZJ40/6znh9NOJE1rxKjsWmhqW1T+EPl3qlwY+C5e34mmQ/
 sDJ4pYHShNrKdqPhrKCtEB31in+V40f1cLC80aY1H/MrXom2DA2khCtW4U9LofQrlUz4q/EhWSR
 Ks9qTa1ZO7cFqimA+//jkTulzR0XBsDN3eQnnRK3+txwCmuETOfL1yAlRH8+EO5VKzy+7F4LguU
 J63/Y6wrvk6FvAlw7typbFkd0XEClNItvYpY6XECMrKt5mThIZt+xnFjXOxlS4L8n+cUf/vIJA3
 kNkVI2onsCouEHrCaEM9yf5MhQpyFr7YvTOCIc0uq+zkte+/6A2iOukXjV6WfvtUXrWIma5WLPf
 bERG7F2rr4ledEFsDrPOABVI3tbEIWdXqQyLYb3LJYtNN7ZP7W/9j9oEst1V1h5igbSDWlquh+K
 FASzTeyYklHSaokESeb0srUHp6o4e3HURUJaeGD1tOrPux9EObsNf+7EOwUwrrrD5vgcpMRt4+L
 +IlNfc4/iAj1A7QYkoY09XqRTKp2McheUbe+ODN753MPH2nVJ3uOkhrq/nAcJOqMy9Sc6VQkbrw
 33KJp8FtXSoeU36tLBPTBcZgNL0wt8J07fTHCVFkNsURBwjY6ia50/k5xpT7DQyflVlEbWkv/9y
 eObxgalFXvl7Ccw==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_125607_214048_C590BAC3 
X-CRM114-Status: UNSURE (   8.50  )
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

The clock of the timer can be selected, to allow that to happen, add
a clock with the name "32k" to give the possibility to alternatively
wire up a 32K clock.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
index 6d41fb1203793..df4e28c27f531 100644
--- a/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
+++ b/Documentation/devicetree/bindings/timer/fsl,imxgpt.yaml
@@ -53,14 +53,16 @@ properties:
     minItems: 2
     items:
       - description: SoC GPT ipg clock
-      - description: SoC GPT per clock
+      - description: SoC GPT per or 32k clock
       - description: SoC GPT osc per clock
 
   clock-names:
     minItems: 2
     items:
       - const: ipg
-      - const: per
+      - enum:
+          - per
+          - 32k
       - const: osc_per
 
 required:

-- 
2.47.3


