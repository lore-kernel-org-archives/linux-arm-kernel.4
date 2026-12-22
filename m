Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49334606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EXJWp6l2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oc8JVeAh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8eM3DIw6gCDiTWGlK5tC35HKjJxSgEzqAkaFOqazgYc=; b=EXJWp6l2Ora3ZtZWPEFZEzMLmJ
	d6dzDXnRzPSVUubm+8YeQILKZ1JvR4E2AJZU+4WF4IAZUCD1guo6TiPRdYapn5GTgSh+T3EUTHFpR
	4c6+Sz/SwW/weIX9I7ATYeK82cKo6bP6s7aWX1ee0nZ5Nugv/ZMRmi4sU/qDv5jWvSE/mw3msUdwD
	N0uu1103OXuO4dixhdmKQ7jevm8jLwM+YQsLuVoIYJbw4F70g5qVbUhnQqy2vJ+Xe/phmYxEuTJfE
	oCSCEKbBfZH+UXdgMUHq014LQUWtJyUHDMPmnKlF0aWuVPqqpUuZZH/FYxzqMhFji/CF/cHdUQDsy
	2QqaV0wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxQe-0000000ARJ9-1mVh;
	Tue, 22 Dec 2026 10:49:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxQd-0000000ARIv-31d6;
	Tue, 22 Dec 2026 10:49:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 649FE41AA9;
	Tue, 22 Dec 2026 10:49:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3AF1F000D9;
	Tue, 22 Dec 2026 10:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936551;
	bh=8eM3DIw6gCDiTWGlK5tC35HKjJxSgEzqAkaFOqazgYc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oc8JVeAhaAlvUpFrCH920sbaStQR48DomeFLJMeJex8NOc8fCwP34rPy0LIFipawu
	 m3x/VV1nj0BNFnEOabu9ZONV9AXAOcyFFoh08RvTeGgPnBLiuRgIWGJG8OxQ84RCRi
	 hzoM1/K/xlmVQPvspNrCjJbr69wxD59hbSv8Sk/mTI/wR7qbJzxUY4bWe6pSxMRErQ
	 GN4Ev4q9iwZJmU4H8mHMavWqG6mX9EHYs/qK1Fyc29P/BjGFvb0AaTyr/hyen5dYQx
	 JBxOFC36OqPXwLp+jNiol8gRRcrwDkv45bBdeEd3VQGe+Hk3Cteq9JKsYBDemfXkWA
	 jy9AbwnRWKM/g==
Date: Tue, 22 Dec 2026 11:49:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Valerio Setti <vsetti@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
	linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend
 register range to 1KB
Message-ID: <20261222-aggressive-deer-of-weather-d3297f@quoll>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
 <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:53:05AM +0100, Valerio Setti wrote:
> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range. Update the example
> accordingly.
> 
> Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")

Nothing to fix here. This is just an example, does not matter. Drop.

Best regards,
Krzysztof


