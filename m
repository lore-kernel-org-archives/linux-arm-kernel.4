Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7396F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:56:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EQuDjFfC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m321qajs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=; b=EQuDjFfCqUKWO8
	ekt5dnUditQ3AQemcKTai6L1REA1Z2+qvmojchq2AU8sxxbHVC+waVe1ml/vtNmCZr+UCxd8ZpADf
	ZWhVUfd9QBbZ94w5ZVmfWyUkpm9kxOgrRW4Cw12i0Vfujg5sISR64fj/FJgzJJ80EFEWgVgPFsOPm
	+JedamTxDMm0OgQlXUE6UBLy3gTXclkZ0pI0MHCBoOquHFdWPLT4B9PdqZX4kBoTrPm1obD5jaea+
	ZtrSQ2oxAiR1bM7rckCbO3+6g05t4YxgsNWbnt0uFFgRYbGxHuHUFV6wUiZ5r49ecwFWwwoQSEpPK
	DfHRpiOqa+T+r8M8AduA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn4G-0000000GoHs-0ujZ;
	Thu, 10 Dec 2026 22:56:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbn4E-0000000GoHl-1SUR
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:56:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5E123605F5
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1392D1F00A06
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943409;
	bh=r7w/FQKKB70QqHS+egxYkvHnBL2runldk5tiwcQIQ5s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=m321qajsvq/6IvobxqhkRZcoDq4Oi2a3gvpVSnrMkEsHhyvt9cN1ZImXVKZ9lkAMR
	 oOABlVy5yxtH664eMTFEFAkOh/+1/lR8FcwcRRDat53NQXeyXlPh6fL1aZWAj/RwGm
	 RVc05gXSIKljphglHC7uJ2A9ie9LNtyqYZMDUZOB90oRHSwBZHOoH8myzPC+1FNUTo
	 LnFDGZgdKZbPAvf/8RXhjM7i5OAL8Gx98lop7P3ZfR5A+dfsno29tVhMgaFT0QiPHZ
	 JD1UwHZHqlZOkvifZLkvz11SAScxk+TQRApnwOXGSSgi+wI6NPRdP6OaqtWiJdFsI/
	 2BAznVqC3+HhA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so3471111fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:56:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnZYNUp8iSDXUmvGaTtk6qZMbobHgkd7n6NvWH3HGwMHUw3xiUhTfNAn9mJ9jd4sBtwd9jMFsNcFmziw91/VO0@lists.infradead.org
X-Gm-Message-State: AB4q+uEGEcd2kSZ5ZNKTONxyuUhCgMsYZOkGXqEIgZ1WkJk98foHbpvw
	tRm40ytKhcqblvznHmJyZKFqChTh+ewI87j0ud0svn8/VeXi0cGoNxnGz1N1ZZ4aywGygWovPMV
	swG4mwh3iYaZQiOt6Dhs/O0yTuECaBDc=
X-Received: by 2002:a05:6512:118f:b0:5c3:a7a8:7a76 with SMTP id
 2adb3069b0e04-5c505561c5dmr139474e87.39.1796943407880; Thu, 10 Dec 2026
 14:56:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-b4-cs7542-ethernet-v12-0-388c22942101@gmail.com>
 <20261209-b4-cs7542-ethernet-v12-2-388c22942101@gmail.com> <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
In-Reply-To: <a85347c73c0d023cfa1c0d0140e79a84ae9d69df.camel@pengutronix.de>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:56:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
X-Gm-Features: Aa3M54q8FvxWCjE_p2ii0u6O3P7lwHg6er9rMG--BUO4Qly4DAJM76zION6RosE
Message-ID: <CAD++jL=amcRugWKSQBSfSTZ3rvS8Kd+JYjvRx6KRu9_J-r-fVg@mail.gmail.com>
Subject: Re: [PATCH net-next v12 2/3] net: cortina: Add CS7542 CPU network datapath
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: filipp.dunsky@gmail.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hans Ulli Kroll <ulli.kroll@googlemail.com>, Russell King <linux@armlinux.org.uk>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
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

On Wed, Dec 9, 2026 at 2:01=E2=80=AFPM Philipp Zabel <p.zabel@pengutronix.d=
e> wrote:

> > +config CS7542_ETHERNET
> > +     tristate "Cortina CS7542 network engine"
> > +     depends on OF && OF_RESERVED_MEM && HAS_IOMEM && HAS_DMA
> > +     depends on RESET_CONTROLLER
>
> What is going on here?

To me that looks like what comes out after a few buildbots have run their
otherworldly randconfigs and reported build errors because
this doesn't compile on UM Linux (which has no IOMEM)
and x86 (which has no OF) etc etc.

Yours,
Linus Walleij

