Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C65606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbeO5gwv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjAX28Oa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=; b=zbeO5gwvoP4SwL
	RCgnkPPKOe35iEuoggqszU637AcETwyAIGyc4VYtjeca2ej4MvFrt4+T0jEI7BuiqaCqt+wppLXkV
	LStZgeUl4hvU16B1k7x3W1ZYRV59LVppQ6EtQ3Z1pKFSMi/YPw6teM2QVWQ2VMPuvICXvxVHYdDCA
	y5kXtKvDWK+OddJ/dmo38gWfR484xD52WYR3uNmsgO0evuOsr1xNNlPzbZx4Iyz9/8KaPanF6aJ1k
	n3EXQZ/5L97Z0MIROww++DERzn/oNAaNPreFqUm57w6ecxS+e+R5WVbzhuPbk+BjsmxUkAKoKe9OR
	i2E6EecjB6CBtmIxcCEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZ1-0000000F5Mv-33D1;
	Thu, 10 Dec 2026 12:47:59 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZ0-0000000F5ML-3fvZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:47:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38C56455A6
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08DA51F00A25
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906878;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AjAX28OaUohQR1LyOMinfZyJfUiM9mB9OSRWFf5gLClY9pRHuQiJsHvJdhXc4j/Q5
	 7uO7EbPXqkUeZJ+Zd6bcwlZfqeL9nnmnKSDG3MSP1wc0vTaWUO+ddF9Uo7RoFMsD4b
	 4imkrY5DGr0xapU8kKOq1vHWEmPynzoHggq0XR0Rsp/LqJSSGWXTFf68rlvKB69jbM
	 t5N9QHj9NVm13SSpQZ1+rUpx+tQIek/pVgYnLqpLn6ivfDr/wfURRDOLMFtk6rTS01
	 sNafGl9GoUDm51zpJ9QOKq1azMubqetjJtF/pw2aJnBkvOAdH6NMLrNQbGmcG+sp1M
	 Gs7jkkjPNYIgA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1359017e87.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG+IYAwTBWXAkdTTtpW37KvbP4zS9G5JYmhRYhm6ScRka2y3MS0biTyxxtqchAbCi1YAJBOAnny02PFfaeh6pkO@lists.infradead.org
X-Gm-Message-State: AB4q+uEsVF568wVSi9tFzamA4Gj8M/7qzCtZvl22Pfa3nXzXRbWdrLiB
	mS9euvrLihIV2h9zgCHTdph9Qr8nzwSIClGcAPKYSAyvwOA3CNjwGnTsOgdVoZckl2Q3RTBjW9T
	FJ1QbYWDIifyI22KADtkwPLtxrLjZIm4=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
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

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij

