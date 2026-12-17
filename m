Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B5F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHsNipVb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCqInghu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=; b=QHsNipVbZQY0iQ
	EsGeVgGkb1T12zj4xqavbCRZjdoZF5oxob/LpmpmriMMZxyWsAs8qDRK9linICwnEYTrD3HNOijPa
	ceA4YYKDpfXgEsjfVUR9ob36MLsb+FiPxzxv/YjyukYGk72aPvQGtmsE6cWCEmq0k06HW9xevf37W
	DgxT9i0kbbPf+AyewCo30NmcN3uDUAAvGvUgA7jZfeaD6qeFl+S6k/CaD6PdmF/JXLK+zb9zkAaRl
	jOf0/sEYJfR/g4azM+ziVlAcrXeU+rh0P1lUXSJa+oaQMc1UID1FCLPdMg/6nGNyOSQOiLGP832kh
	6+wUzXl1sruyCIyOnxAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD7s-0000000HAgK-3wfH;
	Thu, 17 Dec 2026 15:10:36 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD7s-0000000HAgC-26as
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:10:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45A62465CF;
	Thu, 17 Dec 2026 15:10:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3679A1F000E8;
	Thu, 17 Dec 2026 15:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520215;
	bh=2Wl1TBBhl7qB0JxZD6bPakwqvjQuPgC6KoRWRIdr2bY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TCqInghuzdFRYYRYdSJ0798dIimQ2+7QDoIf23nnISMsatVZGaE9h48z5S9GVt/rU
	 L+l7/a9PkZ6+UCcZKnRKGU6ylcQWhMhiz85xkDtjS4z5wEk7vsZG8hOx/PBi8PivFd
	 YDuH426IlWQu31AgXZW6Qk5NZluf2iNAO7Id4tAWSLxw4TbqsKAm9KwlFwLdHZ0VGZ
	 Fefp5gcP62DNTnIG4owuISp+nQdeSQ+UlNRehWyK6hswvyu957uh/KX/AQVGrBMQB3
	 nss+w9rfdL5nvATfGg6PLue1M9xJtXjoW4U3vBYAMDfajPreER/kwjGNhrwVVzrFs0
	 0+shQT5b8L1bw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jacky Chou <jacky_chou@aspeedtech.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Mo Elbadry <elbadrym@google.com>
Cc: Rob Herring <robh@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-pci@vger.kernel.org, 
 linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
References: <1797369397.series_3_pci_aspeed.00.elbadrym@google.com>
Subject: Re: [PATCH] PCI: aspeed: Use fsleep() instead of mdelay() in
 aspeed_host_reset()
Message-Id: <179752021079.121130.9480164579357896223.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:40:10 +0530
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 15 Dec 2026 21:16:37 +0000, Mo Elbadry wrote:
> aspeed_host_reset() is called exclusively from sleepable platform setup
> paths (aspeed_ast2600_setup() and aspeed_ast2700_setup()) during
> asynchronous driver probe, alongside msleep(PCIE_RESET_CONFIG_WAIT_MS).
> 
> Holding a CPU in a 10 ms busy-wait loop via mdelay(ASPEED_RESET_RC_WAIT_MS)
> wastes boot CPU cycles that could run concurrent asynchronous probes on
> 2-4 core Aspeed BMCs. Replace mdelay() with fsleep() so the thread yields
> cleanly during the reset assertion window.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()
      commit: 8a7feb3ed69138f56962513ae57a1438819558c6

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



