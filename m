Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678DB606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vDaepamG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RD+TZLy5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OtNm3zegW1dAQQB3K/7oTLPO9rw9ZEIYQ4jzGngh1ak=; b=vDaepamGAapksF
	imCpdSupzdEXLOdVOsdL85J4m2TrpLucaKZBluk7AwrFjJNyv4P1BJb9vpcqx0mF/6Id5hrjxk9Cj
	ztjj4BHjFwsGt0QqIfrdCB381LcQRV6Lfz14J3TZcxI24/TNRRGtGOg+tuFPHZRYo0gJtWcCfduh2
	+vpRHSdZ1Y02m8L6qX9O5+s1KZztumo7RGY/SZr6bw3ca9yQ8UsvNmOdpSLV2z7GiqcwxfYIBVmhD
	M1L8PulGFFU58oAAvxXpvLFIfS4DHNeydJ2v898bAix6BX7xXnd8AGtMOuFvk8s9tIb9Wfj5n8v2z
	4eBaTlOVzJyBJVeQq/QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Zu-00000002m04-2liH;
	Sat, 02 Jan 2027 18:11:42 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Zs-00000002lzs-3HXW
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:11:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C26844020
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:11:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696E51F000E6
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913500;
	bh=OtNm3zegW1dAQQB3K/7oTLPO9rw9ZEIYQ4jzGngh1ak=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RD+TZLy5AoPF2g8FRLE+oN2+hEZV1Vb1mFUL9XwNqzUPnaUi5uBH+CMu5z/IEeSBC
	 ucvm1ouOjLEauCdESuyGLpVDNvYDRhjK+u85XggiHpmnDIP6PCRHlc2yqFyyXyXR5a
	 zq5+I826mjD0L1DtiJ0fCS1g19c45xTekVmUL3vnrQJj9ISisX4/DVV/1hYzWSutAj
	 6LZMFnLHJt44qIqGzi+fnyQ4gtDyIidXT6p17MJc0dOzZGyg74uqoZENRyHoGTU7Tt
	 QF5Lt5Mj7RbFrritcdiJWdqly+dCyil/p4HpIyvA3ARWrqBCEfwahhQ2W8qTHoFS3o
	 yDaaN99iNHeFA==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c37147b6so6737886e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:11:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7JMaZcxfnibk5JJ3ee0uj4v4V8HQkQgndHJdj+DQWY0mVCks13yLpc6m48IETh8NYNVS6A6SCu503j3CVhke6@lists.infradead.org
X-Gm-Message-State: AB4q+uFpuvxLmEa4fMw24rvkthSEOewlpk7cFTJSFt6wc8b1YPNPPoxI
	GBSHwGBURCtwdj5Kcg/AMHA7PCgql2slJ3DdEpYXZrj3Dxl8tG+yiB/WBgfrnphhxYbFiwMbrG4
	SIve54Jq+vnmoLR5nH0m1fL6NwP6EgLI=
X-Received: by 2002:a05:6512:3056:b0:5c5:80b8:cf24 with SMTP id
 2adb3069b0e04-5c5a3d2f9cdmr6730077e87.44.1798913499176; Sat, 02 Jan 2027
 10:11:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-7-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-7-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:11:27 +0100
X-Gmail-Original-Message-ID: <CAD++jLnhRcXQO6AnkgU3WLCSX4ZbVYYTH-BCGx09NEDFuyoz2w@mail.gmail.com>
X-Gm-Features: Aa3M54ojGDNU_Rax4_uSlAE7y3ayWqhmMH4VlIa1jvu8ApGCxw-XkqerMT13opU
Message-ID: <CAD++jLnhRcXQO6AnkgU3WLCSX4ZbVYYTH-BCGx09NEDFuyoz2w@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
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

On Sat, Jan 2, 2027 at 3:06=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> Move the bus and device numbers to match data and
> add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

