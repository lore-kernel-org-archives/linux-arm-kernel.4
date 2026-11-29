Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AF9606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 10:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vkQNLpJz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA2mtDX7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QPxhVY6nFXc0620R+FXDlq2M+AZieJtjLk9aptEqXi4=; b=vkQNLpJzjB6CN9vLMvlOApuMgN
	jCUCaTaqCRwBPr/gYp1Y/IeM4qYpWn3kAfekQrP1hmf/ABagF7LcCT8beNCVE+98ZHAdhRB7Ng22W
	Zx129adPT/UedtFCaCNfRGvOrPb5QejCiCG84HzZptR6xTYNPgnU/2HE5G06GjRKpMSGdcJERv52w
	fy8tz+cD7JPI/ZPN3OYoKsP7EUqdO7aeXiGSAZoBKWVU9MLezWqtxsi/4fDd7e+INsyco1kR607hQ
	xK8jCW/EwONUFtt4/XAwLTxVUY233D9zf71zPAGVJHCev/kxpILZyKoNAmuk5tt9JRoNiGUmuwTon
	rPO+WUFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcQk-00000001rFj-2CP9;
	Sun, 29 Nov 2026 10:46:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXcQd-00000001rEg-4009;
	Sun, 29 Nov 2026 10:46:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E9FA44805;
	Sun, 29 Nov 2026 10:46:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD131F000C1;
	Sun, 29 Nov 2026 10:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795949203;
	bh=QPxhVY6nFXc0620R+FXDlq2M+AZieJtjLk9aptEqXi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GA2mtDX74rInWeRQndspGhpaciralADbidb/qLAT4LaqQymSrFx462fkb6ETHZ79i
	 ox0ThMdXDshuZvMj6sN5wtIHrWqTMBbfYQMehbI8rru9NKFgUv/B/tWm4vw0Y0icG8
	 jYjgfGvWhXlMkVGJ5Zilw/9JOb7TGZh7cfBmLiEEL45sNWfZWRJqgGZNl6ASMkuyJm
	 iNYFzUSxxMFSAad+GhNmkR1aeXNz2/O44ei4vtTI8YJGAWcNvEqjRT++wHoNlv5x8G
	 /5/X6ycLCFPPjeVptaY6H+rgMmy0xd8hqjtdqGoFyhGxHOYkAPtXb4L688fiqa8j+M
	 fZ5x2wIfhCLxg==
Date: Sun, 29 Nov 2026 11:46:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jose Nieto <jnieto.alaber@gmail.com>
Cc: Corentin Labbe <clabbe@baylibre.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: Re: [PATCH v14 02/30] dt-bindings: crypto: amlogic,gxl-crypto:
 support new SoC's
Message-ID: <20261129-tremendous-versed-waxbill-bccaa4@quoll>
References: <20261126193241.1471372-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-1-jnieto.alaber@gmail.com>
 <20261127120103.1532882-3-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261127120103.1532882-3-jnieto.alaber@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 01:00:35PM +0100, Jose Nieto wrote:
> From: Alexey Romanov <romanov.alexey2000@gmail.com>
> 
> Now crypto module available at G12A/G12B/S4/A1/SM1/AXG.
> 
> 1. Add new compatibles:
>   - amlogic,g12a-crypto
>   - amlogic,axg-crypto
>   - amlogic,a1-crypto
>   - amlogic,s4-crypto (uses a1-crypto as fallback)
> 
> Difference between this compatibles:
>  * Different registers offset and the number of setup descriptors.
>  * GXL doesn't support hashing like the others.
>  * G12A/B and A1/S4 crypto HW don't support 192 AES key.
>  * GXL, G12A/B and AXG require a reverse IV key before processing.
> 
> 2. Add power-domains in schema, which is required only for A1.
> This is specific vendor design: in old SoC's power domain for
> crypto HW was not configurable, but in A1-series it is configurable.
> 
> Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Also, missing sign off.

Best regards,
Krzysztof


