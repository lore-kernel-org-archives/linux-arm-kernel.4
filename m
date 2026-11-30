Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0871606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sHqt6HvR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP7GjmRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=; b=sHqt6HvRiwlWvR
	EYq83/nuAHZajhWXgAbK58NpQk2itczXJ1e28oE+yFAZoR28uv5GwSuS1Vcy8cdzsJkI37t7rBwZW
	PydWEGurftUFknTP11NAGs+3rBx2NLJxkpBcZ8QPRiOi20YIhh0Ei23q+qvXaYbBiZa2nq/TEc8FP
	BSIww5MH5rGAYLxDJ1C0FbNCZdZYBuEvrty8tj4u8wKEH4648Hdn4uq1fDoq2IS3VLctoaaplXDbO
	1HSwJt2mlylmEb2kHo/SVt++Zh4dWSmApIbR1W5e76e5fiFoXz+WZdA+fVYMRCTxu6DY/Se7JS5wv
	DWzIvRygI6iex0nyxG2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9CH-00000005uNT-0zzV;
	Mon, 30 Nov 2026 21:46:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9CG-00000005uNK-1dis
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:46:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D641B42D9F
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:46:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB62D1F00919
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796075163;
	bh=5MaYo2x4qBWuVvlI+YFAcY6Tjh/4heIfXzQmvgo8Wgc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP7GjmRwxcJ89BgV9XfAKbnVqOOA6b6vP0VENWhrLUkMn6eOsP+LuNgAOf33XAlSD
	 joVbdKTAnhGTC8cMu29J0rhwQGUWY5JBAn4/LYrt7dOXgK8+A3dsaB2FYbgbw3Bbv+
	 w/zphtFv6sEaLYiWhYAopFd5y8ma1D7KlkPFyWBBQ2UBwH5GfCDH+pAJmN+OkZUzYj
	 TYaEMxRlyBnOg/0KNgrdq8E0XPDshmEOpm8cOsai60HJSSMnPJOdvOrAjAYsXMmKnf
	 QsDjoQIZmYHSiK9AY65OsPZCAsA9I8X8KUUCp9ZpBlPgtnSXf+rA0DwY/MP56bQxeL
	 rqMko4Rb5Y0DQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so108152871fa.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:46:03 -0800 (PST)
X-Gm-Message-State: APuU4Z++mvoyEvJRKHtACbr2JxIF/BfETegA7kqGQgLoZIezqYCoMOjV
	NFM6hWNSkMaUeRBufQrafA9fn29dF8YmDL+JTvUoH0kdNJLxP61NDeXROPEAqHFa8QJu7DmWv3x
	IwZprz4jIXmkCj5o0j9JwBrXvRy3eGEI=
X-Received: by 2002:a05:6512:31d3:b0:5c3:3e18:a7c2 with SMTP id
 2adb3069b0e04-5c33e18ada6mr3674903e87.37.1796075162540; Mon, 30 Nov 2026
 13:46:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261121-at550-rfc-v1-v2-0-b0309d0789b2@gmail.com> <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
In-Reply-To: <20261121-at550-rfc-v1-v2-6-b0309d0789b2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:45:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_4SzMuiBCn1VJh3lIa0PKaz0unaLNTLM4Y4JrpF99D0ZgFe0OVL6dTqw
Message-ID: <CAD++jLmN1XJXPYSXCdGUKv9Nw2N5zEgX0kE=DHPfeBri2mJZhQ@mail.gmail.com>
Subject: Re: [PATCH RFC v2 06/13] clocksource/drivers/timer-at550: add SiRF
 AT550 counter and match timer
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Ulf Hansson <ulfh@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Drew Fustini <fustini@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yuugo,

thanks for your patch!

On Sat, Nov 21, 2026 at 1:43=E2=80=AFPM Yuugo Yoneda via B4 Relay
<devnull+yogo.0917.sabu.gmail.com@kernel.org> wrote:

> +static int at550_next_event(unsigned long delta,
> +                           struct clock_event_device *event)
> +{
> +       u32 target;
> +
> +       writel(0, at550_timer + AT550_ENABLE);
> +       target =3D readl(at550_timer) + delta;
> +       writel(target, at550_timer + AT550_MATCH0);
> +       writel(1, at550_timer + AT550_STATUS);
> +       writel(1, at550_timer + AT550_ENABLE);
> +       if ((s32)(target - readl(at550_timer)) <=3D 0) {

When would this happen? If this ever happens then
minimum time should be bumped.

I think this is overzealous. Do other drivers do this?

> +static irqreturn_t at550_timer_interrupt(int irq, void *data)
> +{
> +       struct clock_event_device *event =3D data;
> +
> +       if (!(readl(at550_timer + AT550_STATUS) & 1))

Define bits in the header such as:

#include <linus/bits.h>

#define AT550_STATUS_IRQ_RAISED BIT(0)

if (!(readl(at550_timer + AT550_STATUS) & IRQ_RAISED))
...

Yours,
Linus Walleij

