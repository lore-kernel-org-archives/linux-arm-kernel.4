Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87AA606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 01:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fnnDmEhW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxrHSi/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=; b=fnnDmEhWlCSoXk
	yEHEeZG9hwof1JI8C8FWAsD6tZBlNSG86oGumroQQ7Jd8/PiKcwOC19Y4sJPfPWw9Ax+iMoOlKOi6
	/H56NwEJWBqQ+UpIHFwxUPu5k5nQDtLBryKTA3xOZXTn2UX4aadKLu+qSOTzRPSOBc7j4lfdfpJ8f
	lfUEhd8eZjqsZql3idiFM+Zhh+Md2F8hc2elEIkPfxa7tgVcjuZKb9YIBa2ottc2z2wJBIfHVCUtb
	eEJgLsI/+4qUroM/q1kRrDEQtAXnbRGZS4nAS2d9ma7VoPGr+xBMYESrqY1pMa9jKjofRwujplzDr
	xWnK+1JX3pvN2TrzewQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej3v-00000003s3e-4AbS;
	Sat, 19 Dec 2026 01:16:40 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xej3q-00000003s2f-2Ndw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 01:16:38 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-680b4095e4bso2280291d50.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 17:16:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642992; cv=none;
        d=google.com; s=arc-20260327;
        b=giM+Gtqc7RxHl719D9RrpwRncB98Oivf901TOD6BkhKrRg+YyvJ6nudZzWytmDmtcD
         wH2DW/bL55kYDYTJ8WL8rrZBJjtUE5miMjH58inlyO438lXr22UE9p93wQaGS8pQIJYm
         hC06Un0X0Vfm7jd54TF1MyQbOEcgeWYxPHWWAnUF4bjKipHcG8cy3lCMDCnZfUIQGwHV
         NPNkG5O3YAXZ3v1+n4S8lDZdiajPTrj4W8XED5KEFEppZeuDGvp8ZTOkCWun74CZw4zV
         xElfpGcbSynWJUyE8jLE2xNO1s3eyFyALZ0U4lTW5wOfadESWJRQThNmdOqvKLQ8vpgU
         hmBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        fh=/Lp24HCVqlDdIUnd15LxJcC/4SbMyLVCjviiSf3Lxbc=;
        b=LC2rffT5TZao0EHUIEHVAinra2EH8YSJKi24iiszd+7XuL4oGTCZUNA3tz8smGQpEv
         y6IlGenGYyZbStZTZtXPgRx8RjWc3Oc1GK9IzpCG7s65gWHI8/Y9FL9DZqhvsWUz2NW0
         TwC8F65j+7FfefgEQNbX0jVl92F33PtiWWx7/KbgZwt8GBd1z8WlQkCzax4alIkWVRxw
         q1EzP/eGf3OFkTyQBILMgDhG3EUPn6E6cXZoEjIsQPQbi41bMUSS0llnhWXEYZe5W3e4
         dr0Lh/rQg+KZuylxTvwcDqP/oNS6d0pg1eBO5tRbJvdKoED2KT3FeaNx1bAR6XYYkhNa
         nz2w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642992; x=1798247792; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=bxrHSi/fQtyKJGtfSfMbXmW0O39/dX889hCz+Mb3dQmxJD05cBv2l/IRKCmcbm31OQ
         DxZNwbLm80CwerT0dl0dQaiwLR5gGGZ3NnmXSkIuD4KI3zjtuZr3HPNTpjwfCgyXOSvS
         A/XSXEXjr9AW1/bttdWltgASbajDOI3MITN0ecXmUDgLpKqryE3He6zbxSqZdowbBMw2
         PDYXEbY0pCeCB86tMnp/C4wW3fF21NE9jWVyv07NOu+0ZAxx+cTT3usPo+stycAP930I
         akSyJ9gwjpJxkmPiGMkV7K36HcSN8gPbH0Zb6ij0XfuyH+bw8jbbn18k5fvUGnrky6UF
         s5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642992; x=1798247792;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=10d6b/BfDCusuC4PtlkdU+3idXtAyC1pmzdz5ArH4EU=;
        b=O8y37bP17jaw1ooJ0jhvUGrt68gXBwPD8hr7LG+WC3863cECrKjSda2esUjOzJXtVJ
         eN4b/vm/hsNWfO0j9lX0l2ENbOPeFmSkxQNFcwc1/EuF8Sg5VvjrDZTZoVpuT4EPQ65P
         KHdmdvL/U0Cg5pmqbQVkYa1FMSKsupmCjEyAYuR/33N/2b6AU/WdANB0NnJMV6WmDB92
         2LKJynpUOJ8EHN7LD975/rEfjcrl5xBv9B9oe0dSHQC5mB0kSNhzkMfpQCBROizV33bR
         /98xMy/tgoFPRAANusk8Sj+BR3M9TH9RcICCkQ1CXlct4z7aTG7WB8xvRCuBhGjpAmsn
         45Hw==
