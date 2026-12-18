Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC8DC606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=haqlpn6E;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Q8I8och9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=; b=haqlpn6EedGqlyn9lO7i+8Pi1/
	K4QAEIxv7Xm0usyVHMKfnClaGQDBNGuJss9B1msFchi7R4b86p642e9CaKvVi7e7lubhqTGVXsrsg
	KfL0I9sj16ob+jcF5lFkXEFeXNsFIebuhGImTI8yfT/+0HjoNaAfUagwLDlhvvMH44J8sL5v/hhmH
	Ln7LH+fEQigU51lWKS8fKywBoz+Ll3Qruq3wQkVUx8NmgY1xr9S4QfNK17w25BTUVyXdugvJggelv
	2zGunuOGxSjQK4UQmubzynXfVJBrzBnXPSfknd0xE2jManL2AMvjC+yOgil4DrdaTWKnhpBktxTuP
	dBngaZ4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefrO-00000003hck-3mek;
	Fri, 18 Dec 2026 21:51:30 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xefrB-00000003hYt-1I60
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 21:51:21 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c516a574bffso425185666b.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=XDNvrec2DwKifNfLPFIvbKsl+Dp9PVW6AbIG/MHUWs9lStCFb6Kpsp1dX9SHhJAWBx
         +94Y/wB1NV2wpzE63lhCZ7D0yy7713/YSrURrfLn/X9v121pzj2cwOxzhF1LMJX9r6ea
         s8ClMqN+NaB4v8p96yoNbO3kFQTHSrVpZe8mdJlpTKUmc9HTqTlV1jGih01Fk5OU0/W9
         xpKiEZwYYuwjPQCLnjkhzeUQhUBjtAqrFIasR3btG5FL6EOUxEP7U7E8E5bch7KWoP+y
         aU1mKEdMDZfnmue+2YrRMY6jptL60WD6O9RUgLAeiJVmiN5IRxQqDI2xEXGG2C0u7Ift
         tXpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=VzFizwIPilWAI9An1yecyfmsvdRbRFIUJQ8UDE6/vEQ=;
        b=FKFy08pUsK46wNhfwN2+F6EBpD+uHHJ3WRyhLLSlhgPXnqcSG7LzT7cpYlqysMfPpK
         HsBU3aU8aUqmFXYtz643eoWOeml9pXy/0gZHYcNvkW9kGJqKrc4zv/QJY2abfbYaM0YZ
         dKO1DRmpYuDXrMu0WP6cTSA/alnO7ISxd+A/8L/sCNjgnAb1TxQyRbzz5hf22LNlfKkI
         J+LAOueTtW9kA2h1A+UIlzOEgjBTV23xblX3AsZEoKHLC9DQkjW4bd2Myp4HNAXCHJ+p
         goq5yfqUWMpkH6OI7gk3IUYqzVSlEb4/g7FPh26M6XgS9i76EThD8tQ12AOwf9KX3CTe
         J+nQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=Q8I8och95knpwhLAjXgL2+WmqI5EUxUcsV2Bsxq2y9axcCLUZOiYVaF2p0+2YlRqvh
         OMQktYAb7iSfRleEmmMvHBKBO3clSHjmVLzvZc3VcGLfYpEjeoMLm/UM3qBsFDJgDkjD
         LeCYGCRRxVNLMNUoASaKOOzhfOYarRCEcJCqg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=e5tR7DE5+oZzCfo9CvI6bmctCd9ligOYlRrbPZ6rkUMzhYjyodPwiWakqvJjfK6Hj6
         kP2TbUUpV+r27267pmX7/ykvHN06+NMytpQE/E8wqGSYGwWAUSgG7DoyuV32tl5NLfGU
         ajrlqlywzM7nc8XlMl6ivNqLWn6P0EtOMru8PuJjpvbmCCENUlknmsD2zUKLPQbhFtA6
         8d5vHrP5tbSM5Q7Oz8oB5GM7LgUkAsoU4CnYkin4V0pUfMbi00VHaTWOboPsmXFJ2L9u
         b5YRPmtyZCM1Fozk/dLrgw0tX5aTjzlU1fZLXQQ2LHxSZB2bbdhTHuEiKuP5chlHMOLO
         ftNA==
X-Forwarded-Encrypted: i=1; AL+hErFvu00GoMsmbpd4YQ3R+jttpdNyJbehTA+2Vj+U1lXPLSndT4jUKQaQ0T3ByT51wAx7Y66n7afYShUkmbg3xboU@lists.infradead.org
X-Gm-Message-State: AB4q+uG4eSOV5pTJRxl1mm0uiMZ2ywIC7uhiIh09S28MfWXK2amHvzxV
	u2SbD6FfqtDHGKN+HHgCMUgAbUB8TomBL7trfum4SyVge4rP5Im/TNp0djmOGaj+P9wj66chZUK
	yoM2InZIjFaEdN/sxT/YbTv/0ZnyZbV0Mfh07jAIf
X-Gm-Gg: AZFdTZffBKpRmKB1Qnq4zLy1J4VDw5ZvYEWE4fVuOSA3GkhcfDshcBwJuAmujbF3tqD
	j5lAJc27wN7Xr00WKczB6Tn3TEdgk646xp5MQIbrNtBdu/uIVrJt3xDIksnwcmYaN4be99ocml8
	dM2bXsl450YrLw776++hRaaoi+x8QRb9xRG3eM4+VLgbEpNO09GISXe7V2Tb+W1h/kUJFBxlM3A
	eU1+38uTfvdFpfPn67ho2EDgB7V6imHjzP+4M7vbfDKWMQUztxtWUYMeLZiKs6otlc/RuAPy/s+
	mUJMmPhkIBbogedjRuEReU++dRJLdZjoExqusw/M8uSG0L+YuVHy6cUq4tHl5ujo6y9LgTxqNjL
	BlpZ9XK2yBtCrojn2s1UIKWs8mwzDwfwEifm8pym9fSSABj4n/mvduPp7HjxRbaVsFIM+V8LDaI
	RQiBRFU0Uk76UF2+GkR/KjOc9xKIS/7B/43gXo/g==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_135119_046795_5C1D8936 
X-CRM114-Status: GOOD (  15.50  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon

