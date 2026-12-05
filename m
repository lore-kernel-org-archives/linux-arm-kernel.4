Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91387606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 22:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QwInCLXr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IR+Lfo29
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+zFYt6hHq3vhi5cr8Q2AZ5jTepdC3+T4gJl0p2aGm84=; b=QwInCLXrcU8qGX
	P2+2fjd8DSiQVXDlKKHPNglK91e+IR9UelJiMKgfHgMrRO4SQ8l6SppUNB61ZJrY2xNlBDg2YHieR
	8H7CSXDyPQcZQfkyTRS+JfuO5UJlyJ9YZNXo6iqesraQ3Lzqkz4sYxmCXfgnJHozOvlc/Usgipe5v
	84lDMe9DcWLnQc8qKx12AlUYaQPRU8dCQKNdsqt4Coc5gflL9Hj9zrFFWdWtSi07t9i8gRXGzEh/F
	CshWCWAwbDH5BzcDSW2ShhRGjwt5FTaM9lJ6R5GeXICRDL9fIumwm0NKS+PVioxupTNJIffICnEyP
	JfCVAlpgsqvQ5o7D+erg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxvr-00000002vwJ-34lo;
	Sat, 05 Dec 2026 22:08:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxvp-00000002vw9-3g65
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 22:08:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 72BDE4546D
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:08:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551FA1F00A14
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 22:08:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508517;
	bh=+zFYt6hHq3vhi5cr8Q2AZ5jTepdC3+T4gJl0p2aGm84=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IR+Lfo29+Ef7GDCKdhXW0pGJANCpWFwg1d5L6bjTJpraUrcn6i9xW5328U9XpnWCS
	 zvmLTeWQJ39p9ZnNsC53b0xPkXNx8etkoVnT3AVn8iC+cZFxHBZ988PNqtmTyrqlkO
	 ic6Upo4/6S+3B1ODj6mw5Q1RDQqK0UNgtAVU2P5zTJnrBEOORcM7iHhKUVam3DodKn
	 2Cy+QwNbme/TSfxNmhuNl9oSAFCMjy84iXx7ZYhmsmXbdhRhIC2hr+aBemZVH/07uP
	 iFOTei12SKm6ERg1s8odZZZcWd8KKK4i4j2Ec7Meti7uUArRrdVdkl8PU3H2EG3hda
	 Q4SIXNbzU8hdQ==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso2193800e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 14:08:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHfUpOXe9SKntuwsoOjt2TdGn1MOhFt8DAdwFwvjXW45HxJEXnwnDC5cK58O2jjzL9utytVi3449iRKAugQwMWj@lists.infradead.org
X-Gm-Message-State: AB4q+uHYeCmK+neu+cnwv0DGe0M1US8GoDGoC6z/2a1xIeh+TzY6YvJ0
	Hh1kwRQCRal35XZRWK4YlWPlJdQ5gBzjcDzFCA8pPtg3h9GCw6NXpiIpnb4x3FRpMd+9JtI0s4U
	CemdTRp/Vfta+bAt6kI7q07zKFY910ko=
X-Received: by 2002:a05:6512:2309:b0:5c1:c234:4eba with SMTP id
 2adb3069b0e04-5c38616be96mr1223494e87.4.1796508516130; Sat, 05 Dec 2026
 14:08:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-a733-pinctrl-v4@gmail.com>
In-Reply-To: <20261125-a733-pinctrl-v4@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:08:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLmETcjqf7aofYUdvhGFaYQenQp-q5Nev5OawCYL2fjGLQ@mail.gmail.com>
X-Gm-Features: Aa3M54r24WGJM7lE4IXAx0xjTW1yNhz-XBRQOnyraMUtCpoKpVxfThae-LKBuDA
Message-ID: <CAD++jLmETcjqf7aofYUdvhGFaYQenQp-q5Nev5OawCYL2fjGLQ@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: use automatic voltage detection on A733
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Andre Przywara <andre.przywara@arm.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>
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

On Thu, Nov 26, 2026 at 9:33=E2=80=AFPM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:

> A733 uses two-bit voltage-mode fields, but the handlers selected when
> v7.4-rc1 added A733 support program them as one-bit fields. The R-PIO
> handler also writes an A523 control register absent on A733.
>
> Add BIAS_VOLTAGE_PIO_POW_AUTO to select auto (01) in every field of
> POW_MOD_SEL at controller init and skip per-pin voltage setup. Use it
> for both A733 controllers: the A733 User Manual v1.00 documents 01 as
> auto in sections 18.14.6.1 and 18.14.7.20. Give A733-R a separate
> descriptor so A523-R keeps its existing voltage handling.
>
> On Orange Pi 4 Pro, the one-bit handler leaves bank H in 1.8 V mode
> while supplied at 3.3 V, breaking RGMII Gigabit TX. Alastair D'Silva
> reported that selecting auto mode restores TX.
>
> Fixes: 0535bfbfa97b ("pinctrl: sunxi: add support for the Allwinner A733"=
)
> Fixes: 31d68e10381c ("pinctrl: sunxi: a523-r: add a733-r compatible strin=
g")
> Link: https://lore.kernel.org/r/20261107000135.6b684277@ryzen.lan
> Reported-by: Alastair D'Silva <alastair@d-silva.org>
> Closes: https://lore.kernel.org/r/20261125115703.3724690-1-alastair@d-sil=
va.org
> Suggested-by: Andre Przywara <andre.przywara@arm.com>
> Suggested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com> # Radxa =
Cubie A7Z
> Tested-by: Norman Herms <dockseed@proton.me> # Radxa Cubie A7S (A733)
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>

Patch applied for fixes!

Yours,
Linus Walleij

