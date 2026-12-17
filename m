Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6262606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7cHs6+I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNQw2un9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LTwy02FS+ZtAmK5IGsCafOA8av3h4806i+ooj0Tw1uA=; b=s7cHs6+IgZ5Hd5PNRCub/CUVpJ
	U/7lldofodCNEK0AR1YCPYIBjq7dGgODn78wzo4DGbgbdS4mQHWtaaQgaO9yq/+K8YQyt84mRguw+
	tyRF1sj6sUaipNr89VLWkhtL55Y5O4TxqBfjRVYkdNyAan8mNugb8Zy9ekBVnA/vnoGFJAtCrvkZ3
	kSbA7H44EGNOIqEk+OOURKl6u9X/JHmcxkHrRxXU+snOAY0ikfvgGsVTyoKizWjMbzdeutHdGAZPb
	Gb9fJZEwhYLetULSj5yVCoOBX2fhLLUHLVYTUv0QKefubCTS3c+wpQsg7FfGqrGAX/JqEd/aYYSZ2
	gCd36bhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFws-000000002eH-2m7o;
	Thu, 17 Dec 2026 18:11:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFwq-000000002eA-2p2n
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:11:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 17FE545EC0;
	Thu, 17 Dec 2026 18:11:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A189F1F000DA;
	Thu, 17 Dec 2026 18:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531084;
	bh=LTwy02FS+ZtAmK5IGsCafOA8av3h4806i+ooj0Tw1uA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNQw2un9FOVwqXTrKX1Z/JwlgiMFodqbBjisF3HU15lXMRIAu+4IeJC96JlJBrZuv
	 iSVlPn24UKVF+S5uB6x2JAwpdFOnkSa0GqmrrM5XVM1+14z1OXBOgsvLoTe4ybYqq3
	 a5AbgKv42Spu3E4atMDEJ7R/hm53wGRX0390WwrDpY1gsyvw43+wMA+IQIz42QbAIV
	 WzstcfWbMzjZHYhqcv2iawxSj5bw+TUnrp25ocidYaNi+tXSmRA24PkAFesFaZO8LA
	 OOBSLMgoLUoXRN8BPPiWhU9Tb3QtaHSGztJoR5TGnKxKZF4QT1j5TnmRNUhH9i6Wb8
	 +fCqVvGzNbHpg==
Date: Thu, 17 Dec 2026 12:11:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-mmc@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH v3 1/7] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
Message-ID: <179753108054.662792.2670265899411224006.robh@kernel.org>
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com>
 <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-1-025f882cf760@foss.st.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 17:39:22 +0100, Christophe Kerello wrote:
> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
> 
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
> 
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
> ---
>  Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


