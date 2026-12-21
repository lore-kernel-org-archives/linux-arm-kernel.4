Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC39606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 01:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hC38pDv6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfdP1161
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gwUDMtehDZ0p1Cl302gELDMcyYVn+58s5KeoYnMTfeQ=; b=hC38pDv6W/xpu7AJXrAgFwAuTK
	UfPACmNWyXclwwMnQMGGPl+DDqTaFR+0gky8vFiBJm++EHBDfkb4Mq65rgvDP9PiWar8lQnV8r4sF
	KerBfejeblWEqsDLBchoT+fr1gdgYKlfheRyWgk7U4ausYVDBs2z0WwNhGvOTJE05ykOuWgmGoN7h
	6PLNI/D7dzaF+WVUWoAMu86kQbnj0St3L4F3w5S+Hi4dZGM7a/CoA3ZWYxbwA/AsGln5QSLn7HgOo
	FM1g9hLhHygsIDJbnVQHI7GK0g21F6qHOkgQYRnBGOXgwG7b1z9ggWQmrX4zoe/TxHNqrqLfvuTdd
	CCkWMOTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRNE-00000006z3p-18RK;
	Mon, 21 Dec 2026 00:35:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfRMs-00000006ytN-31gm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 00:35:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01E2F60DEB;
	Mon, 21 Dec 2026 00:35:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813309;
	b=XMLrzJENubkrgT1vormOxojZLlhVTLoLaPAkI5fLqD/vznG6ToOm1G5GT0diYAKY4s4K
	 ceHrb/dPdvEICJZqsxeEJShEmHATnJrTrAwnLXPJcsGwsrIS3OQuLOaLiFaDRlHVWi4yX
	 Iw4ELVWSaenV4A+5Ij49Q+2przDwVvWQujoXn5bDVVqWYjPzkPMBdzze/NXOWjBHa59vQ
	 bxeMO6aeGmi/n0SKY/ngWZXsAttL19U1wNZEiCRC3ccu1bFsBXU3U817PH14x8174zXta
	 u7n3xnNJXeyjHAccBRV6Hbo8fIrINgSJw+2q2hKEV/maAid+MPX70dxLBZUxvYH9R+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813309;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gwUDMtehDZ0p1Cl302gELDMcyYVn+58s5KeoYnMTfeQ=;
	b=JFSqjTQY/eyc/i5+4PBJcSykzxCwPAuDijvkKcvW5j1D8Qg/LDZDB7yDA/UChY6PoZwc
	 WAoN7l2GVIGzwQm62FchZf6w/eLlD9XE5Iqo+vPlJVg5xWIjq7M+4A+ksv5FOgN6D2O9O
	 OQT929THNm7fE6Z+aPx36tjO3Q/lxtwXdFrNkUONzpjI6K7pyXptmc+ZkuZ5Jqn21/kth
	 Hr8GfQPBVxCXW0Aomws+F70gYpPz5NduR/IQ9hLaBRh03fqpgpMtBlia8/+ggOrZ8GZ4L
	 b3dF/ZM7f48w1IHJnGmVGwSeAcu05RDt2hkblXuKSuOXY8eZG5Jt9i3LaM87/yXjVPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3601E1F01834;
	Mon, 21 Dec 2026 00:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813309;
	bh=gwUDMtehDZ0p1Cl302gELDMcyYVn+58s5KeoYnMTfeQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UfdP116158YuKQ7/PJk2JeciD852mgKGwAP552IhQ1wQraOfKHkeXNdEUJRLctfHp
	 xfU1mbITf6D/vSH/wzBmjKMXl+rzoHO3+ybWCX8rrGrt8WcjGMXFGt9KR7NBtKXNlv
	 lVs1APdXwLZRhA1A7ezteHuG+5Wgg9QZpa+pOC7DcHuDzwxld2Gz6vWNwMhnB48tHN
	 hkQQUpU575NDp3S4KQbNUohGKwn0tlBDJO771iR0d52ewCkV8pIWnfL8eT+L/HwVyS
	 W5O+6Z+XcOwfOfTYSSYGT7djSH3EV8aHZWbGhbcqwTj/raQ0iXkcJfYG9XM4AZ1wo6
	 8vCkOo0YQteiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7A3455E71;
	Mon, 21 Dec 2026 00:35:06 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:07 +0000
Subject: [PATCH v3 2/4] clk: samsung: Handle unprogrammed PLL35xx
 predividers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-clk-exynos7-fsys0-hsic-v3-2-6e9545fa24b4@gmail.com>
References: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
In-Reply-To: <20261221-clk-exynos7-fsys0-hsic-v3-0-6e9545fa24b4@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 cw00.choi@samsung.com, robh@kernel.org, s.nawrocki@samsung.com, 
 sboyd@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813305; l=2034;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Z6V92k3Tf5gesKtnpokf54rCAHwe1ujxRkLSWzwiulQ=;
 b=uhb7+6EzKNetqMQKmDFnj8fGc/5zSwCOPOBlw2cZwDHNGWhAEt1lGNTUDLNM3Oi+mivAsiMf8
 2mbz5IxeDXrBmIGXYAypINvJDfJS8emDGKzHLqF6LJRw+4z60rJsB4R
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Firmware may leave an unused PLL, such as the Exynos7420 HSIC PLL,
with a zero predivider. The initial rate calculation would divide
by zero. Enabling this PLL before programming a rate cannot yield
a valid clock either.

Report zero until the predivider has been programmed and reject
enable requests in this state. Keep the field check in the 35xx
operations since other PLL layouts share the enable helper.

Fixes: 1c4c5fe0b787 ("clk: samsung: add pll clock registration helper functions")
Fixes: 96a8d7536f2b ("clk: samsung: Add enable/disable support for PLL35XX clocks")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-pll.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
index 286eec1..68e01df 100644
--- a/drivers/clk/samsung/clk-pll.c
+++ b/drivers/clk/samsung/clk-pll.c
@@ -228,6 +228,10 @@ static unsigned long samsung_pll35xx_recalc_rate(struct clk_hw *hw,
 	pdiv = (pll_con >> PLL35XX_PDIV_SHIFT) & PLL35XX_PDIV_MASK;
 	sdiv = (pll_con >> PLL35XX_SDIV_SHIFT) & PLL35XX_SDIV_MASK;
 
+	/* A powered-down PLL may not have been programmed yet. */
+	if (!pdiv)
+		return 0;
+
 	fvco *= mdiv;
 	do_div(fvco, (pdiv << sdiv));
 
@@ -304,11 +308,22 @@ static int samsung_pll35xx_set_rate(struct clk_hw *hw, unsigned long drate,
 	return 0;
 }
 
+static int samsung_pll35xx_enable(struct clk_hw *hw)
+{
+	struct samsung_clk_pll *pll = to_clk_pll(hw);
+	u32 val = readl_relaxed(pll->con_reg);
+
+	if (!((val >> PLL35XX_PDIV_SHIFT) & PLL35XX_PDIV_MASK))
+		return -EINVAL;
+
+	return samsung_pll3xxx_enable(hw);
+}
+
 static const struct clk_ops samsung_pll35xx_clk_ops = {
 	.recalc_rate = samsung_pll35xx_recalc_rate,
 	.determine_rate = samsung_pll_determine_rate,
 	.set_rate = samsung_pll35xx_set_rate,
-	.enable = samsung_pll3xxx_enable,
+	.enable = samsung_pll35xx_enable,
 	.disable = samsung_pll3xxx_disable,
 };
 

-- 
2.56.1



