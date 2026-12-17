Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F76D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tkibl5O7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LsgiPFzs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=; b=tkibl5O7+V2sgZ
	5BZdC8ASi2YNH5H+5MJggWbaUqIW77M2VxiwH5f8He4gtagBxtDekTQ4RZg3NF1nd1MKO0ygy2bxT
	BBHepWAJNR2YKgvYj7lSooULheKYiW1jsHHlveO3bwSYHz5GRqz1QeZ6T3Ih5gsskXgAFaUBScRxt
	nM08EBDX22H2VFIX9P1XkLY2mjaa8tH1WvjUscIKWnTqjV4se8K5RJ7/CsxopH5aAqvGW+OD9EqRf
	wnBNQ7tYVNX7zhkwqEC8AAbO7qcSizD4CUJJATKf7cUGnrYIB9VDkzcSXOLvoOTXrlhaOkax5uDqK
	3mH67Zw0VxC5bkiUmmCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXU-0000000GsL7-2rUu;
	Thu, 17 Dec 2026 13:28:56 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBXQ-0000000GsJa-0Udm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:28:54 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f05b465cd1so4322735ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 05:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514131; cv=none;
        d=google.com; s=arc-20260327;
        b=nDHyy4v/b0DZhSibiJIUZFzgam6U8FbvBLgRAtj9SuBx/2ORSMUOR7yE35kuvslgG/
         RO1wsuAlyvvRPW2wx1pv9mZABtHQc2vKK4aJKnY+p9tCoas0AngRuaaz/TvCbCR1x7Il
         zbjhVP4RSM/MUhQ3fQRIra6bbkvfSE6yNA9qXeTcCr96wUTlUw1rbkBi9w72RdTI3YAZ
         aJY1wS5GEagRuR9TM2I84T6qJOg138EzqOrtGdU7VGZlDDo1t6DEhuv4uuyi6okWtJf2
         BuXwXvG1w8mi/8PUI7964a/2iXwzJMKEG1Jm5G4gUwyG3KxFe/IdMG0/cD+CMkg1I/13
         jlpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        fh=ePncvx1EZMaOnmIHW5fH4iqK9lzCpN4WweGQBsvmvGI=;
        b=mfXqLzmCqkSPGGEoSZxlMFvkrqM99yrljMnzwlBHYqDyHz9ukpvdj9phwOTRnXKeTD
         3TkPYue+CXrYJX1LVUaXiYItRegW7BkV4jlt+i5AOs+ZDOtz7j+On3g19iQZJBgKIKfV
         uP3CBie3m02kw01o1tEu9aziPCLOzNe72GCagABqenI34FWbQZQ/8QaT9XfUqSuiyLH6
         VJdDszXbXIdwriWDTlu+1kxnZsD25JLBud1qMJQz9oQXxXIG02dxnQ3ZX0+q1DPQnzU5
         /+LqEK5N+KgBhEnaPgORrDFC1MN63vbfqMFF9/RwxEkGrdRb9jK8nQwI/ZqPL0am8Z2b
         Q2GA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514131; x=1798118931; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=LsgiPFzsgl/KcuRe9yQq5E2GF/78DOKQNzMh59ePwAJME5XSDmDv7+5KEdbnJIqC86
         dwvN/gHG7E0OxtaUd5b+VBDVWgSJlsRgXOa3e9HaJRjmDoXc9Z8eoWokk5ibGNMwqaBO
         LRQzte52YlmC5AEfKrseoaFAthbzR5nfl3N0VuupodzAvBTemPB2gpLcqqZtT2hNIDm7
         2abQIoC/Y2ZRWMQbIeF41xoQlm0KUcibUf2FxF9zZlNTEQYCoZ2s4lrW8WvJlcbowNd8
         xwPqd2eeSwg2I0uTK4viJhgFs+4zaAT+6hqGbl1eWS1duMvU6EQU2g8Aa4lkZHpEYWDo
         CRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514131; x=1798118931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hhI0qBI1CvynO33D62M73nfoS1XXCZVZlwFuq5fvjnE=;
        b=Z1KpzSqjOosQ0nrkxS6Io7MXDkEQGelS+UCNeyPpChrx1oE6e0vIhf9rKvSWBbITIX
         snk5xbex3+lgzpvHpfQMcTYAHlOUNrfU98cA6LsFx3pgy1/pR7YT2c+hTxrLGMwdHGLg
         /pIVbArHNDOEMTPIHADQ6Ckon2d9PngPugMCCrKNan8e103QdbS/mME1+gcwjvPIsdt2
         DuzCFMnZd76LTg6FW2akoIT/Q7uU5WtJNDYeU6bafY0QK8HXC9xhoWM5glO4RyAV0AJk
         Qm20PhdNQYqGGn3AseMLBkDnHj8LZlw+snRvF6fqt7XRTVUx2P6b9+pX+os1oA3kAd5T
         gVig==
