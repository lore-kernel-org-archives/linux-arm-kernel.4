Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913CA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 14:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oiS0318m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m80/AxZ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=; b=oiS0318mkjwoT4
	vA1EGmnH2jhk0kpzBwjzy45lnm8UgUljdIeY9YBQeIVbbLUI2roo2UEhkBIm5fYNCJyt7pyT25qQI
	T4VQiheiG/1Epf6LWLp6fkm48lfe3EkKnKR+YInJKWHld9rz0huLlWJNczG3wcUD71+O9hw+82epZ
	Oq8F4+Tp/KmL+Z5c5aKefCmvbRYZg9LaJ40yeRE/HrXj6MixwHDvM+BKiyBOmNaWRw1XvDFsUV4P2
	S62+gg+mnB1On44HjOzbMx/9ySl1ehShd5cwok1DEWTMU0Wdti56t4SrQEQfgiMnEOlVkth5QKFGc
	SKfn+hZk9c14qwF/IALA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xck9N-000000053IB-3d2Q;
	Sun, 13 Dec 2026 14:02:05 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xck9K-000000053Gz-2bAF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 14:02:04 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55e785b41fso249544266b.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 06:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797170521; cv=none;
        d=google.com; s=arc-20260327;
        b=J9hCXmB19SCmSFdWL1bkqVB14rSWJw5IwDzoEAbM8WENHZken4F/Eagzp6DpoEE5gt
         DMxDshMnAZeb1r1EiCBSlKkhGJBg4htFy3HEjufFuNRMoc9WJS5uvKegPRWqk3/zlH5k
         RuN9FsB+JmP49tRJUE9QunYNO3lqKDc4s27IAoEJnDSixGIQb/aPQQmYN/XyVqH+GZhb
         N590HnICS1kMW88zwVKLyIiKoufNLNmWZWs0gouv7rkNo/LjyzBr9pjVxH2aoW2CGw7D
         2mg7wMUQp9UmoDubyNNGRpt3XxQq551DTBUSRmWEVsjrcKeaHQBWTO6ufAWZ0ClRKKIr
         J+MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        fh=W3xV7P9X/VbWvaTjUfWba1+ttN6mAz1qGmpWQnA8FFw=;
        b=V98L6YF3ViMVPoDyz31wW7PBj43jMsH7UZf3TOntDo8LXAbDvMlIyr606Ubpnve79X
         qvZnIyDej3KTO7+bIzACqbkXVtl1LM+YToGqSBlXrbmL04nER60HOtqPuliGEoLyAkRh
         jP7hhRLxNRHFx/9mppqWC4umltgVVuBwOgDJte4RiQ0AggLre3VBWCKB1XSxL0A2MeAn
         eg+MLE+DHTcHWJ/rriSGSwNBprB9iUfngnr76jQvEbCxnIMXT+erNoceMEBzvPwloZV+
         WIUtJ7DQxMEdQex0k8VwFtM0xTK03Dkde1dnImdgHlAISlI9hP1e+AuKH3fJAjB34zu7
         GtfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170521; x=1797775321; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=m80/AxZ6dKWyncI6KNQwpi7zD1eKboKARXgXJPefe6svM+xP1rGUC2x1Mh9TJwhEAK
         EZcV12MHD2DXVABnlb22pu7IJMtqQfPVnOtKJ8ubgtXaWyY/XNH4lgN31a4ReTpcKGEX
         s5kPRNzUY43b+hrpo67eFgltyaBFJQJauBG1FXnujmbKVAtzV7uoV8a2Vy3cFIBpQ7HB
         59ou1pfEvoYHKgQ0GXcqvbwLfujlzKIme9O4fAs87+PEiQnyHmXnDV9Cl0ewX1JnOkkx
         qqODTmrBS++wUzI8uRvhuOIICE+j8Eah3cNkvDjkCp87IZhVhduOJxQZWyVkXxfK2uDt
         IWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170521; x=1797775321;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFmgZfcSUOhxi7AnlubhOKuSXidFVQrv0KUguXZ2vVM=;
        b=1gw+UH1BUjDqzV8bPDjLzT98zZnq2F5qHRX5+dZrCuSWeWe6ouypwjjQxmae+5h0ik
         q9LbblnCy1Ve6//DLwAfznJswF7fWqX49oxZVG+VEAzjFUs4QIskRct2S0a8Fzrm2Hfs
         NArtVBsYxvjkNxC+iYDcpF+IoOiJVVXQ94SUfBo0wn4H5xs0HxdoHt19v882MsfD33d8
         n+pIVb0JJUkhueZvGym9phCQJeYgnKs2gmSILii4thgZK5D2Ju7oAjq6pzpTIannNA8r
         rAL4j6GKTL2f6T9EhHx1SJ1NHQWYZEKxH8nAGXwgN6lokdHJejeuxb7ZkF6QTezhDVwO
         91lQ==
