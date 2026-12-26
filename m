Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542B7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 05:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OExhgmxg;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H70324Z7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GomO6JoQdG9y2V96E3JMPSGVu5ozw7dPYscxUH6Kdzw=; b=OExhgmxgL6FsoiBM+HcQC+4P85
	N4YmhC3hyB2AvawXfrwSFN7ZjARWikQ6omFM1eOF6EXAzXsQ5IMh18UcFc0hz2TDvwGEEiS64DyI7
	SeWDWPsoRl+HazUU0hHv9deBsT6cbYIO7d8CuhdtTuuDiprSxV94PGOFmixwJF1LHNuukhyQuMc4Z
	94xE9bu/97Umj/F/8b6w8785uSRaUI+8qLEc0Y1C+n58gW0OI32eKTxm6JGxKICerqoNQmDQiAPQ5
	DZCyow1EExt6kRWk8tlTLxSDxBvMPehkxMJ/LwF+IC/UeEtpqzHs9mGnOzNPdigq9EULmQpYK8/7J
	ZRDYSdjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJwL-0000000H1S5-34go;
	Sat, 26 Dec 2026 05:03:33 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJwI-0000000H1R6-0yQd;
	Sat, 26 Dec 2026 05:03:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Go
	mO6JoQdG9y2V96E3JMPSGVu5ozw7dPYscxUH6Kdzw=; b=H70324Z7qtHysitvQ/
	EA6XMkkNU/omFkSfxxdbr9itcmlD51DGdPZ4/wsPQ9bhPk/h75st6nDQyf8Mu7Sa
	M97jROHZd9Gd73FuCjJecu7L5/DHIY24j5KutwLvhbcySXGlObOF0tfsoo0aZ+Dj
	zjc6FOhHEd9tiuHN3yZgOENIY=
Received: from niu-virtual-machine.. (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3n+t7Si9rbMFIQw--.11765S2;
	Sat, 26 Dec 2026 13:03:01 +0800 (CST)
From: niu xiaolong <n482525715@163.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	niu xiaolong <n482525715@163.com>
Subject: [PATCH] PCI: dw-rockchip: Don't fail suspend if L23 ready times out
Date: Sat, 26 Dec 2026 13:02:49 +0800
Message-Id: <20261226050249.3565-1-n482525715@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3n+t7Si9rbMFIQw--.11765S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF15Kr47Kr4kWw1DCr1DGFg_yoW8ZF48pa
	98ArW2yrWUKF4Svr1vka1vvFyfuF9Iv3yDAa4kG342vasIqr1rKry5tFySqr1ftr4rC34j
	kr4qga4DAFsxAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piA9N3UUUUU=
X-CM-SenderInfo: rquyjkysvxiki6rwjhhfrp/xtbC4AVavGsvSoXAzQAA3F
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_210330_778427_0F11B4D5 
X-CRM114-Status: GOOD (  14.66  )
X-Spam-Score: -1.8 (-)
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

Commit 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off
fails") made .pme_turn_off() return an error that aborts system suspend.
Its commit log says that Rockchip only returns an error when PME_Turn_Off
could not be sent, and that the PME_TO_Ack and L23 ready timeouts remain
non-fatal.

The code doesn't do that. rockchip_pcie_pme_turn_off() ends with "return
ret", where ret is the result of polling for L23 ready. If an endpoint does
not get there in time, -ETIMEDOUT is returned and the whole system suspend
is aborted.

Return 0 once PME_Turn_Off has been sent, as documented. This also matches
dw_pcie_suspend_noirq(), which only warns if the link doesn't enter L2.

Fixes: 659ec6aafb18 ("PCI: dwc: Fail system suspend if driver PME_Turn_Off fails")
Signed-off-by: niu xiaolong <n482525715@163.com>
---
Tested on an RK3568 board with an NVMe SSD (Gen3 x2), using pm_test=platform
and a test-only hack that forces the L23 ready poll result to -ETIMEDOUT:
without this patch suspend is aborted with -110, with it suspend and resume
complete and the SSD is still readable. The timeout was injected; it was not
seen naturally on this board.

An AI coding assistant was used to find this bug, write the fix and commit
message, and run the tests.

 drivers/pci/controller/dwc/pcie-dw-rockchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-dw-rockchip.c b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
index fbcd89864..246e9ae81 100644
--- a/drivers/pci/controller/dwc/pcie-dw-rockchip.c
+++ b/drivers/pci/controller/dwc/pcie-dw-rockchip.c
@@ -500,7 +500,7 @@ static int rockchip_pcie_pme_turn_off(struct dw_pcie_rp *pp)
 	if (ret)
 		dev_err(dev, "Failed to get ready to enter L23 message\n");
 
-	return ret;
+	return 0;
 }
 
 static const struct dw_pcie_host_ops rockchip_pcie_host_ops = {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3


