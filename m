Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199BE606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MmTIzrvO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlhTr7Qu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G4v/U9uGL3wtVzz7Wn3C1clHUlI5LLQquOZAwbg66YI=; b=MmTIzrvOwbQXuF
	x8wmO8iWGpY62pV0/hdR27NmH3fqcnooa/wqoMFGJJw0HcTwqpcuLgsNTY3wgf9ln4KzQ/hsIbWgR
	AukrsX8esj1hK1/MjoT9RGfbDstzLEvP0KCVPIeHs/qFF+wEHMuI8hG1E1oSJyxC2oZeMWRRNuZgr
	FYhQAZegDzBVpc1kPxHErMoaKRtEZxzQdBO1uWCPlEnJI8X2nZ+s4FW6K5C/6URDytigzASUK3b30
	L9Qdw1rDcednNAF67i+xLXff5ivFbGLEnPWg8P44HKTVg3yggGVy/ENVD4fPJsbDwNQd/lXuTyL7Z
	hUA34pSFRbnoF5cdTqTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnK-0000000AWET-0WgF;
	Tue, 15 Dec 2026 12:38:14 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRnJ-0000000AWDp-085S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:38:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 79F64618B1;
	Tue, 15 Dec 2026 12:38:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9761F00936;
	Tue, 15 Dec 2026 12:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338292;
	bh=G4v/U9uGL3wtVzz7Wn3C1clHUlI5LLQquOZAwbg66YI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FlhTr7Qubjj3UZCVdbvLrQWsb6kYr57u/8OKFN9HOn+z7Qr1Hslq9Gnj0VITvHEwS
	 QwzLCdqnE0373HLcopFipg3jIpZ9yFnxtLES/XO9jTFMqTY6FbhDEU8LD8mgaYHc5W
	 QUO4eF1NxyoWTEP/tGrBUUpA9tbyfTCWVizhXyQCoiASYLBxLKZCA1qeZPuzIBXFK3
	 /Dmfd8SCXxb34wIiblJwgmZk5MWy6gb3dtzL0hAQOTBXwGtmTix7sq0XIDI/9T8WIB
	 kBLQtivrFWE7UJaBTy6bcHooyjtSEy6WAddNQa/ed+5ErRy9sJwpxHbw4PFEOHei59
	 S7hLS/aypQ6xw==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
 linux-pm@vger.kernel.org, Frank Li <Frank.li@oss.nxp.com>
In-Reply-To: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
References: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
Subject: Re: [PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA
 SRAM
Message-Id: <179733828921.276377.12272167782682864671.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:09 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 23 Nov 2026 01:01:58 +0100, Linus Walleij wrote:
> Replace the LCLA ESRAM regulator with runtime PM of the SRAM device
> owning the ESRAM34 power domain.
> 
> Use the existing LCLA SRAM phandle instead of the never-set
> use_esram_lcla flag and the obsolete named memory resource.
> The bool indicating if we use LCLA SRAM seems pointless, let's just
> check if it's NULL or not. Simpler.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ste_dma40: Use power domain for LCLA SRAM
      commit: 3c6c0122346bdabc517453a595af2a90338d7ecf

Best regards,
-- 
~Vinod