X-Forwarded-Encrypted: i=1; AL+hErGphrZnyQk5ONTQU1DJkPhK2RDxTwq0cOQxq6Z8kZgxr/9TX3vmfRX7a6u2KJGpEGvDDmqvOp7lX8zDURNOFNXM@lists.infradead.org
X-Gm-Message-State: APuU4Z9e/B40PWelDl9H4nHYNtT29ZsjLGzj0gONpGKlko3oWKPoU4U9
	YIvSItfFFsreJehPT61ugxVGw4W19GWKpGKOaOnBFBgi4BfviJreFL0Ej4RDh4YmuTUYRv3rQIy
	x4LUHszfeHWD/em0wdm+PyyYi6Jgd1Bo=
X-Gm-Gg: AZFdTZerTR2C6cuBdCLzpJhYWgFGa2SXvkKpmpVJ/Exszazf21denR28zjBmM2IozC8
	zT6YKQynMHYCemumcHWaiBD+YdJUZBUBtA4Qm3j1jQUk77fJIz/PgYK13bMwq/9So0GiQahiHXG
	YPkyP9+kUTUnYU94lBE6j/+xTyMD9vN/WcZYOBuvbdJtfY6e/bjNXwE0EuWxDuD3p16VWrmUxuh
	JTqudLQOA6XtBy7m/w4GjdOoT5lrQ0cwhnVld9jD13jCnxai7a7ApjUUfOaV4LkQCsnP9iYPs+0
	OaPrmbr5md0EPHMvt2OwnnPoUOZwgBiyGtjoeDAK121NbDGIUs8lF1m2B047YaT4GKN5dOJCn0R
	gbtaSZNSj2b4MwGbMPqfhHXgirUzDxWEJwhrJSg5Hd4BqDjtSFIAbS+Znoxs6V7esxr68Mm9MJ4
	gUOUaaEzzfKV/+fyQ=
X-Received: by 2002:a17:907:96a7:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c55ed9e576cmr225699066b.16.1797170520389; Sun, 13 Dec 2026
 06:02:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213133433.19460-1-dracen1111@gmail.com> <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
In-Reply-To: <IaRGx4JbHFzzc-YZXGghiUhxxDQRcHKL-l3be51AZ8JQFEM59WAOoF0tmFKodGvYwPRxzd7kRlNPM-vybm8Lz_TdEdfI6HwFkbm1HQAJ9cg=@protonmail.com>
From: Dracen <dracen1111@gmail.com>
Date: Sun, 13 Dec 2026 22:01:47 +0800
X-Gm-Features: Aa3M54o22Ruaf6SP-HV8wEPCabKnTkdU48UqV5KB_mCF2FM1b5_yv7wZ9MhLMqA
Message-ID: <CABZ_COkLx73YuRe0hqfkbGxj4vGSA2VEZZ6C5HN-QRdV0+a+1g@mail.gmail.com>
Subject: Re: [PATCH] Input: mtk-pmic-keys - fix MT6358 TOP_RST_MISC bit definitions
To: Roman Vivchar <rva333@protonmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Mattijs Korpershoek <mkorpershoek@baylibre.com>, linux-input@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_060202_674546_2FD49C0D 
X-CRM114-Status: GOOD (  16.28  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Roman,

On Sun, Dec 13, 2026 at 9:39 PM, Roman Vivchar wrote:
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/

Good catch=E2=80=94sorry for the duplicate, I'll make sure to check lore.ke=
rnel.org
more carefully next time. Dropping this patch and I'll add my Tested-by on
the earlier thread instead.

Best regards,
Dracen


On Sun, Dec 13, 2026 at 9:39=E2=80=AFPM Roman Vivchar <rva333@protonmail.co=
m> wrote:
>
> Hi,
>
> On Sunday, December 13th, 2026 at 3:34 PM, Dracen W <dracen1111@gmail.com=
> wrote:
>
> > On MT6358, the long-press reset control bits in MT6358_TOP_RST_MISC (0x=
14c)
> > differ from MT6397:
> >   - RG_HOMEKEY_RST_EN is BIT(8)
> >   - RG_PWRKEY_RST_EN  is BIT(9)
> >   - RG_PWRKEY_RST_TD  is GENMASK(13, 12)
> >
> > mt6358_regs mistakenly reused the MT6397 bit definitions (BIT(5), BIT(6=
),
> > GENMASK(9, 8)). As a result, programming the default timeout (0) into
> > GENMASK(9, 8) inadvertently cleared the real RG_PWRKEY_RST_EN (BIT(9))
> > and RG_HOMEKEY_RST_EN (BIT(8)) bits on every boot, disabling hardware
> > long-press reset even when mediatek,long-press-mode was enabled.
> >
> > Define and use the proper MT6358 TOP_RST_MISC bitmasks in mt6358_regs.
> >
> > Fixes: 994673dc6657 ("Input: mtk-pmic-keys - add support for MT6358")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dracen W <dracen1111@gmail.com>
>
> The same patch already exists [1] (correct me if I'm wrong). Please
> make sure to check mailing list before sending patches.
>
> [1] https://lore.kernel.org/linux-input/20261126000706.15649-2-iasnezhkov=
@gmail.com/
>
> Best regards,
> Roman

