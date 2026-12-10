Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6E6606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0WQMiYI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGNfoTlw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2oOwJdvGUpz+jJBjUIAAwq4t3+pAyMizitVNs7UYmoU=; b=K0WQMiYI/+b5hi
	iw40nJ0eTcJ4+VuCsJtnO28g4V091/NdLVUzAO8t0avWd7ogHgHJQ19enkQAOJ/EYcr2mdB6MIY3w
	gFk1YONfXlvyT0sriKmZcH9vNCE/qIo8R2qgC0hA1fzAG1NdGv9NAOsOFQXMIItB0e5Zvalu6cZ1S
	mzzv0jE2qlS+fVXK2SZfCuBnqUIM4kjRETYw/VnsGxyBXTac5EQihnbKCLmEOTVwGy/bgf1fWZv+N
	lgsRcvKS2DFh+e2fqA4fvVxlbpLIjWVO2J3NebCQBbsSYEDCJJm8TMcui/IspHTv0erLK866g6vaA
	/NUaZKIONS4fKxSq3yLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmq4-0000000GncH-244F;
	Thu, 10 Dec 2026 22:42:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmq3-0000000Gnc3-1aKX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:42:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 95A7D61168
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:42:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B3681F00936
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942530;
	bh=2oOwJdvGUpz+jJBjUIAAwq4t3+pAyMizitVNs7UYmoU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AGNfoTlw0n3KuYDSLawUXXUpKHhsctn+E0RcLVTv/oJW4tt0qTCTmz8b/80se92b4
	 JQNRR7hXNjJWb9LT8CWPFJNN5QhnOmuyWoSNZ6EVBqfAYMcP1B7OFNFn7wd1tBOfUz
	 f4HoyL9YJU2zvU3eAowgaBTPdhjWOD071AfK4Aj/QeJJIjQo0u/KSMRftXDrdu/80R
	 kCEtAjnfG499Y7hBQGBnoQXFZzeXPLYmNpf3ArycF9jajowd2sewwfa22g9iVrEOw9
	 LJoqjS1BsQLcNHCtVrEcfD+qAqD64FR6pzz5f4Pc9FcZbr+gjnn7Gadj8fZG5guwF0
	 41aeWAz2Bu35g==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03e9a2e78so2998281fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:42:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFdIfeLnwkLVlwkJZEelWDBI+BRSk4O2q0IJzjw+Fq2JktlyIQp1K3IEnICQmj01zzNI1/NWyHymiGm7Ey2SFV@lists.infradead.org
X-Gm-Message-State: AB4q+uHfVDB67hIbXMSkhMhrwkIPZtuXQtnuzZ7yNhiajkZ7OwOzwN/2
	URCFWtSXXrOH09tyRH8+fOpQxSGsfkR+dZzcqKbIRC8OOWJF80uTDpSb5P6CcEIlkOpiH89Wc4s
	xxDIuY035lVnFoM0xYDSG3L/Cz6UTPdQ=
X-Received: by 2002:a05:6512:3b89:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c5054e5cf9mr141938e87.13.1796942529132; Thu, 10 Dec 2026
 14:42:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com> <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
In-Reply-To: <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:41:54 +0100
X-Gmail-Original-Message-ID: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
X-Gm-Features: Aa3M54ppSQ1WBAMKp3TRUakGijyMIYx3ShKoA9sDZ_vMU_UYQz1CLLsnsJYOIuU
Message-ID: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>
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

On Wed, Dec 9, 2026 at 3:26=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.org=
> wrote:
> On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:

> > There are handful of drivers perform the same check in different variat=
ions
> > over and over with a potential to make subtle mistakes. Unify the check=
 by
> > providing a new helper and convert a few users as an example.
> >
>
> Does this series have any dependencies? Sashiko failed to apply it. It
> looks good to me but I'd like the clanker to sign off anyway.
>
> BTW Linus: is it ok for me to take it through the GPIO tree?

Who dares wins!

I have other patches to these drivers so it may lead to conflicts.

What about, you try to merge it into linux-next for tomorrow and
if that conflicts please merge the base patches for gpio on an
immutable branch based off v7.4-rc1 and send me that branch
after merging it to you for-next and I will apply the two
pinctrl patches to my tree after pulling that?

Yours,
Linus Walleij

