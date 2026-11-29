Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0072606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NV2pNAo1;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=VR/arimF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E8uthYSQva/zAUJEBtSYokTg5N45cQ4XcmsT8KI9zls=; b=NV2pNAo1pGdt5QR7eLgg5SrCYM
	kQGRpQmemK/fE0yAGPxfNjf4Gbtek2T5Sr/xsWVvag6DDVlxH+9ZVS4u8Cq8W5msPQrq9dvM6nnlM
	W3/DAiI2Yr/kAlOtiK61ZOTwuJzLAvDnHtk64Uy+c/evX5bJvfaCmgmtSP3cSemYM4dMtMYiRvEeA
	VL7MGRG4IjclqbCBDwJSHMVpnLIVjVPTkQFByC5/YLt3QtpOgPVjyU54VKAu0dtdMQhW1QWuC8LIq
	lq2/bA1UIiXexomKn+C1xGsU9hJReHdm9r2sOFQxrRim7QgF1idiLMkkCPsQCeiYBQDKe4KfOo5Bp
	JHLbCodw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhnS-00000002FP4-36wo;
	Sun, 29 Nov 2026 16:30:38 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhnP-00000002FOY-1Z3R
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:30:37 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56645607a;
	Mon, 30 Nov 2026 00:30:32 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: hayashi.kunihiko@socionext.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	bhelgaas@google.com,
	mhiramat@kernel.org,
	p.zabel@pengutronix.de
Cc: robh@kernel.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: uniphier: Tear down legacy interrupts on host removal
Date: Mon, 30 Nov 2026 00:30:31 +0800
Message-ID: <20261130-7242f82796-u44-0@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22824d46e03a1kunm7f3d9b654a2d59
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQhkZVh0aTElKHR8aShoeTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=VR/arimF3kmHvtGa0vq+uzpGsdtCdGSiow3KvUlxMA16n2AbT0Rc6EpseqBYhAcEtf1JNS2cbimZs3ySsRIQ3Ij0qcQa7g2M7HFBZIkPGBCMj4eU+3nCx0+LxKaw0zN2HzHk00/XOXItXq4OEzAsZRPPPh3YuCjo1MR4a/sVvz0=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=E8uthYSQva/zAUJEBtSYokTg5N45cQ4XcmsT8KI9zls=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_083035_659469_7E91831C 
X-CRM114-Status: GOOD (  14.59  )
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

The host driver leaves its chained handler and INTx domain installed
when host initialization fails or the driver is removed. Detach the
handler and release the interrupt mappings in the host deinit callback.
On removal, stop the root bus before releasing the controller resources.

This issue was found by our static analysis tool under development.

Fixes: 7e6d5cd88a6f ("PCI: uniphier: Add UniPhier PCIe host controller support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pci/controller/dwc/pcie-uniphier.c | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-uniphier.c b/drivers/pci/controller/dwc/pcie-uniphier.c
index 1c8d7694543f..4c9e75fbd8e3 100644
--- a/drivers/pci/controller/dwc/pcie-uniphier.c
+++ b/drivers/pci/controller/dwc/pcie-uniphier.c
@@ -282,6 +282,7 @@ static int uniphier_pcie_config_intx_irq(struct dw_pcie_rp *pp)
 	pcie->intx_irq_domain = irq_domain_create_linear(of_fwnode_handle(np_intc), PCI_NUM_INTX,
 						&uniphier_intx_domain_ops, pp);
 	if (!pcie->intx_irq_domain) {
+		irq_dispose_mapping(pp->irq);
 		dev_err(pci->dev, "Failed to get INTx domain\n");
 		ret = -ENODEV;
 		goto out_put_node;
@@ -310,8 +311,23 @@ static int uniphier_pcie_host_init(struct dw_pcie_rp *pp)
 	return 0;
 }
 
+static void uniphier_pcie_host_deinit(struct dw_pcie_rp *pp)
+{
+	struct uniphier_pcie *pcie = to_uniphier_pcie(to_dw_pcie_from_pp(pp));
+	unsigned int i;
+
+	writel(0, pcie->base + PCL_RCV_INT);
+	writel(0, pcie->base + PCL_RCV_INTX);
+	irq_set_chained_handler_and_data(pp->irq, NULL, NULL);
+	for (i = 0; i < PCI_NUM_INTX; i++)
+		irq_dispose_mapping(irq_find_mapping(pcie->intx_irq_domain, i));
+	irq_domain_remove(pcie->intx_irq_domain);
+	irq_dispose_mapping(pp->irq);
+}
+
 static const struct dw_pcie_host_ops uniphier_pcie_host_ops = {
 	.init = uniphier_pcie_host_init,
+	.deinit = uniphier_pcie_host_deinit,
 };
 
 static int uniphier_pcie_host_enable(struct uniphier_pcie *pcie)
@@ -348,6 +364,13 @@ static int uniphier_pcie_host_enable(struct uniphier_pcie *pcie)
 	return ret;
 }
 
+static void uniphier_pcie_host_disable(struct uniphier_pcie *pcie)
+{
+	phy_exit(pcie->phy);
+	reset_control_assert(pcie->rst);
+	clk_disable_unprepare(pcie->clk);
+}
+
 static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = uniphier_pcie_start_link,
 	.stop_link = uniphier_pcie_stop_link,
@@ -391,7 +414,19 @@ static int uniphier_pcie_probe(struct platform_device *pdev)
 
 	pcie->pci.pp.ops = &uniphier_pcie_host_ops;
 
-	return dw_pcie_host_init(&pcie->pci.pp);
+	ret = dw_pcie_host_init(&pcie->pci.pp);
+	if (ret)
+		uniphier_pcie_host_disable(pcie);
+
+	return ret;
+}
+
+static void uniphier_pcie_remove(struct platform_device *pdev)
+{
+	struct uniphier_pcie *pcie = platform_get_drvdata(pdev);
+
+	dw_pcie_host_deinit(&pcie->pci.pp);
+	uniphier_pcie_host_disable(pcie);
 }
 
 static const struct of_device_id uniphier_pcie_match[] = {
@@ -401,6 +436,7 @@ static const struct of_device_id uniphier_pcie_match[] = {
 
 static struct platform_driver uniphier_pcie_driver = {
 	.probe  = uniphier_pcie_probe,
+	.remove = uniphier_pcie_remove,
 	.driver = {
 		.name = "uniphier-pcie",
 		.of_match_table = uniphier_pcie_match,

base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
-- 
2.43.0


