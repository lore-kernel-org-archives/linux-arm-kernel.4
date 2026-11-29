Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29B8606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bIJYb0yY;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z5QEH7fn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=WIcpIgyZp8q/3pISi/a97OguTvmPjO2A5hH0pvSwdJI=; b=bIJYb0yY/E4AffhrcMrd2YnYqW
	HQmfgGg2vGQhu3/2WtEFG3mv/hNiRVms/U4fcGt0GZYOekEacmBWS2DL+o7Tv2kGd9Q9AzBfj+jbD
	OYqwOnpMUUocRkWIYe7+f8ch+P3LeNblJyoroFgA+PLm8ID12G9Ntm/dBG6s2dEEE9GjBEk0OOwv0
	9V0843yYKLP4fim/ZVb3/fTdaf6OnXh9YiRWZOPcnhbhJLyCHWvpasf4CdkOCnCRMWU3/zAsiTK8Z
	J9MyDuyXv248J16H9Bq3I1JQgxBjZhhfj4LtR/izFpQtcPQlmxkeR0srq/kchpEEWqazHGiZsK9Y5
	k/qYXWPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhkn-00000002EzL-3rCQ;
	Sun, 29 Nov 2026 16:27:53 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhkk-00000002Eyc-346k
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:27:52 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645604f;
	Mon, 30 Nov 2026 00:27:47 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	sugaya.taichi@socionext.com,
	orito.takao@socionext.com
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: milbeaut: Register M10V clocks on the early controller mapping
Date: Mon, 30 Nov 2026 00:27:46 +0800
Message-ID: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa228224fe403a1kunm4b9254aa4a2bae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkxMVktCTU8ZTR0YSUMdTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Z5QEH7fnFcWUsN/MMQlWvR/peVb6suPwuvrqNcITltaSSN4AKpNmVOQffAj3KPplrUs2nLqJE/EnnbX+aSHawb+G2YwxJDyjpjiw6ACkrx0sa9PfhBDXETBJfwGhiNc43ARKbJ2ZL7vaowrlV8yfqEIUvS+cgJqgRcjtqNX1wfM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=WIcpIgyZp8q/3pISi/a97OguTvmPjO2A5hH0pvSwdJI=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_082751_600082_96695D4A 
X-CRM114-Status: GOOD (  16.62  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The M10V muxes and dividers use a platform-managed mapping, but are
published on the permanent timer clock provider. Unbinding the platform
driver unmaps registers that the clock operations still access.

Register all clocks from the existing early controller initializer. They
use the same register block and only require the parent clock name. The
provider and the mapping then share the lifetime of the timer clock.

This issue was found by our static analysis tool under development.

Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/clk/clk-milbeaut.c | 81 +++++++++++---------------------------
 1 file changed, 22 insertions(+), 59 deletions(-)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..0f0fb3b7ae87 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -9,7 +9,6 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/of_address.h>
-#include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 
@@ -62,8 +61,6 @@
 
 #define to_m10v_div(_hw)        container_of(_hw, struct m10v_clk_divider, hw)
 
-static struct clk_hw_onecell_data *m10v_clk_data;
-
 static DEFINE_SPINLOCK(m10v_crglock);
 
 struct m10v_clk_div_factors {
@@ -558,56 +555,9 @@ static void m10v_reg_mux_pre(const struct m10v_clk_mux_factors *factors,
 		clk_data->hws[factors->onecell_idx] = hw;
 }
 
-static int m10v_clk_probe(struct platform_device *pdev)
-{
-	int id;
-	struct device *dev = &pdev->dev;
-	struct device_node *np = dev->of_node;
-	void __iomem *base;
-	const char *parent_name;
-
-	base = devm_platform_get_and_ioremap_resource(pdev, 0, NULL);
-	if (IS_ERR(base))
-		return PTR_ERR(base);
-
-	parent_name = of_clk_get_parent_name(np, 0);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
-		m10v_reg_div_pre(&m10v_div_factor_data[id],
-				 m10v_clk_data, base);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
-		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
-				   m10v_clk_data, parent_name);
-
-	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
-		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
-				 m10v_clk_data, base);
-
-	for (id = 0; id < M10V_NUM_CLKS; id++) {
-		if (IS_ERR(m10v_clk_data->hws[id]))
-			return PTR_ERR(m10v_clk_data->hws[id]);
-	}
-
-	return 0;
-}
-
-static const struct of_device_id m10v_clk_dt_ids[] = {
-	{ .compatible = "socionext,milbeaut-m10v-ccu", },
-	{ }
-};
-
-static struct platform_driver m10v_clk_driver = {
-	.probe  = m10v_clk_probe,
-	.driver = {
-		.name = "m10v-ccu",
-		.of_match_table = m10v_clk_dt_ids,
-	},
-};
-builtin_platform_driver(m10v_clk_driver);
-
 static void __init m10v_cc_init(struct device_node *np)
 {
+	struct clk_hw_onecell_data *m10v_clk_data;
 	int id;
 	void __iomem *base;
 	const char *parent_name;
@@ -632,13 +582,6 @@ static void __init m10v_cc_init(struct device_node *np)
 		return;
 	}
 
-	/*
-	 * This way all clocks fetched before the platform device probes,
-	 * except those we assign here for early use, will be deferred.
-	 */
-	for (id = 0; id < M10V_NUM_CLKS; id++)
-		m10v_clk_data->hws[id] = ERR_PTR(-EPROBE_DEFER);
-
 	/*
 	 * PLLs are set by bootloader so this driver registers them as the
 	 * fixed factor.
@@ -654,6 +597,26 @@ static void __init m10v_cc_init(struct device_node *np)
 					base + CLKSEL(1), 0, 3, 0, rclk_table,
 					&m10v_crglock, NULL);
 	m10v_clk_data->hws[M10V_RCLK_ID] = hw;
+
+	for (id = 0; id < ARRAY_SIZE(m10v_div_factor_data); ++id)
+		m10v_reg_div_pre(&m10v_div_factor_data[id],
+				 m10v_clk_data, base);
+
+	for (id = 0; id < ARRAY_SIZE(m10v_div_fixed_data); ++id)
+		m10v_reg_fixed_pre(&m10v_div_fixed_data[id],
+				   m10v_clk_data, parent_name);
+
+	for (id = 0; id < ARRAY_SIZE(m10v_mux_factor_data); ++id)
+		m10v_reg_mux_pre(&m10v_mux_factor_data[id],
+				 m10v_clk_data, base);
+
+	for (id = 0; id < M10V_NUM_CLKS; id++) {
+		if (IS_ERR(m10v_clk_data->hws[id]))
+			pr_err("%pOF: failed to register clock %d: %pe\n",
+			       np, id, m10v_clk_data->hws[id]);
+	}
+
 	of_clk_add_hw_provider(np, of_clk_hw_onecell_get, m10v_clk_data);
 }
-CLK_OF_DECLARE_DRIVER(m10v_cc, "socionext,milbeaut-m10v-ccu", m10v_cc_init);
+
+CLK_OF_DECLARE(m10v_cc, "socionext,milbeaut-m10v-ccu", m10v_cc_init);

base-commit: d8f05ec001e838cdb94fc14efa7c411e676f9ab9
-- 
2.43.0


