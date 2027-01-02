Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059AF606A684
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T2cvlhS4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZigZNY6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8j2rfflsoKKQHPeBn73BWtGL24kR6zyzWBEK6GIHGlA=; b=T2cvlhS48m+Ikj
	W71/muaUiI7KE2lEybMNS0Z34A/U7g2shDtCAQZ8JUTEszorqvDmra2OEAZMgTh5w6U26x64t/CGf
	V6aWvWfrqd82AIHlaaNxQXuu33dzYtMS4GVfflbTmZ99cchLQwRq1oD0G3QTiGr0uAdCmvnqDiLMo
	asc1HwVv19Or9w7lcyc0lUcaPcaf2AVckDxVBHY0aH5udpnhkjYiYiqXMLvonvMTLUjhL/giP6GA3
	R66GWOwIAlJ754M+y9pUuxev4KXEdk27KroXH0FRhs33jD8JpZlJLtJ+d1C7y7okQWXSFUKpzQscL
	FbT95oJKK1Mq6Y+Cuj7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3af-00000002m7N-3yih;
	Sat, 02 Jan 2027 18:12:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3ae-00000002m71-0DCn
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:12:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B90A0443E3
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:12:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9753A1F00A3C
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:12:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913547;
	bh=8j2rfflsoKKQHPeBn73BWtGL24kR6zyzWBEK6GIHGlA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZigZNY6sXH/aKrwFEySHTOKhejEq28/NDpC7nnPdT2c9+2ni8MTAb/SvcrfFAb36G
	 pFolTfl0jB2lJBjRMZW0daEuc6l0XWkhQwka9WfQfYTWB9vuvlPRMr3pTK8np8A+ef
	 ZnziuCiNex0VeCKmAHPuXA/e7AdRqUz8QMsEnW80g5fgu54U3DyE7VcCQQ7ruUFZlQ
	 duedhsNTvKfYVZWepJCm967JuwZfTPSqvZ5f9CvTcL+IbWDxFS0U2my7KwVlkyyS39
	 7/2WBL0DGCJ84zdFUcmUdx3e4++1XESx80kUKTGfi89oWggvnAvxMh7MkR2qxuxqGE
	 xHEwBIH6jkgvA==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3c3506ec257so66954511fa.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:12:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQzD/KHoir+lVrFJP1u55cucA6YVJCTjyQ6v9/jLhtTHlwcNwrzsQaYoHy5rd9uhB+3ZuQdoCelVlLFAQHRIKb@lists.infradead.org
X-Gm-Message-State: AB4q+uEhzAmUIYn3OGWhtQTpaGWvCA6bNaM5iUCb2WI03EO0L2Bcz00U
	Yf3zgU4VadTLSACfU4SGOGrFQNtr/SiFNh1cCtophukeyL4ismWYWQ2KoxlAQAV1tsIGVF+TbOr
	H1PUBiGFiFAiuWMcMp3jh2c9L94jodXE=
X-Received: by 2002:a05:651c:b08:b0:3b7:eb73:b949 with SMTP id
 38308e7fff4ca-3c253b5a237mr84442511fa.11.1798913546349; Sat, 02 Jan 2027
 10:12:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-8-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-8-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:12:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLnMNzGGkcx2SnxpSADNg+JZOmd4KYGaiWzsdG5BRB0DRQ@mail.gmail.com>
X-Gm-Features: Aa3M54pZqn9WtsBG1dgtePwHAFfF6r1vSKa5cv0DG6r2CadQEPBXEoMVWxuu5go
Message-ID: <CAD++jLnMNzGGkcx2SnxpSADNg+JZOmd4KYGaiWzsdG5BRB0DRQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Jan 2, 2027 at 3:06=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> The BCM47622 has a PMC3 complex with the Power Management Bus.
>
> Add it with its own specific data.
>
> Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

