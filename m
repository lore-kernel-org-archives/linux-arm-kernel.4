Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E223D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kj0ZxXWC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCiaMz7B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=36YZDjCuPK0xKu2zNacq3psdAX13aHbWbSn3DZ5nlwM=; b=Kj0ZxXWCgPxy+m
	5u+8BfSPQ62mu9SnPFqD1WeFde5VvHAxiORMZpnjAIKMBtx4feLSZ+HuG1KZfnVyKKEaMN5gxVSP4
	BWA4TA8Eh+QXxAwoGUvx9FEEeFU2MWDdl42gzuqwJnpKdNsDICGU+IRfI6iNTPGLVQAsAAX1hbtEI
	CLZEu+cv+pajfzagO1ypuHENWra8CUJaTVhWvrEiCAbsAiRk3ZOINgyDe8m92ulWgzsm9owV60F9r
	Spy/8PeW+w1F6BZeZgCsjfCugLAbApJ21MZlnqxPFHVpB3rXaZ1/wqc7HF/2z9eXtHCFqSvMaMlbu
	rFrutC0SF15RGEOi3KUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTv-0000000CPz0-0KAM;
	Wed, 09 Dec 2026 15:21:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTt-0000000CPyi-3Lx2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:21:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3D6862528;
	Wed,  9 Dec 2026 15:21:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48AEE1F0092B;
	Wed,  9 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829680;
	bh=36YZDjCuPK0xKu2zNacq3psdAX13aHbWbSn3DZ5nlwM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WCiaMz7BfYJ/Lxos9hq2nKR6Xz5z5h2YLUzl33PlfRBc6sIXRLx1nckGZHIcK6eoV
	 hDfjic8+DiVLgozI4KGiQbEMb4ZTTIpXgFfkajFbId+rDncMDEFBIhu7uP+oXj3Yix
	 3HMFtwbLcrBPmJcO3bNIn49OGRWpnz5+1OQtQ1fQ5XkmpfDH2GJ82vpYTnN97ykYeh
	 Z6R5or/tmgKkXOzNTnLMXiPv2xTaNVgbZ9yHQK91atwpYM9fvcZASXiM3CPuLH4fik
	 RWBE4JBXEw8RKiwXQN6yzw51me/gPlVM7sWmBdVp7DeWrQyQZyN1r9YLrcBSFfEDpj
	 zLsUP3aXeuC6w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Richard Zhu <hongxing.zhu@nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Rob Herring <robh@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261123124110.563397-1-stefan.ghetu@nxp.com>
References: <20261123124110.563397-1-stefan.ghetu@nxp.com>
Subject: Re: [PATCH] PCI: imx6: Use dev_err_probe() when parsing Root Port
 nodes
Message-Id: <179682967483.651011.10934402957737964715.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:51:14 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 23 Nov 2026 14:41:10 +0200, Stefan Ghetu wrote:
> pci_host_common_parse_ports() returns -EPROBE_DEFER when the PERST#
> GPIO of a Root Port node is provided by a GPIO controller that has not
> probed yet, e.g. an I2C GPIO expander. imx_pcie_host_init() logs this
> at error level on every probe attempt:
> 
>   imx6q-pcie 4c300000.pcie: Failed to parse Root Port nodes: -517
> 
> [...]

Applied, thanks!

[1/1] PCI: imx6: Use dev_err_probe() when parsing Root Port nodes
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



