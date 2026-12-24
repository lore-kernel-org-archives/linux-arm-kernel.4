Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7D8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DL7fJZDA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+fJvld+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=; b=DL7fJZDAVjTi5K
	HREV+a/EVrhNHItUI7VxwQrZLc+SnuHS/QCvOitI4Px/2wXiOf5subiRXf60IoJOtSEqSsybeN/UM
	p4T5HqqjT1DLQBloB5Ix2TSgvcPAqkheXUJBCaVb0RdKx44ujhzfTBrtm63tpYxa3b20HWQWK+16g
	QcB49dxK6cEekkvqj/TyrDu6jPtBzswec09mpssAX4URc8yr0hwSzn0wZUHgRuu46jhY4E5RRMChn
	I6JdyU0WEWPmhivnTHu7A0Ei/N6BLG2M0Tuwkv+BpX1Va2ZZDFKYRA4Jd3jMLDBBq9skh2w6YfF60
	jPWEsiZ+1ghZAxYA3i9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfPZ-0000000EpAx-2mtw;
	Thu, 24 Dec 2026 09:47:01 +0000
Received: from mail-ed2-x0a.google.com ([2a00:1450:4864:33::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfPW-0000000Ep9z-2pcY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:47:00 +0000
Received: by mail-ed2-x0a.google.com with SMTP id 4fb4d7f45d1cf-6babd77ec4eso1570788a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105616; cv=none;
        d=google.com; s=arc-20260327;
        b=eCVnT5Qaoi52XNi1XVXP7YzeMyyWccNGezKH1FzLRKGDnsrDOZkbRrMmP29DT89Tpk
         56cq2z6AzIhMPkUbADVlcq3vsv7So+6p9GUcTrxZBhUjnhAoH3G9Nd8BPKQBRipEWVWQ
         DEKzTMwGm10/bcSP2fLsPQJIyPL3mVubUTbqh8eDt6iGEC5nXbfIoFUMpnVe6PJ0D2BT
         GQ7cp50BzNWjQv4wGg59ZFbTRaRVTq7nokvrYXoiPpwSeePEQyvzPjFPsyjYHfn1Zx1j
         922h7IQEUwvHvU7P23S+Cgq2WNs2Eo3UK26NiBlNuq+ghhwsmfCFMCSz+s1JaUKF7QH5
         U4bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        fh=9RJijU7eIc5rSRyXsn/Uee/e9lM67qPLYTYBfni5NTo=;
        b=NfHiKpXllWMkT/u8aDidbCVSgOL/GGPrnWviWNikPhfIn06efVC/Y4bYeXL7hmq3EI
         Vwb5CVDTQi4/q4oV+0dyY2rODNPgnYRV/xiMJ515wypoauYn8817pc5vDO3OJFYN5YER
         YnGua5NreAmBoCosXZGIOgNzSAB0jGqt8RVLTOKg7bitoWIgpIKGh2Mb2/u8mD0KAG01
         vn6CWQnwPg7wP3XqR0l6M1myCjAZPEUK6akmV3lpufGIfOSqkiAu01Y2Z4xXheYw8oAX
         6TFzdyE22Zwrm8GFbwIL9dGtdMf+nursNxaNfWQ/p/WxMFeaysnY68fyhg07wdpzD7AY
         itsA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105616; x=1798710416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=j+fJvld+qZvyVxaemloU77xXaNpYY+VClMmM3rbek9ztKW6vpE8vOdc68+E3Un3g+7
         2EsOgBvyZv3INdRei7M/dEmKxGUga3jkM9vHUOb7dniqK1uofi3fa3Ll7aQM6TYBnYyH
         Gag+8qVhuv9oK1nW8t15Ge9/bjJXL0nhxYxL35lJtecA/b4dwDSGiec2qfy3ZSBTniyr
         AwDMGJIMjpNn1sJYq7IupXVuWVJuldxKcv/zCOHFofMpK8hl8+H1jLUn7VPVkrO9cJH8
         V3gJrbM4l3MXl4S64VCNac+inJI52TjQldd+sNuyVjMTbHkrNm9lE/r+v1MvA79dTxfi
         XMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105616; x=1798710416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yUEGax3VtPI3z0zW1H9sRpcipPNu9WMDxh6YnRUB0U=;
        b=GvBcGx8TkoozrHskrcrE+4ox7wZIB5Mwje/zLl0YesYJfZDMotWPJdHI89QLY/wLP/
         E4hIAZCPfPsnM2q4ihtI5FkLRT1qipFno6lNDpgeKtWkNb7zmDoSsy6BGJvFXzc/DYO3
         D4yxg8qbiob+6FFh/nE8MSDWH87qjLwC3tpvbC9LIcjJRpe+h8kTxB1XtAFiWUqw9nJZ
         2RsKGwDbXlYOhWGiuspkDGJXop/yto+ZnYNB8ELDi3dTCs8PF3ANHblEeSDpaXt6dYXC
         enKKIXN6Rin1RPyYS8N0uMBmRaWQ5639YDS9oFrlfb/BEmOSKQ0RTMi+pWEVARBvefZI
         cmhQ==
X-Forwarded-Encrypted: i=1; AL+hErEjzduElP3pTmD2rld1EL2M05ARMd9nQLe2Gu4AJz1F3ek0NiUV5dsxB9NNEaYOtL69e7LPh84xdBWfvhFw9CUp@lists.infradead.org
X-Gm-Message-State: AB4q+uHaZm55BwSIMfYth+8ofTC5xAWg0Ns6R59PH9uZgsTiIQ0MPUlU
	GzZ8fOUVWG54suN2OHWlq8WBL430e1llpM1V1PndLaUB6cWIlhlOdgeCVuzpuzE6pdGMettd5Nw
	L9Nd8UmOVWUZd/7zOZuBoytMiORdPXRM=
X-Gm-Gg: AZFdTZetiGgAffy6BQbty9tercs8ZH503v3Kjm2pa+3S0OUKPrWak0BnY/TSBeUavoR
	B7NOoAG1qT+EdZcBS6nEHsnhxDKz2WG5lgCR/21SsjozDVHe+Ow9f5YQHMNPWDQT8WaIbRUe33R
	AQ5bV/YqeDCqTZQE/smqPlfidaeliW6fY6m2d036dtM4Ngq1EWLrSsPsgF1llK5sthPPgRrVhk+
	0qF7COnZ9i3O0Mx/8JBlOnMpSMp9BZj6uCONEE3Y7UcDMS4D71aidOvYaf8i5p5UJNucYm5sAZU
	QUj2gbO+wcDFsScRJTfd7CdtsP0l/W0g0REJeMBzIh6yPiJbqDK8Zs3NGpy0TJWdEB/FcAujsKL
	1t+3IWyMOpiNAvW8gywnZHe9MAEDQEJfqU1K/WIAK8557SCgTdyashOS52xc/hytHVhgAITsDXl
	ve6Qov7aCyDQSbDxmSwneb5mw//QFw0AsEteKCGBpwAjtzVy60GcEmJw==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id
 a640c23a62f3a-c59ea819a46mr535003566b.26.1798105616087; Thu, 24 Dec 2026
 01:46:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
In-Reply-To: <20261224091501.1182434-1-shawn.lin@rock-chips.com>
From: Coia Prant <coiaprant@gmail.com>
Date: Thu, 24 Dec 2026 17:46:44 +0800
X-Gm-Features: Aa3M54qx7xmejf-5vSBAkDyDww4Ic8edv_WlXNhVe1iKVf9YN3Xu3l9CweaRNlk
Message-ID: <CALj3r0iY2oejH5gz28dmQYLeVivBhfen_oHRQZsHtRzKzKK7DA@mail.gmail.com>
Subject: Re: [PATCH] net: pcs: xpcs: rockchip: fix RK3288 regression from PM_GENERIC_DOMAINS
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	linux-rockchip@lists.infradead.org, netdev@vger.kernel.org, 
	Marius Dinu <marius@psihoexpert.ro>, Heiko Stuebner <heiko@sntech.de>, 
	Eric Dumazet <edumazet@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014658_746454_BD3E7F81 
X-CRM114-Status: GOOD (  25.97  )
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

Shawn Lin <shawn.lin@rock-chips.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8824=E6=
=97=A5=E5=91=A8=E5=9B=9B 17:15=E5=86=99=E9=81=93=EF=BC=9A
>
> PCS_XPCS_ROCKCHIP selects PM_GENERIC_DOMAINS if PM. Since
> DWMAC_ROCKCHIP now selects PCS_XPCS_ROCKCHIP on all Rockchip platforms,
> enabling DWMAC on 32-bit RK3288 turns on PM_GENERIC_DOMAINS and
> PM_GENERIC_DOMAINS_OF.
>
> RK3288 has no usable genpd provider because ROCKCHIP_PM_DOMAINS depends o=
n
> HAVE_ARM_SMCCC_DISCOVERY, while RK3288 uses rockchip,rk3066-smp instead o=
f
> PSCI. All devices with power-domains then fail to attach to a domain and
> fail probe when CONFIG_MODULES=3Dn:
>
>   rockchip-rga ff920000.rga: ignoring dependency for device,
>   assuming no driver
>   ...
>   panfrost ffa30000.gpu: ignoring dependency for device,
>   assuming no driver
>
> Make PCS_XPCS_ROCKCHIP depend on PM_GENERIC_DOMAINS instead of selecting
> it. Since select ignores dependencies, only select PCS_XPCS_ROCKCHIP from
> DWMAC_ROCKCHIP when the dependency is met, and provide a stub for
> xpcs_rk_create() so DWMAC_ROCKCHIP still builds on RK3288 without the XPC=
S
> driver. RK356x already gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS.
>
> Fixes: b9e7cb89aac8 ("net: pcs: xpcs: add Rockchip RK3568 platform glue d=
river")
> Reported-by: Marius Dinu <marius@psihoexpert.ro>
> Closes: https://lore.kernel.org/linux-rockchip/ayqmOrAOREbtzgdZ@GRAPHRT/
> Tested-by: Marius Dinu <marius@psihoexpert.ro>
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
> ---
>
>  drivers/net/ethernet/stmicro/stmmac/Kconfig | 2 +-
>  drivers/net/pcs/Kconfig                     | 2 +-
>  include/linux/pcs/pcs-xpcs-rk.h             | 9 +++++++++
>  3 files changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/et=
hernet/stmicro/stmmac/Kconfig
> index c3346b686999..b87f3516128f 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -170,7 +170,7 @@ config DWMAC_ROCKCHIP
>         default ARCH_ROCKCHIP
>         depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
>         select MFD_SYSCON
> -       select PCS_XPCS_ROCKCHIP
> +       select PCS_XPCS_ROCKCHIP if PM_GENERIC_DOMAINS || COMPILE_TEST
>         help
>           Support for Ethernet controller on Rockchip RK3288 SoC.
>
> diff --git a/drivers/net/pcs/Kconfig b/drivers/net/pcs/Kconfig
> index 108d47257bee..da06b0a11f97 100644
> --- a/drivers/net/pcs/Kconfig
> +++ b/drivers/net/pcs/Kconfig
> @@ -26,8 +26,8 @@ config PCS_XPCS_PLATFORM
>  config PCS_XPCS_ROCKCHIP
>         tristate "Rockchip XPCS controller support"
>         depends on OF && (ARCH_ROCKCHIP || COMPILE_TEST)
> +       depends on PM_GENERIC_DOMAINS || COMPILE_TEST
>         select GENERIC_PHY
> -       select PM_GENERIC_DOMAINS if PM
>         help
>           Support for XPCS controller on Rockchip RK356x SoC.
>
> diff --git a/include/linux/pcs/pcs-xpcs-rk.h b/include/linux/pcs/pcs-xpcs=
-rk.h
> index e3ca3d51f7c7..34f421a76ebd 100644
> --- a/include/linux/pcs/pcs-xpcs-rk.h
> +++ b/include/linux/pcs/pcs-xpcs-rk.h
> @@ -3,9 +3,18 @@
>  #define __LINUX_PCS_XPCS_ROCKCHIP_H
>
>  #include <linux/device.h>
> +#include <linux/err.h>
>  #include <linux/of.h>
>  #include <linux/pcs/pcs-xpcs.h>
>
> +#if IS_ENABLED(CONFIG_PCS_XPCS_ROCKCHIP)
>  struct dw_xpcs *xpcs_rk_create(struct device *dev, struct device_node *p=
cs, int port);
> +#else
> +static inline struct dw_xpcs *xpcs_rk_create(struct device *dev,
> +                                            struct device_node *pcs, int=
 port)
> +{
> +       return ERR_PTR(-ENODEV);
> +}
> +#endif
>
>  #endif /* __LINUX_PCS_XPCS_ROCKCHIP_H */
> --
> 2.25.1

Thanks for the report and the patch =E2=80=94 appreciated.

As the maintainer of this driver, I'd rather keep this minimal: just drop
the `select PM_GENERIC_DOMAINS if PM` line from PCS_XPCS_ROCKCHIP.
Neither `depends on PM_GENERIC_DOMAINS` nor a stub for xpcs_rk_create()
is needed.

The select is what pulls PM_GENERIC_DOMAINS into RK3288 configs and
breaks the power-domain users there. Removing it is enough to avoid
that. RK356x still gets PM_GENERIC_DOMAINS from ROCKCHIP_PM_DOMAINS, so
the XPCS driver has what it needs on the platforms that actually use it.

On RK3288, DWMAC_ROCKCHIP can still select PCS_XPCS_ROCKCHIP and build
the glue driver; it just won't force genpd on. If the XPCS device is
never instantiated, the driver simply never probes. If it is probed
without genpd, dev_pm_genpd_rpm_always_on() returns -EOPNOTSUPP and probe
fails cleanly.

So I'd keep this minimal: delete the select line only. No depends, no
conditional select, no stub.

Sorry for regression.

- Coia

