Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E941606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PM8pyFWv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aK4HLC9O;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=ShBBul8u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=; b=PM8pyFWv0TboS2
	fSmEl1m12PU/Uxb/8Tmn86OINEdHXne16aZzzExauFtmNytUNuiA27t/qH8h4LQotFBeSMhgpz4UZ
	OPuuNvwm3Ns5+gVRFeckW8ZBOkeuSSEJfVI1MsthU6AFzfoD+uH9kduA//pF5YyW7dEph9o2nP9vP
	1QVZ1sux2YnmnuM2Z8YE82j0qJ/uo2Apz/UR+mBbViQ+VTg028XuLOdQ2P8oJhUYzyg+t3NV1cptW
	ig1ScpIOj0FgQv0ntraW1j9gXEF/cKj/vjAA0DbXEJYxR76M74r/VvJUoSZgtkC24W8xIsUWQTY/7
	X6cvgAUqXgRhN4HSGjfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRPF-0000000090n-1Y6e;
	Fri, 04 Dec 2026 11:24:49 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRP5-000000008yS-43ol
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 11:24:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=; b=aK4HLC9O3hcjss426jctmOLV3i
	EvjD5U1lUk3IchTsxhwj+li4LfEXhHmNdCdAizj2Mux3yXdhvSwPPNX+/AyvvN/esrfgsQGwNCOb8
	m20Nzvnxl5uzenq6rbhHpgab7igTwNRgxSr0UZ+pdcleMZ3fCGbAzr5xS1hlGdzxUVo0L8jfpzorN
	xodAEOEtMAC0iCfOJb9h4+hFadER2TDnzMf8zN4ZnwhlNwB7A83dd7hKTmTdcM18UEAOPFwMd2wgK
	ONRbZYl4y11B8oym/CG4jEPxfr/eAiuCGShiyegawFTHUTRqm4jIrHOSnvgBXOAgerNMMkgUMGSxb
	N18TG5AA==;
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRP3-0000000EK1n-0Xex
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:24:38 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c5273da69b9so10203566b.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 03:24:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383475; cv=none;
        d=google.com; s=arc-20260327;
        b=LDgFlj14tDInTVml7Hu60Ai+GCLK/rSbP6GwsYaRxNFSqDhzu7ot0G3Xlt88E8fYtt
         pz9waE/P3z+LgVL+OgeZOR1Sl7PjBSldFa6TDkRMgII1ICCJvNCwHODSDolJBc0beOpX
         rzMuA0aXVrU/OA6TCh2v/Cw8i06thcgYGpLpKAMxGfkcDMkmuxoof3an+FGk9+KofObP
         8zrhICWVC8b5vWy7GK++dZYl/7e/jH0/04sFP8wOonXlVspfF2hVXCHJcrOaEF8n6VLE
         g3sbSQEYSg6J2Z4AYAEY/8oHLoo43UDMlT+UuXcAnKPsd2YF7eKVmbEJzmGQGoUoxKp6
         Qizg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        fh=a9mOevpFyG+pY1dZlLCDpxCfimjGT0jCK4aYCEkSyaI=;
        b=s0omAqyj2DshJcprDV3IWi2vWDTmochb2jCALUdxneawCMGhZnH+M1EkKBN0JJ32Qq
         bjUITa4A44xqwa9NwLyo9dcSkdr/uAd/8ovQWePSxEnP3vqeLz2ah3HnV86+fqGN6Wvt
         EBSJu7RPjAEUCv/qOQ2CpiYH053qj3OffpNTihF9tvfhba8rl6CPHRiPEI8xqoVnoIEH
         clitG4xE/U4vcsbgoa9rXVlCWkl0oSxRDCgIlbaliCIV3tdBfhp+p/Qrkyl94kq3AGpk
         kRa3oQOButwp9q2bLCqcqE4+e/4wS2CLF7m8ZME2gupNJ2rS6BA2amO2tzDm8gv13EZU
         rH0A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796383475; x=1796988275; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=ShBBul8uWdVYGj76N+PL0ZUC/NCnHencFzv62f/DiRsZ17krGUfPD85N47S0gO3e4P
         aY7cRO5ySVkeYcIu7JD2vJZwJ2SfAROcumNsVflDSG1HjHAwmhz5/TCWLASqs7bNhyKi
         3GtzWy7VJHVOGPJJWaoVufWMwLDRRmzOQkI07OOkNHkvNKnAEJd13vg1xhSbEEIOScnz
         gspFYsliTEQS96Lv3sULix+CvQaxoM+O3z8p1lDwYQhHLCeqrS3bl9RGHrA/KdQN2vkp
         ig5Gge6AtATB3A9JRv6ouRS3nydfNvaX7Homz2Y3oiI3CkMs8idov1b2t1ZU9DkA1CF8
         GxoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383475; x=1796988275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwS3thYGKssgL5we9uBO2sKZxyY0spYH+o44N6bpItU=;
        b=ETfFbgBZwYtTKtxf0G7LAn5eFCoK8eUXvTSX7Na/kE0kexJCfTZBYn3CSRnPgGq2Xe
         FvSpzOi7sXLYZSXy0+n5BYFVrE1U+2kGg6/ea42VYEehq+Tmsd/UiPBH4MoR7VxIa5aA
         Up4y4dsSoUSfGRQkkWVHikkg+hlMufT3DpEaE1SZ0KErWzShn7jCydCB0YdMKhYRc6k4
         Ap7gRhKpSdq11En0wEgx6ro3dluLGasxIfZfer5dXojxXz/k/7Dlan6cfjP3gv5gJN59
         l1T+LrEy6ioqtJHawdoABOxKbrfh0hnMnOy/kNQelG0EEfsYUiECrNiZUk4Q6LGk0X0s
         hGIA==
