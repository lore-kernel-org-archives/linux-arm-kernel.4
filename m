Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E3C606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCVRBAbm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dp12ajuF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=muWhegFYhhTdz0kCS19l6AThA0uO5J66oW3AVvMRKoE=; b=BCVRBAbmD0NMYu
	7SW0hn5oIM3CJ96GNUxW88B+xglze7g6s6T60wiNog48eKUCVeJx74P8po0+N/kRuyXv95aTGyVro
	283EveAAIJYMOWRj6AdGPiGisL1V9dnkoV/85ckpon9eqaH4NH5KVWunzM8FlAGAbsuoRA4zWUTQC
	LgDH9klODAB3rSQ5GFymdX51XhK6FprhM3xxHsx8pXxuMB7gTQnerASzHwpNLBF6q4ouCnP/bXwid
	ldm6dcLKSanKHL/LxyiJyyXwMfaD2pf8Kpe8w9MUEdWYC4+iJ+8jDXvmVQB8uUWDg0W4ZToAM+XlZ
	TUrDKlSXTt1Ekzu53U7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Us-00000002la0-3Og9;
	Sat, 02 Jan 2027 18:06:30 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Ur-00000002lZm-44Tw
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:06:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2232B61141
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:06:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFA01F000D1
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913188;
	bh=muWhegFYhhTdz0kCS19l6AThA0uO5J66oW3AVvMRKoE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dp12ajuFOpC/tIY//N/cYJ/yNA0Iou5ufO0K0uZjSsanFZzJrMGlKMkdrCORTC+y0
	 Hg68laKS9X8bR3s55ESAfzK++CCpSRUWYbl9pyTIumdeogF7UgEzd9Zsrr0kdtmwmJ
	 E+bwrBRcqSKam13vbipRCM5PZfxWLS32V3xTlEIZzvSSCdBRsRNTCAQk6pSh30VhX8
	 m6RCDIvzJIQIiaARZ2henq7ywD3KbiF13dVny7/G5lORMmYymcUNf7+pzrFJoS3iz6
	 ACpPemt2YpLqsfK03+/NUM/UlRNctEA033eHrhw8hZU0cyN7MyjadZLbHUiwPvWuB8
	 C/Fo8KOpKoszQ==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c5a63083acso7351679e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:06:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWeQbFVqzptlNBohGhDzO/Ro9cu6SbQZPj+MEhAXuaDtaJ3tqghGx5CbjjgVCK9mMTVlz/D4lOhFaj34vsDQvQ@lists.infradead.org
X-Gm-Message-State: AB4q+uHDR44AijkXuS4Nrssq6eXArmEz0jnCqV93QpSQP4MiHkme+wV7
	iNCce77W6XBLe+WcYmAiBum/Vm/456Aj/7XlIShN003L4NS7z0PyH+2INXVBCg3KlkXW2ckE69f
	WiigXvqMl5mQerM6VvlmglVxR1wuWXiw=
X-Received: by 2002:a05:6512:10ca:b0:5c5:8575:6e45 with SMTP id
 2adb3069b0e04-5c5a3cfed20mr6978933e87.33.1798913187580; Sat, 02 Jan 2027
 10:06:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-3-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-3-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:06:13 +0100
X-Gmail-Original-Message-ID: <CAD++jLmZum93DXfq6yjQd0ezvYHo60bpwm3h420W1LgNPbL2iA@mail.gmail.com>
X-Gm-Features: Aa3M54rPMk86bDNEFGcCdbKonQRajKUhpI8X3OLqoa0Cz420cdmHEulG3RtSHXs
Message-ID: <CAD++jLmZum93DXfq6yjQd0ezvYHo60bpwm3h420W1LgNPbL2iA@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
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

> The BCM47622 has the same PMC3 keyhole interface to the Power Management
> Bus as the BCM6846.
>
> Move the cells to match data and add BCM47622 specific data.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

