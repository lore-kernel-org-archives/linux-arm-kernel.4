Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69684606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ObPXYN5y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbiKt4ff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y9hvxXExPdOUWn/b52AWzW+vEHgwuO24aDb17/ifDUY=; b=ObPXYN5yWhlWLy
	wW2jrsDclkaxz783dwTVNOc9TiOrud7Bpc8/+oJvuJHuklFC7+/jNMPObOlqbHrkmMwWu6TIofd36
	/AR3wfqhjZtUxgwHg+l47Z24NkoIo4pLSScCSiF3GBCQH4ns9hrl/YiPDvPjaQZExTQVKvh1HKxgx
	x7gXs5xAXUtJtDN8DD1Q20diicDAjBNuHjUuKYb8QMXi3xQIu9+o52keYCQsmlrh0UYWZ4EPabBTk
	2lD6+C29XmygUi51jUlDWWfoG06QE06bDu/KFZ9GUnGZr3OsHVetHmUhZ6l+x8CKdxBYeeJK8BW69
	0Qq37Ro5AUptPGfrWR8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3UZ-00000001KCz-20xc;
	Fri, 11 Dec 2026 16:29:07 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3UY-00000001KC2-0LQm;
	Fri, 11 Dec 2026 16:29:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0EA643901;
	Fri, 11 Dec 2026 16:29:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBA71F0156E;
	Fri, 11 Dec 2026 16:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006545;
	bh=Y9hvxXExPdOUWn/b52AWzW+vEHgwuO24aDb17/ifDUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gbiKt4ffsAjt1wqXYkrAPasWQmHFTHwe0rrn+qPUJtyS4hvwzYmYBcXPmEXNB8wmr
	 HE7VNcdGF8dBtJR2ofKlmKiSBwKrW7yDpWumuDyRSJjQvbkq2ICA24mWN+pLHPL757
	 0w6LzkLRylhXEsBFPsVh2TM8NzTI/YGdqJiVj/PjrYzbs2Ybqpm6c47iYda3TgW4pR
	 TS3BInEXAvBgs8lYUYvJ6R83AT1XMM7tgsSa3G+2YrBnATf1+KbzTI9ICLGSpEaBZc
	 5+fegNegYF24La0cfc94HvKV6eS2F0903Tola6QGQ5252jHjbcec9YPLmwmcy4ZpjU
	 CAbEJWFuusYTQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Simon Xue <xxm@rock-chips.com>,
	Peter Geis <pgwipeout@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/12] PCI: rockchip-dwc: Tear down INTx handler and IRQ domain on host init failure
Date: Fri, 11 Dec 2026 16:26:18 +0000
Message-ID: <20261211162734.32596-10-lee@kernel.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If dw_pcie_host_init() fails in rockchip_pcie_configure_rc(), the
chained INTx handler and rockchip->irq_domain remain registered after
probe fails and devres frees rockchip, allowing a subsequent interrupt
to use freed memory.

Clear the chained handler, wait for any in-flight hardirq handler with
synchronize_rcu(), clear the handler data, and remove
rockchip->irq_domain on the dw_pcie_host_init() error path.

Fixes: e8aae154df61 ("PCI: rockchip-dwc: Add legacy interrupt support")
Closes: https://sashiko.dev/#/bug/linux-ad1fc26b-fb91-4418-9180-13dbf99b5cd9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index a1b0d8b9c34f..2ae9e24cea01 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -821,6 +821,10 @@ static int rockchip_pcie_configure_rc(struct platform_device *pdev,
 	ret = dw_pcie_host_init(pp);
 	if (ret) {
 		dev_err(dev, "failed to initialize host\n");
+		irq_set_chained_handler(irq, NULL);
+		synchronize_rcu();
+		irq_set_handler_data(irq, NULL);
+		irq_domain_remove(rockchip->irq_domain);
 		return ret;
 	}
 
-- 
2.56.1.987.g2ec0ab4260-goog


