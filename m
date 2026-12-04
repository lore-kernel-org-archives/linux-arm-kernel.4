Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF88606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksrSGfdI;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=KEmovFGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=; b=ksrSGfdI2+ptTA
	TN5np/SLv7VigQRk6PWc+GfRkhGpmmE1Y0iJZPxl8rl7xJ4s2XZ8Lj8IaScjIWNZQT1NE3Fs6DVBm
	woQXYlx5zET45RyeBXAwjWAcskKsA+8JLzqTGId4kbSQLk9iPdWTb6DlhtxvkTlqvWsgmSsUkwuu9
	h2b1muZTwDSGlM1bwxe6iMty3ojRa6/QYUPrf0dLGXJzfBvMZzWLxFx0YMwdcKNuwiojxpNiOJLkL
	D5GOO3oontTC0mnU7o/SYkIGqneJlv9bWxT3HD1Wj5IUnAd34eoBgWHBzRFupifAF2fxN+PBnLJJJ
	2ZNHOFiM2VAFi+IrpBFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP0k-0000000HEKU-2CKI;
	Fri, 04 Dec 2026 08:51:22 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZP0W-0000000HEGq-1D9G
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:51:21 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c51373ae637so66295066b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796374266; cv=none;
        d=google.com; s=arc-20260327;
        b=Cyvaw+eLhtqjgbpCFa/kyrvbEoUmWIf5VhS8ol/H48zIlHaGhYz2OrOpFaiXT+bq9k
         2+UGsptRUXaEJDp4SHuYMqqr2XETzhsgOEdLIZDLIMtsMIim9+ZXmPKivURt46Fy0z+M
         v2ibkb+vMsk1nHjUJKJ2R77YRkYa9Bec2WRpyCW4veh8T0euDjtEjSCdgeg/4yaF8qOH
         NTwyK91WQwdrYt5lOwtryHJsB+MX/4ci0HS450FMnP2idC7u3pdjawbTwlhU8bhMzguk
         Y0et/alHhBmsuIvItE1kqSY6pvGZRpqSGSHr1ONwC0SEpMA4gAZ7T/R4zdUW1ACY0u96
         +6CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        fh=Gj8Bj/G1lgDw8Tz3/ke6vw5Tg7vGdwydETt2DWJM2KM=;
        b=QZ4OG2U5Kc+xqgZSVE5DRj0KP4LRvealpfDYdrDNGtuRDfXLwqIFumAw9LVhPCAIrV
         yIDP8FCGpCunhnh4dsqRtzK9Yz4n7d0uSMbWVloLoQHh4Obza5Oif4v0mSVbMbxGf5m0
         lff555Tpeke6q9jeNUgffpptGDdj0CgiAC+/QwRWE8WWFYZsJeVXEFcMBcYRRUZEVvEE
         +gq8/aYphotqX3fOJkHa09GNGxXe+WZIgqs3CZV5OeubHwvyX6mTyg/r83l5eTufzouY
         Yq0ZAfzAQc303vELNTl5FQ6c3btMLprfhMQRVqdYl0nVeoAfd+MCv1UuTvgNRJ5J4x5A
         oXSw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796374266; x=1796979066; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=KEmovFGRgpyUL9vAWg2r6KZRDMbF2UdvM9eZ2VNF/0QHjXjWxP+5GlZFQE9h5DSt4s
         nLrEWFLuuzDwVEzKrQF6hAuvmio3qK+ejS81+BKE0p1gcoO4u7xGOOH7KQjKFH1L+Ysy
         PsJYsSFqjGcuNshwwOvyYVLqogLqUZhH5L4grWiZRIme+MhXbMSptT3jVu+nmnSoeU1s
         6ym1kLohlXPRyet9Bvzt76O6OVvOWPc4TRKvvy75osPOCGbT8HpddnR2sG2pJoN3CsTN
         QMrs9cjONd+P3mT4SCedABgjLGUFm4heHV6jGkJtzP3gYZvQKAXRKl7W7x0ugpLpFvdl
         c9MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374266; x=1796979066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QyD/St6digQmIklhZETzXl93st5tQMFiaeLW+Lu0VlQ=;
        b=CNQjRcjAFjKmypnYjhO6wKNyfo3ih8lb9io+fYI0qxr1gRhmMeVkFgwk8tepM1wELL
         mj0TuS8bRSYZL3wfvawKFmI2Zb2LCxsXo9p8sXm+9jo0t3BYGO5eMUx7X9oZ0jRykoij
         2iPX/FzCoc31Waj+kH4Ds4PpENCmKHXciqHCVMeO3g3zwh2WjFs2Wo81GJzgKeNYobOf
         pS1LatFZy9V4TW0tcyQFSGcCUv2gacXq9DC7GwOWWc0zC9zH+laI1Xh7xGLOPWhs18+1
         ehwf6PKtTxte3g3hkdi2VVk0pUQIXfPVSXNbJH/n6/UqnixgcRq1RlT1oeGn04C6tub7
         3D2w==
