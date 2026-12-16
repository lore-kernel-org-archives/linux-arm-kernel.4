Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CE5606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jVDfMGFo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRhX3FFL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=; b=jVDfMGFooiPMtD
	NdKlsQtMGMPzJU6ZHYTSF28E6rhxNfnwFz0VV+7IgPvIQhQPTP2G8mTD12PvjSwHBMXjdRLii6onp
	Z4hUfVLnSoSeo6W3xyS7E792fTXpjTtnmjUGOuVjJAJDwTgwsVG7M6rNEWa7hSTrr1aq1chBQJRbQ
	sRAHLug8CL4bUCXaS6xvD+lERxtfdgNwmaWz/RDnfgYcSaVyLtKvMegF9ko4THE/dt1AHqNT1XZG8
	P7LLvcmQ9JkjcRCvRhT9P6oBZinDxDtg46pwqnFU0vm3Tf9VGo8Q+DdyoBo0w4Bvrsb5DakCoIIhw
	c+s/HvFtBKXZSZHkF+vQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlFT-0000000D83Q-2nQH;
	Wed, 16 Dec 2026 09:24:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlFT-0000000D83G-1FJG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:24:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ABA8B45440
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9241D1F01568
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413074;
	bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRhX3FFLJqkmEPKpIwgqZjqejrIKLrmrbcuLDK8RZC73GD5hQSz9bb6SB9U7LVCDE
	 UimFxROjRn7QaL0hxut2LB96vRj4tia/jxhLi+3QTADIYxjGa8RmaVXNbwnP50EUeY
	 cPJ5D/Yyz0XjOMar/k5Gl8ulTvxnRzAVzVsVTZMwKwkLFAInWiHVZNa8Y6sPrkqCMt
	 rTHAdjrZvFXHF+ApKC3K3GUq/jqH2JEJJH2WtVI9SgrV0PSseEoPQTx5EjTkzHI3d+
	 OU+oX4rwbraji6JSxNaGxjZBwmmNmOH/HisIMbNXmIEGdJGAszZrsp6aSuwzj43fCc
	 BgRECO5BB119g==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b5b4497e3bso14858701fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:24:34 -0800 (PST)
X-Gm-Message-State: AB4q+uFhHrflc6YMNVuLQERFp7WbgHKZJYtYYSN72fbZjPssAsRV1Zd4
	CVBEs8kT7s/2G0bFUpREjB2GiIItv9ze3n9IW4AwS5tFz6en9Cy7DjFbq4J5OOYPMwY117h9adZ
	zUJxiru5Ja/q9/+KLf7ggp2s3AYq3ycg=
X-Received: by 2002:a05:651c:893:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3ba076ead15mr5180021fa.7.1797413073292; Wed, 16 Dec 2026
 01:24:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
In-Reply-To: <20261215224738.191955-4-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:24:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Gm-Features: Aa3M54pdXjQX-BY6Ld89q98B31njCcgv651-70HuYosqd-0OSeuXPrSHiuJ7VoY
Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:47=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> =
wrote:

> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
>
> Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
> layout). The base MAC address in the CFE NVRAM is described as an NVMEM
> cell for the Ethernet controller, which will be added together with its
> binding.
>
> CFE loads and starts the PMC firmware at 0x4000000, so this memory is
> reserved.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks good!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Have you looked into extending my patches for the MFD PMC/PMB
controller to also cover the BCM6755? No hurries but it might be the
next natural step.

Yours,
Linus Walleij

