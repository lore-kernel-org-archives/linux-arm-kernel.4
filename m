Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE32606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QH/9eaSY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWyTtFF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OXARXSPbmamGyGVTc4BlkJ8m4HEuVT6Ef0G3rEya5mQ=; b=QH/9eaSYiT7LuF
	bhHFfbHQPeT9g0uIs/oLQ5pnnDMEMs2bi8VPgD5onFCMylexjoV8+4BNHCqBIqsRg2BQ3vg5HdMCS
	Gdh9W7Tbt8c7ou8GgBVsbkeoMEon8isvRHDJEaP8kfBBMbVq10bhhnh/8L4M9TSG3lBYnCuhFVk1f
	3xLxNWZ8UqhQwv3gbmVyAzuHZ0cl33R0ohBOiHsHzJ9YUeUmuP1zUefCrkZkw+NgcZkAgvyrV6B3f
	0hEMMqbQiTvoLsCGwLUuo5kRugDmwuMJyX6P9Oq+MCUFNn1jBl0MFMKlltUbCgsUXHGaZinnoQsi+
	sMLM6A7qBj6nQH3io8lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3VP-00000002lf9-3zEG;
	Sat, 02 Jan 2027 18:07:03 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3VP-00000002lf3-0UvK
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:07:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9081661141
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:07:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440E01F000EF
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913222;
	bh=OXARXSPbmamGyGVTc4BlkJ8m4HEuVT6Ef0G3rEya5mQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bWyTtFF9ufOXT0CuZiKDVOTUocp828RJawYub1OgovO9n2GIxwYRmw/EaD4iQX09L
	 CsE3Ll+DZHneJnHODhFdp9zOncRjdyROgRwtzomAvfy6oSxYpqJPBG62ZT37YcYUGW
	 meCDdcEkLYodb2VGRLkfkB/m6SczVeLzznkBsZPCPSCMXP5s2tRVvRndMOViEC14M2
	 4CXMTiMsrRz6JP3UO3d/92WVncVle/bYx+KDemvhTDp0VhLdlNeYaitKfm7kkteJWK
	 naAZXRnN2hWw8aYM2KLEYylSaG42fUqRgz+l1ZsUIkWu1zfS6hcS3B+wZu3Lx85lGR
	 Y7pQ7UFKPDF+Q==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5c022939aso6599742e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:07:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUCKtYQXx5PRjvjKfcwNzDcZ8VW4MyEqbyLaylEnFbdKAZXhnpzm6sj4/95pRExVzjpPkDhtJUvtw8n8mgoL1f@lists.infradead.org
X-Gm-Message-State: AB4q+uEc+O/n4GqCCwIKCVygJvqxEBy5IiJQFSrHTalAPDNgkR459w/y
	4roNuC4cKlXoBzXOP+x44oFrvvje/2375sTXUmY3iBfJL/uqCSZoF3rLItpYO16Dukmbmq/jSbl
	BFYMSTLF/Aax+FwW5LGEXiyl9zlH4RXs=
X-Received: by 2002:a05:6512:131e:b0:5c5:de31:4363 with SMTP id
 2adb3069b0e04-5c5de314c07mr5056355e87.21.1798913221025; Sat, 02 Jan 2027
 10:07:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-4-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-4-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:06:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkWf-k3injVyDVwp6zUkkbG4zAXXxuoyeo5igXnOL2Rfg@mail.gmail.com>
X-Gm-Features: Aa3M54rO9Sa_IIDJsAieTnZ1DWVca_MG9atMyQ1R3gRwO8mEzwOd-lcLDj0-_1I
Message-ID: <CAD++jLkWf-k3injVyDVwp6zUkkbG4zAXXxuoyeo5igXnOL2Rfg@mail.gmail.com>
Subject: Re: [PATCH v2 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 2, 2027 at 3:05=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> The BCM47622 uses the same zone control layout as the BCM6846.
>
> Move the domain table to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

