Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869B6606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 16:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GAgDIf0l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gADmWPBL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=; b=GAgDIf0lEFKsut
	7/MNgvxtTW7VS0T1OCXT3GfykMG8TTQK30NdBSfCDJX6Con7ENrdhy0ZYg4fndg/0TBXSDyLsQHcK
	yHDY//TEcB0cFi3Pt+lRHGo+cgoigKMoEUxaZk2UeqJFUUA3gjCEqfkaxjpK8lEJng7qDRn+RVW0Y
	WkA1hDbavWONw0j8rQDaEm5LQt/T9+wOPV4tems2M8E8TUj3H6Rgot3vKVRsSdeiU12XbBXpQV6sc
	KXttZ0OhoIDwlG1IaCnazHL7387wpROTDNDp8PZrQal61hQFzMrhTJiA5s+mcr3L+AyIopnws8A7F
	asPXGdDb0P+mKtcMpWjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhgo-00000002ESZ-2u7I;
	Sun, 29 Nov 2026 16:23:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXhgn-00000002ESE-0eFt
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 16:23:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4C85A41291;
	Sun, 29 Nov 2026 16:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1CF91F00897;
	Sun, 29 Nov 2026 16:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969424;
	bh=6G0q9Fx3chmEsQ+E9jI4mZL4BNuAnDBl7kdkKeu25nQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gADmWPBLUCXpX1e1IU6xMCsiMKTYKJ0jQPS6lR8UscYTAXH4YQsVzh7xTw4uK3P5Q
	 LS+OVpl7GaoTryxm1oPF9i0wzrf/1G5vIdf/b1VDAyvx5IAuMQB7L2NeDtHjWrt6Dy
	 QlO5jb11aZALk8ziIw15VgkbHFli3rdxlzJ0tDZAoakkwjEhjIURP/RdJTVG8yvuns
	 icoX6yzWYjwlGh6jOkQAx4j9uf3JV0ZrMDHO7Mb/eR8VIXgZzmb8ZmrnHEF9obwySg
	 tU+xe4P/IqbRMyntnKjEGpU2EH/aYRmmk+0UFD8OP4D1PxIfgl9rWC0Eh8jcuH7+Qo
	 gzHzOk1ZkO5GQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Jacky Chou <jacky_chou@aspeedtech.com>
Cc: linux-aspeed@lists.ozlabs.org, linux-pci@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
References: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
Subject: Re: [PATCH] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix
 enumeration race
Message-Id: <179596941934.38991.9685777776951105684.b4-ty@b4>
Date: Sun, 29 Nov 2026 21:53:39 +0530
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 09 Nov 2026 19:57:44 +0800, Jacky Chou wrote:
> The ASPEED PCIe RC driver opts in to asynchronous probing via
> PROBE_PREFER_ASYNCHRONOUS. This allows the driver core to probe it
> on a kthread in parallel with other drivers instead of waiting for
> it to finish during the synchronous probe pass.
> 
> On boards where a PCIe endpoint driver is bound early (e.g. built
> into the kernel or probed from an initcall that runs before late_
> initcall), this races against the RC driver: the EP driver can start
> probing before the RC driver has finished enumerating the bus, so the
> EP device is not yet present and the EP driver fails to bind.
> 
> [...]

Applied, thanks!

[1/1] PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix enumeration race
      commit: 39cedf243a0fff9b3374506a03d37c9502161889

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



