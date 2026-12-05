Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF3C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 23:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HTMU2qfw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQUpPJ6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wsg772TVbUtzT6d7zvYssPrekTQIHgPQ8n7DkVlntCs=; b=HTMU2qfwQudYXc
	DyCp0Nv6bgAas06QdczTSnWrBG86182UXb2yYF+nqyKVh34UeGotKqpGc6RXJ0PUGS/CaAz0DstXi
	M4gbgERWf8+dIE8Px3SXi73ZqqmpSjwHTocd3p+R4YhZbtgKsLWaUCpjsH2XsagFU8lU7bCv/LWlk
	hKtx2LmsSnBzVukaASFYwTtkmmbWyflB2wjb62TTlFuqr6ERWThBjLWG5ZvTZwTrMu72Fvp57Bpze
	XsKsPE92Xn5b7tbLqiwnnUAHY4b0R7Tpvysm/88DgEA0VneH7K/QFjtBjAtT1osKkUczYIe/vG9tm
	SRAQcZc2JF4+9bLATljg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzby-000000031bN-1gYl;
	Sat, 05 Dec 2026 23:56:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZzbw-000000031b4-4A9m
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 23:56:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 84F5D45090
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 23:56:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AA61F00A1B
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 23:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514970;
	bh=wsg772TVbUtzT6d7zvYssPrekTQIHgPQ8n7DkVlntCs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdQUpPJ61UqaDUqkC6fjFPfmwdfrcDeAnfJpp1Qv2r7qdrn1eUNrkMoz4maUTOkDZ
	 Oh9+xilTn/rXl9umnBIoejSXe5ocxD1y3SnXYD8SXFQa5Y/yB4dRtB2Iorjrj1ycr8
	 crJ/izx36E6pT0MYQe4t63tpLhkB4ofCFZ/wtwP6vaVyjf9oTBUmz+8SbV8OjSIpIA
	 aXpQD19DBjSsJKtK6Y4XlC4e2Jy4wGCVLmHnpyaV8eZOviNQyvYsbu2L5zmt6kdQta
	 DgKMBPpNo0WcHYrd8btDLLlPgEN0Q9H8knVE9CkuWBzkOnUXfaIQNqh9NyYxrXQrnD
	 iNHGP5di6t8vA==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b00573377eso12042141fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 15:56:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEi9TcwNdi6oabIfUIEzpJTKvBDXY47Lkdx8EDHs7WX2PRWwctnrv8/14+M7s4ED7db9IbOJF3ZR8zX7W0WjIoA@lists.infradead.org
X-Gm-Message-State: AB4q+uFwJ3dTRACt11mSbgyHkYHRCxmFDQm1PcETeWyJ4MSY6ln86i8s
	p6+B0rsmoZUEaaNNmIAdnMzply4xc79oxenAg6/jtfzGXqp4DKlbDUQP7iLnc1P1HYgNP6JlbXe
	3Y2xUbdQcpMWmyi4KJFH/3y9RbXVX/0Q=
X-Received: by 2002:a05:6512:3994:b0:5c1:ac34:5c26 with SMTP id
 2adb3069b0e04-5c3861ca3b8mr1322706e87.59.1796514969090; Sat, 05 Dec 2026
 15:56:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com> <20261204131619.5059-6-atharvatiwarilinuxdev@gmail.com>
In-Reply-To: <20261204131619.5059-6-atharvatiwarilinuxdev@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 00:55:57 +0100
X-Gmail-Original-Message-ID: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
X-Gm-Features: Aa3M54qWmivBgNExZjF3NDLo0fjC9JANZaNwsUTX2iRYdaxzhlpEB3EG5XM2TYk
Message-ID: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>, 
	Antoniu Miclaus <antoniu.miclaus@analog.com>, Nuno Sa <nuno.sa@analog.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Neal Gompa <neal@gompa.dev>, Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, linux-gpio@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Atharva,

thanks for your patch!

On Fri, Dec 4, 2026 at 2:20=E2=80=AFPM Atharva Tiwari
<atharvatiwarilinuxdev@gmail.com> wrote:

> Add a driver for the Sudden Motion Sensor accelerometer,
> exposed through IIO. It reports the three axes and also
> drop, orientation and shock events.
>
> This replaces the motion sensor support in applesmc.
>
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

(...)
> +static int macsmc_accel_event(struct notifier_block *nb, unsigned long e=
vent, void *data)
> +{
> +       struct macsmc_accel *drv =3D container_of(nb, struct macsmc_accel=
, nb);
> +       u64 code;
> +
> +       switch (event) {
> +       case SMC_INT_SMS_DROP:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_AND_Y=
_AND_Z,
> +                                         IIO_EV_TYPE_THRESH, IIO_EV_DIR_=
FALLING);
> +               break;
> +       case SMC_INT_SMS_ORIENTATION:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_=
OR_Z,
> +                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_=
NONE);
> +               break;
> +       case SMC_INT_SMS_SHOCK:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_=
OR_Z,
> +                                         IIO_EV_TYPE_THRESH, IIO_EV_DIR_=
RISING);
> +               break;
> +       default:
> +               return NOTIFY_DONE;
> +       }

I see there is a precedent for free-fall and shock detection being reported
like this in the ADXL372 driver.

Still I'm a bit confused: is it *crystal clear* to a userspace consumer wha=
t is
going on here?

Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
IIO_MOD_X_OR_Y_OR_Z?

(Really a Jonathan question but I wanna raise it, perhaps existing
drivers like ADXL372 would need to be changed because two wrongs
don't make one right.)

The orientation thingy I don't fully understand, we usually deduce orientat=
ion
from gravity and a mount matrix translating it such that you can see what
way is "down".

Yours,
Linus Walleij

