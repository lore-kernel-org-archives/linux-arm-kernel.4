Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4E8606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 14:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GTRxOYiQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIL20n4M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=; b=GTRxOYiQCuESOx
	Ai0TWcRsUHyz3qdiDDyIM8vDf2QgFL4QvixD+oVThyGqfpbR+nNfm7yO8/Mwwpy1NIqrYG05dI9K5
	uQ5h2+ZaKEBspyFB85jpKuQW75fjmKV1IXGNKURL7z1nNcc64JZQrc7MNuUMb0LaL5GTckKqqw3Dq
	rCA5gsX0IuLBpIohUsskB9q6MkSaW8OllyRE5WRRNCF9raIlK1Z2YNFkH906ceec6E7SUxoNVKORf
	wz8BFMc4piOrIkMPk7wO67rClDH23gOKs6aoLkaZZ6RcWEbchanpnUn4Y2He1+cBvO5i2F2qLV88r
	ZOCjPIlfDgK2ZMfSSoSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNgU-0000000Dgby-1BFK;
	Wed, 23 Dec 2026 14:51:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNgO-0000000DgbT-0Iu9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 14:51:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40E3A6151E
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:51:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC10E1F000DB
	for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 14:51:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037471;
	bh=mNS8vM7qFviYY1cr4sV61IWmfm9vWv1gbx8b0bsDV2k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AIL20n4M0hbk0darGSnmA/etZv1y7aUCsnriKpOWxvjYnJal/KZaVrIZCYIlkIfv2
	 TIxl/mZzgzecIa41uJY07VmDvf472gDe05rgaK3amkKCPq71uypxanRw+tGWwmi9/s
	 OlF24sKhh2cGrJgn5+sKzC+/MWTSCshGttwgekx36oxciblgEZenZQkOgMupNRXhWT
	 mjiSEYKTFTl+x184zoceqyYb0LVmDspDSgtxW79+uw4Rke8aci/PM3yGFCI2ZNsYSU
	 ksp7F/p68eylhWrjnVBiwIp0AEFnKlRhwO8xPETdirEZXokxEeOypCC5T8UxLIwTnB
	 IWExoQI0iVjjQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so1038023e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 06:51:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgdYGkDSYAopLIUEHJvfLxnlO5OrUhf4HUldAYJya/0BHaFJIG/Ka5QdUt95MU+Px9wdkKsK0Q0j+KznYRxqyA@lists.infradead.org
X-Gm-Message-State: AB4q+uFUFbskoBxUAl6Kx+RZQ3cnQcaUiQlUEmEStZYmJ5U7oSCWQm51
	H2HcWmg3YNYcFGZUlHPAn6AHAPMql1KehBKW6tcBR5HtFSHKy9Qxr+ZvMkUVegrAZbxJgtTIdnJ
	QLZgnTwi925svtQvXKUmvjwpQo7Ka59c=
X-Received: by 2002:a05:6512:3193:b0:5c5:4c60:d528 with SMTP id
 2adb3069b0e04-5c5a3cf824bmr1528125e87.22.1798037469776; Wed, 23 Dec 2026
 06:51:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-rt-gpio-nomadik-v1-0-20f2845369c3@bootlin.com> <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
In-Reply-To: <20261218-rt-gpio-nomadik-v1-1-20f2845369c3@bootlin.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 23 Dec 2026 15:50:57 +0100
X-Gmail-Original-Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhZX3Pe_aL_8Gz5o_uEZ3VVMofSqhoQTUFnRnl6GnwZbvyjb-NOnewqxw
Message-ID: <CAD++jL=P4k_KaHu8bfcZaF1k62DUoot-g-xVpYP7+yjxSh64jQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] gpio: nomadik: make nmk_chip->lock a raw spinlock
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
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

Hi Th=C3=A9o,

On Fri, Dec 18, 2026 at 6:51=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:

> irq_chip callbacks cannot sleep, so they cannot grab nmk_chip->lock
> which is a sleeping spinlock with PREEMPT_RT=3Dy.
>
> The (naive) fix is therefore to turn it into a raw spinlock.
>
> nmk_chip->lock is protecting tiny critical sections accessing hardware
> registers. It is all quick and straight-forward code.
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

Surely we should support PREEMPT_RT!

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

