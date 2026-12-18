Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E225B606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1t7dxH3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgCCZb5k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lEyYbQah6GKaX9zKgKcmDe415yH9mCprLPIY7HaOqG0=; b=a1t7dxH3dm4wyxUKkNZWz/sZJn
	fM7NNIESAGUSO63i7yqewwu6mYPY+Nma/LmDahpv58yZhvk4OuSrXuz3uStxrLv8Gn01YOxXe4VXO
	1ldpfvQKD5larLhTkQM/1n0g/vpE4EGUXzGmI/s/Pv/+SGExKHKwDVIyboJlS/sTngIRnd+N1ywvW
	13ByPZtu+zr+tFLcnN0fM/MQ/m+olg6iydFiGR8NpozchJdI+1to14JlRBaWhOkk6YTOUiOJ+ZwWl
	c99Yt35qn4ot4QgtsDTk+53w8jfoKqUwS6kSUu7XgDpD6MmmGw0lP85diCZHCV1HAhe7jyBfFuw9c
	4FdE89HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwr-00000001Ph8-3Xi4;
	Fri, 18 Dec 2026 07:00:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRwb-00000001PY2-3Nt0
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 07:00:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1F61745C0E
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:59:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35F41F00ACA
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:59:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577197;
	bh=lEyYbQah6GKaX9zKgKcmDe415yH9mCprLPIY7HaOqG0=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=VgCCZb5kHDjsGf1GrPrQ9wILK7I98SHG7HSAK/+8jxYwtWZZphrjXm8L9tNjGRFzD
	 Co5EbJi6dYa20VFPcF6WALg1fONb5b8QUxrUrwv7lVMXohQp2Yl5022ax723CkgRrm
	 vjziKK5CLOvfHBdo8EWFBfEForFVrIYqEVu0+rb7XC1k0NsLvaUyiqNkf0ekIABxEL
	 x9TH2ZJZTSPnrr5kWDTDIrNhdNHz4EWxZ5+iEJILmFlBZg4ncel2fnNT5uKhwj7FrP
	 4Qe3awZag+PMhiZjg0oVFM5MtY4i2Dx47g/HbuqhLPfBbpN+of+O2Tq2dcwwnC/xff
	 vnRy0fKUeddBQ==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bcc2169730so5079441fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:59:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHo22zOaQBk7eYWhBRsW6vMig4jJZexU2OoPHYieyEZo2SWPQ9/cbINhNRx6o2tKcq+VnDyGB+SmCn5SLB6UXLh@lists.infradead.org
X-Gm-Message-State: AB4q+uFJZGuIa/bFJuGes/1DYUY/nS4hSbLYGVJ8u7gSUN8svM3yh3mY
	S1DEbzXHXqNbsri257MDuZnBPmZONEzT2rax+vRm2RCQ107BJNTY0p8SSBChyXaPaOthUPahoJp
	YsAbTw4mWb5+ef7mVZQbLZ6CHX1LyYKg=
X-Received: by 2002:a05:651c:a0d9:20b0:3ac:dd62:754d with SMTP id
 38308e7fff4ca-3bba5cf31aamr6761421fa.17.1797577195373; Thu, 17 Dec 2026
 22:59:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
 <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
 <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com> <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
