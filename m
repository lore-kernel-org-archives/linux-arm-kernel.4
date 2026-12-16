Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650BA606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 21:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uT6H3HGS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqJ5vSd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=; b=uT6H3HGSI/qcUQ
	HVfoeWT7q0REGgzEAMZbhVVcaTMjBDCk+DMH0xRMpVWjIxCO01m3MFAeLI8blzfSRzo/5Zq+K8cgN
	dEmEEZg86aaXzD3TVqBiuBb/9LxCU2d0zxxCUbK4129GaSOmjbYN1Ce/D3gASbxvGpC7c3YoScDdM
	xh6qEHhL2XdPpOgbvKctv2B6vEZsuAXE8R6/vugvBGNcHWXp3SYgBs6hsamRaMP2YBNARYdVVboG/
	KZnrJQJb0uXglm3/ohzQzXec4A2mTFw75oZhxGLw4ey1w6+xl7WByGREiSA+w9L2FN5KfrWAuVXpF
	UOs8hHqpvovhc2GOdgkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw7X-0000000FAUH-1jzS;
	Wed, 16 Dec 2026 21:01:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdw6v-0000000F9kw-3MuW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 21:00:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8CCC7468EC
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6897C1F02825
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454829;
	bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fsqJ5vSdZiKXzNTIhLt/X30/dm1vwEXoUz0j6/H31d38QWSqpYtCGMahS5VZNlTEy
	 9ILTICILSqEvREhJjXELhWPksEocg0f0kbqfvBHgnbzHm01edjqeHIqbwuTEyst4YC
	 WX5w+Cxsn48yslLtgj/YbruORK4iDfT9snbFE8ZbE2/4ZarraXh2GxxklWWKVcmfhI
	 IYsWYu63cFjtgUkmRKTFaVQLxcCWEnzSvzQwtXeGaj0CH2hkSGfu2RPNoiZ3Smghb4
	 7uwi2oNXW7spadt2k3QWvxlL1Lo4zuINkRhzQDN51+ok2EUdahe3Ww1dGkqK4o4JUY
	 I4JX79kJh7Isw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso957191fa.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 13:00:29 -0800 (PST)
X-Gm-Message-State: AB4q+uFZRvdEd1lEGu7LLYGHVTaiZIUkljJXeENSwKeZ1VaRON5JRLgt
	SnJmyPQ/Y5ImXe1RKF4/CpXqyK0A4+meZ648lRuFTYW0I0dsf7ho1SPzKQYSjWVwte271Nymz4e
	sFk3UO/5WbbizEYKGcpg/KK1usS5XGyA=
X-Received: by 2002:a05:651c:e0d2:10b0:3b0:48c1:f514 with SMTP id
 38308e7fff4ca-3b9ca2c8e10mr8356861fa.27.1797454828115; Wed, 16 Dec 2026
 13:00:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
 <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com> <20261216203107.123295-1-wafgo01@gmail.com>
In-Reply-To: <20261216203107.123295-1-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 22:00:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
X-Gm-Features: Aa3M54raPFv0ejBsATYVAc38SYf31cRekIxJwmKQX2dd21UDGlTVJGsUJpTTV6Q
Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 9:31=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Not yet, and I should have looked earlier. Yesterday I sent a series
> that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
> with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
> this, so I withdraw that series and add the BCM47622 to your driver
> instead. First the two WLAN domains, the WLAN driver needs them. I
> will send it after the merge window, on top of Lee's branch.

Aha I see, yeah for v7.5 we have an entire PMC complex modeled
the "righ" way with MFD core device, reset, pmdomains, hwmon,
clocks and all.
Series:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator.git=
/log/?h=3Db4/genexis-xg6846b-bcmbca-xrdp-reset

I think these could be massaged to handle also other BCMBCA
PMC/PMBs with a few new compatibles and patches to new blocks
here and there.

Yours,
Linus Walleij

