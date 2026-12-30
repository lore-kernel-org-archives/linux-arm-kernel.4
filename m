Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC139606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OVkyQ1E5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ly963pKY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K8OUNNaJSPxgjdjnSKbIE7d2p2cOksSza0164rr2PBI=; b=OVkyQ1E5yaS90qNxPCsE3Hw7m8
	mKsgEQo37u0JdcFNGdlXTSFZQrR0z6+PyTPHJJQfZoYT7RnTjD7NO9Ax9lJYRy2jRUfX1YWKKRyxE
	SZ2tRJEopfZcUciuVoFIQQ14HCoq4kuh2vw9z3P1ECPwo31vVuEmi/PW5T0nyZHulT+qBxwmjBGN8
	LG4ASuwU1y1vRpr96SLSS8Vb0cn/QT8aOGFPYp0CzKPpAgCbIaw2/K9UxfdQr2nEEOVJkKsA6lAO0
	YtnVdoEWGG2oiYIK3GnijYzcPDqIRk0sCSODO6xkZnkhcKP/L82TuVi7m4B2/k9s8V35zVgGxPKcs
	i9S7G6gA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitiw-00000005mLN-3wc7;
	Wed, 30 Dec 2026 13:28:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitiv-00000005mLG-1O0Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 13:28:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB21D4178F;
	Wed, 30 Dec 2026 13:28:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 485331F000D9;
	Wed, 30 Dec 2026 13:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637292;
	bh=K8OUNNaJSPxgjdjnSKbIE7d2p2cOksSza0164rr2PBI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ly963pKYUL7ib2xmOR4YJM3syqsKKkdYZ/SkJk62pNDfkHT6U1xHKY1Did/6yVHc/
	 JTs8xbdYL50t7i6Tkp1Efp+k+hD1ke5IqOUgxXNEyZvhNDHlXol1z/syTx1u3ih5/8
	 +NU2WijkYDuAiYCVGYDx/W+Hrx4UsRcseC1/f5/4GX+2hvTDNthXILK67GwPmFEK9j
	 weydYsYVZp+gwRABEMjOwIXvU21d3opwspT6yPWbgivkCtU4WAEgMT9R27rndORRn5
	 nQ9R/uEuNO9fy/pkofh9AqDjKdUt8X7w9ZdnTM4iAFl1yZ/wGdXA7d5bcCpU/pM7qE
	 RgPIe7FFT97LA==
Date: Wed, 30 Dec 2026 07:28:10 -0600
From: Rob Herring <robh@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v10 0/3] dt-bindings: soc: google: add GS101 DTZPC and
 PMU power-domain bindings
Message-ID: <20261230132810.GB3105846-robh@kernel.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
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

On Mon, Dec 28, 2026 at 04:46:25PM +0000, André Draszik wrote:
> Hi,
> 
> This series prepares the Google GS101 SoC DT bindings for power domain
> support:
> * add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
>   binding,
> * split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
>   binding file, and
> * allow power-domain@ child nodes under google,gs101-pmu.
> 
> Dual-licensing request (patch 2):
> Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
> new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
> per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
> provide your Acked-by for dual-licensing the copied and moved lines
> (reboot-mode, syscon-poweroff, syscon-reboot,
> google,pmu-intr-gen-syscon, the reboot-mode pattern, and
> unevaluatedProperties).
> 
> Merge plan:
> These patches were previously part of the v8 pmdomain series [1] and
> have been split out here for the Samsung SoC tree alongside the
> companion series "pmdomain: samsung: add support for Google GS101" [2]
> for the pmdomain tree. Both series can be merged independently in any
> order without an immutable branch. Applying only this series introduces
> no build, dt_binding_check, or dtbs_check warnings and leaves existing
> GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
> the DTZPC and power-domain nodes depends on both series having landed.
> 
> Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]
> Link: https://lore.kernel.org/r/20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org [2]

Doesn't this series have warnings without [2] applied?

Rob

