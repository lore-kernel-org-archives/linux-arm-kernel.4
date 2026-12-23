Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D820606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nRsXa2TX;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=b22G2sUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8zZs9ulYTKXjR20P6MXWpxYTtBUZGSYGEWl2EKAgJQ4=; b=nRsXa2TXwO2B6fQtNeWPUn3b3V
	8DOedEr0GzEo9zq7IO43r3CxBp3I/EN3v+NGTtUCK5V8ktRh48rCF/H2k66hgtTQryAnRsO2NVtSk
	INTV5SrzhtwGWjbT6l7mQdFLZjdtc951qqr+pXSUbHdZmu5fVh0EAdOSvEXtnWUfP9H//oA6/faYP
	I5NjoPZxJjoKYjdhNUTcVF2A6uMUmYGOUG+p7YRLPqAQwhJkk0Xu+GY4LP3OlMZhKklotxU0/mshV
	EgHcUyDoNmZMh/aqJmCAuNMouzulN4HHW9Wd8rO786G3rLcIlQiBmRzjL4Tu14ASSfHgwosob4b2S
	HcGbo7GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI7S-0000000Cqvp-3Z6W;
	Wed, 23 Dec 2026 08:54:46 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgI7N-0000000Cqs6-0r9U
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 08:54:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8z
	Zs9ulYTKXjR20P6MXWpxYTtBUZGSYGEWl2EKAgJQ4=; b=b22G2sUZtb1BRi8YVP
	SkIfhDdBsU91pigM02XEIIVD14gsCdlr92cpPDt8YWSVl98/NhoGFO9fU/c9Cao1
	VnmAmPJc210kWDi0N68bQZV3sgQ0EM3RljHKb9sRrU85Bw/Rjjx6BYns2GpuzmbY
	VL/eFoFhfTPAfN5cjDs1EXyqI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3H+U9jCtrvRGQRw--.51610S2;
	Wed, 23 Dec 2026 16:54:21 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Michal Simek <michal.simek@amd.com>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] PCI: xilinx-dma-pl: free MSI bitmap on IRQ domain teardown
Date: Wed, 23 Dec 2026 16:54:21 +0800
Message-ID: <20261223085421.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3H+U9jCtrvRGQRw--.51610S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrZryfJF17Gw17GF15Kr13twb_yoW8JF13pF
	4DJw1xWrZ5JFW5ur47Ga109a45Wa9Iyr9Fy39I9wnxA3ZxA34DWa4UWFyF9r4UuF48JF1f
	CFnxtF1rGFy7JFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRFks3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h7XFmsrjD7P4gAA3u
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_005441_590142_6D9086C7 
X-CRM114-Status: UNSURE (   7.73  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xilinx_pl_dma_pcie_init_msi_irq_domain() allocates msi->bitmap, but
xilinx_pl_dma_pcie_free_irq_domains() never frees it.  The teardown
helper is called on the probe error path after IRQ domain initialization
has succeeded (for example when pci_host_probe() fails), leaking the
bitmap.

Free msi->bitmap in the shared IRQ-domain teardown helper and clear the
pointer so repeated teardown remains safe.

Fixes: 8d786149d78c ("PCI: xilinx-xdma: Add Xilinx XDMA Root Port driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/pci/controller/pcie-xilinx-dma-pl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pci/controller/pcie-xilinx-dma-pl.c b/drivers/pci/controller/pcie-xilinx-dma-pl.c
index e18eeec..d33ddb6 100644
--- a/drivers/pci/controller/pcie-xilinx-dma-pl.c
+++ b/drivers/pci/controller/pcie-xilinx-dma-pl.c
@@ -458,6 +458,9 @@ static void xilinx_pl_dma_pcie_free_irq_domains(struct pl_dma_pcie *port)
 		irq_domain_remove(msi->dev_domain);
 		msi->dev_domain = NULL;
 	}
+
+	kfree(msi->bitmap);
+	msi->bitmap = NULL;
 }
 
 static int xilinx_pl_dma_pcie_init_msi_irq_domain(struct pl_dma_pcie *port)
-- 
2.53.0


