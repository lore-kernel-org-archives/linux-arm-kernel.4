Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D6C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bT+U6vvR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS/mncg0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6lm5US9k4jDqI9BCh6l1fvYQdcLFDRRxZGgYBCZwSmA=; b=bT+U6vvRLzyyfxUmNrUgyiMtUF
	PfuGmxrEJ72u5uQVHv3O9YpB98oNr0RDQSsJraUx5oSm/XAz+EoKlzbwBmqSPgGDqULs68iUGsjGr
	zlgUMgWyMnORhiCpMHZ7PUB5tw3EiU/ZRPqVPC4c0mLTWjh1NjvUpK/iT1YNY4M0Ck50Q32kcwidk
	JD6LPmA82Gc8eyn+8U+Z9dj28GcgXv4nALrpfFnvuzKhZNxHSWRZbz/BR5GICUdKR+7sMf+UAdO+g
	1uzy0vU9qldK9cX9IOGy4s6EolNwGIqWj1dXA0/QyQs3Ki1VVMYw7bwPElGeSENcKaDHGv5Uv1234
	B3NWIhRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85u-00000001vOb-3Rsn;
	Mon, 28 Dec 2026 10:36:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85o-00000001vIw-1EAD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 124EA4428D;
	Mon, 28 Dec 2026 10:36:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2031F000DD;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454200;
	bh=6lm5US9k4jDqI9BCh6l1fvYQdcLFDRRxZGgYBCZwSmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XS/mncg0plOa1Gm5W8TotlONAayGjdYHTI1ZHbOg5dt6jpJKOIAJangkT9I1ubj3Z
	 uPSl1Giq6f88539CRKe2S9s6SYbnMF4NoqeG6PLPBJDqhv36BUjUX//jB4z5NykSy0
	 E4nqG/+EynrcV5TG2vF6rHh5JlQsGg3swteQuVtqWO6Gu4JrxkXd+yg2eOXPyVI1Vi
	 5txFfKPCL3xU0x7u5/1igLsDf0YOY1YhXZ4uhEOb6DxFZdTTZRcQRzxj1e1Ologt8r
	 hWTPhtUvj1uukTrr6puHwm57NDDC/QYyngnpVgl66v0pZENWYGUtjY3AXlfAj+y+20
	 AEHhk0EbeEyXQ==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
Message-ID: <20261228-encouraging-robust-urchin-dab8fb@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 26 Dec 2026 08:28:56 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC calls)
> and access must happen via a regmap created by the PMU driver instead.
>=20
> When such a regmap is used, it covers the complete PMU memory region
> rather than an individual power domain, so the configuration and status
> register offsets must include the power domain's base offset instead of
> hard-coding 0 and 4.
>=20
> Store the configuration and status register offsets in struct
> exynos_pm_domain.
>=20
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





