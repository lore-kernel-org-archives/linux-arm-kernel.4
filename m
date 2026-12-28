Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4750606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 01:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cGMsOGEU;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=K44Lq2sX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H5bq8PQZNKtllSuvKWIdZIKOG66bA1xlqz8n32ywccU=; b=cGMsOGEU5NdACfD9CP6DBt7W7d
	dCtt8WhVMa6087VMPUebVWLmDYA1Kunh86Jki+TFl2kaBIJEq439Zm4xeOb377KfH+nsHnOtsENpY
	4Q2JgSlBfV5LOmEvhbZXKvBLjocQ9aBBVYZUBnBRy2x9y0Zv6ZfgWoZbJbxtTCGydicfT3aASo0gR
	EVC1MaQTV+ZHvCFTo+M+pDP2q2INHFBGv1zuH04Z9ZP7/0FUG4wdLva0YrCcPSmbeEzBIZ95zTVTM
	nofiIVEKlfhWQZkOvpWM4y+kaoPmc2RjR46lpad+jwN7CH23Srgb4I4yc1vcrH9lZySp6VwDmuXJM
	LCSPVItA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzRL-00000001POY-35TB;
	Mon, 28 Dec 2026 01:22:19 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzRJ-00000001PNJ-1NYk;
	Mon, 28 Dec 2026 01:22:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=H5bq8PQZNKtllSuvKWIdZIKOG66bA1xlqz8n32ywccU=; b=K44Lq2sXUjYXZTCAMs0X+PHMDR
	PjbcW5GRKP4Xm2NX6Lu1N0PzvfHRDK+wrB6l8lwVHMlqt+FpPsLXsOHPuqw/Tb4CE6fFYlcQGG3KD
	JNOjgRLGWP7NSl+MLX1TYFPT8oBsC7IeKEQl2ruZBIP7DYm9dMINJ3fFOblwKpQ9alPDIb136s3D9
	GxGzdUJMioZKTrRQjAZbZbSiXKJVj3jk0+CU9n7tm8wtnwvn58aISIUpghKVwAR/NvHYnodmONZpK
	EkNTgZam6O8Z4ifwAcTcvxCyDtUhbdhd7Ddt7wHblOBvL3qaUlO3Yg9S8RocSH4llOBkBxEifywGR
	axd5JOmA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>,
 Shawn Lin <shawn.lin@rock-chips.com>, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, Coia Prant <coiaprant@gmail.com>,
 Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from
 PM_GENERIC_DOMAINS
Date: Mon, 28 Dec 2026 02:21:55 +0100
Message-ID: <y3fgWTV_RhCr4k6GlFqEVQ@sntech.de>
In-Reply-To: <ay2dMrHm04OVbaD8@GRAPHRT>
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com>
 <5ljOGcDtQRqnzBeiimrIVQ@sntech.de> <ay2dMrHm04OVbaD8@GRAPHRT>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_172217_423487_64C4F443 
X-CRM114-Status: GOOD (  36.46  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Donnerstag, 24. Dezember 2026, 23:31:14 Mitteleurop=C3=A4ische Normalzei=
t schrieb Marius Dinu:
> On Thu, 2026-12-24 15.38.19 ++0100, Heiko St=C3=BCbner wrote:
> > Am Donnerstag, 24. Dezember 2026, 12:27:37 Mitteleurop=C3=A4ische Norma=
lzeit schrieb Shawn Lin:
> > > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platform=
s,
> > > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > > PM_GENERIC_DOMAINS_OF.
> > >=20
> > > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depen=
ds on
> > > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp inste=
ad of
> > > PSCI. All devices with power-domains then fail to attach to a domain =
and
> > > fail probe when CONFIG_MODULES=3Dn:
> > >=20
> > >   rockchip-rga ff920000.rga: ignoring dependency for device,
> > >   assuming no driver
> > >   ...
> > >   panfrost ffa30000.gpu: ignoring dependency for device,
> > >   assuming no driver
> > >=20
> > > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. T=
he
> > > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub retur=
ning
> > > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS requi=
res.
> > >=20
> > > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds =
the
> > > glue driver, but it no longer forces genpd on. If the XPCS device is =
never
> > > instantiated the driver simply never probes; if it is probed without =
genpd,
> > > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> > >=20
> > > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform gl=
ue driver")
> > > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPH=
RT/
> > > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> > >=20
> > > ---
> > >=20
> > > Changes in v2:
> > > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP inst=
ead of
> > >   adding a Kconfig dependency, a conditional select and an xpcs_rk_cr=
eate()
> > >   stub.
> > >=20
> > >  drivers/net/pcs/Kconfig | 1 -
> > >  1 file changed, 1 deletion(-)
> > >=20
> > > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > > index 108d47257bee..19ae5af2335a 100644
> > > --- a/drivers/net/pcs/Kconfig
> > > +++ b/drivers/net/pcs/Kconfig
> > > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> > >  	tristate "Rockchip XPCS controller support"
> > >  	depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> > >  	select GENERIC_PHY
> > > -	select PM_GENERIC_DOMAINS if PM
> > >  	help
> > >  	  Support for XPCS controller on Rockchip RK356x SoC.
> >=20
> > hmm, I'd disagree with the solution I guess.
> >=20
> > RK3288 also has power-domains, which I guess are currently broken due
> > to the HAVE_ARM_SMCCC_DISCOVERY thing there?
> > (same for rk3188, rk3066, etc)
> >=20
> > Disabling PM_GENERIC_DOMAINS is just hacking around the actual issue
> > that the arm32 power-domains are currently broken I guess?
> >=20
> >=20
> > arm_smccc_1_1_get_conduit() has stubs for when=20
> > CONFIG_HAVE_ARM_SMCCC_DISCOVERY is not enabled.
> > So I guess the nicer option would be to just set=20
> > drivers/pmdomain/rockchip/Kconfig to
> >=20
> >     depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64
> >=20
> > I guess, as the ARM32 SoCs do not care about the SIP call to
> > trusted-firmware at all.
> >=20
> >=20
> > Heiko
> >=20
>=20
> The rockchip power domains driver does support RK3288, but it's not visib=
le
> in menuconfig because of HAVE_ARM_SMCCC_DISCOVERY dependency. I removed t=
hat,
> built the kernel with the driver, and everything works, net and video. No
> errors at all.
> My system doesn't have SMCCC/PSCI/TEE-OS/BL31.
>=20
> However, "depends on HAVE_ARM_SMCCC_DISCOVERY if ARM64" does not make it
> visible. I had to comment it out entirely to see the driver.

So managed to find time to look a bit deeper:

I think we can actually get rid of the whole build-dependency now.
Somewhere during the last 7.4 cycle the - very very fresh -
commit 6cc03818814a ("firmware: smccc: Provide stubs for HAVE_ARM_SMCCC_DIS=
COVERY=3Dn")
was added that provides the stubs I mentioned, so now it does not matter
if HAVE_ARM_SMCCC_DISCOVERY is enabled or not, hence the whole depends
can just go away I think.


Heiko




