Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54245606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IkCBHuZa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lBavAGc/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=; b=IkCBHuZacVX5kb
	QSRCLptyXX5ahk801hPPgTD9PXKxJug/oG7Lrcf1XtHLXoFB/Tl/LxwjH/GYcN4WVcYVLvC0MtrPi
	JjaDSl3cmZO4a55FbZV66/teun/fq82/5YujA6xp1mSH0CMsxNGGEt1LTvCziymLmTKIXnOhTuaJj
	2cEpnZzCesP3NTYLbyX/GCYbDVMNcSBxmxI7wQ8Yvbky20NAkIQTz1D0N6Z91B9opWNOF/+kIt4Km
	i0r8yH8SAYem46uFW2MrEFryGCOp+bFqjKEVqacBknsJ7Hq1Iil5Y6wgFQ9hKWF9TcOKAF7TBN14N
	ys9Hua9YkEztg8Rir/MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHaG-00000006Igw-108d;
	Sun, 20 Dec 2026 14:08:20 +0000
Received: from mail-ot1-x32c.google.com ([2607:f8b0:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfHaD-00000006Ieg-3a8o
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:08:19 +0000
Received: by mail-ot1-x32c.google.com with SMTP id 46e09a7af769-866668b9765so63918a34.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:08:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775697; cv=none;
        d=google.com; s=arc-20260327;
        b=LOEeff7GVkgQ3N4GZgACcVsKWAMSKgF4BDO//C0HMhd8JLet7z0znOKH+aqkVM4uo2
         HLva8U8UBC3/kjOG+Cg1Sybqcgdv301M1tUhDZTletupUxYZxVyNJj8ralIG8NgrX45u
         bBE6wxKSLd8TWIymcS32nF3esvL0SAni6/b7JnfORc9j3egztCutiW73yvB3/aGmB6yY
         HOfl3pGlOI7Ls/elob6/GQWxGerYZC1XTyW0fD2JcBamRWNOqipZpfgsvZ7RPyVoEAm/
         ARNmfABcCBDC6cy1esOe4vZgNzm9plKfxIOfXYsX62j0YEaYYqAsFaIm8sZl2LwGXWjI
         Ovmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        fh=+0ObFt/rA2gd+s67zUt/VX308Mc53H+5i4KUqdegNgo=;
        b=enl9nhwKy2yXd0R3WOM6s6rZzvAqIfrX1qQGMy1LH4z0XFQBJK9ddz3BNcM7VtKTFY
         Az4qKC0eiehx/jFtQDuZrZ/HRDesGK+MTQwM7AgGVxQ/7YU4TD79QenAdKTvaFVsaC8H
         ia4RrXn8ODhZd8vE7p8q/w7z4hdDONKbf91aE+FXMvzDtaxWGwsvYG2G75VQMfgWPYdy
         KKp4WecHk04vUODJQDPU7sBJMYcFLDbpgE8cnhvjKQSf+Q2ewSKh51RnVjIlf/AJJu1H
         ja5ND8De7D8M+Kj0uLc6DJUMiU6xy1q4HbIoOnr60QQkTKsEtpL7T9R0mcvDQGiM6gkK
         xWGw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775697; x=1798380497; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        b=lBavAGc/MzcLcoBmRIhP3idXffKq15+8s9Bmmjpoa6ZUnk8BIrXwd5bX51KIXyvHJG
         nF7kwWipgfcgb2xV7XFo3kwPDdA8PbWguX/hidWnNrcn6JSI1o09H5a+PU7eX3O7zlSW
         V1h80SVZ2EHoaYfL3XanNUIsqLIt5czNzZudBZI+1ljQSQNeYf03MSqw3zmUdz2kadXw
         65xulgC0pMP9R4UNvpLvkY3Jcq4ZWMzb6PFRIsGaWFMCHwpeyYapr1pUXxmWtBRqPnbs
         m9paxKxCpuDnHiU3t5LADWQ6bS/CxQYASXmwFhL1P9/WM+507YWAy/JxswqYikcAwn4S
         NmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775697; x=1798380497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        b=eMPl1gMVJ6WAyMtSA5wZAgM8MgQn6uhwwcpmD3ukMV4Akp3uhPP5DIZENm2o/zLTJ9
         TEGiQZVbrtaq1V6Q8W+okiKtm921UtbHB3wRxOk+BxwvIYcP/yuSMRuqWgEN/r11Dt5H
         BLXLleNFQ2jlLzksqWRAGmDCOFSt3mB5xTgndw6nCPRn6kUQJpqy+hsFldiBYqQndCC3
         SZyz+RboYY3wfjRlzGcrv04kx1bKuLmjVDXlE65J7UZqAqaBUs6DjczZNoLQp3165hb3
         bP1Al9X1TA1IlJDUF/O5DSpFOx+n8gDjMFZ8PMC4+FzFxfJQn79e0C84mIPcNI08yZxE
         ed4A==
X-Forwarded-Encrypted: i=1; AL+hErH//gv2+7q70K1jlKHeQ5GHyCtKWvJRbfdL98DVLXAIRSMoY4pbOjyV4xCgf2ADrbRScJyGIzXC0G7N8KOgvDcv@lists.infradead.org
X-Gm-Message-State: AB4q+uEywpeamgyuEwpGcUOxXakyatWuPvGpGYVBTHztn0T3Bqg9Ma0B
	daoAcPa6qbrbmLRMkNMWio+gV6QV/wX1sW7CrERZ1vlqvCNTNObBjZiiRCdOkblQqoyLwvXp/4p
	Io2baX0Zac7RQSRZ9IjIJ3xlYUiLVQT0=
X-Gm-Gg: AZFdTZdAwNRMJYSMVF8cSFs/YBskq7mzCTrdYrxnsBIGCd01SFwoqbe6dSJ2OGMGyIL
	InLPO4gRKUcD3L28g4vu5CX81DtgDsDwJEpehlFkliAQhYkOGj1COa1oUa6zQzdHVClx0tjt/K2
	JNjaa+cktQI6zVvwjdLs3GVDd/aZTisPMkbuhkwe8viAbIGq9l4SRDp7bTkNZ/xHw4eAXxU8fxB
	1cow7LrjRsDj2CjG7yhXMIxZ2c/c0+fHMmNnAeES7+uem6eyahpxEwzOTi5rLu4IXBhyImX8FWE
	GZDqBIgKqjvUYPHGSl55X4xJCV6otPLvO7sUt8Aoaq84bnbnOlDwW5Uv2DRcWn0+HxuLGDr6AdF
	X+52seZDC/Bwbg2FbbPMMKKXWgbnXiGyYjSz+s543Ai9pe3S+q1bhvQZg6yc=
X-Received: by 2002:a05:6820:f012:b0:728:559:c802 with SMTP id
 006d021491bc7-72edecf6f52mr2546155eaf.29.1797775696628; Sun, 20 Dec 2026
 06:08:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com> <20261220125913.786e1369@jic23-hlaptop>
In-Reply-To: <20261220125913.786e1369@jic23-hlaptop>
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 16:08:04 +0200
X-Gm-Features: Aa3M54oMo0zw69nUWzv1rbafShFhg-1Bj5p4OZvdfSH8hGLf9Po2wAWFScmLQPw
Message-ID: <CANpqX3Z+PdFU-+FW4ibeU=4P91QuimP_G5jtk9_kP-a67g41Kw@mail.gmail.com>
Subject: Re: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard <mripard@kernel.org>, 
	linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_060817_916529_840A4F2A 
X-CRM114-Status: GOOD (  28.64  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 2:59=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 20 Dec 2026 14:21:19 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:
>
> > Replace the OF-specific of_property_read_bool() and of_property_read_u3=
2()
> > calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
> > firmware-agnostic device_property_read_bool() and
> > device_property_read_u32() equivalents, so that the driver does not
> > depend on device_node based property accessors.
>
> Is this just modernisation or is there an expectation that the driver wil=
l
> be used on platforms with different firmware types?

Just modernisation to drop the OF-specific helpers
 I don't have a non-DT platform for this driver.

>
> One trivial thing inline.
>
> >
> > Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
> > takes a device_node, report the actual property-read error along with
> > the property name instead of a hard-coded -EINVAL, and use the local
> > struct device pointer for the property accessors.
> >
> > The atmel,adc-use-res string property is converted separately.
> >
> > Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> > ---
> >  drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++--------=
--------
> >  1 file changed, 38 insertions(+), 20 deletions(-)
> >
> > diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> > index b6a665a1a29d..f69ec5653546 100644
> > --- a/drivers/iio/adc/at91_adc.c
> > +++ b/drivers/iio/adc/at91_adc.c
> > @@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_tim=
e, u32 adc_clk_khz)
> >       return ticks;
> >  }
> >
> > -static int at91_adc_probe_dt_ts(struct device_node *node,
> > -     struct at91_adc_state *st, struct device *dev)
> > +static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state=
 *st)
> >  {
> > +     const char *propname;
> >       int ret;
> >       u32 prop;
> >
> > -     ret =3D of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
> > +     propname =3D "atmel,adc-ts-wires";
> > +     ret =3D device_property_read_u32(dev, propname, &prop);
>
> Small thing that isn't worth a respin, but I'd not have bothered with
> propname for the times where the value set it is used only once like here=
.
> It neither saves on repetition nor makes the code more readable.
>
> >       if (ret) {
> >               dev_info(dev, "ADC Touch screen is disabled.\n");
> >               return 0;
> > @@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_nod=
e *node,
> >
> >       if (!st->caps->has_tsmr)
> >               return 0;
>

