Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2153B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 13:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PdKBZPtg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oj2Rkf2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=; b=PdKBZPtgj1R6Me
	GRdosCEf4PLX10gQOMH8O3Ss5+tdc3VvRsqk9ihqekaPyYfOGd8HY4jdb9K5qWxYAhbwXSWs6ycCM
	3SqnHaS6MY0WQ2PyAtF3af3rQMO2biGeTV93rYtfZofJynxg+g47aETg4M2bzNN7MHEexuBXhVI/D
	LqlT7BFO9lQRrvS3Fo5GcJlsO8q19OKPLy+AcXxsDd4lh/bw6KIk6Y2hi3CVx+MFpohvq0oNpQeTv
	ltnkSsKk0Uiu6uDdNBfoy3SOMmo0Z1NEdaHzYM/5j8yjdrk1PtLuDmK5oBwB0K6zQVGv0/aEtBY9+
	E4FqwzBHz9hEGx1jqHKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRpP-0000000HTmP-0XTW;
	Sat, 26 Dec 2026 13:28:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhRpL-0000000HTm8-08bL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 13:28:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7197D4417B
	for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F10E1F000E8
	for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 13:28:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291730;
	bh=9l5Vq/+42GZX0yFDQFFS655EkgZZaErmJmwhgNnb9No=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Oj2Rkf2WGflhnT1G0w3AVhKMVid/Danak07p83kMfL9MZvWz/pwKmZrxjcHt7GUo8
	 KjQ/6HnCxMeATMmRNpJKr8JXcWh0o6MXs2yYpA1pQnBPW6HTsIrmVJwjbCEerLMLcq
	 Iq3dfm0mWK5Mxr09U+gwGLuEyvmbsOatv+YbMzUmGLcvo9qz0mO/BaUljAbX7yJpZl
	 qU/fEm7sv//PrbHSWqVE8nnM4DVnEs/dGE8pzs7nzVsM5/EMG2A/vwgScOnlDauzqS
	 KrA/gME15zBSQDTOeT6H2rwAB5Ze1uKv90Q89+gKJ65V3pjy66aCNQ0MqxEFLuD907
	 0Fg3clM9ZTY8Q==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3be89e2dd94so28381771fa.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 05:28:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEypHUkEqpJrv8GawVLEzx+0Zeu0tNhy54abBz1AFB5+EA6ZTnIAwPr2N3e178m80IdV3f+v2ER7UK+PDzdSyX5@lists.infradead.org
X-Gm-Message-State: AB4q+uFQ+qN0sT51GUhhu24gK2QSbRH5FTig7ZTi1eiIHWyk9ojwB313
	J5mLpMeKq9eaozHJ5UGS6xyXc57PihKYJAFtwhbiwBp+oZ35yYO7TqrPck4cBvnmk2gVJiq33Ra
	aXgQrBMeavPSvX6fF0Bna5sFqtzmclbM=
X-Received: by 2002:a05:6512:3c9d:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c5a4013623mr3362815e87.57.1798291728995; Sat, 26 Dec 2026
 05:28:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
In-Reply-To: <20261224-arm-lazy-preempt-v1-1-979aa0a0a7e3@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 14:28:36 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
X-Gm-Features: Aa3M54qerit4A-9cMcrBzOlQrdeV4jSGdi_IXA7XTN4Io7j7Go4qJw8hgXQBKg4
Message-ID: <CAD++jLm0nWCBT898LJe45mZj212ereC8Aq42CxcoKAgsnbthhw@mail.gmail.com>
Subject: Re: [PATCH] clocksource/drivers/sh_cmt: Start CMT1 early on R-Mobile A1
To: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, soc@lists.linux.dev
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-renesas-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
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

On Thu, Dec 24, 2026 at 6:20=E2=80=AFAM Linus Walleij <linusw@kernel.org> w=
rote:

> On R-Mobile A1 both the CMT and TMU drivers register at subsys_initcall()
> time. With PROVE_LOCKING enabled, boot hangs in the RCU Tasks self-test
> at core_initcall() time. The first grace period can sleep for HZ / 10
> ticks to recheck runnable tasks, but no timer interrupt can wake it up.
>
> Enabling lazy preemption on ARM exposes this with the default preemption
> model. Full preemption already triggered the same hang.
>
> Set up CMT1 in the always-on C5 domain from timer_probe(). Register
> the clock event at early_initcall() time so that the delays between
> register writes use the calibrated delay loop. Reuse the running timer
> when the platform driver probes and attaches to the power domain.
>
> Fixes: f5b2b08e7157 ("ARM: 9529/1: enable PREEMPT_LAZY")
> Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
> Closes: https://lore.kernel.org/CAMuHMdV0dGTFA08beu16LNS28RHYY6yDjjmuC42r=
P4izMTwddA@mail.gmail.com/

Forget about this one, I sent a v2 in a series with other Renesas
fixes.

The idea to initialize timers at subsystem init time seems to be
confined to three Renesas timers and frankly I consider this
a bug.

Yours,
Linus Walleij