X-Forwarded-Encrypted: i=1; AL+hErFI4Nf3vgy6FFs5Jd43XoqPfacmjr5LHKFWYpQZD8lNqBAfjYbjD+cz07wir84PQHTgGE9mDb1JDWJ/Qbrn8kc3@lists.infradead.org
X-Gm-Message-State: AB4q+uFfD8UgSnTOnEkvPfLkcxeACJCiwVbTgD4BWXufGriLSFIy5F7B
	/WaQUacnNgMTHTuPq/mvmRovA+hFD8Aa7aaXOsMLFQkMCMPPOQzpU/sO80xFnxgT9jzFRCLRbWO
	oTOuFrITMNCfnIjntn5kEYBRmK9BkkZrnQRJY
X-Gm-Gg: AZFdTZcupNMcIbdsQyzaYpM0nA06Ae5B3dIXe8QqLkgeupTl0NIqxsbQxSrg4PLWLFE
	TXyAoVRXPrOZFF7SHVGLgAoFiU9/Jt2EzvfUcRGP5jW+iSceBOoTDjPHMyOA983ALnb2ZdzAU75
	o7bYb70Ikb2vg/QY9PZpPnaOhxDFJib5B4swYHEHwS5aQjOsU1L25npwVHIR5ZbwxvunTlnK63g
	EP6eUmrtdml2iRGcVK6J1VwAaeAbaN3DUWbD9OsRq9GSyhdVAY9HQAsHGhjno1/kH+lhzfxk04r
	b0TpwjFD7dsW9EZWyfwP4Voo4GErjF5NCk8brMeBRKZIvQunwN74FaPsgas+PTnQ1oi/u8dSlAs
	xeBBbmPepKAQ7Dqs77Tgbm6DrLnvsWmGyBS4c8p8Ed7iwT1c4qxY4YlAe6Wf0Cc6FVYzrUFsSSP
	Oqosc4ksajVT3QeXsdf4NNZh8ZqXU0aB/SIn/NgkKAXCqH+sHrcTdd7WgQzCmSd4STGvA=
X-Received: by 2002:a17:902:e74d:b0:2f0:7a7d:d49e with SMTP id
 d9443c01a7336-2f548b72181mr16556445ad.35.1797514130912; Thu, 17 Dec 2026
 05:28:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
 <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
In-Reply-To: <CAOMZO5DiThvK=LOUUnS2ri1cC1Rr2nmq-6wvAQeV1N87Mx1oUA@mail.gmail.com>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Thu, 17 Dec 2026 14:28:34 +0100
X-Gm-Features: Aa3M54oEy2I__H3h-QQz2z4XYcJo0csjFnEkOfSE5uNayIMXHzE0myurD9MnCZI
Message-ID: <CAK+owoiOE=gSkBc3ugDHvZSQiyDENMdXUvxqmq_F1Rqz6dfR0Q@mail.gmail.com>
Subject: Re: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_052853_724067_565877CB 
X-CRM114-Status: GOOD (  12.61  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 2:07=E2=80=AFPM Fabio Estevam <festevam@gmail.com> =
wrote:
>
> On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
> <stefano.radaelli21@gmail.com> wrote:
>
> > +       lvds_panel: lvds-panel {
> > +               compatible =3D "sgd,gktw70sdae4se", "panel-lvds";
> > +               data-mapping =3D "jeida-18";
> > +               width-mm =3D <153>;
> > +               height-mm =3D <86>;
> > +
> > +               panel-timing {
> > +                       clock-frequency =3D <35000000>;
> > +                       hactive =3D <800>;
> > +                       vactive =3D <480>;
> > +                       hback-porch =3D <40>;
> > +                       hfront-porch =3D <40>;
> > +                       vback-porch =3D <29>;
> > +                       vfront-porch =3D <13>;
> > +                       hsync-len =3D <48>;
> > +                       vsync-len =3D <3>;
> > +                       hsync-active =3D <0>;
> > +                       vsync-active =3D <0>;
> > +                       de-active =3D <1>;
> > +                       pixelclk-active =3D <0>;
>
> According to the schematics:
> https://variscite.com/wp-content/uploads/2017/12/V2_VAR-MX6CustomBoard-Sc=
hematics.pdf#page=3D4
> There is an LVDS-to-parallel converter, SN75LVDS82, which should be
> represented in the DTS via the ti,sn75lvds82 compatible.

Hi Fabio,

I believe you are referring to the wrong schematic.
The linked document is for the VAR-MX6CustomBoard,
not the carrier board used in this patch.

Also, this patch does not introduce any new LVDS functionality
or hardware support.
It simply moves the existing LVDS configuration, already present
in mainline, from one DTS file to another.

No new hardware components are being introduced, and no
additional bridge needs to be added as part of this change.

Best Regards,
Stefano

