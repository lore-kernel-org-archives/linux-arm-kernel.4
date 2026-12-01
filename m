Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20834606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:30:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F1heXGP0;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bR8UBId8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=a2U2IIgRZfpmpUJfW3jTMN9LQeqXKpMjUWENf10pQGA=; b=F1heXGP0GZXi8kK7lMdoicTQ7V
	UpmMwmSVQRc4wTmuJylRTzALHmAa2SG5VEFNtN576igJ7NT2JB7QcpcDw2Q0iDd1hxPvA7YrC7uYz
	d6UEfgGPRnwWKZeplRsScIS5Xr8BVO+eef9Osc8o0vo9yTq4g5hdO1NdDxHP4PcGbUG9xWWIAHOm1
	fNMTZdBlvFzda4cUrR572ihbJN3HDt8z79zPxnYlzwb9HW4sRsxGPjpBs+xm00Vfmxp8Ab3af6AII
	HtrTlB+gx7VD02WcMHnCVjZynTn3Bfg2H3vn5Ba0L6BMZbEmkvqRbe3njJdU6wqx0hqlzRowfn4l/
	dNYGG2QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMzs-00000007m17-287B;
	Tue, 01 Dec 2026 12:30:12 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMzm-00000007lzb-1pEa;
	Tue, 01 Dec 2026 12:30:09 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56af0d7a2;
	Tue, 1 Dec 2026 20:29:50 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	bhelgaas@google.com,
	heiko@sntech.de
Cc: robh@kernel.org,
	maz@kernel.org,
	pgwipeout@gmail.com,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on probe failure
Date: Tue,  1 Dec 2026 20:29:50 +0800
Message-ID: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2319531d303a1kunm1181a097530510
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGRkeVh9JSkIaGBgeQxhCGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=bR8UBId8CAex25aVBVkUPAPrFAxcKvExJFpXbLETd2gCIlJFLbrI88HibfK+drYwJKXbk0nsZR2yLjaKmNHG3EJwTMfYBVGZCSRahv3tupdmS7EpD03v0AwdF/HERJzZY0VdfFA037vNRaplLhkqevbFWL6AsHRUw6/wIkiwJkM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=a2U2IIgRZfpmpUJfW3jTMN9LQeqXKpMjUWENf10pQGA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043007_392638_FF930A59 
X-CRM114-Status: UNSURE (   7.02  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If host initialization fails, probe cleanup releases the Rockchip
controller but leaves the chained INTx handler and its domain
registered. Both retain pointers to the freed controller.

Clear the chained handler and remove the unused domain before returning
the host initialization error.

This issue was found by our static analysis tool under development.

Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index ab2e26699409..138f69d0a18c 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -736,6 +736,8 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
 	ret = dw_pcie_host_init(pp);
 	if (ret) {
 		dev_err(dev, "failed to initialize host\n");
+		irq_set_chained_handler_and_data(irq, NULL, NULL);
+		irq_domain_remove(rockchip->irq_domain);
 		return ret;
 	}
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

