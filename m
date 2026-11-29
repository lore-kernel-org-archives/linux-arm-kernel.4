Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9E5606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iGBydrDt;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QSW2VhMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uDuKnf2xDLyyfi6wqrrhjZWFo5FvHHkciO7RnRKjuOU=; b=iGBydrDtC2VlvRVipV0sP/k3pZ
	7gXDEPCWU4VckGzv4tJwh2qYgT39uq0Xh0LzRA9dRHKq7Lryto4D+5bU5gI8fa6J+XU/JbnvVKiIh
	mTkY1TO+gUhSTvPZQDa+1YIV6Z1Wwk8xTRCkasRs2xasWumNbtsyo5H6O99ZJcbANYyjmFHfOirOe
	XFojwdL/bvnz6Qt0R1o5Wb6O0+Alwp6WhaAslxodF9wwCnykhe55kb4v3vo2C+Kpe7wizUNGNiNdc
	IX4J+KaKmXd8Ab+MKJA2y9dsIpEChlDlgP66w6Pj1pMDlxUXj5Wh8yt4AKsylVh7Mx6zRjn72yoyv
	MNcwzAjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhjX-00000002EmY-0Cfi;
	Sun, 29 Nov 2026 16:26:36 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhjR-00000002Ele-0xw3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:26:33 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645602b;
	Mon, 30 Nov 2026 00:26:19 +0800 (GMT+08:00)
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: aspeed: Manage AST2700 gate and divider clocks
Date: Mon, 30 Nov 2026 00:26:18 +0800
Message-ID: <20261130-7242f82796-u04-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22820f95503a1kunmcf0127774a2aa1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGRlDVk9DTUNKHR0YSR8YGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QSW2VhMtbX4u+g+71pGmzEAsqTRon6SBPz0MndDAMIuvDut4sIw9MpTkYq+uJO1HTl3Fujk70LqLe/p3iacgWqCgHTReFkSPoNGu9ceWQb6XY/xe201QE4xrmJYaPT9ogtBQnksyuXj60eFTlv9HgF93V6t87S0G3D8aj40aROk=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=uDuKnf2xDLyyfi6wqrrhjZWFo5FvHHkciO7RnRKjuOU=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_082630_158956_C1334A8E 
X-CRM114-Status: GOOD (  15.05  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 include/linux/clk-provider.h     | 22 ++++++++++++++++++++++
 2 files changed, 35 insertions(+), 17 deletions(-)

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
 
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index a355d1ee5189..ff5425171101 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -1019,6 +1019,28 @@ struct clk *clk_register_divider_table(struct device *dev, const char *name,
 				       (width), (clk_divider_flags), (table), \
 				       (lock))
 
+/**
+ * devm_clk_hw_register_divider_table_parent_hw - register a table based divider
+ * clock with the clock framework
+ * @dev: device registering this clock
+ * @name: name of this clock
+ * @parent_hw: pointer to parent clk
+ * @flags: framework-specific flags
+ * @reg: register address to adjust divider
+ * @shift: number of bits to shift the bitfield
+ * @width: width of the bitfield
+ * @clk_divider_flags: divider-specific flags for this clock
+ * @table: array of divider/value pairs ending with a div set to 0
+ * @lock: shared register lock for this clock
+ */
+#define devm_clk_hw_register_divider_table_parent_hw(dev, name, parent_hw, flags,  \
+						reg, shift, width,	      \
+						clk_divider_flags, table,     \
+						lock)			      \
+	__devm_clk_hw_register_divider((dev), NULL, (name), NULL, (parent_hw),     \
+				  NULL, (flags), (reg), (shift), (width),     \
+				  (clk_divider_flags), (table), (lock))
+
 void clk_unregister_divider(struct clk *clk);
 void clk_hw_unregister_divider(struct clk_hw *hw);
 

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
-- 
2.43.0


