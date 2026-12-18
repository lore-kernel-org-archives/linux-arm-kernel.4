Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C53606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 06:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbeQzU7y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFaZT4rE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=; b=zbeQzU7yHMg6OEtPBhAsbyNnO0
	82lgEEsUUFiSujViePU8R814a8Qvmve/F30qo7Kqj3BO6BtvD0TqNyrAhz88JXCRu0Z+tylHYM2gh
	tXeMhcyWbCOAo1P0UPT2HEeFTVDIr0tMFuFLP7EIoVPe+5CGni8Ax1nb9wfVowDj5aRaWwpoNPPwe
	8qLKJlxb8ekofi0n3cPXF08TPq4rtsMzZgV4tlt1JetiX8pWDV9gE8401B/kHPr6U5IWyh9uduRjA
	Cy+YBNexhf+aHdspt9Dtp02/fKPMJqWgumoPjb/zblFiaYB+qQd5fqshw9ygd2OCmsnw/AQbjFsJE
	3KnlODBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpr-00000001O3R-2cpm;
	Fri, 18 Dec 2026 06:53:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpK-00000001NxY-1Oec
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 06:52:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B954045980
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A9C1F00ACA
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 06:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576745;
	bh=Fqr51GGCpHBRzT856YwdOvKyRKBjVp08F0YtMaSNdnM=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ZFaZT4rEGHCM2eo/FC1oTf31LxCUfG6vEW4ZD+0lpzgPenUXNso3CgUV9H5kF94I5
	 N+aKBGGIh7Jr9eqfn8NfwFxsdnxfQc+zmdZE7tquJJGcoMMRHESSfLz4ERylcTIGu3
	 X+K9fUB63zCdYqhFrOSroCeGvI7zaW6HY99X//qfIrdz016fWjjLps5942zqiBHRtq
	 D0dyVJjgzGk3vzn5+HHuJ7XcmMMd5+bL0ULwGHn87h+zqWXLyt9gH9Ay2WQr2omxGh
	 CpYHPYPmF2EUax3xCETFpK5z/SWZq4cIoJLfFCVpvo731aGQVfx3zg8cHA6Qi2wKZQ
	 kTsfqyx6z/h7w==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02426c82cso15137571fa.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 22:52:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNV7fTL0HRPzKNNyyXmkPKm70ZNDz+7sEZso+zam8/95T/4/OZHLuthbG5YaFZ1y6dDIi2XTiqKd9UEEpbfqvi@lists.infradead.org
X-Gm-Message-State: AB4q+uFioQ19n/85ySd/ifbVDBOOgvSprQiNDapi2At+GcyPzbAEBV8m
	6JHDTuiGTR/eKqtD3vhX97ZIN6wQSvtZcM/PGsZrKAAfT5wiwMRG0b4xakoSJVzkUBvfoKN9xbQ
	ah3P/QXn+CtTYJdKUpi9hxZWKG97HTHw=
X-Received: by 2002:a05:651c:1581:b0:3b0:4272:9201 with SMTP id
 38308e7fff4ca-3bba5500b77mr10222041fa.7.1797576743938; Thu, 17 Dec 2026
 22:52:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org> <20261218-thundering-automatic-sheep-e2ae79@quoll>
In-Reply-To: <20261218-thundering-automatic-sheep-e2ae79@quoll>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 14:52:11 +0800
X-Gmail-Original-Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
X-Gm-Features: Aa3M54o12KSmKOz5xawVQYhlf2C9ikptt7TNNHWMNzuKa7EjJqmSpy8nRmixYBM
Message-ID: <CAGb2v66_gwFQgQ=2Q70HKrZBPZ6StAP734atWKQw1tHVsa_mGg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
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

On Fri, Dec 18, 2026 at 2:22=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
>
> On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> > Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> > controllers.
> >
> > The A733 EHCI controller requires five clocks (USB subsystem AHB,
> > companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> > DMA) and two resets. The OHCI controller requires four clocks and one
> > reset.
> >
> > Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> > ---
> >  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
> >  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
> >  2 files changed, 149 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ehci.yaml
> >  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun=
60i-a733-ohci.yaml
> >
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Rob was saying that the MSI-lite clock probably should be an interconnect
or power domain provider. I would agree. The clock does not feed this
peripheral directly.


ChenYu

