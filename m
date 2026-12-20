Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE64606A333
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mFaUN3As;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3otpzrv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=; b=mFaUN3AsjM7HhGgp7TX/PjolyV
	r9l4l/7j2JzDbtBgC1E/yWma45kxprc36rnaJ3B8V7jN5c6n9lV2NEtSzYAk24X2TipDCsce5cX69
	FkPLsLgsuYMeTsOz86999MkxC1NYjNKWjkIkGQePyilasElXju9wQM0HD9HU6WV/IN1D5oAzt7KiV
	mgVHiqpsdVJ+kmrTZuErDFjH7M46XmIE2h/V7o2i5z6lGZ0vTClDy01tQ83AwP9qKn/DeFFUsfCfl
	q7JXDdS592E3hE5pOfsSEcGr84VOyrbiG0I0TCuP0cgq7hFPwWZCM1O9MRPhUkyH3NQq+vmASpudI
	CGSY8dSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrH-00000005t5c-0qNG;
	Sun, 20 Dec 2026 09:05:35 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr2-00000005sxV-0hmU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B78244984;
	Sun, 20 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757519;
	b=aKrUuJoYsZ7vhGiLgBpBrMWGzhwF2PmIhGmsUYUV+FRrYwjgR7ftr/XJdpJbDZ4/8nag
	 ER23l+IwTVMSsIB6QlGzZaVkIcGTsz7STk+HfomIT2sEqLcYstIWqH/HCoM0QpZMwFSMx
	 V7Wh+6sQYlhzUFQNcPNvyCj2JTD4bWNNGIasuioDAvtrKNdfNeqXNl8EL7Roc6CdTA2O4
	 hnTe8QplwzttS3omMf4AyTHvG0QriyknnLnp2PN5ZahngnhgEZpfQD71HspCRnCBCHWZ1
	 WKgjePbdYFy47zbk8EMMK27J1XzQWVGRO3a45ztzuujMkO+LPe2uNbYNbueE4OvwvSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=;
	b=LGhqj8xU2PP8hU84gSYN7VSuGhiPcMMHMn9SQlrLRQJv14NaY7xVQmMXcv/8qkyXz5rQ
	 zkgpmnk6T51S2vCuetWEQAMbbg1M63wuX+BZkLD6EdM4UHjLkgQLwxUZStBTnb9G2OMpM
	 l5fVJpF7Z2su32QTVxM+c2A3ci019ymdzsAxzGbrN1syOQByj/kD/6uuHsbaoWrmXQkis
	 loN0k7TP/q/Jl+HXCmtG6eJgKs5EXYCeBnjO+NowoAcUpQ8gwSF/oPofiYLdohQhv1LnJ
	 wVA02fUxxHeeco+7V13gIO+ZWENOYXjDhpV6vF/Ratj3J7JnKlVvRcIXWFsLZ6/5Kjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C477B1F000E7;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757519;
	bh=Lfv/FAtasX6rawf4u9NIPc7Gsc4RlesKzLRN7RZMcoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f3otpzrv+frJdsbntNCgmV9sby1uXsNwJSo/dkOIKcNInL7/ECFQfFGvRiBjYJDkk
	 vOhbCDVWFPLvR2hYWE67wfVjN+rRJs0PJQWPJBpyANGsE30IONBhiGOvZl/6idVJEA
	 RTQ2eO8/pF2gevUA1zVfOBlk89T40N7WcSYLDV0tQOqxNyHBkg/3h/o3llGqIMuWYR
	 MA5nUHHTT+Cvftj5SQ/I5zoAX7iHefj89jWiRppZ+OdZrF45ZbEbJsriCv/OlhUwhH
	 RzcjYqLxAjXeAdtoNSL/02vboJycLzOh4Mazev54XItmPW+A+GkgaubLy8jx+MoABy
	 JuEF7rXgbUhJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4DD0B55BFB;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:19 +0000
Subject: [PATCH 3/3] clk: samsung: exynos7: Expose MCT, AUD UART and SRAM
 clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-3-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=2251;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=ZAxtLMdYZ82QAdhS44aIs1WPWtfjgTe2BONVH+eKUbQ=;
 b=UdpUmecgWqBalijsC9q+4DQZ/yGlNQs63IhEM9wUscuYrwokaNHwIgu3xx1bqCyBJ8rnYEptU
 v8TNwVvOXzKDRu48vHZXQ/28FEmIAHBWz0JS9ok/neVCm1Y4oxKxdFX
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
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
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Export the existing AUD UART gates and add the audio SRAM gate next to
the DMA controller on the AUD bus. The two bus clocks supply the
Exynos7420 LPASS reset sequence.

Register the MCT APB clock at PERIS bit 5. Older device trees use the
architected timer without requesting an MCT clock, so leave the firmware
gate state alone during unused clock cleanup.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index 527dc8e..b2deae2 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -1281,7 +1281,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1290,7 +1291,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1301,6 +1303,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 

-- 
2.56.1



