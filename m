Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF37606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vLeXQm54;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D6NZ4ye6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=; b=vLeXQm54NrPzSf
	fQ42anfUDGMLn3fwwUSFcIvSTK/BCkzEre20DKiEkKZuHoU/EYlSJLrrgQHl9SA32QPZyJZBsvRUX
	e6k9WU4sBpqGj+y34420Y/vufLEDxGYdPxVoRIYlYUZurCz55dv6JkOurO6UCmz4Ns1Q58a6HYytQ
	C3Jy5DdiMbJFMb9+ejUYCN9Kw2ZPkKw4OAqCRZG58rx9F6oKog7Jgtlk7TYiHrj7ku/yIyzZC+CqM
	NDEFXpN3KneEdLXxJfLOB+El8eae8IaBZwNv7ocRR7b5lyvsCMOxm00rBKP3lVxqS/3n85LvkHrbA
	Z065iyodXvKo0+2/g9eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVj-0000000FIPJ-3bvQ;
	Thu, 10 Dec 2026 13:48:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeVi-0000000FIOY-3rQT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:48:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8526C458EE
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650DA1F00A18
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910518;
	bh=8AyYUb4yqX/I6w76+pTeKhBB7wSSDUadbEEL1eIQqtk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D6NZ4ye6k9Sy/VlvjVsq6P0uXVs1b/P5OT8TSYBU+QrtLRGfUQWc1WeaPqaELyr3j
	 tC+8H+s/YTw4nTcsniH5eyQ/CnWInZC9sCqIGPPBIlakBFCkMsQ4x6bz/H6sBzpyni
	 brJn5lLCzIQa6+eJPI3XBaEnlWaZz3KeXnILl4ivXzAS0A5K6a9PL2fattmbmyimaP
	 BvL1/jJ9LOtgaCuGqfaGbCd7tklndYlxnH32///7pzOwGM1GWtbXH6l0+cxn4oKpV3
	 ABayR8szSctj53XoZnUdeY7zW+Ir66DVDgiGhnovpDWHGNqQVJum0rNmnSRFAayoCg
	 saUI5ckfN2/8w==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso541118e87.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:48:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHE5gZRpSZPSSu0XWw3bFseUU9GbZ1x27JnhndhdRk8aoGuGp0oi0dM0R2zU0tBzG/J9ig3pd62YPntmburYTer@lists.infradead.org
X-Gm-Message-State: AB4q+uFdT2cez9sVhvCVkx2pnBrWUjxAYkoc5M78x5yzCn5WX30n2z/j
	NnXYJAaAhC+eYXX/XM0EUKS6fQp+ZYwP/gwk/Rmb75ZHCKjCO0ZudvNdhBS7m84ovReEjt1Vtgz
	uWzHax+teKtI9bd7503uwvPvaE9QBWL8=
X-Received: by 2002:a05:6512:3054:b0:5c1:488e:a069 with SMTP id
 2adb3069b0e04-5c3b4b31822mr1803274e87.13.1796910517148; Thu, 10 Dec 2026
 05:48:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1796203691.git.lee@kernel.org> <f9d705abea198f76ecff99e40577e7de5a984f1f.1796203691.git.lee@kernel.org>
 <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
In-Reply-To: <c2218c6b4470ef6933bf674f66d72eaa370f7cf3.camel@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:48:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZyGSGOnddimarLUkv481mtT67jtAsTc2_WBRXqXWXcR6ZyJqrDF-EjlE
Message-ID: <CAD++jL=X-CoY8YRSTFios76mA6uWq6CjKT6ngptgoCGhzhpfMQ@mail.gmail.com>
Subject: Re: [PATCH 01/12] pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
To: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Lee Jones <lee@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ju Nan <junan76@163.com>, 
	Fabien Dessenne <fabien.dessenne@foss.st.com>, linux-gpio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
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

On Wed, Dec 2, 2026 at 5:14=E2=80=AFPM Antonio Borneo
<antonio.borneo@foss.st.com> wrote:

> I agree, this change fixes the case of incorrect values for the DT proper=
ty
> "gpio-ranges", values not checked by 'make dtbs_check'.
>
> I thought we should trust the DT as correct, avoiding too many checks in =
the drivers.
> Is there any news I have missed?
> Or is this a special case, as it involves a potential out-of-bounds array=
 access?

Exactly, we mostly trust the schema checks, but we check
out-of-bounds in code as well because otherwise malformed
device trees can be used as an attack vector.

Yours,
Linus Walleij

