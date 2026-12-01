Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DEB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BHNCgmkb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuMgTnTa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EhK7ASQ+tYIuo5QD52XImOUJxDXEo3hsHYQ6jca4+Bc=; b=BHNCgmkbJ2wDAb
	tVLJ5sEwkmWK5w+99JJeeGVfcyWdivxLCEA1vZZaAHORIIboaYstVWDLAYl10xMA9VQCmI9aDmxro
	9UVrdnSonWdofalSbLyceYl+DyjpaiYSZKLPZVY6/15xJxg53lO68flqtoBFuTC7d1wcLrT8eILy0
	TMsJFqXXhE104WrYA7ENCObSICVx9L4h5LZMhn2tVLGpAJytMCuHk0c3s6+kvsdCpss2TINjyAse1
	Wp0chNkW7l014nREv4xVNRLFpR2H/xU5bL9Vl6RovsAjrF2uwFzi5o9bRzX3TExklbzleHP/nJn9X
	OdCPzH7Rgf5yFNIxI0XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSzS-000000097hP-1CWy;
	Tue, 01 Dec 2026 18:54:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSzQ-000000097h9-2mFm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:54:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E69D446FA
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 18:54:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111621F00925
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 18:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151248;
	bh=EhK7ASQ+tYIuo5QD52XImOUJxDXEo3hsHYQ6jca4+Bc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JuMgTnTagHY3V4g7PIlgiJxeWDlaroYJHwLMglZJSWBlJL8AWw3P8X51C8SWnYDlE
	 plR5/DZpiFZS0dpiCxdZJK8qFPYton0miHSyt51cWnbZBjBj701r7hxT0kIMFKM6ao
	 gZ6+lsipdQaAaBvhksvAoKgHhfBix/xfzV3iI2u87O8Vy8H+SdsVQZus5c8kAa4LOK
	 3qe4qphhP1rzJt+zxyO+SwMgWnKs5L1lCUiApAAU8aYomL2eB9ish3YymA0NW48wnQ
	 mDjt7KO2xKHRgNMxLKim68N6ka28jiNDw5dMvx5hT/bVLXERVPT1uEDYmMvcu7b8uO
	 A1L4X/ooa/eAA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso121089711fa.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 10:54:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFM3mLQcbM4o+1zQCEcP8qsv1xWN/9ZRm0u6ZV7jvQMEdo5ocU66UzWUfEnvUyPmLO8IPWrhTvIZYASKBwssdvH@lists.infradead.org
X-Gm-Message-State: APuU4Z+n1OcrmfWHnwGi4fdKJgcTrL5eJ8rJwqW8Gv9vAylWORCvl/Ay
	mjamqyaSnjL4DakVpT1WK4OafeRUh3GvR0KQoT9GVneL6WgSufj1Uon/hFqpr7a/pMB35slwQgS
	2gwUwYtq5pkeAcW1KS3pQWbG2fsKByGM=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11764395e87.4.1796151246812; Tue, 01 Dec 2026
 10:54:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
In-Reply-To: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:53:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmg2bTG9hYbNmJwfJA9VZo_4EbAgAO1ZwRqyF-NGGiHA@mail.gmail.com>
X-Gm-Features: Aa3M54pV1IkYxtctTNZTdHi6lnMY3y-vV4bJAiAjEbEdWydPKSMO1mh99EV35EI
Message-ID: <CAD++jLnmg2bTG9hYbNmJwfJA9VZo_4EbAgAO1ZwRqyF-NGGiHA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: Markus Elfring <Markus.Elfring@web.de>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
	Dan Carpenter <error27@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Julia Lawall <julia.lawall@inria.fr>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Paolo Abeni <pabeni@redhat.com>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Fabio Estevam <festevam@gmail.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
	Tobias Waldvogel <tobias.waldvogel@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Markus,

whoa! Your patches are improving and much more
interesting!

On Sun, Nov 29, 2026 at 10:34=E2=80=AFAM Markus Elfring <Markus.Elfring@web=
.de> wrote:

> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 29 Nov 2026 09:42:18 +0100
>
> Replace the combination of devm_clk_get() and clk_prepare_enable()
> by a devm_clk_get_enabled() call.
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function =E2=80=9Cgemini_port_remove=E2=
=80=9D.
> Drop the label =E2=80=9Cunprepare=E2=80=9D.
>
> This issue was detected by using the Coccinelle software.
>
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

