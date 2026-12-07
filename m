Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BC9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wUAN4o/D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nSAgdSGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KyQQtUkcF8QLjqCHBFTj+xdN+9aCAj/KZmF0+U5Epxk=; b=wUAN4o/D3jvus3To9+dKJ7aKZI
	SPaV9zZdPUTuZ6dUSURMoF2Ih5S/8WyluevMGgkfrs2sPpX32FUj09Dd+EDhPRFuIB2Agzw6sKHl5
	NpsOIkvdryEUl3DcSsSP+bESMSklAzg4ktt3uQmYfy9ZlAJMjSGrW90hP93UxlLs593eN2mbRT+er
	dKoDID1x9hT8OHCxngtcB6JN3p2JjXFtj8mRSQ+jQpRvs4nnGqJKj5QCxatqj1lOknq9THUZ3T8tF
	g6pIuQXcYWQiU/HxiGo9IntF9rWwYEUHIXZ2SFyVZePyQ+ivcekDN5xoouFfFwd52u1plbN2BjD6h
	tut6ABBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPhZ-00000004Yls-2oAQ;
	Mon, 07 Dec 2026 03:47:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPhX-00000004Ykz-0zct
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:47:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A093B42280;
	Mon,  7 Dec 2026 03:47:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8523B1F0093B;
	Mon,  7 Dec 2026 03:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796615262;
	bh=KyQQtUkcF8QLjqCHBFTj+xdN+9aCAj/KZmF0+U5Epxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nSAgdSGmLi88VCKKet+nQNnVKFcSeSegfh9TZUTkK8p3dxUG0uo02NWNaF6t+s9mh
	 eK1dN4qX/guWWjfm0hxSTWRliDQZqozITURb0g6JeLIQzfvBZaLIIfaRajpXp87p3+
	 CkLZjAEoTkJ343QGqUkmjizAfsgrOIZ8TBuDEgA3xr2jtJC/gMRn3nd3qQk3nEEeOh
	 GJ1pEuqDZ3bS/JhGKg0a7LhNeOvUcAplwdAOeBz4228fcCb4BCG5ebYvXQ3c31VCqh
	 CJOIEtyiYJjbAOFO3Kg4FMJKlxsFtNuqfa0Ft20wm1PHFnjhunAze9+vWurK5SPUau
	 4Pi1g0r9ekKEQ==
Date: Mon, 7 Dec 2026 04:47:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Sunil Kovvuri Goutham <sgoutham@marvell.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, 
	George Cherian <gcherian@marvell.com>, Sujeet Baranwal <sbaranwal@marvell.com>
Subject: Re: [PATCH v6 2/2] mailbox: marvell-mhu: add Marvell MHU driver
Message-ID: <20261207-peach-penguin-of-triumph-0afcbf@quoll>
References: <20261203161314.150563-1-paul.cercueil@bootlin.com>
 <20261203161314.150563-2-paul.cercueil@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261203161314.150563-2-paul.cercueil@bootlin.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:13:14PM +0100, Paul Cercueil wrote:
> v2:
>  - Add Kconfig dependency on PCI
>  - Order includes properly
>  - Remove duplicated macros
>  - Pass a pointer to the "mhu" variable to mrvl_mhu_setup_irq(), instead
>    of getting it from drvdata. Then we don't even need to set drvdata.
>  - Use devm functions unconditionally. This fixes an issue where
>    pci_free_irq_vectors() was called while IRQs were still in place.
>    It also allows to drop mrvl_mhu_remove().
>  - Use pcim_iomap_region() instead of pcim_request_region() +
>    pcim_iomap().
>  - Enable IRQ in .startup(), disable it in .shutdown().
>  - ACK the IRQ after calling mbox_chan_received_data()
>  - Fix register used for polling TX done
>  - Clean up macros
> ---
>  MAINTAINERS                   |   1 +
>  drivers/mailbox/Kconfig       |  11 ++
>  drivers/mailbox/Makefile      |   2 +
>  drivers/mailbox/marvell_mhu.c | 237 ++++++++++++++++++++++++++++++++++
>  4 files changed, 251 insertions(+)
>  create mode 100644 drivers/mailbox/marvell_mhu.c
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8f6f98acc8fc..06c49bef8390 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15830,6 +15830,7 @@ M:	Sujeet Baranwal <sbaranwal@marvell.com>
>  M:	George Cherian <gcherian@marvell.com>
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> +F:	drivers/mailbox/marvell_mhu.c

You nominated other people as maintainers, so please get their Acks on
this that they have capacity/time to maintain the driver.

>  
>  MARVELL MV643XX ETHERNET DRIVER
>  M:	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
> diff --git a/drivers/mailbox/Kconfig b/drivers/mailbox/Kconfig
> index ab869769e278..62744399cdb8 100644
> --- a/drivers/mailbox/Kconfig
> +++ b/drivers/mailbox/Kconfig
> @@ -195,6 +195,17 @@ config MAILBOX_TEST
>  	  Test client to help with testing new Controller driver
>  	  implementations.
>  
> +config MARVELL_MHU
> +	tristate "Marvell Message Handling Unit"
> +	depends on (ARM64 || COMPILE_TEST) && 64BIT

ARM64 || (COMPILE_TEST && 64BIT)

The other way is confusing... but what exactly is needed here from
64-bit for compile test?


Best regards,
Krzysztof


