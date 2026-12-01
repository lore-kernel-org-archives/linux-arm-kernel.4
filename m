Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A01D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lzCWH10u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=df0GDhoo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=; b=lzCWH10ugUGDog
	PvT7tdEgBf8PZ1+LXryNFKSAG66roih4dUd5/KCBIFJXTlyJo9xAjHQY1LFbTQp9Tiywmqy26CiOq
	y5W5R5TjbsJaKFBF05IIk+NszmuY2/KWLTqdPP2DveW+VrUgOm7WA4qPZ23amSHHySV+1un4BiIl9
	ZL6gLYkeblMJDMHlNySsChKHFrBTpb2NIGWy5Jadj8bTIRY36Wx31CtS0SoJvqHHotu+3nh4JnSEh
	HsBbnMKOINsfn3fPEMGE4ne8NbFrEHyBKH1lV2Led2BbmxfH8yHrkhv3t9onJ3xLD57rv6Ek+a9EZ
	PdnxpmjY8yDVQNKbJJHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNru-00000008FgS-1wFM;
	Tue, 01 Dec 2026 13:26:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNrp-00000008FgJ-3o2r
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:25:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5047B449EC
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:25:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C838B1F0089C
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 13:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131556;
	bh=8kLohyUZgvP8rLGzuGLGcHPUB6wKYoehXfBscOg/vfs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=df0GDhoocFXcANYv9SD+MVHL5brE34m2VAJDy/EziX6VDzQ5pVVx3ca3ctP5eQTZq
	 3Mqs0Fezd65+nSBjZb4kA0Z/rW6yXqt988ekR6vuuBQNs1XZByGsM8p1QqGXaGW76D
	 E32r7NvweZQbjLoebuUEZmLpqAUE69Xmjpbs6g4S562spQnA8mZE+Cn8NJEVK2ZU8p
	 cBudjXBJSZcj0GRWhJ1dQd0xSDfY9RefmwprhZuBfgMaC8eMqnozc4evFIvV45X5NZ
	 RxptRH20OUcN3vH2hO3A38jKFHCxA9rBJPlwPLTzOdn0lRjZ0RgfJY3Iclh0jlNL1/
	 DXlr41adt19KQ==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c31369ae36so4787763e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:25:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmaNDp83/YJHSbZ1JO9kV5+oZHN4jK1DLV7ojc+lFIc4f8D2iCSM9m0huBOY7fu9yc1D1xklBO5MaAfJCQWEBZ@lists.infradead.org
X-Gm-Message-State: APuU4Z+ax3e3KD+kmguLricGrL3qPN3KPRfJAn6vFlC7hK6pI83+cP6q
	NqCsnkRgY+wxNR+8ODD33RNNKyT3DbCUIEdDfhx7GGeqyBUIz3voACxW5rEWp9WKag+ISQzzMUV
	5wff3+J9udIGJwi9bd2B7Z9OpTABFz2s=
X-Received: by 2002:a05:6512:3087:b0:5bf:f2ec:452a with SMTP id
 2adb3069b0e04-5c1bc84e69fmr10513146e87.33.1796131555603; Tue, 01 Dec 2026
 05:25:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
 <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
In-Reply-To: <CAD++jLnmjgrm7vsYxxHtdPGyWBEbaJsqA91Vqr66DJjgFwy1=g@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 14:25:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
X-Gm-Features: Aa3M54rEI_T_R437JXPDltmyIdlyUKIiiinjfPTSVvNWb5EVj6RLx79b1RS_zds
Message-ID: <CAD++jLmxAS+JTto4Q52jqdJcUkOLkCQddNZ8zD30ZgEaCx-SUA@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Pablo Mazzini <pmazzini@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org, 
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 11:48=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:
> On Tue, Dec 1, 2026 at 11:47=E2=80=AFAM Linus Walleij <linusw@kernel.org>=
 wrote:
> > On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.=
com> wrote:
> >
> > > The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> > > none. The A523 got a DT interrupt for its unimplemented PA bank to wo=
rk
> > > around that, the A733 would need the same, and on both PK is written
> > > past the end of irq_array.
> > >
> > > Number the IRQ banks like the static drivers do, with irq_bank_map fo=
r
> > > the A523 and A733, and drop the PA interrupt from the binding and the
> > > A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> > > made-up interrupt.
> >
> > Patches 1+2 applied for pinctrl fixes.
>
> Uh rather this goes for-next because it doesn't apply for fixes.
> I guess depends on stuff merged for -next.

Andr=C3=A9 tells me these need to go into fixes so I'm awaiting a series
based on my "fixes" branch:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-pinctrl.git/lo=
g/?h=3Dfixes

Yours,
Linus Walleij

