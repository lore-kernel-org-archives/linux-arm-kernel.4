Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1218A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0vslYh82;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLAA+rF6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=; b=0vslYh82RqVeEK
	aK1R8VZuLnR9Yw9eR15+nkYgvAk65/iPHQQa0XJ11ZzEMzSXWw1nwKUu2Ju7iceu3S4zkcUDJMxxA
	ZEiUkVSrkuv+huLEglnxPfZTPQ6OCvugU9Ftf24uhmhPvNE07i7l/rihldr6ipWzRi3S9oDSlTJgc
	JJyKApdyhVP0r1f0rqOfOL39EJa6BOGA9oGXJ7iwjC5QXC4sFQdHOap7iZo+lbB9F2yWFEUHPirPe
	4ssMTmF6bmqIDAiF/8ezcj81SUD12qB6pkn3zcAIe5zMGDoFO/PpK+iqKAssYEFwt/Zvjghm4BMyt
	pk6Wf9P1dct+Ffxzls6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj1k-00000007ofb-3F74;
	Tue, 08 Dec 2026 00:25:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaj1j-00000007ofU-0J7c
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:25:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40CBE6231E
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:25:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0331F00A11
	for <linux-arm-kernel@lists.infradead.org>; Tue,  8 Dec 2026 00:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796689550;
	bh=MksuCocDa1b8pbFeapooDRDQehwfRyi86Ozh9JCapnU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dLAA+rF6TwCKNi/hSdlLqJD0wmU/WOQCQXFH+momD17EfZg6w1Kmm/dZDNpYwq1/L
	 ZtFXx77McfjRq7a1LmBlk+6ZIvK3uHUylkM87ywmo8jofKecDQ3F55L0KzWMM/lAUM
	 cH0Ja/ccNOV5WY3ruznKc0V1dLW1KkoB1DAbwou37d2VEqXMp8D4aUqmFNKSbvmiWv
	 C/KURTkClhbvm4VEDHNEX585s9eeWQKvuOegi5QMcXVpHOk8272+kYhsuNs/MM8Vd2
	 kuZxDZJ99hkAggW4JpiCB39C1tVfZg2xd6bd9sVV0tfItOme+AidT9MDVDZTpXYSRn
	 8jt0uJarkrPsA==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b01c2f2aa1so17982251fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:25:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHSgpMBX2kw4OZYYPhYIfEpyXaruQQom2skWq6BwN1cmtrY21HPKSocgAA0OSv6qotsa2QzwREP9VgaGz1TaXB3@lists.infradead.org
X-Gm-Message-State: AB4q+uHrTzfMszMEpZpqK7exn+nrQlKc29AMavmcqgmP9jPJovwjzaMX
	dSmif4R6YjGPJ4unDGTMrSXBUOPgnVptOq6Tp3V49yc5mPvl64DwOGmTz75ErtmWmto1aZXwRlW
	Rlos2v3giZOn6j4UmHIgW+L9NBrd53jU=
X-Received: by 2002:a05:6512:3a81:b0:5c3:9ca4:bf60 with SMTP id
 2adb3069b0e04-5c39ca4c13amr1480504e87.15.1796689548765; Mon, 07 Dec 2026
 16:25:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207051459.576858-2-krzk@kernel.org>
In-Reply-To: <20261207051459.576858-2-krzk@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 8 Dec 2026 01:25:36 +0100
X-Gmail-Original-Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
X-Gm-Features: Aa3M54qhjQKbRn-EC_CZOsVRUx6Sb_8CebcG5pZ6slE7OBJq4MNy13nRTghhrno
Message-ID: <CAD++jL=iT6-qSJR5ufpSOG8gq6TcOEn5ZkFD7MYSGip+X2oXjg@mail.gmail.com>
Subject: Re: [GIT PULL] pinctrl: samsung: drivers for v7.5
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sylwester Nawrocki <snawrocki@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-gpio@vger.kernel.org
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 6:15=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.org=
> wrote:

> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7=
e4:
>
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/pinctrl/samsung.git tag=
s/samsung-pinctrl-7.5
>
> for you to fetch changes up to d795f062a8d693600b8bda45ad820ac39ef2b9e9:
>
>   pinctrl: samsung: keep bus clock enabled (2026-12-01 06:00:04 +0100)

Pulled in, thanks Krzysztof!

Yours,
Linus Walleij

