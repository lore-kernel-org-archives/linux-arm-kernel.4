Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5488D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PBH2+r8d;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgzRZ9mF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=; b=PBH2+r8dQH/AGp
	QTwFztHt1yNaQXu8WQ6bew60proHeBuZeKLiGVZZgQVaqNyHac7zpm0FY403+vnSWW22oRFIGSI/i
	Z0LMKEqZiB1z215Rlp2pxECtpdZBL/WPCq8K+19xWhtu5WiizbPsufgkYhV8QXagPeisK2+U29QOy
	v8H0X77z0InyUeaLgVcuRQu8OZ8A1LAwvIFQELZkYnFP+Mtw9pYxH46FvwOX31bwDXrnn2n7fkl1B
	hM0rluagOcr/7ZRrTrXJlFYK3eWm5eNtaDYlM8HY7yZO6dZ1ly9wib9uOIWg5vPcEndDu9E7cf2vd
	Za27eRv/h7Hv6NueATsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfCF-0000000FXNz-1ZFM;
	Thu, 10 Dec 2026 14:32:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfCE-0000000FXNS-0HZP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:32:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C5CB62A0E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048B41F00A10
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913153;
	bh=ijiV58pLm8g3lNLynPVQ0XOAObz5bGtbk8LAl+kV1VA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OgzRZ9mF12dRwXeTsc5hFWdXyqoCmPwPsJdBFHTgb8gNpghOSDxZBU5EZDJ5BEPqS
	 vxxXB80o4KX4VaARWhp/zSC9+06luZoHA/jq/7dUF+QUVAu4tlbNcXuNkzgJ+kx0AY
	 RFllxVZ0XKySs0q5f3oRGMdYm2zPJaNFIMbtx8s8K6URlIDolyGsmyVDy3djaGjXyF
	 X0krzA97wgZsmLhKDOCG1fLehNqszWnExZO0YGCNAL1Y0AK051S5uHsCRJu7xsfiXy
	 1jIHjffHfwGyox32WWkKLO1LagPokGyuw6gYArXnhr5gcQl0O0NQ144Wa7L3rHJZlM
	 Om22FqKbtLxhA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39fd557d5so1690735e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:32:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEUKf1uESHmtm3vKMFBGcvh6dtK/QQrzFckGlfIgY+CWplNuhChd6+eUEGtmb0BxctB1DTX/mS5MSsiWGzxWryZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGeVrrw3T8xtVQY7zDQwkSdjmRGAnUgta+XF/59vKMOrewanTVZ
	yzMkbCoiIEX3FX8oygRAIGmGyagRb6Uc9Z9n+Hyw8P6sx+apxlosjjVYBBRhBV5Vq+SlV3waJIB
	hgXJJY4QdWYyDRVe2qaxzO1DFWSsZ2Mk=
X-Received: by 2002:ac2:4e13:0:b0:5c3:6bf3:3a73 with SMTP id
 2adb3069b0e04-5c3b4c805femr1387858e87.55.1796913151810; Thu, 10 Dec 2026
 06:32:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206172052.3906812-1-irogers@google.com>
In-Reply-To: <20261206172052.3906812-1-irogers@google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:32:17 +0100
X-Gmail-Original-Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
X-Gm-Features: Aa3M54ojDJHZJKJocyqnPa3pPKBj-INsZPEJwEdZ7bnItG247xM3O1SUI6ZXGQI
Message-ID: <CAD++jLn9gwz5yfj64LGgiRwVJYsw3AtSEGGN=PtOK2azqSXXmA@mail.gmail.com>
Subject: Re: [PATCH 0/3] pinctrl: Set missing .owner = THIS_MODULE in modular pinctrl_desc
To: Ian Rogers <irogers@google.com>
Cc: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Neal Gompa <neal@gompa.dev>, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 6:20=E2=80=AFPM Ian Rogers <irogers@google.com> wrot=
e:

> Ian Rogers (3):
>   pinctrl: apple: Set pinctrl_desc.owner =3D THIS_MODULE
>   pinctrl: max77620: Set .owner =3D THIS_MODULE in max77620_pinctrl_desc
>   pinctrl: bcm4908: Set .owner =3D THIS_MODULE in bcm4908_pinctrl_desc

I applied all three patches.

> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
> prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d
> prerequisite-patch-id: 26f9350dcd783c8ffcac88f7e3e2f1d028a199a5
> prerequisite-patch-id: 982ad0108955f86a3cdc1e2cfe8e15dd9574f8b1
> prerequisite-patch-id: 78896b3cca0ee57ee1f3b5e933db6f5418ab9733
> prerequisite-patch-id: b9293b0b5bca13bafa0bf5eda354a710215d8ebf
> prerequisite-patch-id: dad780e4bdec405329435dd8fbadf4b4b7ba5891

I'm not a computer so I don't know what to do with this. Let's see if
it survives in linux-next.

Yours,
Linus Walleij

