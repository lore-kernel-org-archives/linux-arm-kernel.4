Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F47F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 21:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k3wXmcC+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bmbucx7f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a81723tGjt9h4sZsSggZKd4iMdfu2pIZoTTkXI1GwyA=; b=k3wXmcC+kjOuub
	Di3EPofKZXQ1hnDFjMiPAUv89VfsUaN1L4TTilpoqiJniFW3NyaEp7rs9g9Hf1EV/nFrKwPLtXeQi
	ijSg3pi28vW0kGnnh5+grSeL6UtE/2FvIlF2sPT76QUnKQ8S5p/rKM5qF+gAZIh1U+49e3RaE4zTj
	4Cqi9232ygkHq64aHKSskOmREY7q/BLoWXkOhyKvkyBEef8tQ+9obCGjeNP+WM5A4o7m1uQ/kRJpn
	OyLbuPTbVgp1jcSLqJAIKC5nkozRnB7avkcGtrFr0lHoLvPsRcXjrrMDPO8FpoxYJ4La8zd9YYMz2
	FMVQP4R+spyJAIG7BcMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZx0H-00000002sw5-0ZuS;
	Sat, 05 Dec 2026 21:09:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZx0F-00000002svy-3uaS
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 21:09:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EA40560D13
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 21:09:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDB91F00A17
	for <linux-arm-kernel@lists.infradead.org>; Sat,  5 Dec 2026 21:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796504946;
	bh=a81723tGjt9h4sZsSggZKd4iMdfu2pIZoTTkXI1GwyA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Bmbucx7fUDUd4S9ZU77lz8/kY83L2S+n3InkPl051lOIzClKt5mt/Ss12Rt+mkzoK
	 wyCA4VCPK6z4fbfQ6lvrBPxXdR+cefp6KWkThD+cASfRfUruK+hCLmzn+tuI4Et2U+
	 6kF4cvhOzPmUlIrPgKqD9Jt2tAc3TFj45NZQ3idOy4Sr5X5XCUxFAJr8HRahbymzqN
	 NTQ+y9KXT5NhaWtMNZlrDsaDoGfl1ySzBx6sUfgnWCsZ+LnCihK6ed/hcDMMDn+XWI
	 1QZgIyfiE4bbF0FxahfMi4C2QY9h9Z61DLHpk+pCS3fEznC0AlEQr+t0Gei4UvUr+k
	 GN/gKsj87HAtg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1465bbbdaso1584035e87.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 13:09:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJ/EsBUSSrByjmPINjdajNm6v6ubvGegDKdY5VU3tiGRbXFdIznWQL283Ffyl6UAtv6qmFYYB+Zz8XbN2+kB87@lists.infradead.org
X-Gm-Message-State: AB4q+uFI7kHfLnQJMKOJZ7zEUjmFyyJlt7ZgqaYyMUp2b8K0FISc+nFx
	+BvoST1lQXPhGUFCWZWbt6v1fzbVpniTeq/bg+J5mvgE7cfrdP+tmPg7aL892H6n8Yiy2IZkTjB
	0wFRmhZGAxOUYklAQkjPDh3gGUoHG8fc=
X-Received: by 2002:ac2:51cd:0:b0:5c1:6071:76f3 with SMTP id
 2adb3069b0e04-5c38618a440mr1372250e87.34.1796504945382; Sat, 05 Dec 2026
 13:09:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205080738.1477219-1-hjf3108@gmail.com>
In-Reply-To: <20261205080738.1477219-1-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:08:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnNGFifafBPW8mGZurxDJu1jyiYac3EXQXrD89_KC7bgg@mail.gmail.com>
X-Gm-Features: Aa3M54oovYMYYlqG34OQ48m2J5qcWWIC1CIXp6vtyV2ytzEmfUH5H4WoaD2zfKc
Message-ID: <CAD++jLnNGFifafBPW8mGZurxDJu1jyiYac3EXQXrD89_KC7bgg@mail.gmail.com>
Subject: Re: [PATCH v2] dt-bindings: arm: cpus: Require cpu-release-addr on
 bca-smp secondaries
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	bcm-kernel-feedback-list@broadcom.com, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 9:07=E2=80=AFAM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> On BCMBCA SoCs with more than two cores, CFE parks all secondary CPUs
> on the same mailbox. Extend the brcm,bca-smp schema requirement so
> cpu-release-addr is required on all secondary CPUs, not just CPU1.
>
> CFE leaves the secondary CPUs in WFI, not in a holding pen. Correct the
> property description to match.
>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

