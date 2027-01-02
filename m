Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6439606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xeukYu6k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QCuIjOwC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TR8qtFbCFPqjzps3Usm2qNhWalkXMoiOF7NPESCgJTk=; b=xeukYu6kKlILf9
	hU6zn41Wk3QM/G3TC/YS+DTLHddhNgk3Nd/Sy9sOITTz+uZUIgcmdo6pT2NKMIa8Cr0lHHJAaZFbk
	i9kPhhqFbRDSqbAidhBRSK9Cs++TBwIExoa8JePrsR3MgTOEuKvQvyrnNS8Gr4ZtcfuJR8W2UatLT
	m55iqzxkMT1dMz2iWDIFNfo9SM63Km7sbvoyd1j/NQRArOiJZ0+esnZF5wRYaWjjb63eZaqVoHwYB
	ob3ijZSJLjsgza54HIqsL1q7s+sNF7PNuc8WaG6PjVbt5opN9V0o/judgDSv9PEhCV641MhZL4FRS
	JQZ4Eq2ecsXDGdCUud4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Xc-00000002lnC-0x9g;
	Sat, 02 Jan 2027 18:09:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3Xa-00000002ln5-298E
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:09:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13432443AA
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:09:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3C4C1F00A19
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 18:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798913357;
	bh=TR8qtFbCFPqjzps3Usm2qNhWalkXMoiOF7NPESCgJTk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QCuIjOwC8moqvWAd/4NVShGJqwhjocyHld9DU7v0a3Li/5D0l/7a4K7472NyVQBad
	 EsZvXgV3GWWytlJmhUgUp668KhEYhGaGUi1TlGf1ol6vj20A+sguhJckasVcIIjFIv
	 iXG9Z2JrJFl5jydgssdrBqnz1xwD3xQyTGMPazYd35NGS4VqsKJvAmjSX9vQtYT0fe
	 fom9gA1TBMHoEXUbRo+eTXrYIcj/+sts3yw7zbk3rtPr6e+ioImExcuFO3PaP53i/G
	 AAxJ1/c9fC4cUo38QmrDidDVO4xmesjYTAYy5iLeAIlUQE3EJ6H/mKZDUQMfM/kRJy
	 puuibZPxvRJcw==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c33e7716b3so72849871fa.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 10:09:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWlV1SGOLBJau0BGNDVxpwQHvchEbVbdAc1YvrJecyppOS4dfS5cJQuOHZmNzKqR5oRJPkaGlugbF77gl7dqYt@lists.infradead.org
X-Gm-Message-State: AB4q+uH/p2vGdpqwgszLxSFwsw563i6nbzoBQZFe2FAgrGZKgxgt7ReK
	WzX+vRXG9ixMOEy5HKHgNF4EW53F3pZ788PfXnk7PA55TLMy7RzAtkZ8B/u9t7PXAhB1gg+HKCo
	zq0jyF9O5FWT1Ek6qTA9zKtLvadNgKfE=
X-Received: by 2002:a05:651c:305a:b0:3cc:c3e5:6c3c with SMTP id
 38308e7fff4ca-3ccc3f4b731mr25405641fa.7.1798913356660; Sat, 02 Jan 2027
 10:09:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20270102140417.1204477-1-hjf3108@gmail.com> <20270102140417.1204477-5-hjf3108@gmail.com>
In-Reply-To: <20270102140417.1204477-5-hjf3108@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 2 Jan 2027 19:09:03 +0100
X-Gmail-Original-Message-ID: <CAD++jLmGVynzbOqPPR+L-YPs0zwnUPV3PKgckYVCy98q_TiWfw@mail.gmail.com>
X-Gm-Features: Aa3M54oIyLoQteb4T5fzRNkor6euuFhdStxKsvjnKfpUS_2qDDXfiUipQ_aDpj0
Message-ID: <CAD++jLmGVynzbOqPPR+L-YPs0zwnUPV3PKgckYVCy98q_TiWfw@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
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

On Sat, Jan 2, 2027 at 3:05=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:

> Add the PVTMON acquisition reset of the BCM47622.
>
> Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

> +static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] =
=3D {
> +       [BCM47622_RESET_PVTMON] =3D {
> +               .name =3D "PVTMON",
> +               .blocks =3D &bcm47622_pvtmon_reset,
> +               .num_blocks =3D 1,
> +               .assert_hold_us =3D 1000,
> +       },
> +};

Only this?

Actually I added the reset driver pretty much only to get the XRDP ethernet
going but your SoC may be different and use a different Ethernet altogether=
.

Yours,
Linus Walleij

