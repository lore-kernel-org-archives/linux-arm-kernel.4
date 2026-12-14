Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC808606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FcULjdrH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQRPWPgc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=; b=FcULjdrHX+5UWl
	igF112EBJ4TdW+3VOf+PuEIPot+A0BdfqjhknJ5NjaJlR+RCS5o3FnHD/E5a3L77ltgiNgDURIh+6
	Z2LWsbH0y9Plc6wiIOng+CuTABJjnQ4UCm/gCjVzSSbuDQ2WEiiWOgiJjRot/T0ZBZSjm8ZQ3YqoR
	k0U2waGx+ZpQ0fk3kfh+1FQSpzLMmGG0Un4bfoegBLR5bHX6SR5F+31Bi1qNE8uOIM23G9YijSC5n
	pj/JGBUbXnGrJRO6Z8Pwve2G9rEGi8VCEMBKWkqzuVkGWc66lCmoJ0gXEko63AktJbDXzAH458npO
	KgiQpXltR3TdZNUJLJFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1LN-00000006fBu-0CNF;
	Mon, 14 Dec 2026 08:23:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1LL-00000006fBD-21j1
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:23:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DADB643FA1
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:23:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF0EB1F0156C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 08:23:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236614;
	bh=MFyXGr7YVxCVq1ByyEjmt1bp/BjvjNnJ7XtPKHen38w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WQRPWPgcLnXbEytydSsmBO+7z6fOObR8QySCKt29ANupumN53WgLcMacf0USiiDCR
	 +U1s+LfjYrlPUulce95lV3kVaT8eboIeHoJ73DDTSV1+k9XjhbIO5sii9UFllu6BOh
	 jBe+RlVVz7osf/pzg0PS0YFqIAitKgoCRhugbecuvBGRpG05Nprkp5yD4JNA7HztaJ
	 hAJtmdDw7IAASKNu8JbB0VsiaxLwGq0ShvmaiotujRuRrvXfkHHiFM5QvvRtueJ4Fc
	 CjOP2kK5dxv0cKZixutDGPVHlUyMaEP58VD6eNTMbU+/bXR3fXxS53HYxqg97xWNa0
	 cFDERz5ctT/0Q==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso3491446e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:23:34 -0800 (PST)
X-Gm-Message-State: AB4q+uH165h1Z4C4d8N9lRtlG3bygDrIIGwJ9M/71jCkailQEE9Unnp7
	XSs0lcoRH/Vq84kIaVPGT3qSLYzwc1pRYI/DeXN/bZkQmEjJlIpD50EzljqgzwUDo8GfIinl8O9
	zW9LQprD8cuVJ52ccnPLMy8muExGGgbc=
X-Received: by 2002:a05:6512:a83:b0:5c1:a403:618 with SMTP id
 2adb3069b0e04-5c51894f53bmr1107952e87.37.1797236613567; Mon, 14 Dec 2026
 00:23:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212125311.1494299-1-wafgo01@gmail.com> <20261212125311.1494299-3-wafgo01@gmail.com>
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 09:23:21 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
X-Gm-Features: Aa3M54rlUsisR-61b5BVcl6BvnfFXgIIhYFb7KI1RyOzH-agtLSClmwT721ZSHs
Message-ID: <CAD++jLnmZ618YBQZJerGGko=awhwc6wafPegUMGVtfxK0zPAxQ@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 1:53=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Add the watchdog and the MDIO controller. The watchdog is a separate
> block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
> watchdog.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

