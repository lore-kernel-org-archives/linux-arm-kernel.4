Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999D4606A339
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NiLmTfZK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckGbUiW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=; b=NiLmTfZKrORMpczDfJX7hOICiW
	lm4nAm4IrtS4iBslejVQJKwSkd3nlwbSGlmphnyNNqsfPcsDumIkLWPkzN74AIGA9FmY2VaE72kwf
	a2WkTFSkXff5TOZ9u6imR0PxKqiVQfQFZf0CsPjGMuy+an/hOIpzkLre45xWCdD6+xyZPcA1Eb5sf
	TfQtJQOuRl863/tQHRwCFYFEAdOpvjiJrNRuYSQ63P/MlVmwKh2XyG8S1yCcOG7yI8HZLUSfJKulY
	wuDEPMGnbIjdcKTAc5FHkdJJAwLYERyoYiDJtr41JuFAjVczlemJAYfTicAxHI6t9ZY2XVhJ7OIGW
	6SshOiaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKg-00000002foe-2wP0;
	Sat, 12 Dec 2026 08:19:54 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIKe-00000002fnh-3uvF;
	Sat, 12 Dec 2026 08:19:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5284E4085F;
	Sat, 12 Dec 2026 08:19:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797063592;
	b=XlayQMnjLttrRs5GGED5fUx1O1hL+M0U+MqIwwHqwOe2W9R8MNE092tWnH+JebdoUzmD
	 ZEmxzvKowMFgJEztLbbAv/hTRGo8rcee2QDs+gsoNd8RIVRmL1ulx5OCCgOkA4oVJmYIt
	 P15JXd9voW/MDxxBTlmLqJc/BUE+lxlTjTbxMsY2imz9QMSExUflkiKdqbXhRwvjxfXX4
	 F5L0bmLMx5isy8yifVtZRBsp/QN9SlQZMB2+3gxTF8eo4bl2JtnOm5Or1ZlMqc0dWtWWB
	 7r/dp4wTkPvRMQRRc9C6Zk2L4jzDUyBWKX1/J2cJzGiPuM2X77cCvidQ8H2sIe7YlOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797063592;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=;
	b=d046ZgsB38fRjmYqTKLlOVjE4AcAwgvZsAiXzAK12L66R4u+mGS2peXHLF5Cq8SHVKHW
	 RnQM1kh2YfaqC97jxPgdo71iqamIPGlPSn1E4rVSYdLUi/9qipS2RxtqV0V3YW4X+Tu93
	 r8aag7AJDLdTdgDyJ/MreaManjDbAnUEJqh8JZr35s9boPfyUSIIp2gbl0TbIVyxeSEv3
	 fG3F79cPAEqt7akUzD0d/L25JxuMGrcdfiQPTsCVV65fgWvwpxLil5ati1cEZMOO3RXbn
	 6Qn8fO/R51l3+93j84VFZlI5NFvOzITUyN9mWJml2ua6lnri1XPUDMZoN1JSpuxgygg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8D3C81F01562;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797063592;
	bh=MebW34kEBdSU4JBPVAd01JlCTzaA+kunfYZu1GIVkU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ckGbUiW+EDBl1HugVo2Rx/xMz+n0wXanFu3TBIy0adu0cHSDZkf5tPU9m8jDrgvAz
	 FzKvfOd1i1qt+oqdJr86zWr0W5ylJdW5sx+OzJD+cCJc50csYYH2CmOaERA0o8Xm8H
	 1qa3f5rALGQiKzV7cEyN8JBgqPW7agTE3k8EScPL56gdLYE5Qjd61bzOmVnLmKTJnm
	 i/E95O2vs/KEMJh/BCSz+yJq4dh2Nuie5DxeCVtn+C6PvQYKnqxvlEfSUNp4Y4/Oog
	 N8LQYlzDb1z9O66wfV9sVoeE54Z7dDnCKOPwhFhP2cgD6hTBcA0X36DNObIPidoIyc
	 VpFZ3oUX7Hfbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 191B652D39;
	Sat, 12 Dec 2026 08:19:51 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 11:19:49 +0300
Subject: [PATCH v5 1/7] PCI: dwc: Export the multiplexed MSI interrupt
 handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-cs7542-pcie-v5-1-896fa694d6f6@gmail.com>
References: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
In-Reply-To: <20261212-b4-cs7542-pcie-v5-0-896fa694d6f6@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Jingoo Han <jingoohan1@gmail.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Krzysztof Wilczynski <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797063589; l=878;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=GTM2dcmwo0iW4jXggjg5oFsaVaBvkKmvAM9TiaW5zOo=;
 b=DsGPrjzbOzHZm/kTSapOORxRLQIgWtvwaQe4LrBWzISM6Sht4HPdimm3litwP35+F2q0tDFxG
 twfcHzvtRpKCJQiLVcn50Sa3mUV7Mm2IOo4k+euVbSUdZVUn0h+3ndm
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: filipp.dunsky@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

Allow modular host glue with a combined application interrupt to dispatch
the internal MSI receiver without installing a second chained handler.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/pci/controller/dwc/pcie-designware-host.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index bbb02458af58..1d076bb62783 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -85,6 +85,7 @@ void dw_handle_msi_irq(struct dw_pcie_rp *pp)
 			generic_handle_demux_domain_irq(pp->msi_irq_domain, irq_off + pos);
 	}
 }
+EXPORT_SYMBOL_GPL(dw_handle_msi_irq);
 
 /* Chained MSI interrupt service routine */
 static void dw_chained_msi_isr(struct irq_desc *desc)

-- 
2.53.0



