Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2CB606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HHP0IsnE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPOoiXRz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VvfQJMZDd7uLjQUzFC9cPiVOC1cIRzH5IUFSiHddDZ8=; b=HHP0IsnEvAn5F3
	KVPEDrdNaxWKV2SXhT/mySmXDj9CNijUnvLMge/p7olAUY8SfZtI2mxwjAMPLHg3KY4gyuut+r0h6
	aLwo42iYjUgJnQCg0mcAh1mWr52ZR3oqLwkYzu2S6vks84d7h/pk8BDgpozDEa1WoHbO5ULZ21mxH
	W+FizrGWSwMN/nDCA4UJzV7T8c0DwCxuGGlwc6x0vHk0O66Ytfhk8Jh6x6kblpGnwOc36+3guwIyy
	R40r4m0yIs1MazUseib35j6u/4p9DOSG08SsMoAATvn1z3jq1iRpi/82W45nttqqaopDQrgXPi7vE
	35e63KHv13i3HOFpdHmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD7J-0000000HAad-33o3;
	Thu, 17 Dec 2026 15:10:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeD7I-0000000HAa6-269S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:10:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E85740822;
	Thu, 17 Dec 2026 15:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF081F000DB;
	Thu, 17 Dec 2026 15:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520199;
	bh=VvfQJMZDd7uLjQUzFC9cPiVOC1cIRzH5IUFSiHddDZ8=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=SPOoiXRzBj/y2oO0MW32iCqjHWMxlJYafXjW60a+iH2B+xC2+6s27azth/Y/fsExI
	 v2DSj377hVAwkf8aECwe94jQ0Byz2i+xxI9/oi2CzcrJsN89IZ3oZ7KsXhqXJfod4A
	 TmsvhqoFreLLuabLkbTwL3G7nZUxEaLhELqeI747rzqaVkE06aNyoBmcRZo/doYahn
	 1xiBELdAYSvf9PjukZb86jFVqSccgmO2Im5lTrr1saPiNOOpVIxv8mTjSRT8wFKuLt
	 vMo5SMKN+JfSKv/68eh5oGzd4ZqJ2oKJrUEf/GksFsw065nbRoXRZ25PSCNrHAEwh6
	 m1P3v4dAE7p4w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>
In-Reply-To: <20261214093849.3877-1-a.s.protopopov@gmail.com>
References: <20261214093849.3877-1-a.s.protopopov@gmail.com>
Subject: Re: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon
 lookup
Message-Id: <179752019534.121076.10543546267206027686.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:39:55 +0530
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


On Mon, 14 Dec 2026 09:38:46 +0000, Anton Protopopov wrote:
> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. The j721e_pcie_ctrl_init() function checks
> only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> which uses it as a regmap. This leads to an oops.
> 
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Propagate the error, so that
> the probe is retried.
> 
> [...]

Applied, thanks!

[1/1] PCI: j721e: Check the error of the ACSPCIE syscon lookup
      commit: 625c0ea03e95be8f61c5fe7a84cdc542b27f5308

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



