Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C31606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HzESrFbJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5/AGfUh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=; b=HzESrFbJ7gC92f
	lH3PmWvBcl9lke1lo1OffO6S5A8Q2ldfHXjRO5DWEdNi/2a6z1RWxaVzJYkNlsOE/5bor91eZykKA
	rOvXJ2d26l3X1wo6h+4+4BvIAVqIejn2t9+ZJtUs+TQX4rVhc1xU+m9ZP6q8YJr7a0FZMbhO8w0Pn
	jBdkgTi7cPU0Pc8TXDdlLv3xowuu/+UQuxsvPB668qbFLav8J7louDyzbdD3OV1RpgzRZAitlopyR
	z0JGrR9i+Ga5LLZoHF0EzPIOAqTgqz+t3JOcayEgl5MNKGsH8jEe3qvDV1rwTrVqUYwGzZ20PM3Jf
	A8FQqX9qZRmyi1SzQvyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeYe-0000000FJtb-1aG7;
	Thu, 10 Dec 2026 13:51:40 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeYX-0000000FJhD-3F0y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:51:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45F9C45939
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD141F00A1F
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910693;
	bh=cKWXjFuMu6mbOpfT08fgXIMyX9pEYt7AgxEXQPfNINc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f5/AGfUhLqMctaBhvIldyHXbCeueIrhCNNw4QRucDgFDE6IErSvly/jX4xnD/xAU4
	 PZTIw8NE2GA6Pj9Z9gWPhGAGAp5p7mrEyrPElzn7CFiJvvbBbyvn3gzrMZ/m1uQeI4
	 ntdwL6YPoS8ka/VqSiSy6z7LkjiTCBsmbotX981+ewQIcX/N+JO1b4YhsPnQr3HqKs
	 oQPez80BjbuKmAFBGj8SMN8FaE9Jxp0cJKkeBbrdxXGIWiCR9o8eVbpRqJoRpSJphj
	 JpKeliuV2DSt/SGRvdiztOrYLxLNe3sqggKXIS6NoT9QzwCKU79pEjhSwkd7GFuQ0X
	 wbINT0fJGq8fA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso18430311fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:51:33 -0800 (PST)
X-Gm-Message-State: AB4q+uHoUTLdOh0mwfUn1YMT0jeel1mF7plW1QdsB8ZX4M/K+5AqUQKy
	AxNDeqeCLgV7beNrG7LYOs4E+LhiOvdhdls5xAaR/V0lp+t17YTpSB7v1S5nykBn600tkJWteSW
	fpKiRApHzc2juAA/zO6SLK0PudNidyUM=
X-Received: by 2002:a05:6512:2348:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c3b4bc6424mr1479691e87.22.1796910691988; Thu, 10 Dec 2026
 05:51:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796227386.git.evan.zean@fastmail.com>
In-Reply-To: <cover.1796227386.git.evan.zean@fastmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:51:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
X-Gm-Features: Aa3M54pJ20Y3MDNB_44b-MEVS2ZxAorrgOGCpbeZZBx0zR78xDjFbOM_fq72Q-U
Message-ID: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
To: Evan Zane <evan.zean@fastmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org, 
	soc@lists.linux.dev, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:15=E2=80=AFPM Evan Zane <evan.zean@fastmail.com> w=
rote:

> The Novatek NA51089 is a 32-bit Cortex-A9 SoC in the NT9856x family.
> This series adds its root compatible, ARM platform selection and a shared
> DTSI describing the CPU, PMU, GIC, PL310 cache, global timer and UART0.
> A board can enable UART0 using the existing ns16550a driver.

What is it used for? Something display, since Novatek is usually
this display driver company?

(...)

> Evan Zane (3):
>   dt-bindings: arm: novatek: Add NA51089 SoC
>   arm: novatek: Add NA51089 SoC support
>   arm: dts: novatek: Add NA51089 SoC

Looks good to me. The series:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

