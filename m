Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC84606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ViQjJAHd;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY93Us0f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z7khsrK9lhpJ+1wU0LBMsKNO8TIN9u3jhRYaUtODyKI=; b=ViQjJAHd/+g8MB4txZ7I/TFh+Y
	XpJj7sbXuGHbbhvHqKSb2mrCt4vq6uLKnxqDo/bQRx5Oz5+CVbtZEHcVjEqDWzunjh8a0BN8Gxp3T
	20VI2gUF3jccyYdlyxPgPQO+JUPlQi/U7sY9nxXYKJnUzKPLTJ4t5dgIKvxWy7s7dxo0Sfbu7h9at
	DQEstEC3YwOzVANAKFuE2WH8sZJt1USPGqt5NOQSmdN82z4Ti/UHQjafDUdJyksHF26Ihnv3niU4H
	dgjpWvUDQ26N94EorOlwPAnavvLU/9YTt0Hrug+s/pAtkxyp6VHYynGTHmExj2roV8/9tWWItS8BS
	viB9yHJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85u-00000001vNy-1BZs;
	Mon, 28 Dec 2026 10:36:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85o-00000001vIg-0atZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D01E44069B;
	Mon, 28 Dec 2026 10:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FF41F000DB;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454199;
	bh=z7khsrK9lhpJ+1wU0LBMsKNO8TIN9u3jhRYaUtODyKI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kY93Us0fNsTIfzWT5lJiUxeNIA8BswuwoaW/5Ea+LTyZBO4hezdSLxp85dV7KuZ62
	 1+wgvDJj6rozvQJ4rj0ogziyLzp6fDm5AIIJTLqyVCS99INuMphcUVWPrVLYXFg0bG
	 dNYe0nURxa3zzr9+lPBwA3YEsk+dYtwj9CAPRo040Nr6HNoM0tqEJRZTdmIGl0919V
	 dhvhFzMAZWVZriCXvWU0ZM0pxGA09x9Sck9sRWBU6uCKXCJprwQTB6YvQgG+znuadR
	 CZVpBvPUybUOnL5JJBsUUM4Gd8DzkclA3NylXMYrnGFVxi9F8c8lilBSPnmVqmpzpg
	 iq5fR7iWOCqag==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-pm@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Ulf Hansson <ulfh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
Message-ID: <20261228-tuscan-wapiti-of-tenacity-54ada1@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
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


On Sat, 26 Dec 2026 08:28:55 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC calls)
> and access must happen via a regmap created by the PMU driver instead.
>=20
> Convert the existing MMIO accesses to a regmap wrapper so a follow-up
> commit can acquire the PMU-created regmap without changing the rest of
> the driver.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/Kconfig             |   1 +
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 113 +++++++++++++++++++++=
------
>  2 files changed, 88 insertions(+), 26 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





