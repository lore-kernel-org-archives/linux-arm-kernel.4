Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C5EF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ABqnudvA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmsAUbjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MRW/HyNaSWF3ZS7VsLBBD3si2IZgxoiC3deyL8e4jpk=; b=ABqnudvAMNRGPl
	F7qdt7EJDGHRSlQYAVyTbpVOOqM4ATMrc4csLORgWPY+FMw28TzntPlcMAQD0VIJKKQ4YBsD7ByCZ
	UBNPL39mRkOnEaElRu4XvJwl4hTTfXM15RzHYRDTH3rTGPSK5ReztrphSPbfsll7BfwRizz/gZQo6
	4N7uLgbJlych7jhwZ1PeqwxGrzs2RdBVcLoZEVJRYGiS5a5XQ3MGyOw8Smyfq3dRr+8EKy/r/+e/r
	wkeWt4IjStMsQMkpAnUQvjQRi3P1PxS0j+kIU3O8H1ZaeC7bJKdBbbxFuYb4Eea/5mvzN6s8sAMrW
	4h9dqR3qmsHVUI+ZkF+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgrU-0000000Fvke-0lta;
	Thu, 10 Dec 2026 16:19:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgrS-0000000Fvk7-3gdo
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:19:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 524CB450EB;
	Thu, 10 Dec 2026 16:19:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76D851F00A07;
	Thu, 10 Dec 2026 16:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919554;
	bh=MRW/HyNaSWF3ZS7VsLBBD3si2IZgxoiC3deyL8e4jpk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UmsAUbjprm7mKy6ti7VYKMlo3IWZIKpYQC5Hp2y5/BTgHXE7lI81tzYEzx7J6wCVZ
	 2wO/B61wqsel+gaR/MLaNpZ4y9VWiXwvjoerBhZhYr+vLA+mGbVZgod3BKgNop2hiO
	 0luvb5Z+IgiL48j8n5AaKQnRLXpwhqen2rMR93o3++hL8qQMCeh/Lnm2ffHhrkcRo4
	 9SppbIWfDIr/oOIZ6+Z9YciqY42fx+T6e+fprtwPYmdLdJbFK2kt9oRoTM2pMeQ2Ij
	 GWbDyIbgXNRleb5QL0DSaKft9iYzg4CJvO2dTvgBQUTgPWCNZoiaEtm6M+ivjG36la
	 HaXaku0v0nGbA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: bhelgaas@google.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 vigneshr@ti.com, Hans Zhang <18255117159@163.com>
Cc: a-garg7@ti.com, robh@kernel.org, s-vadapalli@ti.com, 
 linux-pci@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Nianlei Jiang <nl@viewing.cc>
In-Reply-To: <20261210101806.1932694-1-18255117159@163.com>
References: <20261210101806.1932694-1-18255117159@163.com>
Subject: Re: [PATCH v2] PCI: j721e: Fix runtime PM reference imbalance in
 j721e_pcie_ctrl_init()
Message-Id: <179691955001.831401.12444081087234475232.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:49:10 +0530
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


On Thu, 10 Dec 2026 18:18:06 +0800, Hans Zhang wrote:
> j721e_pcie_ctrl_init() uses pm_runtime_put_sync() to power the controller
> off before programming the strap settings, and pm_runtime_get_sync() to
> power it back on afterwards. If any of the strap programming steps fails,
> the function returns without re-acquiring the reference dropped by
> pm_runtime_put_sync(), leaving the runtime PM usage counter unbalanced and
> the controller powered off. The caller's error path then calls
> pm_runtime_put() again, underflowing the usage counter.
> 
> [...]

Applied, thanks!

[1/1] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
      commit: 90888b35112ac19aa0e1cded4bbcc1f713fe4770

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



