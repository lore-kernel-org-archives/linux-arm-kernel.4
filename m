Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036AF606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RQ5NRxtC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zc/OqIRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rPehtEGEcXfjSgEpSQ0De0xmXq+tpy9df0Jx/m7+hDA=; b=RQ5NRxtCtvuW4l
	2YS0sCRPhgNMoGaV8SBrHgkPCXGpXYMvzXaoYXxX9wVWnUBsxpwpzQ5Cb0S0h52LfgWf8EksJ37iU
	S37VUmcPorsIOh3Tf0VNSF0L0lsgUdjHf/eb2FfnK5DDqcd7ncF3Pe7q/0k5i2ombiQhlV2Z9Gig9
	80L1qOf/t5Vkxb8pJaOEr5bUGoCkyX81nGEd6zSRBP7fHt6RinUP4eSIBdYxeDvPXVTzQnPLJnGjZ
	8NSUSzgsaCiWwpnpy6DIPd8/76QaBfMYHfMo7ZMIN2hqsxu46Hfg7DCR/pNWP+KOogPwgmeqofMG6
	knyiIdvk5v+aMCy5Ogow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAj-00000009Q2Y-2PQH;
	Tue, 08 Dec 2026 15:32:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxAg-00000009Q1K-2mks
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:32:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6C56143984;
	Tue,  8 Dec 2026 15:32:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C231F00A07;
	Tue,  8 Dec 2026 15:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743922;
	bh=rPehtEGEcXfjSgEpSQ0De0xmXq+tpy9df0Jx/m7+hDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zc/OqIRwo7Zp9JIuoi2Pkv5Yjb3rKeWcIU+PAv/lpBd+/2T3FbiYxRRjCLvZEbS0K
	 KHiNEPqkBI+cLthTvnYKNeMrtpI/15Uk7mE2KxbIgjRkBFvQNVnZFpT0yPioHxj9Vj
	 u9iSqLPS2rFIloq818xP3iG4vrv+zZxK+dNmAoFVF5o+I0R9Ax9BO/aaNkKkJ0k7rh
	 8Go2NeqACKu8gk0tVAezwx86EWA9Xwc2r85FtoIf6mbHtjaCIfl7wXRNwFwUzW0xOF
	 dieNyVyKJSyyt7FtEDWnejocZ1BCuQzRVqWpK0i06TCbZ0qHNnFjpYAUtQKe5ryhes
	 0BCLggNg78A1g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Linus Walleij <linusw@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	linux-gpio@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 01/11] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
Date: Tue,  8 Dec 2026 15:30:15 +0000
Message-ID: <20261208153145.1241156-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stm32_gpiolib_register_bank() computes npins from the device tree
"gpio-ranges" property as args.args[0] + args.args[2] without checking
that the resulting value fits within STM32_GPIO_PINS_PER_BANK (16).
Because bank->pin_backup[] is a fixed-size array of
STM32_GPIO_PINS_PER_BANK elements and the hardware registers only have
16 lines per bank, a larger npins value leads to out-of-bounds array
accesses and shift overflows.

Validate that npins is within 1..STM32_GPIO_PINS_PER_BANK.

Fixes: b67210cc217f ("pinctrl: stm32: consider the GPIO offset to expose all the GPIO lines")
Closes: https://sashiko.dev/#/bug/linux-efdf6da1-70b0-4c56-add9-2bc97a4c140d
Cc: stable@vger.kernel.org
Reviewed-by: Antonio Borneo <antonio.borneo@foss.st.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Antonio Borneo

 drivers/pinctrl/stm32/pinctrl-stm32.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pinctrl/stm32/pinctrl-stm32.c b/drivers/pinctrl/stm32/pinctrl-stm32.c
index bf16e5814bf8..01c8a646d9a0 100644
--- a/drivers/pinctrl/stm32/pinctrl-stm32.c
+++ b/drivers/pinctrl/stm32/pinctrl-stm32.c
@@ -1657,13 +1657,26 @@ static int stm32_gpiolib_register_bank(struct stm32_pinctrl *pctl, struct fwnode
 		bank->gpio_chip.base = args.args[1];
 
 		/* get the last defined gpio line (offset + nb of pins) */
+		if (args.args[0] >= STM32_GPIO_PINS_PER_BANK ||
+		    args.args[2] > STM32_GPIO_PINS_PER_BANK - args.args[0]) {
+			fwnode_handle_put(args.fwnode);
+			return -EINVAL;
+		}
 		npins = args.args[0] + args.args[2];
 		fwnode_handle_put(args.fwnode);
 
 		while (!fwnode_property_get_reference_args(fwnode, "gpio-ranges", NULL, 3, ++i, &args)) {
+			if (args.args[0] >= STM32_GPIO_PINS_PER_BANK ||
+			    args.args[2] > STM32_GPIO_PINS_PER_BANK - args.args[0]) {
+				fwnode_handle_put(args.fwnode);
+				return -EINVAL;
+			}
 			npins = max(npins, (int)(args.args[0] + args.args[2]));
 			fwnode_handle_put(args.fwnode);
 		}
+
+		if (!npins)
+			return -EINVAL;
 	} else {
 		bank_nr = pctl->nbanks;
 		bank->gpio_chip.base = bank_nr * STM32_GPIO_PINS_PER_BANK;
-- 
2.56.1.987.g2ec0ab4260-goog


