Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000B8606A696
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXUW1WxC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7taeJQ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VlCIqOeX3gtguefaozYz4Y86Xy87c0uQUcUbtZHRbjY=; b=WXUW1WxCsdZcE9AwjMO6Q126YW
	vd+KbeQOXzxfN2xUYzy5qfVcZbUw9cHi3JFmnpxfWTfscyhRQpSIQrCLMVOjThjKGKMoH5+mgMxGn
	+DZF4gV/erqsJBWkNoNSxxPCWt8zmYByJnQ1Yb7NnkJ25h+1NfqA7tobEMmoduUTjwI7EZ/P8UuIO
	Ob4kSpV5+dQrS7YpFrA5t7bnEJhO86rDReuqDCkwWK4Qzo+/0tNVXCt+cxr5OH5YaFJ8BZIqgXvZg
	uN5azvRz9dbFUxoD1NinSes/xMDwRooCajvt7UcYhnPqYWm7ecQyyPnA7j/TO0xvA+cnd2g+RK+C+
	PzlR440g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8Jp-00000001xHH-2ruA;
	Mon, 28 Dec 2026 10:51:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8Jn-00000001xGu-49qB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:51:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 971A743C90;
	Mon, 28 Dec 2026 10:51:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D7C1F000DA;
	Mon, 28 Dec 2026 10:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455067;
	bh=VlCIqOeX3gtguefaozYz4Y86Xy87c0uQUcUbtZHRbjY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y7taeJQ2p71DWbpKfJHYrJLZAWwBJkHRaHanruhB/ijOgCcABdvhI0fj5CNp7cz/9
	 kkRcNDJcwpe2AYK2vjhVurbsxPh2hlHyBzE7J/9qHxCkZ3pCMw1TKohxbY6qWx+nlM
	 Hvno0b6vMkIulTEjzaQqgCNZwtTFNyVWIjMerRJf4NrxAi6VGXtF3Jj9dGVmFePgJE
	 iyyZE48Vg3ANZgqxpimI0u838GNtBdQpUv3bbjMNzBNn8O9Ytouw5untxKHiJRCNQ9
	 b2M8K+sa2kmtYq/2Gt3zk9tAjjHDiu2psUT8MMC9oFiw7Yk+u85qmHeqIDWMezOc1/
	 bHPL9k8OltN/w==
Date: Mon, 28 Dec 2026 11:51:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
Message-ID: <20261228-handsome-super-fulmar-adeabb@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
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


On Sat, 26 Dec 2026 08:29:02 +0000, Andr=C3=A9 Draszik wrote:
> Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
> save/restore, and optional domain-supply regulator control are in
> place, wire up Google GS101 power domains.
>=20
> On GS101, power domain local power configuration and status use a
> single bit (BIT(0)), registers are accessed via the parent PMU's
> regmap, and DTZPC SMC calls use offset 0x0204 from the access
> controller base address.
>=20
> Add gs101_cfg and the google,gs101-pd match table entry.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





