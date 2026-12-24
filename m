Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2546606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kger7RHO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ig3QUy79
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=; b=kger7RHOzxuuIn
	s++Alikq+hsSTo2BaiTuA4QGRTi7p83/O69OgqjXfZY4/6N7QTLO98vcGA6JK09hg+dcLHaVDAMCq
	511jePSOOfGByEC+nYnE0DadJAdUf2/yQsvC5fTDnBYBgejTN4OliWd0VpB2fftnIhTRYJLhJt4Po
	RMkExr8Cg61V6Q8Rh4XPofC0cdvh+NCMfnBVaq/LAbBXDEbclTEXt3Dd3bJEu+ICvVn6i26bHiG9O
	Gju/ISBHRdThPV+rmMd9pktItSXt/2RDuK2SHsBp/vET992iQszk2UU7QoT9ZeGP42C6j6obznHBF
	sFgWmTAcXgH0q+iChc/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgja4-0000000FG5T-2SNJ;
	Thu, 24 Dec 2026 14:14:08 +0000
Received: from mail-ej1-x642.google.com ([2a00:1450:4864:20::642])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgja1-0000000FG4i-3GY6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 14:14:07 +0000
Received: by mail-ej1-x642.google.com with SMTP id a640c23a62f3a-c56b64846dbso534613966b.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 06:14:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798121644; cv=none;
        d=google.com; s=arc-20260327;
        b=P2Z28TMkGLGb37XJ7SVMwUCD5pHggrQXWBGXFo72MFIRoiQxe57s3vbGTzWubhio7u
         I6tQ/a/FuHzqJjsyfurm5J3u7EZli/pkIZxNt6oj15rPd+V/K/FThUYDkXJoOv35EDyK
         KjQ/eGqCtt0/thgMBGT7AfMqdVmYOnC22ta3Bax5YyLwOPDQO29s5JRDhN5+cWlvmfi8
         SflVbOO/JH+wkuN7YmMbbvIfdvUBqh5EWk/A1EG0FLy4IExP3PfPlHY17cYzRMvC9BPH
         xhejgFBGHFvRN0kgnH3Xees2Vu50BcQH/IJgrk/SpECTLyKRl/JCfFCKDvScd0CQlQSh
         sDPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        fh=+XeT31AuoIlXpMGd5HrdSyimjC2ttAn2ekaCQCw5vZA=;
        b=FgPmlVxZuAsRmvidLMKBghwbn7RafO/W+z2+JY2Btq2jV4i1Sm21gAoCiasGvoDKef
         IyMmbIc4vGPRFhU1EVq3w/JAbZQzt9/e0Iz5t5LVGKMyCKJbyWH5heRXCnyVf5L71ZRs
         SeiQg3Fn8dLBhsyVkxdZZmLWEug3NwgAOf+3dMeSlAzCipakeDHV5AP+tf1yuc1EF5uF
         QkWAr3qJ9IZduZk9Mu7YCi1cwXWPbVswXbiVHjc7e4PTC2JWJo5NsN9QJX82iRcwVvc1
         eqouotSQ6NbNRsirgyh/pzywU064ooJl7GVc22inAx1Ygm9NqFsuGFDYI2bKKQyynXU/
         j2Aw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798121644; x=1798726444; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=Ig3QUy790E95GHXlG0wcesFV03VK5rI9TmOcRY3ol8xeFr51V8FcubFKfUG1PzsEuj
         ZRGiTFh3MAAvbpyKCiheRoGhQbfEtoZu80Z5SS2S9ICeJ2MOxzUYV4tcizpSpCbf8PUH
         P96Qyja+IaZ0/uwDth+kPZuPl6a3fxVIqqFiWLPD1K21iEh2osHquAOlb4QBpFYpc2RR
         wKiHHb9mQaHREI6PG4BVoDzr75QZVUEPuwCcDCsaml4UP4DEJKLxUqv2/vMZ+tBoYlv7
         Bu9S1eThYBk4YwbsbJg8ugsUXGEhTofXIifIu2E3W8UfFKvFjJczlLk4HImQeKR+mqZ/
         HgKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121644; x=1798726444;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyDHmDv8afjhYdsM5G10Cq3c38GvRCXNmoI67SR+rg0=;
        b=WQY4nuLEUtm+drUKYt/7zzyvFc1cbXRjR86+Hal+5SiUmBs2dci2kGig7+XvimTXOG
         cXW/O40V7WIBA5zHjxWKyJa4K1iQfcqAQ4y1ySFqYn6U0wVNh/Oe5PwdZOeYKmUGwP2l
         4cvagAA9oBEt9GuyE55ZDe7KiML14Ix+F/I2Tr74B9ddjzD36d1mctJd4tlbxfmCNDyd
         Nxyr9gdE+7ZueukWqi7cV3DCwSYp8dItZE+5eaOZUKT+iuNjXs7d6Z5c0E/8l/mWj5to
         VJ0wD0WURk0Nc07TIaf861QP8SAkZlxreJ3I/xlezivqMDmeDHonrmThs04l5dF+R1Mx
         54rg==
X-Forwarded-Encrypted: i=1; AL+hErEe87wOfUrj4vBCFBhbUW21bAYxAFiILYg5w/UYr04zPn/Kp3Alb97mxYppKT4Z2oWPh72D0VsL4MV0sgjFJxwv@lists.infradead.org
X-Gm-Message-State: AB4q+uFcWvBmw8G3Ubl9uNOYyObQQvwIomYhgeSDJyhjAbcIjEvv+zsz
	on/NwUW2xij38GWW26TbMpEyc6I4e7AGw5OyljOlc9pJvNe/me3coIHzJGfWYDQJip3eW74rFwx
	tp3jbI9WyENeFsAxdgr/eob1V818soRSkbTFefRTzZw==
