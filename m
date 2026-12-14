Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34154606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ium93sgX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkraxpxF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CM+JoaPVQNzBWGKRRdOzbcFIqnTtofykGutjrmVg9w0=; b=ium93sgXDa8b/wA5BM5yMK20SY
	aifatmHTpET58hubI262NrHo6yM8FRlHWyCigXn6KCOrrPL5KA3vJxGFQ5hUZ9UOVgE+FtqR2IWkP
	dWhIwm3n1veK4CIqL7ZeKQZT/fFuFg/pNhgeT5V5APkWG46bn05VOzoLC/P8pdAC5QhzrHKSWXNJu
	X06vEQQDkx8H/eHDnwQvRw98UE2dKUDYv5hX/6Kj7w76UmLZ93ZMr70P++3xG8oAQeo6nRmzw12PY
	33xCRUVkdMDvZzxbQC6qmlmGR421V5pA0cR1AVPAUDkzR5hd33AuK39gWsLFSjo33Rq2vphDk6g0H
	EsD9KxGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3R2-000000077nP-2M4u;
	Mon, 14 Dec 2026 10:37:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3R1-000000077nC-3Pqq
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:37:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2EF3343502;
	Mon, 14 Dec 2026 10:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4088F1F00936;
	Mon, 14 Dec 2026 10:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244655;
	bh=CM+JoaPVQNzBWGKRRdOzbcFIqnTtofykGutjrmVg9w0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gkraxpxFaKdt0P/1qx7WJkTE+bJ528/7BSxXL9qojDlc2mPGOisrpWgiTXU3e685i
	 TJvE904ByH4KIA85f3B4uH+zQXfwAFpAN1oI3wwUbz5xbjPnEsvDHSeKlrAuh8cTES
	 A42PRR+isBTKEkh4L43FyAWdMTX6gvqjB7e1/rACr/mWO5zaQF1NFQhf8zLsR7bBjI
	 B0whvsMVJkeFD6noVkdRuq3Jaqf6pVJF1mcslObvFilfDZmBwx+ocrnmgjVqYWhpmA
	 GUhExFC0WGL95ZXvkxFjkeA1VUbTYZy5S3L5/fUslMFt3IZGh7GmINI14xcyhqGZvv
	 VbVZJwKKSXF9A==
Date: Mon, 14 Dec 2026 11:37:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: William Zhang <william.zhang@broadcom.com>
Cc: Wadim Mueller <wafgo01@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Linus Walleij <linusw@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Message-ID: <20261214-prophetic-debonair-ladybug-5f5282@quoll>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-2-wafgo01@gmail.com>
 <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CAHi4H7EJZNmOBiarYob-SOLFvT96ZWrC5BYO2p_rkyQBAQ4RVQ@mail.gmail.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 10:49:25PM -0800, William Zhang wrote:
> On Sat, Dec 12, 2026 at 4:53=E2=80=AFAM Wadim Mueller <wafgo01@gmail.com>=
 wrote:
> >
> > RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
> > BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.
> >
> > Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> > ---
> >  Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> >
> > diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml=
 b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > index 354bb1420cdd..62f0ca8e1775 100644
> > --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> > @@ -25,8 +25,11 @@ properties:
> >        - description: BCM47622 based boards
> >          items:
> >            - enum:
> > +              - asus,rt-ax56u
> >                - brcm,bcm947622
> > -          - const: brcm,bcm47622
> > +          - enum:
> > +              - brcm,bcm6755
> > +              - brcm,bcm47622
> >            - const: brcm,bcmbca
> >
> >        - description: BCM4906 based boards
> > --
> > 2.56.1
> >
> Reviewed-by: William Zhang <william.zhang@broadcom.com>

Sorry, but commit is obviously wrong, so care to provide some details
why do you think otherwise?
Since when SoC part of a board compatibles is an enum?

Best regards,
Krzysztof


