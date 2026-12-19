Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF854606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x29oVd/v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNcwTDTA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MLvYK00HmbkkoO31srCjKjmyEiaB5Zf+AxxWvvs9W/U=; b=x29oVd/vjuq/QE5VAJ77/KyKd3
	1TMa6GMRD2zHq+z5Xcgvt9C46DQWb1VBw288nryB7+jSKqnSZqMAY4qusdMQEjYZpYTKRMLHBXnQo
	uu4bnFNYHSGYRQxNWqq0qzhclMGfZE82dA5e+8sbo/jVAcfh5a9yNDsCdzHK57XUHQOFH+rzpbECx
	q2mEPi2pm4NO6fZ3WiKljfaHpJqDNMDd2dUs8rVIpXaq9bd/1U9aTF9P2OyEaPjdAT5frlaW+NJ3x
	sbNsmAQQetw2TtbY1TM/XbX289oHO4LrbVgQ+Q5WrYuQRnxAcjr+ZfnXOlfVrsAqIVcsi7OpVmpHr
	8aE69Eng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewV0-00000005332-3GiG;
	Sat, 19 Dec 2026 15:37:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewUz-0000000532j-1BXC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:37:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B0A01441C0;
	Sat, 19 Dec 2026 15:37:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1806C1F000D9;
	Sat, 19 Dec 2026 15:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797694648;
	bh=MLvYK00HmbkkoO31srCjKjmyEiaB5Zf+AxxWvvs9W/U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TNcwTDTAMIbA40//WzT5ZP1bCI4B3jRfJOaRcGGGBaz6QfSsGS+EbHUZJ6x8dz0HK
	 P/qoLUWahEzFQh5lAAFMp5ygA3oqpcahBRhxeYmZmsPMDkvGyZRncTIhWfk/karWq8
	 KNaFoPY/O9F42JaCsUuyEEj6Knt09hN/jUqQypXrT6yRgvYaE4RFDqDVfgqSmrFqhu
	 d81fEF2HIcuLAZvxBF5XyWNl6KnjtxpPg1mdVgs0Vk+4x0R+qgL6eXpTtWWu6VxOUX
	 wDL0jb9VONhUApkqCVXxHhhcPTTH4znoB8d7v6l2h9vmREf8PMpKN71DBKj/BeSRZv
	 AjpTy6J2fTJ4Q==
Date: Sat, 19 Dec 2026 16:37:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: linux-kernel@vger.kernel.org, Doug Anderson <dianders@chromium.org>, 
	Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, linux-samsung-soc@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
	Philipp Zabel <p.zabel@pengutronix.de>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, Rob Herring <robh@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
Message-ID: <20261219-immortal-successful-swine-dc8b55@quoll>
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216094143.440240-2-vamshigajjela@google.com>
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


On Wed, 16 Dec 2026 15:11:42 +0530, Vamshi Gajjela wrote:
> Document the device tree bindings for the SmartDV Technologies MIPI SPMI
> master controller integrated in Google Tensor SoCs starting with the G5
> generation (codename: laguna, canonically written as "lga").
> 
> Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> ---
> Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> - Make "resets" optional (not required): Tensor G5 has two instances of
>   this controller IP: one exposes a reset line to the AP, while the
>   other has its reset managed internally by firmware. In v2 I had focused
>   on the AP-reset-exposed instance when marking "resets" required.
> - Add optional "interrupts" and "power-domains" properties.
> - Update example node to spmi@3a1b0000 (reg = <0x3a1b0000 0x200>) and
>   include interrupts, clocks, resets, and power-domains.
> - Also list google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
>   MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER".
> 
>  .../bindings/spmi/google,lga-spmi.yaml        | 68 +++++++++++++++++++
>  MAINTAINERS                                   |  7 ++
>  2 files changed, 75 insertions(+)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