In-Reply-To: <CADvTj4qM=XGUOaAdNqZFAY1dpPbkZk9K=79MMLBE2Qa7E5uhSw@mail.gmail.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:59:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v65itDu52u0Wfg-jz80b3KEReUr432JmNNa6FKU53WXmpA@mail.gmail.com>
X-Gm-Features: Aa3M54roh8zl7ZlvWoNq2OUVwNMtdHmqm8ATFc29RgiSfFdyAn3ZhNFo1YfruBg
Message-ID: <CAGb2v65itDu52u0Wfg-jz80b3KEReUr432JmNNa6FKU53WXmpA@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 4:40=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 12:29=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> w=
rote:
> >
> > Hi,
> >
> > On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
> > <james.hilliard1@gmail.com> wrote:
> > >
> > > The H616 UART has 256-byte transmit and receive FIFOs, but its Design=
Ware
> > > component parameter register does not report the FIFO depth. Its opti=
onal
> > > register layout also differs from the generic DesignWare integration.
> >
> > I had my coding agent go through all the datasheets I have and also did
> > some testing on the boards I have. It seems that the H6's and H616's
> > UARTs are the same. So this generation should start with H6:
> >
> >
> >   "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"
> >
> >   "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-ap=
b-uart"
> >
> > I mostly mapped out the basics for all the SoCs for sunxi using the
> > datasheets. I'd prefer if we have a bit more time to do all the SoCs
> > together, and not have to have awkward ordering (in terms of the histor=
y
> > of sunxi SoCs).
>
> I was keeping most separate just to avoid too much churn when
> working on this series, looks like it's merged now so I can try and
> prepare a followup adding the rest of the SoCs.

OK.

> Should the driver itself have SoC specific matches for all compatibles
> or just ones that need different compatibles due to needing different
> size FIFO's for SoC's without FCC based FIFO sizes?

Just the fallback ones, so A10, A31, H6, D1, and A523.

Also if we want to keep it clean of duplicates, we might need to send
fixes for 7.5 to make H616 and A733 use H6 and A523 fallbacks, respectively=
.


ChenYu

> >
> > Here's what the diff would look like based on the current information I
> > have:
> >
> > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.=
yaml
> > b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > @@ -51,6 +51,30 @@ properties:
> >    compatible:
> >      oneOf:
> >        - items:
> > +          - const: allwinner,sun5i-a13-uart
> > +          - const: allwinner,sun4i-a10-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - enum:
> > +              - allwinner,sun7i-a20-uart
> > +              - allwinner,sun8i-a23-uart
> > +              - allwinner,sun8i-a83t-uart
> > +              - allwinner,sun8i-h3-uart
> > +              - allwinner,sun8i-r40-uart
> > +              - allwinner,sun8i-v3s-uart
> > +              - allwinner,sun9i-a80-uart
> > +              - allwinner,sun50i-a64-uart
> > +          - const: allwinner,sun6i-a31-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - const: allwinner,sun50i-h616-uart
> > +          - const: allwinner,sun50i-h6-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> > +          - const: allwinner,sun60i-a733-uart
> > +          - const: allwinner,sun55i-a523-uart
> > +          - const: snps,dw-apb-uart
> > +      - items:
> >            - const: renesas,r9a06g032-uart
> >            - const: renesas,rzn1-uart
> >            - const: snps,dw-apb-uart
> > @@ -59,6 +83,13 @@ properties:
> >            - const: renesas,rzn1-uart
> >        - items:
> >            - enum:
> > +              - allwinner,suniv-f1c100s-uart
> > +              - allwinner,sun4i-a10-uart
> > +              - allwinner,sun6i-a31-uart
> > +              - allwinner,sun20i-d1-uart
> > +              - allwinner,sun50i-a100-uart
> > +              - allwinner,sun50i-h6-uart
> > +              - allwinner,sun55i-a523-uart
> >                - allwinner,sun60i-a733-uart
> >                - ambarella,cv75-uart
> >                - anlogic,dr1v90-uart
> > <------- cut ------>
> >
> >
> >
> > > Add a specific compatible to identify this fixed configuration, retai=
ning
> > > snps,dw-apb-uart as a fallback.
> > >
> > > Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > > ---
> > >  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uar=
t.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > index f380cb0237a9..35555f3bd309 100644
> > > --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> > > @@ -59,6 +59,7 @@ properties:
> > >            - const: renesas,rzn1-uart
> > >        - items:
> > >            - enum:
> > > +              - allwinner,sun50i-h616-uart
> > >                - ambarella,cv75-uart
> > >                - anlogic,dr1v90-uart
> > >                - brcm,bcm11351-dw-apb-uart
> > >
> > > --
> > > 2.53.0
> > >
> > >

