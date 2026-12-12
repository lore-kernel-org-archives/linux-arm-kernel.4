Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B74606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 14:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+zDsUJj;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YBH0jKJ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LR5+M7Seu0Uyhk+IiBlLKJfG85di4PDuxvFfF/33sT4=; b=P+zDsUJjCchdC4HBK4NcBMWCFX
	jwgpeo8O+FZX8Ef7ZgQ/oWumeTelzKRTRguqg193meQUoO5g8SvGXqnHFwlQnTy4ACTtUt4Y2WvUC
	q8lx4OKTHTANstJTXivGFWLhG5mITgZZ6ubYyYuJpFzxgYYvqx4KhlOx9tgNMW058RLKXNzFpxurf
	vejmz/HyVXDWHTnBN4+c4Y5pz8n6nwixkhQa2NYxtlkc2lPylTKkO0mCJUhCprkSrM573gjSnL0pY
	Gzb5RfH8vTsqwn+91JCTu/6L11d1zVF5QC7Nl3dfD+bZcJm3zrPItC4ITHwniV2H0sUkZ9TNS3rTb
	W85d6kng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOM6-00000003C62-0z7U;
	Sat, 12 Dec 2026 14:45:46 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcOM2-00000003C5f-0ykD
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 14:45:44 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b0489bc;
	Sat, 12 Dec 2026 22:45:38 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-arm-kernel@lists.infradead.org,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] lpc_eth: initialize NAPI before requesting the IRQ
Date: Sat, 12 Dec 2026 22:45:36 +0800
Message-ID: <20261212144537.3792475-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26ab7785603a1kunmcdd0b346120393
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSkweVhlCS08dHk9NSUpPHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YBH0jKJ76GYy/HPy9g0hi5dtZasNul2PyAogWqSxSn+2FmrZaiPI9lFa7wxwXcfJQMGO3LaBOJyClcIUWtDcDvwB/ZvU1Eih3oLVlgH5jmusJqWpWCqQ9GGx1IBiFeJJF+h0l5bb1taHCyPF+X+p62PchXEYGFeTWmpktQFbJDY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=LR5+M7Seu0Uyhk+IiBlLKJfG85di4PDuxvFfF/33sT4=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_064542_567610_82A7D14D 
X-CRM114-Status: GOOD (  12.06  )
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

lpc_eth_drv_probe() installs __lpc_eth_interrupt() with request_irq()
before netif_napi_add_weight() initializes pldat->napi.  The handler never
looks at the interrupt status register before scheduling NAPI: it always
calls napi_schedule_prep() and __napi_schedule(), so an interrupt that
arrives between request_irq() and netif_napi_add_weight() queues a zeroed
napi_struct whose poll pointer is still NULL.

__napi_poll() then calls n->poll(n, weight) from the NET_RX softirq:

 BUG: kernel NULL pointer dereference, address: 0000000000000000
 #PF: supervisor instruction fetch in kernel mode
 Oops: Oops: 0010 [#1] SMP KASAN NOPTI
 RIP: 0010:0x0
 Call Trace:
  <IRQ>
  __napi_poll.constprop.0
  net_rx_action
  handle_softirqs
  __irq_exit_rcu
  irq_exit_rcu
  sysvec_irq_work
  </IRQ>

The window is real: request_irq() itself enables the line (the driver
does not pass IRQF_NO_AUTOEN) and the MAC interrupts are only masked later
in __lpc_eth_shutdown(), after a sleeping dma_alloc_coherent().

Found by a static analysis of probe() ordering in network drivers.

Move netif_napi_add_weight() before request_irq() and undo it with
netif_napi_del() in the error path shared by all later failures.

Fixes: b7370112f519 ("lpc32xx: Added ethernet driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on the v7.3 KASAN+LOCKDEP evidence kernel: before the change,
3/3 runs of the unmodified module crashed as above; after the change,
the same trigger delivered 1200 IRQ events through lpc_eth_poll(), the
device registered as eth1, and no warning was logged.  Built against
the v7.3 source (c03c1a14507d) with W=1 and default options, before and
after the change: 0 warnings, 0 errors; checkpatch --strict clean.

 drivers/net/ethernet/nxp/lpc_eth.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/nxp/lpc_eth.c b/drivers/net/ethernet/nxp/lpc_eth.c
index 8b9a3e3bba30..d4b1efad11a2 100644
--- a/drivers/net/ethernet/nxp/lpc_eth.c
+++ b/drivers/net/ethernet/nxp/lpc_eth.c
@@ -1285,6 +1285,8 @@ static int lpc_eth_drv_probe(struct platform_device *pdev)
 		ret = -ENOMEM;
 		goto err_out_disable_clocks;
 	}
+	netif_napi_add_weight(ndev, &pldat->napi, lpc_eth_poll, NAPI_WEIGHT);
+
 	ret = request_irq(ndev->irq, __lpc_eth_interrupt, 0,
 			  ndev->name, ndev);
 	if (ret) {
@@ -1373,8 +1375,6 @@ static int lpc_eth_drv_probe(struct platform_device *pdev)
 	pldat->duplex = DUPLEX_FULL;
 	__lpc_params_setup(pldat);
 
-	netif_napi_add_weight(ndev, &pldat->napi, lpc_eth_poll, NAPI_WEIGHT);
-
 	ret = register_netdev(ndev);
 	if (ret) {
 		dev_err(dev, "Cannot register net device, aborting.\n");
@@ -1405,6 +1405,7 @@ err_out_dma_unmap:
 err_out_free_irq:
 	free_irq(ndev->irq, ndev);
 err_out_iounmap:
+	netif_napi_del(&pldat->napi);
 	iounmap(pldat->net_base);
 err_out_disable_clocks:
 	clk_disable_unprepare(pldat->clk);
-- 
2.43.0


