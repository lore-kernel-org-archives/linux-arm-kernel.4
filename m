Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722A1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCCM4tx+;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=VsuBvJjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8CZVvobQF3f6bsUGPPt8hoW4BqODPyebSSZeUQ3sfGE=; b=hCCM4tx+hOex8HPpopr51fatkS
	YZ1A/iBy8qXQjpS4+GnVBz7SjWJ4JQCrEfSrJTtT/p3Yu+QoekJeqHXJ/z5qbW7tVTgt5bZ26DHwt
	IIZIkRgQtSQqqbzvPgayDSYBROyJJPYEfYhzy2QDXeHoyJ1BU6gCzFjl5Oi9ZUBZv9ICqTO4VTmyI
	0zqBm9pHZ3/B8ypXl39/YDkfvDt+OD0m/hY2/dXB9wEJOH46cE/tbe986zEbzCvEG/JRpnaZe9ffa
	HH8RiLp1jV/oyw6jhb0B5D/gXrdHTHge0wuhsmLf6A49yEKS7OFmhyV4zBvnUlnNH+9bcdkL1Wrmo
	03D0DEog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjxZ-0000000FIpP-48Kj;
	Thu, 24 Dec 2026 14:38:26 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjxW-0000000FIou-43Qt;
	Thu, 24 Dec 2026 14:38:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=8CZVvobQF3f6bsUGPPt8hoW4BqODPyebSSZeUQ3sfGE=; b=VsuBvJjD/86F5eRC+gf/rHFXvn
	0bwqzorX9bP/UaiIk7N1iyNb9MTOSZJmxDNGxsJUlfGtUHZbz8sNj3g1vOiE3w/qEOMbOye4xEj/O
	KnxQcCVecKuSVXpJ1X+ZOnekWp6YVzUWG4vYPJbidY4y7aQuU0ODmc7M/9ZzBrahM3YkvbNvvYsjN
	AcAEBvGBiWCMkeXeT3iCnwSIi0WYuAjF9rNFDtufEkuW76qqwuXFk036fOPMdGX1+gZhAEFl5Pfkx
	ZpelSJbvyz3sNjGm31eFHXleEjVHV6CPaRZGpwHUwYDepFk9D6nvlj4/PVDfogSft1U6iuWGNU4fd
	ryHX5KqQ==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>
Cc: linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 Marius Dinu <marius@psihoexpert.ro>, Coia Prant <coiaprant@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org,
 Shawn Lin <shawn.lin@rock-chips.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Date: Thu, 24 Dec 2026 15:38:19 +0100
Message-ID: <5ljOGcDtQRqnzBeiimrIVQ@sntech.de>
In-Reply-To: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_063823_059945_D44271A2 
X-CRM114-Status: GOOD (  21.18  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 24. Dezember 2026, 12:27:37 Mitteleurop=C3=A4ische Normalzei=
t schrieb Shawn Lin:
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
>=20
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends on
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead of
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=3Dn:
>=20
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
>=20
> Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returning
> -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requires.
>=20
> On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds the
> glue driver, but it no longer forces genpd on. If the XPCS device is never
> instantiated the driver simply never probes; if it is probed without genp=
d,
> dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
>=20
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue d=
river")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
>=20
> ---
>=20
> Changes in v2:
> - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instead =
of
>   adding a Kconfig dependency, a conditional select and an xpcs_rk_create=
()
>   stub.
>=20
>  drivers/net/pcs/Kconfig | 1 -
>  1 file changed, 1 deletion(-)
>=20
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..19ae5af2335a 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
>  	tristate "Rockchip XPCS controller support"
>  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>  	select GENERIC_PHY
> -	select PM_GENERIC_DOMAINS if PM
>  	help
>  	  Support for XPCS controller on Rockchip RK356x SoC.

hmm, I'd disagree with the solution I guess.

RK3288 also has power-domains, which I guess are currently broken due
to the HAVE_ARM_SMCCC_DISCOVERY thing there?
(same for rk3188, rk3066, etc)

Disabling PM_GENERIC_DOMAINS is just hacking around the actual issue
that the arm32 power-domains are currently broken I guess?


arm_smccc_1_1_get_conduit() has stubs for when=20
CONFIG_HAVE_ARM_SMCCC_DISCOVERY is not enabled.
So I guess the nicer option would be to just set=20
drivers/pmdomain/rockchip/Kconfig to

    depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64

I guess, as the ARM32 SoCs do not care about the SIP call to
trusted-firmware at all.


Heiko




