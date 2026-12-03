Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC26606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ynO6aMiN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCJj7bl9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=; b=ynO6aMiN1fNe86
	IotxRBRNajAuUFtRTtrnWph69Y+cRnkH33+39yD8rIZ8IFklHnyqtupY+Ljp3d6ij6fLG1HWAL5HP
	Y2c2eL7RxnwLuLqsNlw1d36ZBy9/n/khKWXanPRQtLNqUAGOiSaP585E6/p9GuLUPTbB5MKd6bSBG
	FeIbewPJZ0bKLZujERg+6nIeSRHSVPehJqKHOh2Amg6X8jwMVz4+LhorxxLwOZ+VQr5HB3g/ZB4e/
	rFsLb189eohTM5HW6JbreWJAXuR+63M8qaPoKXJc8WVaO69wH4ziQfw8FUTWn60KFMWpwhO6/xkbh
	ykDyB20WqUtHaXH+ebgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2OQ-0000000DtLE-12me;
	Thu, 03 Dec 2026 08:42:18 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2ON-0000000DtKp-1gnY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:42:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D9F584532C
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2FD71F00919
	for <linux-arm-kernel@lists.infradead.org>; Thu,  3 Dec 2026 08:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796287334;
	bh=/DfHXUjfw4ZLQhgTVi5FJiiPD7Kl+JvFYMFiTVAoppA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aCJj7bl9Syap1+EmRF+hrovX5314ZgK30gDAlMhdvF8z1+VlO+LAeJms7gvxsHrE8
	 gseXSeuy2mjyNKn71fqvGHo0r8v2wnsmA53AfnJBTV6RyknALm0c/wCLJ94FbeRyFv
	 TcLE/3FK56nZHgFNrBfipml7dWnBg3HI0R0weK0x8dyvTfMeQPdn/kRjeiAffjEGtt
	 H+5NIqCAlMmZoawmIBlawX4cwsWvaveNnysZr8mAfyggNMkwBz05DykP5AmgieHC5l
	 Lj24WyhgR5d1ZifB1zGqWJ3JGJI7aylyOGuEZIPUbGUnR7UQAo7qrnF5YF3mG7/7ci
	 +TnOFUZ0rokbA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so11375781fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:42:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH//qJ8Q2Jj/E3jsTUcqEj/fZ0th8IIxNHZywoCY0o+Glhx72YzbV7uV/lFnwr2zt9LyMdRuvkE9cV9ItM6I+Ua@lists.infradead.org
X-Gm-Message-State: APuU4Z8S4FQhhKUSdPWpC8zN8EQYOmdfTjIYez8ecD/lCb5kLgp3C3CL
	H3e4SiRKQZfIQR8m08my1BEvgP9QQOKQiodsEh8otrxeTeLKl+R3A50k68tqt0OUhd9o+u8tI80
	6KKOKjf2wSnmL25P0wVirjwvcnMCYJrM=
X-Received: by 2002:a05:651c:a0c3:10b0:3af:9509:95b1 with SMTP id
 38308e7fff4ca-3af95099631mr63143961fa.3.1796287333533; Thu, 03 Dec 2026
 00:42:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-almondplus-offload-rfc-v1-0-703175c6340c@gmail.com> <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
In-Reply-To: <20261125-almondplus-offload-rfc-v1-7-703175c6340c@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:41:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
X-Gm-Features: Aa3M54rhWkkfpqXSEz2bnUqahuaL9GFN5H30HqveGyA4nkC3GmYOnY8ol_VUnNM
Message-ID: <CAD++jLmwxKNUmXPX-3t+ee9wLPRHEps2g0S+c+2CErOO2v3O3g@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 7/7] docs: networking: describe the CS7542
 flowtable RFC limits
To: filipp.dunsky@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, Simon Horman <horms@kernel.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>, Phil Sutter <phil@nwl.cc>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Russell King <linux@armlinux.org.uk>, Christian Marangi <ansuelsmth@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, netfilter-devel@vger.kernel.org, 
	coreteam@netfilter.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org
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

On Wed, Nov 25, 2026 at 9:50=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> +CS7542 hardware flowtable RFC

Why would a documentation patch describe itself as "RFC"?

RFC is just something we tag onto patches, don't reference that
in code or documentation.

Yours,
Linus Walleij

