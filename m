Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABFEF606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 10:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FEc7DiNP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhL6hVpF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=; b=FEc7DiNPQDz+j4
	nmUjMeQQd0tQZiq3ByYGMLn4WsC3YP5UDyc7rAc0D28X3q6xmwVAsqLQA5KBdiYh/HOAXNwlVBwPI
	VKY7bj1YbPSuYhlj2ILra/pr8fa5KRdK+AaaDAyxy9F/fPqc8khA11ZPdNq5CilXT8NPDXkYO6swJ
	qVdoSYrZHXeBFFwfyL6E4z0GaKjAMHsi8iKoQbpZ/9ZyCiZ8U00vZwYGVCZuyTX6GIUJyIpYnZUqf
	axn29Y2itPkTa/Cdi6i3SpQHZl3JuGJZigS6x4IkMrgwGKsZ/MPgzqE3rLyD+8vxdEbJY1S2li7Kz
	CfKTJ1uHNyWk/dQt3epg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOf-00000007S8d-0gqo;
	Tue, 01 Dec 2026 10:47:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLOd-00000007S8B-2Omu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 10:47:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B66DD60DB3
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B56D1F008A0
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 10:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122058;
	bh=Co626y0PHcMb8ydI5JPzBCEHUV3e47xNeU1E0sZN9rg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nhL6hVpFGjTxINNYghHJoPG8YZQMK5nJtI7y4FF9Fru/IqnzF7heMXfQrS8RGYUGS
	 UW8neVfx4JGcWbLgV9n2aNajssLj88xGGq21AhsQnp8dSNdPbzvQ9hTDvCpV9R5gjC
	 xZnE+S88eu+wAFcLRAi1apkRd7hrO3faYaWy9f7K4uSnJBS8Xwd+hHREOxycpDcZbN
	 +QPN3vGOUMlTiKLmaAVWKQS8RZYRkTtmwkXcl3SOAVQ6je+uoTGAV8CtYvRzOa5tuF
	 hLjgkKdHvdTblqEnB2DCKC9g/4GM7QZ7Zv8HNevZBIhzVS9SUxfchYj6Gbiax+75lj
	 4pUBoTXQWDjLg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c14f3dab66so11220913e87.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 02:47:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAyN/vdLK+QPqnWH6tLV7PCdpEPal0plwHQWL9kpTt/6rxd8hwGNH8NukVrpZO32cY2hVTpT2R14IcheZUlg+K@lists.infradead.org
X-Gm-Message-State: APuU4Z+P3nHxKu7Tad4y0HDW1tZIys++MnPOW2LKn7GGjFkiLmxBAQZe
	HgV1wa2nW9G0eLqmD/wzDcwUCthPZuDOQXYaB7NakFrDbnjGh7wtPHKobckFHtQdpkaIzHu2h1v
	d1fLvi89/peRnuq/0rQbHcZB6xG2ZoIs=
X-Received: by 2002:a05:6512:1192:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c1b79fccd9mr9685183e87.5.1796122057340; Tue, 01 Dec 2026
 02:47:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com>
In-Reply-To: <20261124215048.42074-1-pmazzini@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 11:47:23 +0100
X-Gmail-Original-Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcw2-vCfq_73jfD-2-GPI5LM1E-E9Q1epY9fKeEXb64Jm00xnDdcx7vW4
Message-ID: <CAD++jLmUpXKE8b-2twbSON-JcaUbruM6LqZyiA7juDFSWT77jQ@mail.gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 10:51=E2=80=AFPM Pablo Mazzini <pmazzini@gmail.com>=
 wrote:

> The DT pinctrl helper numbers the IRQ banks from PA, even when PA has
> none. The A523 got a DT interrupt for its unimplemented PA bank to work
> around that, the A733 would need the same, and on both PK is written
> past the end of irq_array.
>
> Number the IRQ banks like the static drivers do, with irq_bank_map for
> the A523 and A733, and drop the PA interrupt from the binding and the
> A523 DT. The B288 (IRQ banks on PB, PD, PF and PG) then needs no
> made-up interrupt.

Patches 1+2 applied for pinctrl fixes.

Yours,
Linus Walleij

