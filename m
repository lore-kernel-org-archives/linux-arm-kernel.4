Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5F9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1hLCjNnS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzkyPkRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=; b=1hLCjNnSPhWbon
	z17l4Z2aDPQfXSNgeqMlwrZvFxOkChcgrHRhFXbCJ7YticcTs8yvmiHG7ZOYHbUeuVh2SeyzWUu/A
	i4nsieO4fj06WT5mMrRFlnXOeLKdlo4Q+Cpx9Rz0yfXt2oKE93DA4NLQxejNtVinN5dGN95S9vt+n
	PJyAHuYTEndwZEXW372mDHSyLf7MXD4Z0v1KyMUJZj5jVQH8NoA3HPpMemTNSAmLjjxNUD14l9JY9
	BeHKJ6jUGNbjVp9slAIBxIRUPzMOapE5fOt51lvoGG+JzQvYql7XDAo9w2/veHXs8DSTUoMSTgvXh
	G/ei4gG6Fz+jAFrIy6GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJSC-0000000440Z-400P;
	Sun, 06 Dec 2026 21:07:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJSC-0000000440J-0Fu6
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:07:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B610660DCD
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7099F1F00A10
	for <linux-arm-kernel@lists.infradead.org>; Sun,  6 Dec 2026 21:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796591246;
	bh=8sV39vqHW4ACk9PpiNtp1qz0ya60ZYRXhSDlIfWz1Vg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZzkyPkRTA3ifA6hZsL79yULTGEY8Zwz3hxYbAJHhqB7LDCdDre7RlXQ5UQx6cxALc
	 0Q9EpK7AgS3X28Ui/cJ9GvFGdNkCRH/yXjjNJvhwR9WOzBmvILr37ABOE1pKMPUGXu
	 fVNe9if+YE5aBdVdJ/rh7Wj1X8SP0Ai4A0zIEIvOQRvRLFxmD2mfSeSskPkThIPesh
	 jtXBQ1P6qqC4eO7Jrnh7EdJMgd1A4oXORWS+iVvLz4Zpg4fhxOQbAD7+VQRbSWAClX
	 2VEJV7emh5H5MW91UdECwMyx9P5GDgpL7Y8MiMEhh/Q3QC7Ca8S2fGYEmHEyswawJS
	 f17MQ4TgJev3Q==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so166465e87.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 13:07:26 -0800 (PST)
X-Gm-Message-State: AB4q+uH/7UkXhGen27IGNkZHjBqLbKS7zLiSFFga3GbsUx6lyYTbAcyV
	V3QsWeHQBnU/xsoimwaKiXVKNQL1BpkW7jILtb/H6CAUPwnTj7vcdRi+iCDR+Q0xycu1C+Zd3QJ
	1xAxkiIV+a6/9GHMpH6dZvW5DgO+QhqI=
X-Received: by 2002:a05:6512:124e:b0:5c1:ac33:5a45 with SMTP id
 2adb3069b0e04-5c37988e483mr2637090e87.4.1796591245272; Sun, 06 Dec 2026
 13:07:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206193528.136838-1-wafgo01@gmail.com> <20261206193528.136838-2-wafgo01@gmail.com>
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 22:07:11 +0100
X-Gmail-Original-Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
X-Gm-Features: Aa3M54pAy9RLjVZzMg_7leC9Rbn28d7kRB2qX4pmEgp3mmjbEcCbHZ23xpAuf6A
Message-ID: <CAD++jLnaF7uAppoachDVd4Zzy8xm0Q0bHAz6fDLG7Fn3ADLLLg@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org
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

Sorry, I missed this:

On Sun, Dec 6, 2026 at 8:35=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> wr=
ote:

> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
(...)

> +  reboot:
> +    $ref: /schemas/power/reset/syscon-reboot.yaml

Don't do this, let the watchdog handle the reboot.

The following patch is already applied:
https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-res=
et-v1-1-9577d65223d5@kernel.org/

I don't think you need any other patch so drop this.

Yours,
Linus Walleij

