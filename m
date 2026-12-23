Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC56606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3IIZ5Iuw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUWFmgi+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sqiNHaSaIVfhRSaQl/pS9IAxXgl+T3R8RGr045TP9IE=; b=3IIZ5IuwuiSnTRxydstDQx9lG1
	BQblhv82ATDLpzmXLszTyH09trGz1eZT/M1kt+M8WJj8jjXbjHmn5upCNzgKOZRoAVPKUofJ/UUsP
	SDiIFIZVYFyWYhTwFY6dJ4+zGSeHOQG8ZNk2COZYbZ7rRPA6kV4MYYVb1zfvCisNBAq68Hcr3dNLj
	N+73FK5346nFqbWjwpxN6UvANe9IGxp7jsLT4rYU0qznxPLkHOJ/MDDmjNT/UZncPIBcXFpimo7mX
	AxrPGaSJB/YION/mnSu8DAXFxMPfXENbE1U9RpfOgtkoONx4u6hcwMGJfAeGqUjHEK3Z48ffeZDJQ
	l/pYpvpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHG-0000000DdAD-1CF4;
	Wed, 23 Dec 2026 14:25:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNHF-0000000Dd9q-2AzW;
	Wed, 23 Dec 2026 14:25:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1DFF448CF;
	Wed, 23 Dec 2026 14:25:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E04E1F000D9;
	Wed, 23 Dec 2026 14:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035912;
	bh=sqiNHaSaIVfhRSaQl/pS9IAxXgl+T3R8RGr045TP9IE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KUWFmgi+3fePEL39uJkMfGbYw1Kdlko9BFr6nN4WgYAtVQM+PYQ2o2tGSZjKZoCFb
	 9qJ4C3cxeJPKWZaJCqpP3l8I2oFqf7iv9jWYXmw+6O3Vhbs2h8AtL5jOTBFaIEAPx+
	 TIWGPDDoYVz9/TqZMcAOzm1p+EDDCjVOwEgJq7EiKXTE5aVKC4dlDPgWLucL25P55r
	 3rKUR8+b9oKh+wn41+3gA+h1CEm3DC1Xywemiy7/3cxHI3hBt9BW2pgkrEKMTyoNY0
	 4QDEQ3hVq91VGXD0ansTsZrsxZJwX9+PVq7J3aew37NI3DH2wRoSPL3hagKKM0ekFM
	 wy7wXSIK6DdjQ==
Date: Wed, 23 Dec 2026 19:55:03 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Joey Lu <a0987203069@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Hui-Ping Chen <hpchen0nvt@gmail.com>, Joey Lu <yclu4@nuvoton.com>, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 3/4] phy: nuvoton: phy-ma35d1-usb2: remove unused
 linux/io.h include
Message-ID: <ayvZuE3HN2d_2sqZ@debian>
References: <20261202014001.424366-1-a0987203069@gmail.com>
 <20261202014001.424366-4-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202014001.424366-4-a0987203069@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 09:40:00AM +0800, Joey Lu wrote:
> This driver never performs direct MMIO access (no readl()/writel()/
> ioremap()/__iomem); all register access goes through regmap via
> syscon_regmap_lookup_by_phandle(). linux/io.h has therefore been
> unused since the driver was first added.
> 
> Signed-off-by: Joey Lu <a0987203069@gmail.com>

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

- Mani

-- 
மணிவண்ணன் சதாசிவம்

