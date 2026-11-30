Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39B4606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CMSpRUsH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvbzEX8G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=; b=CMSpRUsHhIFRZP
	fvptB6WTBJ3IpVV7WcyUQsxmMrIPPcA7HGYKBKLrhPp01WxP15N0P82TT4dH0ghU4SFRZlDFTPoVE
	a7kWYZiHCIX1HSIOE/aOJYy2hLDYnfy9VA9+1twlT0R3+bz4L12iwFv2API9wvonvQE0KhGZpxat5
	oAvO7qPAWmzeHPOIRLiNfexe4hd5yPOxnjg17D/a8+BWgaFBeYZ7gagXtQ/pdxgZpAjBe3kErouDz
	lrWNME5Hfvy9WWngBCENsqZGV0VeB8sW581Z5zUA9oKDUAwRg/ngSlj/UmjdGnchtokdnCulJHc+i
	4HAEuFglMjvuF7YJxXjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyqQ-00000004BVL-0Y0D;
	Mon, 30 Nov 2026 10:42:50 +0000
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyqN-00000004BUm-0k4q
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:42:48 +0000
Received: by mail-yx1-xb12d.google.com with SMTP id 956f58d0204a3-6798eb0d190so8116780d50.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 02:42:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035365; cv=none;
        d=google.com; s=arc-20260327;
        b=AfGgShV5DxjuTTS/fpFkpAB6LxQEQsaLuTrzzPfM0JhmgFZnUSAG0KyTGIio/Ck/TO
         eTo2nzWinhoK10WvPmv4XPGwRgrLvxsIpfL3YdNRNzSkay/zI3ah+7cpoS1FCVyL5f56
         63w2tOzvsPd+qnWTAo+evmVgYL+wiM8QTpy2ZxpV+19pOFPSM4jy20WytdK5RrPI956Y
         A3ZB2mmIKk1EBLK4MZ7cpVapwBz8ZBgVb7xO1KSWW00z4xDm01c8L0uPPYI+aywogRFr
         +9a45zuqNLiH3MeMFYB1HV4jlZEAdTrv2/91DxLBo6WIbUA8PXRuac1aPQTbnRYxTI7O
         cfXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        fh=+GpK2NrPiK44jk0Umr9ZzlAiLme3TK8Nx4Wj05o3Tuo=;
        b=DdG/IVkbcVG9jJdKOFt4DFL8VJ+Cze0AVaHHzGmjcDL9I/Dl66DmFlpg5VXQ7oxpZI
         WJ0HgiXVPD8Tj2hbNXyfh3USX543Nqj7fOJJUb6lR5f8IrlFrrgspWvUsYd3HkzfEcL+
         g+xWty0SbylHlUDVHmkYkYL2KNO/zeQxaza+XqnEo4F7e9pxkfXqOhjSQvmRWITcuzPJ
         OZ0/J9Ytu0Oymj7mYCJ763pEjhwWnRQhSKfJswASWcn40xzF7RTYmGbGCLxC3pgqFtQs
         MBzIITFFydCCpUqDSBALHIFvmKq53+hNINRu7Df/0GdV+13H0Tv1Z7f73ZwDTPMzEXJy
         oh5w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035365; x=1796640165; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=CvbzEX8GvgjDgbXarkp21b5Ky5X7pYm+DeyVCezHNQvFdUlUdYcTk4GZNO3QpwDCaN
         glOnZESJTFBTWD4lGkKm5TRTwtXv2giWsTjK7hOJqCtsHN5Fr53laYvG19X/nkfjOTbR
         LKFuFH6LjMmwESctJeGKptM2FJVts/2Pt0PUzf/Z3AcgvkDPrwrKIY4tzGzVrVIOjPF6
         vWsu51rvwybGgYVhOI/KMifAB+wVtnrbLPW8VBG/KEIDBPkkLGNBpEwCptbvqMRzDNbV
         ewJrepumSfa35BU7N6UC2oCC5426LcBA+kTAEZ2vn8xf07kuDKor11PHSyTNqzU7AQVZ
         /vuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035365; x=1796640165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=azB0lA+J2o3XgPEIF+RAf0G2k+vjAHdXsBEWv5rtbI2mDo3Z77hLn7hof45BTvyOVD
         zhlJ9pdT2b7hm3Pqc/jddnrfPP8r32T1bM0nxSpfX/pZErA1eUfspU6LTMdVfugbOd6N
         yLRMI/aTUFCmsarHzfdRR/zHDCyEViHP1L8EafC2TpE15Z4hF31ub1QIgqVWhzqLDPsE
         SD/BNkt1lQbAZJyPvkby6hNQnxY5mA5u+859yrqnh8h86C++L4yQ1dry5FfYQ4DaloXf
         EqgrrV6o/NT67pETpyA6rqPvUa1874RZYGcRq/ipBTF0OO+i5NCko/1E6+Zb6B1XuohI
         +2bw==