X-Forwarded-Encrypted: i=1; AL+hErFGVtnmT/WbnbtSPRdlqcpFCUC4hrALgXvm7+4lZl015NjtfRPz4YVhtKAhLChMKTwBGRnMJtwtwso3gxyO3qRi@lists.infradead.org
X-Gm-Message-State: APuU4Z8s3LXGA3MTBOfqVmOAzhYeabdTS1E4T+F4k3aNIvbb74Z6sWIF
	Fv9OrhbJaPrmJtyJZB4Js+cY8IDa+fdcJd7wa6ZqAvVYnVPjorACrzay+qCzJSf83IG8imhvj15
	m2MNDqoOyVV0ii4snQu6Lxd7HRuaDhgsALHzWbH9L5Q==
X-Gm-Gg: AZFdTZdxYOsOgNnAU0nD1vlXj+YhJHsj/0tgEJuPTrhETFnc0lWmpDcjPwDNrteLdyW
	N6bzPR871oEdE0XOCl5ijmkSkzgmrs+Od3snpZLVg2jhnGBVEZP1XvJUz9OiWmKiS+19vgA5Nrx
	8yWMXNbce8ViBVCMZXeeBn78y5BXD7RtoR7VsyqoFan+2z1EiDnF4Qi0TbCKSXelADKjbwZDczf
	mAnPqMJ+jGr32vbIDXVqCEBk5HRxjuZH9UlZTIbP7E+FduaUFD/WmyW0FO2mAa8k7XC9ITDWc7d
	SgGUgryim6QYMQTaRoT0CGKt/8t+HOk92rd38rmcUdG9Ut/wYArS1b/LUP3JZ0CgvYduRW5NaXr
	j1XPvjBm2U2/taNfbLQAI1iwad0graKh+KEsuI9801avPd6a1S1qRZF+IyytjU4pJYOsW
X-Received: by 2002:a17:907:a88e:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c52621cb828mr104163466b.14.1796383474925; Fri, 04 Dec 2026
 03:24:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
 <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net> <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261204094552.62ffd53b@pumpkin>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 15:24:24 +0400
X-Gm-Features: Aa3M54rSU9mht6NKRyu_MMROgD-Wwj-sxm4Y2kYV8PS8KFg79gCP5D5996zIUtw
Message-ID: <CAKTNdwEF6nYP5-TuzkMi2CP2eV5TXarZEnEW5SQ4Cc7u_p4ovQ@mail.gmail.com>
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
To: David Laight <david.laight.linux@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, 
	Ricardo Pardini <ricardo@pardini.net>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_112437_120475_636441B8 
