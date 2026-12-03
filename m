Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A186B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 00:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=glQSl6C8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=czrjD/XT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=; b=glQSl6C8kzPSDY
	peCILGIVqeS8nhVyW2hMJDwiwmrDAB4sSAbn83maQV0rdxnzuBhcqBB+oYe4Ww88o/jrRCw5kAMkf
	9kmETdRYS3V3I9jv4hf3331QI1XNDqWRYk5kYlcgM6B3Gv+yosZp0UYpL6MQLWSfGork/jr4Yjr9b
	EjSBUGQXLFzzhWQeCHqgOPwMJCDQYQU0LYzYlshO7xrsx2WYRUO7/S+7svtEoQQH+aEfl/JejFxl4
	QvE3kxpBXhdBkbrwAGolvg3hif6xNhzGhCu+Eaj4SQ37KCWI9ddSaqGRPDGtfcqAwIYOeJfN9SmuG
	9m/OoPJ6zgWkqbJ6YwsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYukS-0000000D5UF-17jB;
	Thu, 03 Dec 2026 00:32:32 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYukO-0000000D5Tt-24dn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 00:32:30 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so17303638a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 16:32:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796257946; cv=none;
        d=google.com; s=arc-20260327;
        b=nBHl8I7NCIaWnDhLujEkRKnk0CgxVzs8tLE+KHjn8CGSiOYBnyfvIBlRYwbSZVnOyZ
         WuPBoWgc5O1iILFcaKryMgOGxCKOwU8MVgifd4ew226eyx6GbUsVrnEgNlByNXwSGbRm
         JAK6P950o50HcrrOXz1ZxFTxAnDUHaFl4lRIcXNFxOirENH+wOYQFqvQw+Hqo5o7yn/M
         OSaOgaht3i7/D1qFxSkhedrObjy+Bfd3Etg3FTocb6GbhClM2Bm23rzEZwp2aIeQXQ5j
         BOy77pZXgOboXpl0iL8l3M7AveLpRgwBDPQwujsDygj/c0MXjGZUTNl0VE6hVal3Hjdj
         pyCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        fh=HlGj6yl7S/Q4S2DjFWZSOctXkMITXwFc0ZILG1mdhdA=;
        b=oAKUGP9KBO7yG9dX7v9T/jF4cR8E0RZNGp4O0XV5tCTO0AZeSL+07MK7Ou+F3symb/
         m5tnYMujkhsqUctRH2f74SoCulFnFyhwl7enzazyLr24M4ARi6jBJvoln+HA8h/64jB2
         iI5ChnPKOoM00AvewVTnUQb4Ot9bhXN/gDgmYeSA8QDxhUCUKvbLyYEcp/LDPatUCmcL
         T70Iaiq1SFaG3Q/X7TMTylb1oSrMt+ULYOKMnE8t3ZQse7YUIwHIzIk7LC44hyEW7VHU
         WWYmjC2vwY3Jm4piL6Zi7Kn+aoXbyFHpUZJnDXLLPXv0UVrSIrH+jf+hCDNIlVtb9uUY
         qr6g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257946; x=1796862746; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        b=czrjD/XTkFgbvagyVjPJCBqrJKPmR2UOzVFfQ6UR9uejpG87QKggjUdYuDpwjxWPXl
         o0Fhq7TfHFX9l+2sbRxBoBGf6EBi2VaijOJG69nQpWRSPJUjia4vP6PNIws8I13DLvpw
         WyPOirGQ42LkdhtBKZT83eFnlH83qVtsBBOgY3Cj9gz+b1ipEdM5MVwmK1U8sWQf8ID8
         O8Whtw0vSAVSK4Kf3A+98A8WVUQr9KemwFujNkgYFO53IxFlmbHp4v9YOnd7t/e0V9+/
         Y4VNAe/szE30rpM3/yDrvF4WVTPkSN6UHHLHCzecm2W0rBkAR6XDnenkJs2oVy37nzxT
         VuNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257946; x=1796862746;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wchSI/MJkEsPkqHeGT9M9yPnXKQb+jLrhGyBB5TT8f0=;
        b=XZVt7ggGD1gLxa1/TVy2mB6UfFH88ywD8umvP+CBpwvdG9vwxu0OTa2Q6O/NkN1D9O
         xKR4hY8+T1iWmGWQ9qpI52rJ00wscnG9mUWZnx28Tmr/3A9VGE551Hg5+R4AsCWwcqPQ
         0EvN3DRevcH9PCmWrfkrhDOqG40LIvZOWfSvK12zkPvPFrukAsz2zL8+5Ol85r9vvxle
         jsESQNNwFOgof3+FD5E1bOg/uW4MoBD6b5FE/M2cFweMXrm0GhFbJjdYbwCeHo4svc05
         2G9BelNnN2kn7+FCjBL5Jir91/BfagizLIQ7PKOJkQKRqho2Kjmp6G72KDd5ufyHwokf
         xKdA==
X-Forwarded-Encrypted: i=1; AL+hErE06sElOEZDENS7xEsvXbU0LIgK/GcPd9u7IFwGgbiXSUJpcovoODdiP/8LOObuD22hXVIFTQXn/Ebxr0Ffyg89@lists.infradead.org
X-Gm-Message-State: APuU4Z/R5a+qP48dzqn+TWh2MeSgPnNIdYoouujP+Flq31thX35jbJcc
	B9JSRclp1RC6hmBiyHLcyKshHcXUwt47IECsFgjlPXiBx1j5cU0rWYypUTRWZV/sL3hWHZflwMf
	SjeokSahbRCttk0E47sTb3UXQicPmHIY=
