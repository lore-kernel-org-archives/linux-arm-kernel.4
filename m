Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBED606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 08:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ke0EEogj;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d2rejNiP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tiOVs9fVtxPW9QBaHAxS1t9GrO7p8INTnqYyK0r6VVw=; b=ke0EEogjY400ljaPggNB+1wnQu
	8BeSyl8IzyQXCUXm6r5fqYfbL98sNbb4EQi5lR7r3p7DL34Xy5IDdXK/J7on0v9wmgu6/hIMbMFcC
	9W6jRABTNDfOF4VlqCp37eAL2iCIRWi3PtWMy46anC+plLpmhGn16kSh4M29HZ/FxYR4EEuV6bqz/
	k0CsZAeqrDYuO9CKEBl646EYYJT8022tFHNibhy7kXyqRtuzHHX+sGbP0b9EcPb7DAP4mNo2cu8oj
	g/Wlu+eIgOVAFQI3p9xshwEyyjq2Z8/2HwXrje0kP+uKrp2Hmn0794llLGnG90VXLXmX9lknA29E4
	x363bJsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSaC-00000003bdy-1YHG;
	Tue, 29 Dec 2026 08:29:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSaA-00000003bdm-3nYo
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 08:29:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FEE9437AB;
	Tue, 29 Dec 2026 08:29:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02BCF1F000D9;
	Tue, 29 Dec 2026 08:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532962;
	bh=tiOVs9fVtxPW9QBaHAxS1t9GrO7p8INTnqYyK0r6VVw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d2rejNiPTbfk+CBZcXpvj8kp1QU6z43ol67NLAGGkRsI3Y7+yM8h7aB8kyvSiXkq1
	 TpgwaXbgRF9uBo95pizLya4YP0Qoa2Tpysz0LSjo7zU238DGOdZOI6v2NuE+Wg+JyW
	 L7oAhmKCYm8KPLr+JrkGfRY4ivvDu8fDhoC0ifQhgNdtiVjS79mGLUKf8cZQIjdYnA
	 bn16nElAWyG4WKdyZRILDtSCGRpY3zj/Ff2ttvDWwTmz1fFVVHrOWlXzCAZwupXvvK
	 yVy0ih+abHjYoA1qT6eG7kZcsC266fZNJu6+dDCsYsfWO8lrDyMv2wB3Oa408xw5fT
	 6CIexbsvn6DMA==
Date: Tue, 29 Dec 2026 09:29:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Trijal Saha <trijalsaha2012@gmail.com>
Cc: Sylwester Nawrocki <s.nawrocki@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marcus Ramberg <marcus@means.no>, Luka Gejak <luka.gejak@linux.dev>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro
 pinctrl compatibles
Message-ID: <20261229-healthy-courageous-uakari-6a3bbc@quoll>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
 <20261226165841.95848-2-trijalsaha2012@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261226165841.95848-2-trijalsaha2012@gmail.com>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 11:58:37AM -0500, Trijal Saha wrote:
> Add the "google,zumapro-pinctrl" compatible to the dt-schema bindings
> documentation. Like on gs101, the registers are only accessible while the
> bus clock runs, so the clock is required.
> 
> The pin controllers of zuma (Google Tensor G3) have the same banks, so add
> "google,zuma-pinctrl" with the one of zumapro as the fallback.

Naming feels odd - I see no "zuma" on Wikipedia as model name, so
probably you wanted gsx01.

Anyway, please provide in a reply the link to the SoC patchset because I
cannot find it in my mailbox.

Best regards,
Krzysztof


