Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D04B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PrDKZNzm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkMZQJAe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=; b=PrDKZNzmh1POoM
	AFH+ZH2dEZsAqKjvkUNPiYJfWjysb2HO9xbmmlpm++rqS9oxhWk2unpvwnt21Ej4fjDNqBxUxNClo
	n4oB/IkdkDfCX2p8Xq1utDQYmW23Tmno6u/3JEDJh0oLMTwGP61YFIP20TtFunTlPeKK6JsBmr0kA
	8QCqWza3zVxXHT7MSGzwhAS9Qp+DqLJ/CigWuv/FksULYVRaCMKaL6Mo3gKmSU9xAHTML/nvmPFJu
	TFe4BP5v7wxpaYGA68m9PYb1W8REkGamjuyuQtEjXnE5pjnaKBYWwWA91ORgSsJFkq1aSAsNgy9JD
	wvrQAD32gkzzOC467FbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0JO-00000000lSJ-1032;
	Fri, 11 Dec 2026 13:05:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0JN-00000000lSC-0mi0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:05:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4EA044468
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 882521F00A15
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 13:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994320;
	bh=oxMo/sNyQk5n67WIQxEsemyRKo9eXqp3RUI97mChb4M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PkMZQJAeDCTKOqN/lHFKZPAsTcRkkPIJeaF8OSxyPmuQNUbzrY0gAHdTwGoXitUKT
	 N8gPWfcFeEsNAw+AbgARQIkxT4i5Ovlr+rBHxk5Fn9Lj6nCSKL5oXhFp1KExZSEazD
	 qKq9Rrg5+HNe4oVXkFFuXKd7iYOK6aAEEc2m06Q9y7OcAcQFbkdI4qEVxpiqu1BGQJ
	 g4vry7duuXWcMmOQdIa3ZImF8P+B+f13d7ZLF3TvJWbnZorPanUtgjA8zWRgab4U5c
	 rbYEc2TGlqIV1Yjw4yeONw5izm5EATqb7wGIvR99OVODlvbRSwV/DysaZKl/m2BYaK
	 KT1Z3yoBqJ/pw==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso9715561fa.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:05:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFpNgyHFhPvs/G6Px1DcA6qjv1lKq+YvUAnnbwiHIzHKS1vp9L8ldizBEZrIKqkugYups/ZxV5Rg7LBUTCnbVTq@lists.infradead.org
X-Gm-Message-State: AB4q+uEuAqp9SEN8X0nzm72uCxW7k2BelCJid2HVSrQs0jRD1Aj8qBbC
	wx+enhXa5xHlfLtGSHpP/Uq4dX0EhZt3/SNBjokBVdQUDmFrMRSvVOG64PKtekUCEj3nnR+w0rd
	nJc5Cn1SEhiEscT62RBU7HkYdbdwOkxo=
X-Received: by 2002:a05:6512:3e08:b0:5c3:a778:9d06 with SMTP id
 2adb3069b0e04-5c505561c6fmr690327e87.64.1796994319286; Fri, 11 Dec 2026
 05:05:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
In-Reply-To: <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:05:05 +0100
X-Gmail-Original-Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
X-Gm-Features: Aa3M54oxQWYdoPswsyPquOOkWIERfI8zfpYicTrpzfZlAirMKZJch8xHmBuDg48
Message-ID: <CAD++jLn=iwGBV9OJiU485FzdpzQbuOEf8hu6A85NzEwWnwjqYw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 2:03=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
> On Thu, Dec 10, 2026 at 7:26=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com=
> wrote:
>
> > The DT pinctrl helper numbers the first IRQ bank 1 on SoCs without
> > PortA. The A523 got a DT interrupt for its unimplemented PA bank to wor=
k
> > around that, the A733 would need the same, and on both PK is written
> > past the end of irq_array.
> >
> > Number the IRQ banks from the first one that has IRQs, map them to the
> > hardware with irq_bank_map on the A523 and A733, and drop the PA
> > interrupt from the binding and the A523 DT. The B288 (IRQ banks on PB,
> > PD, PF and PG) then needs no made-up interrupt.
> >
> > v5 RESEND:
> > - rebased on the pinctrl fixes branch (Andre), so 1/3 and 2/3 no longer
> >   carry the V861 context
> > - add Chen-Yu's ack on 3/3
>
> This v5 version applied for fixes!

BTW I queued patch 3/3 with the DTS fix as well, I suppose this is what
you want and means less trouble for anyone as well as long as there
are no conflicts.

Yours,
Linus Walleij

