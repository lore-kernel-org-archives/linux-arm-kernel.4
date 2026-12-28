Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B246606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JfT9/1kH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5GfhuRU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=onTa/pQQ7KERYhochn7rrn8FvhQZYLF64a7mw28gvPs=; b=JfT9/1kHf3ej7YX4MJ8N2tU0QU
	Aua9sj6Fgi7RhkP8PW+7wPsqjnl3xzsd1N+gR6QP87aqNVEIFK3jJtzKqFFjp65JutpAu2Z0jFc1S
	Oz0zBB+t2uU9UHLmvaOVhpujGaWndt/9lVaSiMbiuSSSP68qwBc6iWQS8W+gTI8/g7KbiYsZoxsxf
	a8+O7fyiSWwO2ze70vDzL6uAkpqLlkT5Fa3qX2XQh3D7DjvPjHf7WNDjMzUyDYLGO3EvNj9d50JD6
	QK+41iLfLAjvs1fQ1fkuM+ZCcSPmqe0owe0ZozVohA0ujZe1+VtFA03mkGD80cIshr2YWLn1Mj0aU
	s2EY7wJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8AA-00000001wiY-1X0a;
	Mon, 28 Dec 2026 10:41:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8A7-00000001whS-394g
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:41:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5689A42DE5;
	Mon, 28 Dec 2026 10:41:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEEC1F000DB;
	Mon, 28 Dec 2026 10:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454467;
	bh=onTa/pQQ7KERYhochn7rrn8FvhQZYLF64a7mw28gvPs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5GfhuRUgxz8uQUk+VwGijcDEFMKwLCNEkLIkQcOb1Oa5xl+E8Y0KjvznY5mQEIho
	 E9WUzJ+tuMdHRUf9SsjCp3ZnkLS2N+td+y+79KZtU8NwdA6sP8zVK0gedW3+gWHNPk
	 L2q3pwRz70v6gza+wOITkN4R2UdqXwLb2357+fx54GWzl+r7FEMVUnfZEUUpm4p+za
	 Tm7USBbLC7SCZgX6gOXd/ZZcBcZzOUXc7QVdFAXXpabEVCA0Lti3k9gVAco879KoxH
	 MIPc2VBHpTC6QxlDwIdCLuaGNiKL9J9LPGMYa34a/HPkWVXjtqdOdxn53umOIhfwJS
	 quD7w6NlRbOpw==
Date: Mon, 28 Dec 2026 11:41:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Mark Brown <broonie@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	devicetree@vger.kernel.org, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
Message-ID: <20261228-steady-capuchin-of-gaiety-f6de3c@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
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


On Sat, 26 Dec 2026 08:28:59 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC
> calls) and access must happen via a regmap created by the PMU driver
> instead.
>=20
> Add a use_parent_regmap flag to the device match data and obtain the
> regmap from the parent PMU node when set, computing the power domain's
> register offset relative to the parent's IO resource, while keeping the
> direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
> syscon_node_to_regmap() is always available.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/Kconfig             |  1 +
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++=
++----
>  2 files changed, 41 insertions(+), 5 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





