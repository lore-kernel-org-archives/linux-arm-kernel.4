Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ABE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 11:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gaFGeFmi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oGbyQbdE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ejHNMY+tVp/7GC8nW31XY/jh1Uvj/ehjyM5DH0ztG0=; b=gaFGeFmiwrMCp8uo59ebv3M9V4
	BtCZODndUMnWtxq6aNAzU6UQjUK3AJJICpjTpRjeg9AFBSYxJUjhbPvO1/zt044BBuF9eV4pmWvnf
	E1jGVGSDi6IY+dIBvfsxnr0FPDRMFARlESjYDdNPhsW2s4bzq6F2d8kUAdws315MPuv4CsUWimiMl
	isB9kdXGLZb8i3xFWn38H3jdJDSZvhThj8REBX5h4r/2BYkaMcGFSabAjtblZBkLdpw03ei63+Fi4
	B/rXQlWprjN8U+2jmH49qOFOCg4HNMvdaCdMz7Ze4xWyT5F6m5ZnJmONPduQTJIvufEzNxmFLl+A9
	N1CHJt6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKjO-0000000D4WR-2YWc;
	Wed, 23 Dec 2026 11:42:06 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgKjN-0000000D4Vw-0WEV;
	Wed, 23 Dec 2026 11:42:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4EB9D600B9;
	Wed, 23 Dec 2026 11:42:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CAC1F000D9;
	Wed, 23 Dec 2026 11:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798026124;
	bh=/ejHNMY+tVp/7GC8nW31XY/jh1Uvj/ehjyM5DH0ztG0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oGbyQbdEYSCC29eoogua6WM4t6JMxcClIJCkOtwzXhN4m4WugWZikpKppZPnKO4MG
	 6RnNVl10BGDFUpZS3QbEN16NvMneC4rcfVxgxNbPu1X/4ZcfUm2ql55HIvRsetgbi9
	 5KgDvx4WFoIkLIL+CTZsV/g7Z3DgzNazx6z622xpbhq/oBA+YNOQYltYIoUgRh2A1e
	 aGl0nbv1IGGgXeFDMrxFB8wYO7JEstdCz4lUJPwM9mu2MOh5OjqYwpl4AVWU9wngAG
	 z/os3dH9NMjeMPrTuK6HUtY1azpD/RG4rcOVLmDweRV5cTDrYBgHGdPuTCID/z4rTb
	 D3ZmaKLqjqOoQ==
Date: Wed, 23 Dec 2026 12:42:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, Kevin Hilman <khilman@baylibre.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Mark Brown <broonie@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v2 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
Message-ID: <20261223-invisible-mosquito-of-election-fcfd7f@quoll>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
 <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-audin-increase-reg-range-v2-1-b2a3fafd59ba@baylibre.com>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 22 Dec 2026 18:05:04 +0100, Valerio Setti wrote:
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
> 
> Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
> Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>
> ---
>  Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





