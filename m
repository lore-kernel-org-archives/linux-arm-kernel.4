Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD66606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sz0D5yrk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bB0KUkE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4MUtatBSHEQWylJw+yk4tGhCdVxopzOeNd40CZtMUBQ=; b=sz0D5yrkQCPGxv
	Cwc7KdTTRaTIgap4BfO8ZW+RC+9Xx7mKCGEgPxV3ZXAcnz3qXLppp+JXuYS9havCGul1uW1nN1U77
	ZaCFTzIYIFsSH1d5t05OZeUYrEGpLu0X7mIvvuhaTyoVzb7Lk84YNcpnibo8sOgWZ9DwVlIZ8zqR4
	yjqE4+QxBtLAbiiIMyfBtuS39ABHhgNHJI3bbibDr1WAiRFbM9RVO2U901sbhA07n2C4nY8UK09iV
	Sb69dkiwOux+Aze0fh1qK1+TNXDvc2JcyguP7Ee2LYqLksn5bGT5r3yaFemucDsxaSgIEZaJLiSiD
	6I4oYkqKG0EszYEhxndQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkS5-0000000Cxka-0XMn;
	Wed, 16 Dec 2026 08:33:33 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkS4-0000000CxkK-2FB9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:33:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E49A461EFE
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B621F0156B
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410011;
	bh=4MUtatBSHEQWylJw+yk4tGhCdVxopzOeNd40CZtMUBQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bB0KUkE2Hexj/HFHEVMoCVxLN2L6KMVIr0Jy7nnaKIjZvTrVmT8XMgRtHe2nDvf/w
	 qC5aNgbWNYEj0Xoge7VuzvgoVnwoWgOycWzpS/cJblawEUgtH6LmWKgtbpOCWsMlIW
	 PNe7Su7+asiGMsO9ZiqUupeZGBvL3CWgxlDRxR8dEFGxilCwiKZEt6zp6aeN0NKpkX
	 3JmWX3oEycR+bON8dtZRV+OH2Yjvvx4/KDo0aY/Kl4C6R+GPdUDLC795B4oIi9sqMH
	 1RDr0KjgvPb3o8J9AytANcI4PQ00+4XjvI6M346JYvCX4ANSoU62UW+2HNEkkcPvss
	 i0f/Rjlp3MRSA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a381c84eso1202834e87.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:33:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGZ9OVUJPYVYChkLF0Zr7M1mLXA85gNL3XDyYNwtiJlodDmqRZBRFbZDVnfQwbd4DUeSuEDIpz5MO3xoh+qF50Y@lists.infradead.org
X-Gm-Message-State: AB4q+uE8+3P5Ke17mySiYJISc9CE8THXyiTw4nVI+Ei2z1W3E+gQAZLM
	8s39jQIq/7I3ihckdTOn/tEYK2aBTRblZEm/6kmDGw6Qt2y4EIlcOAQ084u/RAsiDN/LMPM16Ga
	br3pvp/vcbwKG4fi6ID4iAyQo0F847lY=
X-Received: by 2002:a05:6512:1255:b0:5c5:49fd:1b43 with SMTP id
 2adb3069b0e04-5c54dd11ee6mr514341e87.15.1797410010418; Wed, 16 Dec 2026
 00:33:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-3-mwalle@kernel.org>
 <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com> <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
In-Reply-To: <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:33:18 +0100
X-Gmail-Original-Message-ID: <CAD++jLn=gMq+zbXwNq2ViLgUW3aPXfrRgX700Pce8T4kkTM8sw@mail.gmail.com>
X-Gm-Features: Aa3M54rhCknLeSlCq0iWBWLiEOofbXA_Grk-T9nLqA0Ff4whm4T3EnSYJDTHqJo
Message-ID: <CAD++jLn=gMq+zbXwNq2ViLgUW3aPXfrRgX700Pce8T4kkTM8sw@mail.gmail.com>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
To: Michael Walle <mwalle@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, William Breathitt Gray <wbg@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 8:52=E2=80=AFAM Michael Walle <mwalle@kernel.org> w=
rote:

> IMHO that should be fixed in gpiolib and it should provide a
> gpiochip_irqchip_release_domain() or similar to keep the gpio_device
> alive until the external domain is gone. Any users would then have
> to call that. Bartosz, I'd keep that for a second series if that's
> OK?

Yeah. We need to avoid this tendency of Sashiko to expand
patch series until they become an eternally long string of pearls.

Go ahead with this!

Yours,
Linus Walleij

