Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACB6606A699
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x1llEFXV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo7VrT2J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=; b=x1llEFXVV9dmXQ
	2GeltsPTCRQXaSxmUhlrRZjvCgkwjFeeo3T+0QXkFqAMTtZT9PmJ2h+5Lg8t0V1Qwe0wApJLNVS4m
	Ob8uxa/AfRvywXO//pqhLhcxMG4dLrfYu0aGNxEvgu4sLVnjkSHnbg25WNAc3iF7SsCIvok3qJmbC
	cGE/tmQERhV5o1zgjdwoIsqzfcU4TZM6/IHz7lEDu15FQsIUdoW1evUW5Bo328HFaPSL86MVXrMp2
	8qrSxam7XPQYsKNgQLNu57yk/CKozKuv5JUL9JUzw+cx3Wu28PKfnvpSFLhuObufhUQ926aAuNPRL
	HnCN+XeIRJ08G/B7QaWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3UJ-00000001K5p-1BrV;
	Fri, 11 Dec 2026 16:28:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3UI-00000001K5V-2yKH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:28:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2D32E45F60;
	Fri, 11 Dec 2026 16:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2504A1F01563;
	Fri, 11 Dec 2026 16:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006530;
	bh=W4yA3UFOf2ROIMbVRYFu4ZRsm9dboUXXViVuidm+1Ig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fo7VrT2JdpyssfDCkYu4SEnJZ3MZzH7XAJGklmwAFOYfhYVlRrJMrADsBE/KXafR+
	 pzbr8rCeZkDKMwlbfMeHXSyxxsXWe9fkXhnFN9eCn0WFWtooEf9na0PjH1NV6hg5cH
	 RfPGApm0hJGCp13g4/hmDUq/vb6wW3DBftCtKrK5bvA2hHlEuHmUYBgTSIgSg90mDL
	 lxgQfvUXj2p29M2Nf/Q7klBomgm+BipmYSQhEMVAHHEs6aUGZL58SRnm2hvA2gxOJM
	 mpOkfS7VTvOqv21GUeeuWLnHIkwhNYcY7DG7NijUtn5bFpB/O1/w4OBvRp7vHiF/S7
	 kMgkpj7UTCf6w==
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
	Sascha Hauer <s.hauer@pengutronix.de>,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Frank Li <Frank.Li@nxp.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/12] PCI: layerscape: Read populated phandle argument instead of uninitialised stack slot
Date: Fri, 11 Dec 2026 16:26:16 +0000
Message-ID: <20261211162734.32596-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Fixes: 149fc35734e5 ("PCI: layerscape: Use syscon_regmap_lookup_by_phandle_args")
Closes: https://sashiko.dev/#/bug/linux-8ffdafa5-5a21-45d2-be37-1b51f2bf47a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/dwc/pci-layerscape.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-layerscape.c b/drivers/pci/controller/dwc/pci-layerscape.c
index b3ffd6a765d3..d1b905b10a00 100644
--- a/drivers/pci/controller/dwc/pci-layerscape.c
+++ b/drivers/pci/controller/dwc/pci-layerscape.c
@@ -317,7 +317,7 @@ static int ls_pcie_probe(struct platform_device *pdev)
 	struct dw_pcie *pci;
 	struct ls_pcie *pcie;
 	struct resource *dbi_base;
-	u32 index[2];
+	u32 index;
 
 	pcie = devm_kzalloc_obj(dev, *pcie);
 	if (!pcie)
@@ -346,13 +346,13 @@ static int ls_pcie_probe(struct platform_device *pdev)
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
2.56.1.987.g2ec0ab4260-goog


