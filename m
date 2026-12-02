Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73676606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:26:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3A5m7VJg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcJPLARo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nKnB7fJvjep0KZ8/vETw3Z4BKI7BN/J9Fixt/0WNCTE=; b=3A5m7VJgn/NcNzUFk/XrRTx4qf
	p/o4P37dFmaTt9GVyDv+a+MOfk2CS2j61IXtsO+AQgNSpXPGmJUz10Qp3Nbz5+vGFfUKDOsa8UAPs
	m+Jv9iRiGTd+w7t3BSJIYwyHPCo4wWOgVa71e1i9N+E5JJWNHqfqxdS+gaHeQcE23ahsX7Y95490h
	hrLh6EKz+h7IV0pbPde0Uuy4NkOIfOC9d1ZrpIOR/0UNIXH2hLZLX9KdECbs2Kuzc9r3kD89Y5kSc
	huHaATHRvgcy7bB0plj6Y7GepMBBC78zz0aOhnlJquYH9+1ePzi5ZV9f9DYgt3WfDUzz2Mw4zsvzH
	ivBNssVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejr-0000000AVIz-17rE;
	Wed, 02 Dec 2026 07:26:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejq-0000000AVIh-3Chv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:26:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DA8545131
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 07:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250D51F00926
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 07:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196410;
	bh=nKnB7fJvjep0KZ8/vETw3Z4BKI7BN/J9Fixt/0WNCTE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=NcJPLARoJPyUiKysf6mtO9hUfB+x8pqf2OJyHf0xF2PNbVoiaVDS1lASmeNMVa98u
	 +UgtexHL1lMidpXGyTXGxnFYPcHyXM8GfuC52kLHNTTJwLkjWSFNIzH+ymTxEUGt78
	 NM9Hp21pUTUdzkE4tAUPBGsnvAN5C9B2JhQfQkxDPs1oZgvZl4MyFvwixktDk1WKMG
	 /imJ7baJIvJGe03etM6jmS8zfpYCb0xk7o1GWyl1ZxS0H5vpsf8likuUxaPwTrWceT
	 H7unz4omF1yBN6/y1ErsfPGPkTGBW6eaNEg4Y+PMzGhTGTF87CHhtVX5r1mKEZmKzP
	 /jMJZA2O/nEjQ==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ad5529ae64so102709431fa.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 23:26:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF24lXc9joEoJVPlKrAC8UrW1CdBpHjEz4YXo+YfadfUHO4WyCLDWAIuERfq38A2Xb8uhL3n/+1E9mwMB9aYgay@lists.infradead.org
X-Gm-Message-State: APuU4Z/HAD47KhAJWMxpsNLQcdzPRSyivz5eHKv6XwpQ9KuodEkl6Zww
	liHzGHFSZ71LLD3U952xXIU/lZQDTa1mXhrvM9GVSlvHqloVDfM7KZg0+do6jBTmB2RFLgXcswH
	HobWNYgtadRpcqP+lTJr4SDXfeypv6H8=
X-Received: by 2002:a05:651c:421c:b0:3ad:f19b:f8e5 with SMTP id
 38308e7fff4ca-3ae7f9f45cdmr91887421fa.17.1796196408598; Tue, 01 Dec 2026
 23:26:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260913145527.18148-1-iuncuim@gmail.com> <20260913145527.18148-2-iuncuim@gmail.com>
 <20260924151758.GA75925-robh@kernel.org> <36bac55b-c7e9-40e3-b376-fb8d163fcd40@gmail.com>
In-Reply-To: <36bac55b-c7e9-40e3-b376-fb8d163fcd40@gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 2 Dec 2026 16:26:36 +0900
X-Gmail-Original-Message-ID: <CAGb2v658Yd0pyUV1+=yaY25i30mVVs2kPF32TCRN6Djs-H0wxA@mail.gmail.com>
X-Gm-Features: Aa3M54pwdELyFhgavk2bxvspHbOKEDMkVA9Lkm4BW2BMcAkvn80X5_MaPGh2CEg
Message-ID: <CAGb2v658Yd0pyUV1+=yaY25i30mVVs2kPF32TCRN6Djs-H0wxA@mail.gmail.com>
Subject: Re: [PATCH v6 1/5] dt-bindings: thermal: sun8i: Add A523 THS0/1 controllers
To: Mikhail Kalashnikov <iuncuim@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Vasily Khoruzhick <anarsoul@gmail.com>, 
	Yangtao Li <tiny.windzz@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Philipp Zabel <p.zabel@pengutronix.de>, 
	=?UTF-8?Q?Juan_Manuel_L=C3=B3pez_Carrillo?= <juanmanuellopezcarrillo@gmail.com>, 
	Andre Przywara <andre.przywara@arm.com>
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
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Oct 1, 2026 at 11:30=E2=80=AFAM Mikhail Kalashnikov <iuncuim@gmail.=
com> wrote:
>
> On 9/24/26 23:17, Rob Herring wrote:
> > On Sun, Sep 13, 2026 at 10:55:23PM +0800, Mikhail Kalashnikov wrote:
> >> From: Mikhail Kalashnikov <iuncuim@gmail.com>
> >>
> >> Add dt-bindings description of the thermal sensors in the A523 process=
or.
> >>
> >> The calibration data for both thermal controllers (THS0, THS1) is spli=
t
> >> across two nvmem cells at different offsets, requiring the two cells
> >> to be read and merged. To maintain backward compatibility, the name of
> >> the old cell remains "calibration" and the new cell is named
> >> "calibration-second-part".
> >>
> >> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
> >> ---
> >>   .../thermal/allwinner,sun8i-a83t-ths.yaml     | 34 +++++++++++++++++=
--
> >>   1 file changed, 31 insertions(+), 3 deletions(-)
> >>
> >> diff --git a/Documentation/devicetree/bindings/thermal/allwinner,sun8i=
-a83t-ths.yaml b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-=
a83t-ths.yaml
> >> index 3e61689f6..792081af5 100644
> >> --- a/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-t=
hs.yaml
> >> +++ b/Documentation/devicetree/bindings/thermal/allwinner,sun8i-a83t-t=
hs.yaml
> >> @@ -24,6 +24,8 @@ properties:
> >>         - allwinner,sun50i-h5-ths
> >>         - allwinner,sun50i-h6-ths
> >>         - allwinner,sun50i-h616-ths
> >> +      - allwinner,sun55i-a523-ths0
> >> +      - allwinner,sun55i-a523-ths1
> >
> > Why the 2 compatibles? What's the difference between them?
> >
> > Surely this has been asked already, but nothing *in this patch* answers
> > it.
> English isn't my native language, and I don't quite understand what
> you're asking. It would be better if you just said, =E2=80=9CI'd like the=
 commit
> message (or somewhere else) explaining why two compatible string are
> required.=E2=80=9D
> Thank you.>

Any chance you can send a v7 with a revised commit message?

> > Rob
>