X-Gm-Gg: AZFdTZdr4YDchMTgAHI4VwfVQFqtbK5Ruqu78hDzHXA5kR/+kTO1FqCA2IPdFJAh8TH
	oae01U/6GhTzBS3WXilrEyW56qDqeMH8T8FB8xUnorBNWBioM9ZBtzImrmUVFnt2vSgQn/lvX7s
	f/O1zGBCcp4lG0p0RTXrYaHe95XjN4UvgauYHdMCQAKXWLmhnLM5is7jFXKN7cwmU9rySeaRDME
	TkKoa0bQF3WkNHtvKlJq+x0vD/GBzt7UF0GVunwQtjQ5LIuSUzO2edsJeWmyjyDtrGLOjyXDrxw
	IkAbIgiLAPYv0/SnQ6YnrQPUTR1Z9JCp5JF5X1POqZn6sJcOowqJYHStLI5WLUeZSHAtADFbmku
	yag0XDE6XKyUHh0rd409C/J9OGXlFd/pb7xA3PmKcsKkIprUVQTuB3m6S0XL7APWEXVClteL8uD
	oddDCEiB1Dyg1SxP8+a2Zs5gmZFgO3g0jC
X-Received: by 2002:a17:907:d13:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c59e1320a44mr676231566b.19.1798121643506; Thu, 24 Dec 2026
 06:14:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224112737.1381154-1-shawn.lin@rock-chips.com> <ay0l+bar8oBmrjYD@GRAPHRT>
In-Reply-To: <ay0l+bar8oBmrjYD@GRAPHRT>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 22:13:52 +0800
X-Gm-Features: Aa3M54rWcYEintMBkipw7kopDLlh4Q1hEWqkMtSGKX8EjLAWmRycR9NIDw0fSSk
Message-ID: <CALj3r0gCXHh7z86+ujJrSdc=FuDmJgLgN7CYK05iCuvtiKH-gQ@mail.gmail.com>
Subject: Re: [PATCH v2] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Marius Dinu <marius@psihoexpert.ro>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_061405_853878_4E2958FE 
X-CRM114-Status: GOOD (  27.30  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marius Dinu <marius@psihoexpert.ro> =E4=BA=8E2026=E5=B9=B412=E6=9C=8824=E6=
=97=A5=E5=91=A8=E5=9B=9B 22:02=E5=86=99=E9=81=93=EF=BC=9A
>
> On Thu, 2026-12-24 19.27.37 ++0800, Shawn Lin wrote:
> > PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> > DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> > enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> > PM_GENERIC_DOMAINS_OF.
> >
> > RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends=
 on
> > HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead=
 of
> > PSCI. All devices with power-domains then fail to attach to a domain an=
d
> > fail probe when CONFIG_MODULES=3Dn:
> >
> >   rockchip-rga ff920000.rga: ignoring dependency for device,
> >   assuming no driver
> >   ...
> >   panfrost ffa30000.gpu: ignoring dependency for device,
> >   assuming no driver
> >
> > Drop the select from PCS_XPCS_ROCKCHIP instead of pulling genpd in. The
> > driver only uses dev_pm_genpd_rpm_always_on(), which has a stub returni=
ng
> > -EOPNOTSUPP when CONFIG_PM_GENERIC_DOMAINS is disabled, so no Kconfig
> > dependency is needed. RK356x still gets PM_GENERIC_DOMAINS from
> > ROCKCHIP_PM_DOMAINS, which provides the PD_PIPE domain the XPCS require=
s.
> >
> > On RK3288, DWMAC_ROCKCHIP still selects PCS_XPCS_ROCKCHIP and builds th=
e
> > glue driver, but it no longer forces genpd on. If the XPCS device is ne=
ver
> > instantiated the driver simply never probes; if it is probed without ge=
npd,
> > dev_pm_genpd_rpm_always_on() fails and probe exits cleanly.
> >
> > Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue=
 driver")
> > Reported-by: Marius Dinu <marius@psihoexpert.ro>
> > Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT=
/
> > Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> >
> > ---
> >
> > Changes in v2:
> > - Only drop the PM_GENERIC_DOMAINS select from PCS_XPCS_ROCKCHIP instea=
d of
> >   adding a Kconfig dependency, a conditional select and an xpcs_rk_crea=
te()
> >   stub.
> >
> >  drivers/net/pcs/Kconfig | 1 -
> >  1 file changed, 1 deletion(-)
> >
> > diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> > index 108d47257bee..19ae5af2335a 100644
> > --- a/drivers/net/pcs/Kconfig
> > +++ b/drivers/net/pcs/Kconfig
> > @@ -27,7 +27,6 @@ config PCS_XPCS_ROCKCHIP
> >       tristate "Rockchip XPCS controller support"
> >       depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> >       select GENERIC_PHY
> > -     select PM_GENERIC_DOMAINS if PM
> >       help
> >         Support for XPCS controller on Rockchip RK356x SoC.
> >
> > --
> > 2.25.1
>
> Tested on RK3288 (Asus Tinkerboard S). This works too, but I don't agree =
with
> the dependecy. It forces RK3288 kernels to include a driver that will nev=
er
> be used.
>
> Marius

Thanks for testing on RK3288.

Agreed that RK3288 shouldn't build a driver it can never use. But for this
regression fix I'd like to keep the change minimal: just drop the select,
so we don't pull PM_GENERIC_DOMAINS into RK3288 configs.

The "don't build PCS_XPCS_ROCKCHIP on RK3288" part needs a conditional
select in DWMAC_ROCKCHIP plus a stub for xpcs_rk_create(), and that is a
separate net-next patch rather than something to fold into the fix.

- Coia

