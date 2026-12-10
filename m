Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D0A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cAtGTXvF;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yd1VNORr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=; b=cAtGTXvFvAwfKT
	Xkw+G1wEWtJQXYNvzAbZxepxSOGPv1VB5WwiKEUd36Tu63L9cCx8QDDPeesaQCMwuEJUk6Xe9KsKY
	INFK3H+hOiOez+ac0dsxZANWloqJpeC1+ENMu1Ykb1lBAwTf4byhz/PVL6iA8+ljQe/NkRMqTXhwL
	0fX3W1UBOqCwbXEBNJ6sg0RV3LbHVsMC/wak7wT02rjh0SKyg6eSS4juk4WJimOUR93Pmb7lWyRhZ
	lpDPycvjUiRm5hWVCIspK4lBOnlRryOavNdMlJEe+4gNuFwUTVr/F21Z18ThZ1KGpECln1NGmo5vj
	YRDV9aIJMp4GXPjkACWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FAzw-2KAQ;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsp-0000000FArQ-2GeC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:31 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707723592;
	Thu, 10 Dec 2026 21:08:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: ryan_chen@aspeedtech.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	joel@jms.id.au,
	andrew@codeconstruct.com.au
Cc: billy_tsai@aspeedtech.com,
	linux-clk@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2 2/2] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Thu, 10 Dec 2026 21:08:20 +0800
Message-ID: <20261210130820.210112-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130820.210112-1-liguangshuo@mail.sdu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26011b92b03a1kunm81d65da99477b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRgaVk0ZGB5PSRhJTEkfQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Yd1VNORrUJDEdrwCaOCHkCeogG6qIlUe9iXmFyhQzhkiEsYZm+tqc2FXYZ+rEFCut1XPycUn0jE672TqPb70vorOC9SJ1Tj7YmUz2DjdeVM+DXDqmQTMdKyFRqmMB9bwYBtDcT2/bV48OtkotYyhmP7a5HmeqqU7oe6RZ33Fhfg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=oVgsVTZ4nLUvzg2aZCj1grq67aw3hi5Cf6rGfTlgkeU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050827_847386_1994FB6A 
X-CRM114-Status: GOOD (  11.85  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AST2700 driver registers the custom gates and table dividers without
arranging cleanup. They can outlive the register mapping and lock that
they use on probe failure or unbind.

Use managed registration for both clock types and allocate the gate
alongside its registration.

This issue was found by our static analysis tool under development.

Fixes: fdc1eb624ddc ("clk: aspeed: add AST2700 clock driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/aspeed/clk-ast2700.c | 30 +++++++++++++-----------------
 1 file changed, 13 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/aspeed/clk-ast2700.c b/drivers/clk/aspeed/clk-ast2700.c
index 62f490d9e188..963cc271ebd8 100644
--- a/drivers/clk/aspeed/clk-ast2700.c
+++ b/drivers/clk/aspeed/clk-ast2700.c
@@ -826,10 +826,9 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 {
 	struct clk_init_data init = {};
 	struct clk_gate *gate;
-	struct clk_hw *hw;
-	int ret = -EINVAL;
+	int ret;
 
-	gate = kzalloc_obj(*gate);
+	gate = devm_kzalloc_obj(dev, *gate);
 	if (!gate)
 		return ERR_PTR(-ENOMEM);
 
@@ -847,14 +846,11 @@ static struct clk_hw *ast2700_clk_hw_register_gate(struct device *dev, const cha
 	gate->lock = lock;
 	gate->hw.init = &init;
 
-	hw = &gate->hw;
-	ret = clk_hw_register(dev, hw);
-	if (ret) {
-		kfree(gate);
-		hw = ERR_PTR(ret);
-	}
+	ret = devm_clk_hw_register(dev, &gate->hw);
+	if (ret)
+		return ERR_PTR(ret);
 
-	return hw;
+	return &gate->hw;
 }
 
 static void ast2700_soc1_configure_i3c_clk(struct ast2700_clk_ctrl *clk_ctrl)
@@ -994,13 +990,13 @@ static int ast2700_soc_clk_probe(struct platform_device *pdev)
 
 			reg = clk_ctrl->base + divider->reg;
 			phw = hws[divider->parent_id];
-			hws[id] = clk_hw_register_divider_table_parent_hw(dev, clk->name,
-									  phw,
-									  0, reg,
-									  divider->bit_shift,
-									  divider->bit_width, 0,
-									  divider->div_table,
-									  &clk_ctrl->lock);
+			hws[id] = devm_clk_hw_register_divider_table_parent_hw(dev, clk->name, phw,
+									       0, reg,
+									       divider->bit_shift,
+									       divider->bit_width,
+									       0,
+									       divider->div_table,
+									       &clk_ctrl->lock);
 		} else if (clk->type == CLK_GATE_ASPEED) {
 			const struct ast2700_clk_gate_data *gate = &clk->data.gate;
 

