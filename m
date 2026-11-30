Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC14A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 00:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wJMc2bq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=; b=1wJMc2bqzxcprk
	6gGQ/oi4fFpMhvD7WFySxTXDVTJG9JCKnb5mhrM6w+ETVq1Qhe7YqHz80BRJ8JrPMV5Iq0V59mWmy
	7J444jj7yMPNq/IICVGuSiG5Wv513u+F8wGCW6WomoZiINxCioj7HQ21F31piSXgjtJRVtiGSO85W
	MYDEikC0TswrQt6r4Pxu+PxG0VdAPLWZZlFgX6SDJrRAD2Ds91ATZiTcj+JG3BHY019gIijQaLbwc
	B9iLOhIq5k/V9kGFNGV7xUvBxLvNZtM5eKsrq+kzQwGeoidhc1uE5Bm/056h8w7XuxoUw3y19nQub
	BiPchMcuB/nVc2ziBsSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5J-00000002f1g-2MzS;
	Mon, 30 Nov 2026 00:17:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXp5I-00000002f1a-2W2c
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 00:17:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C801D609CE
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F16A1F00898
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997851;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jl8tbzdFyyjoqVHxWbXP6hGlaJkBip61xSjvGVZnQNrugk/B3heVYVKHxo/sxom2K
	 cmwKIqSQDBi8MNKw1izlpYBrKBZOZGWqxhRP/0I74k1uIj3mUQiRUcyVIJrv3KCo8m
	 qPmtp6UJw/UnE/htJiqDNeReakKXTqogpunad9xU2fhRzvSC6h+0SgtfaTroFzrfZe
	 wUANfUX+pUuRt/dCKv8cr5Vh96j6AXCM5QIc9GDd6yIVdRR9utlGXmu+ldOfSQ0RL2
	 +knzKxACxcgDR5qrlssb+77Dz+/nTKCYqlBe4wPTMfd15xv/h+YTfaYkhXAGD+FZgW
	 aprTFrD8aIn9A==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso97078411fa.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 16:17:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBa2ssmWlxVDnUDVsnCUFSu73fr4JRcVMYO0RFu/cwfAX0jN0EhdaPU0QC8bYCSjcvS7D/bZHVh6pLGMbrumdP@lists.infradead.org
X-Gm-Message-State: APuU4Z8NsRoWJSmiI0bdLvdXTQMVT716l5+4YPNIeVrLbysYuuX0oS5W
	BEt2VDZzgSQh2RUPuMX+OdyzwehJ9v3QBywiSuIRzxdPd+Gj2D8MxXQJQJ/NdYm1v8mSnoc4ZYe
	iDIOMySwZCDLzDgfJNHCPv+L84tRjqPM=
X-Received: by 2002:a05:6512:3c9d:b0:5c3:4a64:9864 with SMTP id
 2adb3069b0e04-5c34a649b6cmr1221479e87.8.1795997850293; Sun, 29 Nov 2026
 16:17:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:17:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
X-Gm-Features: Aa3M54qxcFNXIu09vtW8laKry6A9sxWDBvEBneedTVYeC43PWCD0afhUSELBQqw
Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>, Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yang,

thanks for your patch!

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> +       if (!np)
> +               return 0;

This is good.

>         snprintf(supply, sizeof(supply), "vcc-p%c", 'a' + bank);
> -       reg =3D regulator_get(pctl->dev, supply);
> -       if (IS_ERR(reg))
> +       /*
> +        * Use the OF-only lookup: regulator_get_optional() also falls ba=
ck to
> +        * a global regulator-name lookup and could bind a same-named
> +        * regulator that is not the supply of this bank.
> +        */

Is that a real problem or a theoretical one?

> +       reg =3D of_regulator_get_optional(pctl->dev, np, supply);
> +       if (IS_ERR(reg)) {
> +               if (PTR_ERR(reg) =3D=3D -ENODEV)
> +                       return 0;
> +
>                 return dev_err_probe(pctl->dev, PTR_ERR(reg),
>                                      "Couldn't get bank P%c regulator\n",
>                                      'A' + bank);
> +       }

I think Mark Brown want to look at this.

Yours,
Linus Walleij

