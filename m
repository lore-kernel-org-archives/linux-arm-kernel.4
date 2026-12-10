Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8525C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 21:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a3FkNrXv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ha7ZUl6z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=; b=a3FkNrXvL9xFge
	NyAPhHLJCvBrdVpocu5wiDFTJje3fV8LwRiMtdrFVxAzBTxJKLxWm/9yjxvYSFE4r3FYSoQQmBx3X
	y80E/M2TT3XJHIY+GnIGucWKDrF+5PkV0FP9g+RVDOUwmzfwiStz/AO8q8BGbZvfM8CFiE8yKFyjF
	vmU9LOLtLmkcSOrmVUjdiYFDCzfzrRNU/yblJVYNoP5xNe4pOkZZD/At8wWq+GQge7m8gSxie7R9+
	Hc14nyRzK9INML7cJolEXc4c9177C1iiiXaQue4kQL4XvRHBqRcu9OmePqd/4+FaxIsTkud+HqHjL
	9/kNMOr0Ov+GQPnt6+bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblIf-0000000GdAg-1gYn;
	Thu, 10 Dec 2026 21:03:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblIe-0000000GdA8-0hO8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 21:03:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5D2A458F4
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A2B1F00A04
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 21:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936615;
	bh=ms2+jnXbCldGzHYdTeqEcYfjFthMNz6qzd4FXdlzDS8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ha7ZUl6zIrbypYgIWKb9BOSM4IeU459X6iHBs3XhEF2z72Ihz6fZ2Qd4bJMze9nzC
	 idsxuZjEBs3LPEZ5SDZHHgzthE3RFfhApesJDQ3XQJUqIfyzzK5xfEn0mnnjiTn4UT
	 7yXjfK5DmcXQq3s6b7Au9Zi4IpBWnafL6qnZ+pJEf4FlHL6tw+YeyBKHjm/QdeF1UV
	 DKUJapIzV7s2bRVWx4HhHoKs31Q2Vy62GN0aE2FpiYAOq4YtlU+GtFCuBTxsmVj0Vy
	 ejotc8UubNSwXusWBwjM8cIiIbmjaSHMAiA2GEScAtp/IL1OlohuuNZeeYJaucERX1
	 fv26lg8B/e7Ug==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so2683541fa.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 13:03:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH1zm9PkR4wYxoDj7wCIsWrOfS6hJxYlyh+yMYDJgYH7NphXLZrRD9HZi8ZIledTc+C/QKgS0Lv8tWFGIk5YLOi@lists.infradead.org
X-Gm-Message-State: AB4q+uEf4iHMqqF2n+c9BjBQAkHlYWDyQVJwlP0HDAEN07OlWF+QEhY4
	j3so98Y/Xu2hxqy5a+jFIboGlzuoTfa3oX5mDGCks7CF3qMryTIbL3LuPo4LbGsjHT1n0HZjooc
	Xm4EaJ036X7I6jTR3VIGUmqy7/mJz9W0=
X-Received: by 2002:a05:6512:10c4:b0:5c3:7f98:6db8 with SMTP id
 2adb3069b0e04-5c50558ef1bmr95055e87.66.1796936614578; Thu, 10 Dec 2026
 13:03:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-gpio-versal2-v1-0-6339011e1fc5@amd.com> <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
In-Reply-To: <20261207-gpio-versal2-v1-3-6339011e1fc5@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:03:21 +0100
X-Gmail-Original-Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
X-Gm-Features: Aa3M54rP2hNQJHkz8bv2sr7Yud3RIVHAH711v9N3GIqFXGezaq5gzyeKAsFaqe0
Message-ID: <CAD++jL=XBHoN1Po5N3N4En8T=RH3VbF6BUcXjUqsn8AjqgmjNA@mail.gmail.com>
Subject: Re: [PATCH 3/3] gpio: zynq: Add Versal Gen 2 support for GPIO
To: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Srinivas Neeli <srinivas.neeli@amd.com>, 
	Michal Simek <michal.simek@amd.com>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, git@amd.com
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 8:16=E2=80=AFAM Vasantha Likitha T
<vasanthalikitha.tandra@amd.com> wrote:

> The LPD GPIO controller of Versal Gen 2 implements the hardware banks 0
> (MIO), 3 and 4 (both EMIO), giving 90 GPIOs. Banks 1 and 2 are not
> implemented, so use GPIO_QUIRK_SPARSE_BANKS to skip them. Add the
> amd,versal2-gpio-1.0 compatible string for it.
>
> Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