X-Forwarded-Encrypted: i=1; AL+hErFBTGkFhID/UKBonyrMePfHUweLFki5DWu8pw4a336EwB+cvfoIOEO8ynRDszArXp8S+xNVswbXmunb4QfnDm39@lists.infradead.org
X-Gm-Message-State: AB4q+uE7qxH4GhfRFycdfKYxskzQE/fLwuMWdegAwuQ61/GI0ZTT3jx5
	+YrWPtVhRChPzEhxM0btIxhi9Ef1lwp7pDX93l+5bvX3WV6jdtAVUL5MWbD85xD45R/Y224oGDI
	v2kOoHRC5KiG/U1eckSNtxGjlVoxS1yM=
X-Gm-Gg: AZFdTZe0hfdnNWQqAeN4e3GFqguKHf3+gGrizUrimuDkP7mXhiXCAJzXa8VLctqi9xR
	OUp+pXsivjQL84YXZ96K1unIz17iU0CiBmnjQJSejrZBh8aBcLIN+KNk9hptdGXIhHAXKWFDil3
	RKWM2U3uS71W8pJ9SnBm66llqzd00WwE6dqDec0bf3OjwkIcA1u+b7j+8cfjrPOybBHgpddvjKa
	Pa+rSJ5/aOYGQZuY7RGNL+QxA/hatmKramC9x/NM0OPT1DYpuhS1lY9mib6YTNptlECqyBd9Sa/
	H48AlzCJ34GYOGy6xW4EBPsYcBQsHP3PH9U+G4eDfpy9j24WmKOE4mKzwnmHaqn9h2DJQUMSkf/
	W1no1T7iXqwJ1uSewNY3G2ArlrWPGWQDYrGkJVmNXkhxAdQjMAkM+eFOMk40votBN3Wsp8JCvFS
	S5Ijig3T7/1DokZnmTjxrzBzSA5vc1x5xxFKgahL9J3KpMwLU=
X-Received: by 2002:a53:be50:0:b0:67c:1557:7b48 with SMTP id
 956f58d0204a3-681d9e38b40mr31648d50.64.1797642992345; Fri, 18 Dec 2026
 17:16:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-aries-mfg-nvmem-v1-1-9d0f6072312f@yahoo.com> <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
In-Reply-To: <xXEs2_9tQVCNntLLbwd9Og@collabora.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Fri, 18 Dec 2026 17:16:20 -0800
X-Gm-Features: Aa3M54puTUK06JHQYZI8A2O1sXpWeXVClxGwZUn8BsV45XuCL5439iwSTuXzrts
Message-ID: <CAPaKu7T_s_pwgkMfbcs-r7xM4BEmR2MPqC+iZD40nwywX=QXuA@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: mediatek: mtk-mfg: Fix the size of the nvmem device
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, venkat.yadlapati@yahoo.com, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_171634_629901_FAB51C82 
X-CRM114-Status: GOOD (  28.78  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 4:31=E2=80=AFAM Nicolas Frattaroli
<nicolas.frattaroli@collabora.com> wrote:
>
> On Sunday, 13 December 2026 09:32:48 Central European Standard Time Venka=
t Yadlapati via B4 Relay wrote:
> > From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> > The nvmem device is registered with a size of 4 bytes, but its only cel=
l,
> > the shader present mask, is at offset 0xd8 of the shared memory. The
> > nvmem core then refuses to read the cell with -ERANGE.
>
> I don't see how this worked for me but wouldn't work for you, so
> I'm pretty sure the difference here is that your DT is doing
> something differently.
>
> Plus, I don't see how you can get -ERANGE from a read from the
> nvmem cell. nvmem_reg_read and its children don't have it,
> and I don't see it in its parents either, e.g. nvmem_device_read.
>
> So please elaborate what's going on here, because currently this
> looks like a sensible-sounding but incorrect change.
I am seeing the same issue on v7.4-rc7. I think this is caused by

commit ae35ac13e1a527e9daae791598cbb1c11e0026f9
Author: Sanman Pradhan <psanman@juniper.net>
Date:   Tue Dec 1 23:26:56 2026 +0000

    nvmem: core: reject reads and writes beyond the device size


>
> >
> > Make the nvmem device cover the shared memory, as its read callback
> > already expects.
> >
> > Fixes: aeb6d7c676f9 ("pmdomain: mediatek: mtk-mfg: Expose shader_presen=
t as nvmem cell")
> > Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> > ---
> > The shader-present nvmem cell is at offset 0xd8 of a 4 byte nvmem devic=
e,
> > so panthor's read of it fails with -ERANGE.
> >
> > Found while adding the MT6983 (Dimensity 9000) GPU of the OnePlus Pad.
> >
> > I used an LLM-based coding assistant to help write and split this patch=
.
> > I reviewed every change and tested it on the OnePlus Pad.
> > ---
> >  drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmd=
omain/mediatek/mtk-mfg-pmdomain.c
> > index a52e71b3912a..e6e4be81016c 100644
> > --- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > +++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
> > @@ -888,7 +888,7 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_m=
fg *mfg)
> >       config.dev =3D dev;
> >       config.read_only =3D true;
> >       config.priv =3D mfg;
> > -     config.size =3D 4;
> > +     config.size =3D mfg->shared_mem_size;
> >       config.word_size =3D 4;
> >
> >       nvdev =3D devm_nvmem_register(dev, &config);
> >
> > ---
> > base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> > change-id: 20261213-aries-mfg-nvmem-b155050b80d4
> >
> > Best regards,
> > --
> > Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> >
> >
> >
>
>
>
>
>