X-Gm-Gg: AZFdTZc9SGocB5NhHD0FdBCJABBZqjO11ft/sitSUpnsSGa+GeswEMfkybTtbeKP2o0
	eIkzgZsjVNc8pHBPAryn3W0TAYUUCNU9309AlYQE0I0Cl40qLsN7IG3NYX/b5kKey3Lctcvjjiv
	o63w+GS2WBAzqGH9am0ORttp/KNraaOvqkErUEIdAheVZHtGYVbJVgAJbcyFg7Htaa03ygOZFVi
	Oh+PRLc+qDaVTowTrEWUIDrDcNER5KJMI3Wpd4a4ZfRKCw6E7k+Gxwe4/EMcBGRwz2VOm3cygN0
	XndZ2EtnYNAu05C/dVeTv3+sGIqUaYLu1v9uX28+t4NrgxvFOjHYsF7mm47XVOf2KsGwccMSiip
	PkgeFLrIh9pIiQIiZGxwxJDA+xj10w3ok0b3N/hbp2lZXlva18Toy1330xYLx4WfkRkhKxvI1qM
	7Fn9wMRZVdGgzcUUcDxDiMtqO0mKmlV6eO2qLP4PCPQpGY8iD3+FzdG6shfWzsNIK1EhrYflxh0
	hBx3UYU7OC6fVcv7fXABWLBX4yuovJlni+ynFxq5TINQE+y+w925xBExTfgcvTo2oYoit4=
X-Received: by 2002:a05:6402:234b:b0:6ba:6f67:b56a with SMTP id
 4fb4d7f45d1cf-6ba6f67b80cmr26444961a12.16.1796257946249; Wed, 02 Dec 2026
 16:32:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-2-rosenp@gmail.com>
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com> <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
 <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
In-Reply-To: <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
From: Rosen Penev <rosenp@gmail.com>
Date: Wed, 2 Dec 2026 16:32:15 -0800
X-Gm-Features: Aa3M54qgOer1lPZxXFNcDBxfB0gQCLZkRR-nFNA2OcfdKKWU5LSfGvolJ-Om6Vw
Message-ID: <CAKxU2N862AOv2m5HVMLP7bB+uTbN-D0r1W-vV=VZNsgbaU-0Ow@mail.gmail.com>
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_163228_613371_4B6898DB 
X-CRM114-Status: GOOD (  21.40  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 4:02=E2=80=AFPM Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
> On 12/2/26 15:45, Rosen Penev wrote:
> > On Wed, Dec 2, 2026 at 1:15=E2=80=AFAM Rafa=C5=82 Mi=C5=82ecki <zajec5@=
gmail.com> wrote:
> >>
> >> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
> >>> Add labels to clarify which port is what.
> >>>
> >>> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoi=
d
> >>> having to handle this in userspace.
> >>>
> >>> The port mapping is taken from OpenWrt.
> >>>
> >>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> >>> ---
> >>>    .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++=
++++
> >>>    1 file changed, 37 insertions(+)
> >>>
> >>> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/a=
rch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> index 708599f8c4be..574fc4f76e75 100644
> >>> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> >>> @@ -106,3 +106,40 @@ &gmac2 {
> >>>        nvmem-cells =3D <&et0macaddr 0>;
> >>>        nvmem-cell-names =3D "mac-address";
> >>>    };
> >>> +
> >>> +&srab {
> >>> +     status =3D "okay";
> >>> +
> >>> +     ports {
> >>> +             port@0 {
> >>> +                     label =3D "lan1";
> >>> +             };
> >>> +
> >>> +             port@1 {
> >>> +                     label =3D "lan2";
> >>> +             };
> >>> +
> >>> +             port@2 {
> >>> +                     label =3D "lan3";
> >>> +             };
> >>> +
> >>> +             port@3 {
> >>> +                     label =3D "lan4";
> >>> +             };
> >>> +
> >>> +             port@4 {
> >>> +                     label =3D "wan";
> >>> +
> >>> +                     nvmem-cells =3D <&et0macaddr 1>;
> >>> +                     nvmem-cell-names =3D "mac-address";
> >>> +             };
> >>> +
> >>> +             port@5 {
> >>> +                     status =3D "disabled";
> >>> +             };
> >>> +
> >>> +             port@7 {
> >>> +                     status =3D "disabled";
> >>> +             };
> >>
> >> I bet you did this to make Linux use port 8 (that's what we did for
> >> other devices). It's incorrect though as port 5 and 7 are most likely
> >> usable as well. You shouldn't disable those.
> >
> > Yes. using port 8 adds functionality. using the others in addition does=
 not.
> >
> > Multiple ports are currently unsupported by b53 AFAIK as there is a
> > difference in tagging.
> >
> > See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/=
patches-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-=
ports.patch
>
> The tagging format is you enable the flow accelerator, see this
> patch set:
> https://lore.kernel.org/all/20261201182227.3990791-1-florian.fainelli@bro=
adcom.com/
>
> And in fact, we will need to use port 5 for traffic that cannot be
> offloaded so we can keep them enabled, just not in use if we prefer.
Looked into this. bcm47094-asus-rt-ac88u.dts has

&gmac1 {
        status =3D "okay";

        nvmem-cells =3D <&et1macaddr 0>;
        nvmem-cell-names =3D "mac-address";
};

&gmac2 {
        nvmem-cells =3D <&et1macaddr 1>;
        nvmem-cell-names =3D "mac-address";
};

Should it be changed with the others such that

&gmac0 {
        nvmem-cells =3D <&et0macaddr 0>;
        nvmem-cell-names =3D "mac-address";
};

&gmac2 {
        nvmem-cells =3D <&et0macaddr 1>;
        nvmem-cell-names =3D "mac-address";
};

Or keep gmac0 at

nvmem-cells =3D <&et0macaddr 0>;
> --
> Florian

