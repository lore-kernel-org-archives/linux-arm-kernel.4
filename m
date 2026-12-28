Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56374606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 10:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X8C7RCsE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR02Wyiy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bw22fJcFo476yigkSSfPWWTnlFlN1OrJ7h0G2Y3u19k=; b=X8C7RCsEuAI0LQvv1A+bAvUPGn
	uO5XceFCkY8BmT5yajUwAvhLOZ4xvc0E9eUCwTPdY48ajWihGNbNjxsESkMB/jVLfxpz0wZJRGsRK
	Db7S6jbHQ04DnDOd91qJUTKXQoHsWrMd+rmV7imKPrr3wj1lE1VTpYVKTT4pK3AFYqLZNdAv5ba69
	Sh10Jc32Zztu97g92uG+/Tq+dR7ECUfgyE6diplJiZD3uDoYSs9gmRN3eKY+PQResOH+8z4RfreLU
	ozyGAkWoEeayBszz/d7X+fYW21fcneIENNlJigo9BG8llxgspWh+5mxypAVM/xqrh1smhmDALHmI/
	0KkwESkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi89r-00000001wbT-1OWn;
	Mon, 28 Dec 2026 10:40:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi89q-00000001wb1-2Gbo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 10:40:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4FDAB41B71;
	Mon, 28 Dec 2026 10:40:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399DC1F000D9;
	Mon, 28 Dec 2026 10:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454450;
	bh=bw22fJcFo476yigkSSfPWWTnlFlN1OrJ7h0G2Y3u19k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BR02Wyiy/vrWSJDcJ8fdJPaxZZo0n8/1+4eZ183Zdhodb0qFDI/g9nckqOCBmCyQG
	 M+ztMf1Yyi6AKSnINfhEAMgHkCKWAay4OXhFxDHUn77G+O2qI6lGKjelGzAnVKhDaA
	 kIDy/Siw3Rw4RTbZQhwkMs1R4bBU3uDMnBEPR0USOFoA/UskWT7Y6XmLOf8VFZvpTb
	 1t7xOzyu0ArFu7l5pBG1sWOw6EAJMwYkkXRk3+joRVFy+JKCfTAcJk5XTKnWWFo7XZ
	 47gxfr8kIdr5wHOuOEVMto1IeHq5SK1LnrNw7JCZ2enW62C77NdTIoNjWb2KF+PR9e
	 3JvbWuTOXyW6g==
Date: Mon, 28 Dec 2026 11:40:45 +0100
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
Subject: Re: [PATCH v9 8/9] pmdomain: samsung: implement domain-supply
 regulator
Message-ID: <20261228-burrowing-origami-rhino-aebb6e@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 08:29:01AM +0000, Andr=C3=A9 Draszik wrote:
> Some power domains on Exynos are fed by a regulator rail and need
> regulator control during power domain transitions. On Google GS101,
> HSI0 (USB) is one example of such a power domain.
>=20
> Fetch the optional domain-supply regulator during probe and enable it
> before powering on, and disable it after powering off (including when
> exynos_pd_power_off() finds the hardware already off). If a domain is
> already powered on at probe time, enable the supply after parsing the
> DT access-controller resource and before issuing the probe SMC, so the
> regulator reference count stays balanced across
> regulator_late_cleanup() and the first power-off while DT validation
> errors cannot toggle the rail.
>=20
> Track whether the supply is currently enabled by this driver so that:
> - if restoring a domain off fails during exynos_pd_power_on() rollback,
>   the supply is left enabled with a warning rather than cutting power
>   to a domain that may still be on, without double-enabling on retry,

Driver should not handle the supply differently than standard usage. It
seems you add now own counting just to work around the issue your code
introduced in the first place - you handle callbacks non-atomically,
thus now need to implement own reference counting.


> - on driver removal after pm_genpd_remove() succeeds, a non-always-on
>   domain with an active supply vote is powered off via
>   exynos_pd_power_off() so the supply is released cleanly before
>   devm_regulator_release() calls regulator_put() without cutting the
>   rail under a live block (always-on domains or failed power-offs keep
>   the rail enabled).

Best regards,
Krzysztof