X-Forwarded-Encrypted: i=1; AL+hErGGMhjE5YIPUKRjmET0z3Qoel3fv+HPJN8b/psx6QpYg0rGfK/1EaFAb4hwBM0Mu5RA9NZT3RdnEt33Nur8+acU@lists.infradead.org
X-Gm-Message-State: APuU4Z8+dM2AUyBwy82rlyn86aeFjqJXbRJw1/8E+fYQLpos/GdXuLP7
	PRAM4ycCVRZzUXE0dO5BamDAIvmNfjNJIKK0S/gsLkaMPUIcmUzWZ39+tS7cDoGJeWT4d9amceX
	9SIylGve7XfIqq35sqSROMQtKctQRz3CAyf+Q9ZqawQ==
X-Gm-Gg: AZFdTZdGFwhu/sdlPZYHHCH1qlHAqZNjYFohiMU0FfXFRe/onbcKk87O0nIcwYlpc0J
	KrGhSRzghGKtSno6Tl2ehUFU2kTSXGM7xYjLUGtRzV6V9VAQVjosEoAgRDWAgcYQ6nlsOtbycGq
	BLv+wNg9IsvpMh9F2Wbk2HZoRaCT0a074T/O6UuLgXW/SRWkAeC1a84UtsJao/gKOHWUWv+7P6G
	WSrKokg0O/FS3b5u1/4PKHVowK6b8yi2UHExVi5R5Ba/MdyB4fSBuADyNfU1HnNuYqEad0h8w9o
	rm8ls8MUopGY0fBLPD/wNeys6cWlqTgAgIqY6GlS2XcWOtgbT9oFp/44uQl1rvLW5zLF0CNNwpY
	r+WKdOfNyCr2O9nXnk0QtSYLxOtKcIRh5LriC/zRnSfFHsz78310fLimTSWVE8KiiSmqV
X-Received: by 2002:a17:906:ef03:b0:c50:8d2b:4392 with SMTP id
 a640c23a62f3a-c5262545a9amr69143466b.49.1796374266289; Fri, 04 Dec 2026
 00:51:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
In-Reply-To: <7fcf8e87-fe69-469a-a116-2eede651f843@pardini.net>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 4 Dec 2026 12:50:55 +0400
X-Gm-Features: Aa3M54pq9MU_5KFOQ-ycMbeFi0xwsWRAg_XJjyhO_j3aum571I_S39E8Sr4sE5U
Message-ID: <CAKTNdwELt+WfahUyM9sc6CsAdynvC+wfVWciS877e=d5HQcGaQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/5] net: Derive stable MAC addresses from a unique
 device ID
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Ryan Leung <untilscour@protonmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_005115_682099_CD580913 
X-CRM114-Status: GOOD (  25.33  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ricardo,

On Fri, Dec 4, 2026 at 6:18=E2=80=AFAM Ricardo Pardini <ricardo@pardini.net=
> wrote:
>
> On 25/11/2026 20:36, Alexey Charkov wrote:
> > Rockchip SoCs are shipped with a unique CPU ID in their internal OTP
> > memory, and Rockchip bootloaders use it to give boards which have no
> > dedicated storage for a MAC address a stable one anyway: they hash the =
CPU
> > ID and patch the resulting addresses into the device tree they hand ove=
r.
> >
> > Kernels started without that fixup, e.g. straight from the SPL in Falco=
n
> > mode or by any other loader which does not implement Rockchip's derivat=
ion,
> > fall back to random MAC addresses which change on every boot.
> >
> > Derive the addresses in of_get_mac_address() instead, as the last resor=
t
> > after any stored address, from a "unique-id" NVMEM cell referenced by
> > the Ethernet controller, so that a Linux image can use the same stable
> > addresses regardless of the boot flow.
> > [...]
> Hi Alexey,
>
> I tested the whole series on v7.4-rc5 on a Seeed reComputer RK3576 Dev Ki=
t
> (both GMACs, ethernet0/1; DT for the board is submitted with an upcoming
> v2).
>
> With U-Boot (mainline v2026.07) the fixed-up local-mac-address still wins=
,
> as intended. Without u-boot proper, it gives both GMACs exactly the
> addresses U-Boot would assign, and both links come up. Thus:
>
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Seeed reComputer RK357=
6 Dev Kit

Brilliant, thanks a lot for testing and reporting back!

> I also carried the approach over to RK3588 and RK356x, and it fits them
> well:
>
> - the RK3588 OTP cells move into a fixed layout without trouble, the same
>   as your RK3576 patch; RK356x already had one
> - the "rockchip,cpuid" compatible goes onto the RK3588 (id@7) and RK356x
>   (id@a) CPU ID cells as is
> - the GMAC "unique-id" references apply the same way. On a Mekotronics
>   R58X-Pro (RK3588, gmac0 + gmac1) both GMACs got exactly U-Boot's
>   addresses, and so did the single GMAC (gmac1) on a Mixtile Edge 2 (RK35=
68)
> - it also works for PCIe NICs: on a Mixtile Blade 3 (RK3588, not submitte=
d yet),
>   the two RTL8125B behind the PCIe switch get ethernet0/1 aliases and a
>   "unique-id" reference each, and r8169 picks the derived addresses up
>   through of_get_mac_address() with no driver changes.
>
> So all in all, the approach works and carries over nicely to RK356x/88. I
> can send the RK3588 and RK356x DT patches once this lands, unless you'd
> rather carry them, just let me know

I believe it would be better if you send them directly, given that you
have the hardware for tests, while I don't :)

Best regards,
Alexey

