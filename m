Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17EB8606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O5nLRWLA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Bfve1V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+JVaJWYmqtoWspNMjiE2qCOWnehMUrRuETy8ew3GRYE=; b=O5nLRWLAW3TE6e88EVD08HJWpD
	XbVrVdphBS1iFx/nt4fR6eCeyHqDrDetGSdDBOd1K9zhogMxg66MR/3LU6rWbR23byRjLVLAE2RHC
	UMeDNs9C2AyE+Q/sjmX+7+4OJbXeIU2XCWR2G6wOUHYJZRwUyqtGiz0pUlpejs6l5GwsJhypQ37wb
	pvgM/hcu+7v6KVipfjJ7y16sEEX3mIJiDFQpP3AS/ZxO7xbXqw2bxwwMu+hVrcDpfWMO/I4m3mt2x
	jVoi45kFf70YoktB1wX6z2Up0GEhoUv/D/I3Wk7eXlZGgeXUglemXVDXtVIWERvOj7ApWyqisIJ0w
	jcceB3sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85v-00000001vOy-0MAG;
	Mon, 28 Dec 2026 10:36:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85o-00000001vIx-1LlI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 126F544292;
	Mon, 28 Dec 2026 10:36:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB66D1F000D9;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454200;
	bh=+JVaJWYmqtoWspNMjiE2qCOWnehMUrRuETy8ew3GRYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a9Bfve1V/095TM9Lm9LjGDFCFygEUAVuvdM8JfPlU3avxykWVpHolidAxDgtXsLNa
	 pLYNi0TJbzh6dSR/N7lcNX8mhI4NV6YDtb4pI2I0GrDloTTvzAzQNoZH8XPnD33Ojj
	 7YYvZVU9TSAtpFn/636KqigMbx8Btodgo1zWBez2LLBWQc7V2++SuETwYEcj1Tm8Iq
	 UjgXLv1aL0FXGTx+K2pwUgPa1HCYjx/fyGbrm5/HGySPANkAkhph8wwDRs9u+bhJXm
	 s6BRmj1JuLIlqdV/g2yxTNB7r3ooZ/VVdnxVUZ2+lk5kdBw4+DuIeTrs3OwlLM4m07
	 W75Ii/MQ2k5NA==
Date: Mon, 28 Dec 2026 11:36:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Alexey Klimov <alexey.klimov@linaro.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Mark Brown <broonie@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-samsung-soc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v9 4/9] pmdomain: samsung: implement remove callback
Message-ID: <20261228-tiny-copperhead-of-brotherhood-c7fadf@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>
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


On Sat, 26 Dec 2026 08:28:57 +0000, Andr=C3=A9 Draszik wrote:
> Exynos power-domain devices have no platform driver remove callback.
> Existing samsung,exynos4210-pd and samsung,exynos5433-pd nodes sit
> directly under soc, so they are never removed through a parent driver.
> In preparation for Google GS101, where power-domain nodes are populated
> as children of the exynos-pmu device via devm_of_platform_populate(),
> unbinding that parent device removes its children and releases
> devm-managed struct exynos_pm_domain while its generic_pm_domain, OF
> provider, and subdomain link stay registered, causing a use-after-free.
>=20
> Although exynos-pd sets suppress_bind_attrs, that only blocks direct
> sysfs unbind of the power-domain device and does not prevent removal
> when a parent device is unbound.
>=20
> Implement a platform driver remove callback that disables runtime PM,
> removes any registered subdomain link and releases the parent node
> reference, deletes the OF genpd provider, and removes the genpd. Keep
> devm_kzalloc_obj() for struct exynos_pm_domain and log an error if
> pm_genpd_remove() fails, matching the standard pmdomain teardown
> pattern. With the default enforcing fw_devlink, consumers are unbound
> first so pm_genpd_remove() succeeds (this does not hold under
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