X-CRM114-Status: GOOD (  39.36  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Fri, Dec 4, 2026 at 1:45=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 25 Nov 2026 23:36:40 +0400
> Alexey Charkov <alchark@flipper.net> wrote:
>
> > Bootloaders on several platforms derive a stable MAC address from an
> > identifier unique to the chip, such as a SoC serial number in OTP
> > memory, so that boards without dedicated storage for an address still
> > get a persistent one. They patch the result into the device tree they
> > pass on, which leaves kernels started any other way, e.g. straight from
> > the SPL in Falcon mode, with a random address changing on every boot.
> >
> > Derive the address in of_get_mac_address() instead, as the last resort
> > after any stored one, from a "unique-id" NVMEM cell. Doing it here
> > rather than in individual drivers lets any controller with a device tre=
e
> > node use it, including PCIe ones. Pick the derivation by the compatible
> > of the referenced cell, as the algorithms differ between vendors, and
> > index the addresses by the device's "ethernetN" alias, which is how the
> > bootloaders assign them to interfaces.
> >
> > Start with Rockchip, whose bootloaders hash the CPU ID as a lowercase
> > hex string with SHA-256 and XOR the index into the last octet. Follow
> > U-Boot's rockchip_setup_macaddr() exactly, so that both yield the same
> > addresses.
> >
> > Suggested-by: Andrew Lunn <andrew@lunn.ch>
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >  net/core/of_net.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++=
++++++--
> >  1 file changed, 103 insertions(+), 2 deletions(-)
> >
> > diff --git a/net/core/of_net.c b/net/core/of_net.c
> > index 93ea425b9248..1f9858d2d444 100644
> > --- a/net/core/of_net.c
> > +++ b/net/core/of_net.c
> > @@ -4,7 +4,9 @@
> >   *
> >   * Initially copied out of arch/powerpc/kernel/prom_parse.c
> >   */
> > +#include <crypto/sha2.h>
> >  #include <linux/etherdevice.h>
> > +#include <linux/hex.h>
> >  #include <linux/kernel.h>
> >  #include <linux/of_net.h>
> >  #include <linux/of_platform.h>
> > @@ -97,6 +99,99 @@ int of_get_mac_address_nvmem(struct device_node *np,=
 u8 *addr)
> >  }
> >  EXPORT_SYMBOL(of_get_mac_address_nvmem);
> >
> > +#define ROCKCHIP_CPUID_LEN   16
> > +
> > +/*
> > + * Rockchip bootloaders hash the CPU ID as a lowercase hex string with=
 SHA-256
> > + * and XOR the index into the last octet, see rockchip_setup_macaddr()=
 in
> > + * U-Boot's arch/arm/mach-rockchip/board.c.
> > + */
> > +static int of_mac_from_rockchip_cpuid(const u8 *id, size_t len, int in=
dex,
> > +                                   u8 *addr)
> > +{
> > +     char hex[ROCKCHIP_CPUID_LEN * 2];
> > +     u8 digest[SHA256_DIGEST_SIZE];
> > +
> > +     if (len !=3D ROCKCHIP_CPUID_LEN || index > U8_MAX)
> > +             return -EINVAL;
> > +
> > +     bin2hex(hex, id, ROCKCHIP_CPUID_LEN);
> > +     sha256(hex, sizeof(hex), digest);
>
> If you are going to use sha256() (or pretty much and other hash
> function for that matter) you might just as well hash the ascii string.
> sha256() does seem a little excessive, jhash() would do even though it
> only returns 32 bits.
>
> > +
> > +     memcpy(addr, digest, ETH_ALEN);
> > +     addr[0] &=3D 0xfe;        /* clear the multicast bit */
> > +     addr[0] |=3D 0x02;        /* set the locally administered bit */
> > +     addr[5] ^=3D index;
>
> That doesn't look that good to me.
> Setting the 'locally administered' bit doesn't really help with uniquenes=
s.
> There certainly used to be plenty of physical ethernet cards that had
> 'locally administered' MAC addresses burnt into their EEPROMs.
>
> It would be better to use the same OUI (first 24 bits) that Linux uses
> for 'random' MAC addresses - just with a random number that is fixed
> for the specific hardware.
>
> IIRC 'locally administered' addresses mostly exist for DecNet where the
> MAC address was set by the local network administrator and was used to
> allocate a 32bit value that identified the machine (cf an IP address).

I'm following the existing derivation used by Rockchip algorithms
already implemented in bootloaders both upstream [1] and downstream
[2], so I'd rather not deviate from that logic to ensure we arrive at
the same MAC addresses from the same CPUID.

[1] https://elixir.bootlin.com/u-boot/v2026.10/source/arch/arm/mach-rockchi=
p/board.c#L326-L364
[2] https://github.com/rockchip-linux/u-boot/blob/1c535d65b8509f388d09e49fb=
6961f49fda35a1d/board/rockchip/evb_rk3399/evb-rk3399.c#L77-L108

Best regards,
Alexey

