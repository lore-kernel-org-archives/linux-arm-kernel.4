Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 033E3606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a/iYZfCT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jw7ovT28
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+PgRwlEdKVCLIsHS2cVqO4DuE7x3QJiO2SwvwtP8pEE=; b=a/iYZfCTi5ADusYWgS2T/Gir/d
	3bBFfy14G926Yixzd0eX6pHY7Mz858CvYbVf7l9nVYSrYAfUQehpHZGSLzFBJmuEFGPJUC/ckqqNM
	jhOCL4tO7hNTBfwCpc0cfesMnakgUOcMkfMKp0J0JAtjVNmHKGNsswsq+qsGWYQMVvY7jZaUgPZUP
	jlZbAeoIEkzZISFZ3tRp4nhL5qL3eBMiAp963jChO8WeOjiOwDbKjL15ckeFi2FmU7o6EbiCVXZsn
	cF8sfe9qZfTJwho04w32Rm1tJQRjoym10dt4MQzgAyk2L3oYD/WQuaXCynun8JXOZdTMDXlYAjICs
	yti/v0Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafyb-00000007M3D-2586;
	Mon, 07 Dec 2026 21:10:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafyL-00000007Lj4-0tOo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:10:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5B91F6244E;
	Mon,  7 Dec 2026 21:10:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7DD41F00936;
	Mon,  7 Dec 2026 21:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677808;
	bh=+PgRwlEdKVCLIsHS2cVqO4DuE7x3QJiO2SwvwtP8pEE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jw7ovT282hFNpQ/2Dshp3H7RnjWGCoR9sN1L4hm89YFNPEejFmVH247hkaFNB6Iec
	 uTU1kaVB6sAIBJ5pOJUOm5EXL382oml6O+PRTMwk8BRzALRKECF1XhjNbRVelyEsEe
	 8q9WznCHNnjThngf/TVK8LvDtAegA+Ab/XOjU9Wo8jpI2hO75lBtbyB6a5LvS6MCSH
	 HiL2zTwmQHol01dYkKCjM4tIKGTKnpJmlLdWWqN8ZlvyGQMMGx5vuge4boNsVq6iBZ
	 xVzE3WpfgDGxFe4zM8FHf1BHNztZkPt1n2MbPI9pxLAC5b7sW+LO4tMkOOVZWTPpVh
	 fELIetfG3ECBA==
Date: Mon, 7 Dec 2026 15:10:06 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>, linux-sunxi@lists.linux.dev,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org, Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4
 Pro
Message-ID: <179667780580.3341785.15492933025642015062.robh@kernel.org>
References: <20261130052956.216825-1-alastair@d-silva.org>
 <20261130052956.216825-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130052956.216825-2-alastair@d-silva.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 16:29:55 +1100, Alastair D'Silva wrote:
> Document the Xunlong OrangePi 4 Pro board compatible.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>


