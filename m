Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB2D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R6L4ks3Q;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KyvQPA1o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=; b=R6L4ks3Qpy2z4P
	E/zllvki7ihRhzYXFWVijBUaAmUXgPzsloHHhH5XgdyWzxhlcGG1xfSyOfsUt7JHXB7/N5GBtDS1f
	Bte2SEsO2Nlx78HpE+zeAWxKsXGD6/UrzdrjVD+iqTpiVI3Kw2R/6cEZEjCKXi4OzPImsh1rbSq7J
	XggNfRSTfjRKITNQS7OmM4HugyIQGZEN99BuDbSiwxYnxm3F8q506uSWbIfCEVfEh38IKrNrP2yDE
	cRU19R9aMZusPWNTsC5zUXAm076Jzpe91IPL9yVInExoJdUfbut9gHBvWkdz67viP+h3o7a8uOFia
	AkMbPAoDz50wVCAgHUWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLCH-0000000D77k-3IfJ;
	Wed, 23 Dec 2026 12:11:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLCG-0000000D77E-0RId
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:11:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2F75561F34;
	Wed, 23 Dec 2026 12:11:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38E0D1F000DB;
	Wed, 23 Dec 2026 12:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027914;
	bh=PJd3Tz2ZFuxfQytR7PUgECLOlUmvsdWE7Z5KyGoAzDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KyvQPA1omqIeYHST/QY71d0/b3swcY4mJDzrdefvB6u4RIFf0guwdkEocPUbCr3PJ
	 HqupLVh/76k7E0gK5TbTBhw8arYJ1pKKbMigaXUVzpAB88naVyzYc+Bgw84tRDhkdZ
	 g8eRPhX5CTB3+6C6yushHtKPbnqXweuIMYgy2IfQU0WHLXiauFQlbmZgPhnNATksbl
	 wz5voL8jYM8TB9jM+ySpsa5L0qABMlEfG5CEWzcmns0Grke/fmUvYmIdKsu9NX2Ovb
	 2yP27TzXZRQPS0E2W3IPlp13oRknYG2uvTYgLPvWe4TTsRfLJayu0fGwz8LIu5qSn9
	 Dtb18KqILb0Vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Minghuan Lian <minghuan.Lian@nxp.com>,
	Mingkai Hu <mingkai.hu@nxp.com>,
	Roy Zang <roy.zang@nxp.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Ioana Ciornei <ioana.ciornei@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 4/4] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Wed, 23 Dec 2026 12:10:19 +0000
Message-ID: <20261223121058.1406652-5-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223121058.1406652-1-lee@kernel.org>
References: <20261223121058.1406652-1-lee@kernel.org>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ls_pcie_probe() passes arg_count == 1 to
syscon_regmap_lookup_by_phandle_args(), which populates only index[0],
and then assigns pcie->index from the uninitialised stack element
index[1].

Replace u32 index[2] with a single u32 index and assign pcie->index
from it.

Fixes: 4c8c0ffd41d1 ("PCI: layerscape: Fix arg_count to syscon_regmap_lookup_by_phandle_args()")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Collect Reviewed-by tag from Frank Li
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index 9dffcceafe56..35243ba26674 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -323,7 +323,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -352,13 +352,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
 		pcie->scfg =
 			syscon_regmap_lookup_by_phandle_args(dev->of_node,
 							     "fsl,pcie-scfg", 1,
-							     index);
+							     &index);
 		if (IS_ERR(pcie->scfg)) {
 			dev_err(dev, "No syscfg phandle specified\n");
 			return PTR_ERR(pcie->scfg);
 		}
 
-		pcie->index = index[1];
+		pcie->index = index;
 	}
 
 	if (!ls_pcie_is_bridge(pcie))
-- 
2.98.0.rc2.307.g244b56dba8-goog


