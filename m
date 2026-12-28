Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359E9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=agD5N9I5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQOPvC5x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7veupnFPqyhs9wJmYWO+cMiPbWrEGiWcjZgXa8j75kI=; b=agD5N9I5fTKN1nxBj0WxuoVn83
	Vy0aXtD8jY8eHDLMdbUxEbgNz2aTyOosbOcA3CwynZ36hXWSZ/TGAXTIikzxpSgMiy95Jlvn077RC
	tF1SbIijcXoQqjRfVWySD2d3Gsbyxjr/QY4DmOevaCr9iz8zgR3l9OYd26vKG1p54WZN7E29IGD1a
	jy3mSNW82x0nrF2h+LDxNxExIkpb0GFAiFYurlQqnn6tzoARQHIEo6HwF9tj9D2lE3GB6d1fljlxF
	eL4g/wnL1jy0yYvBHAAyAXPMLw+cLDvNC4K5z/HkQKDT/XxIqpTCLP3JFuV1dkfiA+XGOrS/Fw0Uo
	OszfphiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85F-00000001v4O-2mNT;
	Mon, 28 Dec 2026 10:36:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi85D-00000001v4H-2Zpq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:36:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EE4A442282;
	Mon, 28 Dec 2026 10:36:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8CB81F000D9;
	Mon, 28 Dec 2026 10:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454162;
	bh=7veupnFPqyhs9wJmYWO+cMiPbWrEGiWcjZgXa8j75kI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQOPvC5x+5DNEmWrPUUcRlBsunrXa8R3excFGHUsNmQh+YCB0lcU+RXg82L1OHQre
	 VK+T7zjrTn1d5inWaE9zhre3QLfr7PYYxKW85h4V09IFjBSTlZEJfEQ8GFJGwuxJuL
	 rSdlJcq8NvAmjnD7fq7DLD3iLWi/2SCS4JbtAwG6tTpSxuMOR7q6e36zdz6Qs04+5w
	 2CXXIsVTX1Pdj4xfM9eo8fEvKj0USNEWFA3swKknCGnwQFAPlyAQmItQn9yU4Lw+eV
	 ludC55IuP/NCnozn5ngzc/pwZJl0gAajQjMTHzRLt9Zptuj7cHWFHMdG2mVu5uEj5v
	 F3OnpO1yq31eQ==
Date: Mon, 28 Dec 2026 11:35:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
Message-ID: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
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

On Sat, Dec 26, 2026 at 08:28:58AM +0000, Andr=C3=A9 Draszik wrote:
> dev_err() gives us more consistent error messages, which include the
> device. Switch to using dev_err().
>=20
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 3005364fc8f5..7c0237aae31c 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
> @@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
>   */
>  struct exynos_pm_domain {
>  	struct regmap *regmap;
> +	struct device *dev;
>  	struct generic_pm_domain pd;
>  	struct of_phandle_args parent;
>  	u32 local_pwr_cfg;
> @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *do=
main, bool power_on)
>  	pwr =3D power_on ? pd->local_pwr_cfg : 0;
>  	err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
>  	if (err) {
> -		pr_err("Regmap write for power domain %s %sable failed: %d\n",
> -		       domain->name, power_on ? "en" : "dis", err);
> +		dev_err(pd->dev,
> +			"Regmap write for power domain %s %sable failed: %d\n",
> +			domain->name, power_on ? "en" : "dis", err);

Your patch #2 seems to change it, so that should be squashed there. I
wonder why I did not suggest it earlier, maybe the patchset had
different layout?

Best regards,
Krzysztof