X-Forwarded-Encrypted: i=1; AL+hErFuY/o4hBgYQYaqKJMZgWngw/N9h0mEuSk4b2SZCcVPm6Un9NmM4FGc4YitAZ+unJSW0+YD76aXpxNZ0S3Ly5BX@lists.infradead.org
X-Gm-Message-State: APuU4Z8GNGwor3Lnadm/HzVCUv97wO3J8BHnLOaE9yuNgUJSFKuoaEPi
	Yb96MW/rxBh6Yv0O/qEMSCMlVzCd7m2Brlr+3isenb667wOKdQ7d5ACxFS5fnD3KTXkGe1147mt
	hMWs/VEuT06E3Bejy953tgBfxEemZQHA=
X-Gm-Gg: AZFdTZcGwYmwkXzA3ahN1gMg9lUPymK4phs2xEm/yWfY377RRbhZan7c15kHIjozl6T
	pjCvanSABnyB35sykftfCLpbl8LMYSQkI5XMYEr/UIZS0FGbXF1RM5nZP6etwHp9Grh1SLZoqWd
	pCijzHMELwQo5wIjppi0znmwI9cuiU+xU4yk8sOel90V8WCgMJa/e1tik1cW4Yx2Pfm6B6pAHNd
	oT3TqaWKOEUDwDMcnnUJUseI2R9+cWnzKXD3/F4nLftGh7yfCOb/1us7C1M2TPr64Nyi89EWHiJ
	4NXE4gP3CtYyOwNexGncIej43Ci1qtY8aR6Xf6EjXqu6DlnV1IYbRG0nP9hFWNh/5ViGAsEFcxp
	CMpK/9DQxGcPIXxf+8Nh4rT0NtoRmTP7tse6W2qyavIqdReu0lUZ8Dfp8cU27PuOK07U=
X-Received: by 2002:a05:690e:12ce:b0:67e:653b:313b with SMTP id
 956f58d0204a3-67e653b3aa5mr5196809d50.16.1796035365350; Mon, 30 Nov 2026
 02:42:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127095119.1342988-1-a.s.protopopov@gmail.com> <aw1J154jrrktf0P_@8bytes.org>
In-Reply-To: <aw1J154jrrktf0P_@8bytes.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 11:42:33 +0100
X-Gm-Features: Aa3M54ph218UE5HEbuzfAVTauun2UI5AcuuejqbGblwFHAuCJ4sESR9GiXGfyXc
Message-ID: <CAGn_ityq1+Aj4H=zZRUrD37dfiksA_L41eQSWJJ_jucc5JDzbw@mail.gmail.com>
Subject: Re: [PATCH] iommu/apple-dart: Properly check the error
To: Joerg Roedel <joro@8bytes.org>
Cc: Sven Peter <sven@kernel.org>, Will Deacon <will@kernel.org>, Janne Grunau <j@jannau.net>, 
	Neal Gompa <neal@gompa.dev>, Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_024247_244827_627E6B2D 
X-CRM114-Status: GOOD (  23.23  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:04=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wro=
te:
>
> On Fri, Nov 27, 2026 at 09:51:18AM +0000, Anton Protopopov wrote:
> > The apple_dart_device_group() function expects pci_device_group()
> > (or generic_device_group() for a non-PCI device) to return NULL on
> > failure. However, both of them return an error pointer instead of
> > NULL. The error pointer then is immediately dereferenced by the
> > iommu_group_get_iommudata() function.
> >
> > Check for an error pointer instead of NULL and return the error.
> >
> > Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is=
 freed")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Found accidentally, while working on BPF stuff.)
> >
> >  drivers/iommu/apple-dart.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
> > index d8302128b465..36ce5ac39b7b 100644
> > --- a/drivers/iommu/apple-dart.c
> > +++ b/drivers/iommu/apple-dart.c
> > @@ -981,8 +981,8 @@ static struct iommu_group *apple_dart_device_group(=
struct device *dev)
> >  #endif
> >               group =3D generic_device_group(dev);
> >
> > -     res =3D ERR_PTR(-ENOMEM);
> > -     if (!group)
> > +     res =3D group;
> > +     if (IS_ERR(group))
> >               goto out;
>
> Assigning `group` to `res` seems problematic, here is what AI found:
>
>         Return -ENOMEM when copying the DART group configuration fails =
=E2=80=94
>         /home/joro/src/iommu/linux/drivers/iommu/apple-dart.c:984-984 If =
kmemdup()
>         fails in apple_dart_device_group(), the error path drops the grou=
p reference
>         with iommu_group_put() but returns res, which now holds the group=
 pointer.
>         iommu_init_device() treats that pointer as success and stores it =
in
>         dev->iommu_group, so the probe can use a freed group. Preserve ER=
R_PTR(-ENOMEM)
>         on the copy-failure path while still propagating errors from the =
group
>         lookup.

Indeed, thanks, I will send a proper v2. Sorry for the extra noise.

>
> -Joerg

