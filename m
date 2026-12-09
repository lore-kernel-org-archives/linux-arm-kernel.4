Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A42606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NIH1HaOB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIKPFXHD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D9ns97f/54C0Q5cBY+je0MRg/1ykD+szOA4MDbo1U+s=; b=NIH1HaOBRRFB3i
	VtaH5YttApEHoP9S2wYUcUOeuqf5FePfyrJ8AomUyRuY3qkVVvZX9Gwd1YuthNeu8G9GQuFT2lXKg
	7LVkbGK2YtrXQEKAlTqhi61Uqyb72XeeaEkaHhoLbqF3P+QJpzw+bnYzCNsm7HNBuwSbfwhgDhsMZ
	JT0QcYbLrm88AxML8RI1jvoi6xELYb2QfBmwD4zn2coVjbJ6CiwgchGw0cMMz3ygaL1PPzGUQoIaD
	wVlX9fChM7X5um2/N9mIb/4S/i8UbkZRnLGGIFkCdzG+svD943LumGIz/EZku8vH4gL2SyWtc02Jj
	0tTi3xGTCCE7TpFfAOCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTj-0000000CPuA-3GaF;
	Wed, 09 Dec 2026 15:21:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJTi-0000000CPtt-2B3h
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:21:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1C0F62570;
	Wed,  9 Dec 2026 15:21:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644C31F00936;
	Wed,  9 Dec 2026 15:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829669;
	bh=D9ns97f/54C0Q5cBY+je0MRg/1ykD+szOA4MDbo1U+s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aIKPFXHDkXJJtUS//cGaUKSMfm9aCfAtRLuuB+MWjvPrT6OdlyDGVZzmjo6xnzs1l
	 aregvNKVpCksaRB93iNV+Kdf5puz9LRmqw37lk3z1gfE/GVLH8ThyUEmeHkl6gP2CC
	 UyhFGWluygfcrwZatfGotvyEEV2H8LKBuXUX7RTHLhyibevt20JhS8TCmEKGmtrdqj
	 NaKXZ8dWlnK412imPUD4z5DRW23u5EBwgylgpu5gDDMKyz+4hztGLnWpvsiiu9zjvh
	 7PXiywcYC2gmSKolxyEjLBXUNWWrqh2i1Hp3OmjsZ8e4/DpNm+rQaP6YKRI4YMMCs3
	 Bd+g9RgNlffqA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hou Zhiqiang <Zhiqiang.Hou@nxp.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Vishal Satle <vishalsatleit24@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261118093731.43980-1-vishalsatleit24@gmail.com>
References: <20261118093731.43980-1-vishalsatleit24@gmail.com>
Subject: Re: [PATCH v2] PCI: mobiveil: Drop unnecessary msi-parent check in
 ls_g4_pcie_probe()
Message-Id: <179682966598.650958.6171457858259303540.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:51:05 +0530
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


On Wed, 18 Nov 2026 15:07:31 +0530, Vishal Satle wrote:
> ls_g4_pcie_probe() calls of_parse_phandle(np, "msi-parent", 0) solely as
> a boolean existence check without releasing the returned device_node via
> of_node_put(), leaking a reference count on probe.
> 
> Instead of keeping the check with of_node_put(), drop the check
> altogether. The driver does not use the phandle directly (the irqchip
> layer handles it), other PCI controller drivers do not enforce this
> check, and without "msi-parent" INTx still works even though MSIs will
> not, so probing does not need to fail.
> 
> [...]

Applied, thanks!

[1/1] PCI: mobiveil: Drop unnecessary msi-parent check in ls_g4_pcie_probe()
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



