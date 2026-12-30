Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FCC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ueXH715R;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPmOSN81
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bOjnC9ph1oauyxQ39UnbOOsibSEAjmHBQsgZOa1iR9A=; b=ueXH715RN2krtPIsDYvxfKTqfC
	ppnCZ4wVEmjc0lPaQGLlxAHoVtdkc6AAN7lwHN7ck3de2M9pek+IEbqQaZElwlh3vKU5uOQEFySYQ
	zT8glq6lzcHxSykSe474HBXpQayjEMbCSN4sb4VDrED20SXl61YkwO493QEsgiOyA6X5XKZSBdJJN
	yJ84Uot9UXLUmUSfZ5w9hn1D1mtNrelfpjLdlnK8kqqIuYn26XAyBsBeCLlyJifXAFCXYv0AEwuua
	pqFVM6991IjiUR8nnYzKF0AtFjXNQRmFtP+51BjR+79Umx8h0eDn5k0B0S2t5XIj0ZZA+6V7uSbAP
	mx214iQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir40-00000005QL6-0crU;
	Wed, 30 Dec 2026 10:37:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir3y-00000005QKQ-3bkh;
	Wed, 30 Dec 2026 10:37:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C53A6020D;
	Wed, 30 Dec 2026 10:37:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3DC1F000D9;
	Wed, 30 Dec 2026 10:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627065;
	bh=bOjnC9ph1oauyxQ39UnbOOsibSEAjmHBQsgZOa1iR9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KPmOSN81xVb+3Xf13M/4YblNMI+lTu0XFFIksJkUN00twX/G95FMCrKaHIBINJwQb
	 EArPRFSm1GhQznrz0tyGHlnggJlq3V8MSpq+kjAUhLkisEABB4vCq6LrgeFMuIyZ+v
	 LrHDgHufjwGW6rt+vExWUONtjcdZ/1i3N7McoOZkY8Nr1rgI4H41IMY01/kSu5FVh9
	 DHJ3WvWuv7edohWDI2Fyc3I9kEzENTN63zKSfS8RdJBmrjNDNEiuIUokcLzfsZo/T/
	 tEu1gRJKrEliVu8yLLmEdY8C40Aqjc5pTst9uI7BIOqGPWYHQFfy4VHhFj3tGhTN6L
	 ud+68GFY4Px+Q==
Date: Wed, 30 Dec 2026 11:37:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Caione <ccaione@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
	Kevin Hilman <khilman@baylibre.com>, Mark Brown <broonie@kernel.org>, 
	Jiebing Chen <jiebing.chen@amlogic.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, Takashi Iwai <tiwai@suse.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7
 SPDIF output
Message-ID: <20261230-nocturnal-adder-of-shopping-fcd969@quoll>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 29 Dec 2026 12:46:51 +0100, Carlo Caione wrote:
> The S7 SPDIF output enables its channels in a different field than the
> AXG one. With the AXG settings it outputs silence, so it can't use the
> AXG compatible, not even as a fallback.
> 
> Add a compatible for it. Like on G12A and SM1, it takes a reset.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>  Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





