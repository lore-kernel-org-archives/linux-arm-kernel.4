Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F22606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=17HXQ+KQ;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=ILcr1V8b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FprteMQF0s5hhVQ+NbXzcWxdj4SSzvCx/qzsAJckVeg=; b=17HXQ+KQnLpx7khQ78CCSkprGe
	zQzpnysNPXgSrRBxWwJ7QSulGHZZOmII9lNsaofbeFtszahConbb+MEbbpYqRhd0guL89sDWjjNdf
	8kQ8EVfItkmiuiVne4J5za2dCBTrCPZdoVerZ3uBQOC4MFCujQyTuHdKnL2BzpDHlLDM9CGsrovGp
	fl3F93/ctMwljW/ClDhhP310wH0BNLIeEQQZxexCr/ZdWXykl+g6upyjuuci5aobeK9Vo5a1CcNGx
	47wYXwf8CP5WvMaFVK4lpUvHsSB1W1pRt+jHkSKvGi5RJCyrrSY5GRee8iKZPh8zt5e6G8aK1A6yy
	Ui3OLxIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdty-0000000FBw0-43fZ;
	Thu, 10 Dec 2026 13:09:38 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdtq-0000000FBo4-1m8O
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:09:38 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707728c54;
	Thu, 10 Dec 2026 21:09:25 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	sugaya.taichi@socionext.com,
	orito.takao@socionext.com
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	masneyb@kernel.org
Subject: [PATCH v2] clk: milbeaut: Disable manual unbind of the M10V clock driver
Date: Thu, 10 Dec 2026 21:09:24 +0800
Message-ID: <20261210130924.211920-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26012a8fa03a1kunm817431d89485e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUJCVhoYHR8aGE9KSE0aGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=ILcr1V8bgbKvP/UMWSUOvmWYBjKn+M5sSVMclbOpu9apzh8cdY4MWPzwRmOCCvxDu6UM5cULzZnuMBeqJIXTMSGPc22Iz/ekHV17P7cEhbCcdDS6g2F7Y1MoW2KW8JFU4T8Ot2cvkmVvT0RYtxea0Rcq0Utxeh13nKHXO4BCTP0=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=FprteMQF0s5hhVQ+NbXzcWxdj4SSzvCx/qzsAJckVeg=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050930_687870_C8E68A17 
X-CRM114-Status: UNSURE (   9.28  )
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

The M10V muxes and dividers use the register mapping set up by the
platform driver. Unbinding the driver tears down the mapping while
the clocks remain available through the early clock provider.

Suppress the sysfs bind and unbind attributes for this built-in driver.

Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Keep the platform driver and disable manual unbind as Brian
    suggested. Leave early clock registration unchanged.
  - Link to v1: https://lore.kernel.org/linux-clk/20261130-7242f82796-u11-0@mail.sdu.edu.cn/

 drivers/clk/clk-milbeaut.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/clk-milbeaut.c b/drivers/clk/clk-milbeaut.c
index 29c1e5f68c7a..07a9a6d2f184 100644
--- a/drivers/clk/clk-milbeaut.c
+++ b/drivers/clk/clk-milbeaut.c
@@ -602,6 +602,7 @@ static struct platform_driver m10v_clk_driver = {
 	.driver = {
 		.name = "m10v-ccu",
 		.of_match_table = m10v_clk_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 builtin_platform_driver(m10v_clk_driver);

base-commit: 32583cd2cd3f53ce140e72e1ec33ac2d355ee83c

