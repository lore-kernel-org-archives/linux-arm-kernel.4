Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63AC606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ze9xWzmP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9Z640XW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m2XxV5KTfwbmpxsez1nbCrmVIX8KCtsUacB6T+JOJFU=; b=ze9xWzmP9AqKJQjspejeaefRCU
	gCNE83xjBOxl2MoMmQXjSAjjhBGK1N1MWsSmgYECiIs0C9jnJesgHaoXlUIl5Lv0jBF9cLjj/oPKL
	WyPLC5kkw3GKp29SSrYmXln7vkYou7cHRMn2FAVyLVvApQP+4WYqMy8VEOd2tE7VIamqP3vBHsU/Y
	RcUYQenx7SMXlLhBqhEPBdFiblcT38PGSIc/ISl357VhuAawxfQXs4DxU3M7Xcr+aVMBucHeTOjEJ
	1FPtVtAkCwmIjlEh6/vyW6h4nkz5sLiI7RCPYc2J2SsYro8Axaqxp7y2KAj/Yw6n+4c6zon58jEKx
	osNKeWEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8A9-00000001wiB-1wQW;
	Mon, 28 Dec 2026 10:41:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8A7-00000001whT-395V
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:41:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6185444265;
	Mon, 28 Dec 2026 10:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3081F000DA;
	Mon, 28 Dec 2026 10:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454467;
	bh=m2XxV5KTfwbmpxsez1nbCrmVIX8KCtsUacB6T+JOJFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G9Z640XWJ83DQBBVGlUQmURBTJYwLk7El39Wa7u3b/vzMHYeJ2BLQnP5t+PwfEQGj
	 wSyBhHQqXz7yvmjVTLasqhs3hcsmrwVknDkNxVs1LZcIO8jSnpMhdbyEZMc6EfyYPc
	 JJ/Y0eQm8SFT5hSiL/mnkHlgVV8N2l3MNpA0bdMxkEGTcFNiJq1BWpUrRmrYuomQUr
	 eZdvoY0LTVfVjFGTgRyx6VloEwOnBoj6zcTXkyTuMPJJntKLvlzYNG/reNLUn9E6Xo
	 nkk4NZ738NpMwXBb6xj0j5m2T1SdVHf8PK/SrTSVaWz7aLZX8u+TKOYXOot0UHrPVy
	 jwDToglArxV6A==
Date: Mon, 28 Dec 2026 11:41:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, 
	Peter Griffin <peter.griffin@linaro.org>, devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Alexey Klimov <alexey.klimov@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, linux-samsung-soc@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 7/9] pmdomain: samsung: implement SMC to save /
 restore TZ config
Message-ID: <20261228-armored-moth-of-art-e5daff@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 26 Dec 2026 08:29:00 +0000, Andr=C3=A9 Draszik wrote:
> Newer Exynos platforms have a Distributed TrustZone Protection Control
> (DTZPC) linked to each power domain. It controls access permissions to
> various registers from secure and non-secure world. An SMC call is
> required to instruct the firmware that the power domain is about to be
> turned off and again once it has been turned on, so the firmware can
> save and restore the DTZPC configuration. Without this, register access
> after a power cycle causes an SError because the PoR configuration does
> not allow non-secure access.
>=20
> Neither the requirement for the SMC call nor its arguments are specific
> to GS101 (Exynos850 uses the same interface [1]), so prefix the new
> macros with EXYNOS_.
>=20
> On GS101, this SMC call is not implemented for all power domains (for
> example HSI2 / UFS). Parse and validate the DTZPC resource during probe,
> then probe the save SMC when the domain is already powered on and mark
> the domain always-on if the firmware reports the SMC or domain as
> unsupported (-ENOENT or SMCCC_RET_NOT_SUPPORTED).
>=20
> Split exynos_pd_power_on() and exynos_pd_power_off() around
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





