Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1A1606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TV7c/J3u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSfnIiqy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U6gy4dBE++rjDqqOEm3KbtbaH2c8i7hFi0eLabF85ag=; b=TV7c/J3uEBPSCl1KCQl6DzqeyP
	jsoHrGXAms3dXobeP8HsYUTGEppWM8S4RP4JoFIZ9dVEj3d7NtMo2F69Ei7AXKoy4d9j6JKkhitTZ
	ol3wioNpfVp3cW376d8AwdshXWWgx9UtMyVnkAYhmbzkj4UU+aBB0uh/+Vg3BRpEs7OXIxg/Q0r+F
	XrhHCA/3XX3KeJ7DPpoXig5rgIRHFmLCubGYZ7jlss3XUGJUfci7jQY+V7TLmhyAJWb9H8nQG5NIW
	xoltVfHmDBX9ABiOYtUVcDu4V/0Ez9RMZYmsV+GNTIdErhN9J1qdEGPtojlZ2+uKOZPexoYoSN3mX
	JzL6Z8HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0rE-00000006Zbf-1mAS;
	Mon, 14 Dec 2026 07:52:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0rD-00000006ZbL-0EFo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:52:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 3185460CF4;
	Mon, 14 Dec 2026 07:52:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5B8F01F01564;
	Mon, 14 Dec 2026 07:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234745;
	bh=U6gy4dBE++rjDqqOEm3KbtbaH2c8i7hFi0eLabF85ag=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=BSfnIiqyC7mmsijB9IJPhvBusr3pKBoC/rx/lSLd6U/1B5vtHO/BYHzFbtr2TYxba
	 3OGdv1Fv2i3AAj9ziCqy3X0I1jtoDJPnrpP0gZg3c5VuYjkR/6+GQ1N1PEuN0Fvmir
	 dNzETA2YpQGZcMvjRD7OVQRECMOFawKvaYb7ja0uWS9jZ3sTda871p49UdqpCJwKx6
	 ECxK3JfhIxtKRe3vHDF5YNYajExUn06rIRAS07h0Ht8uImfU/MOg1M9goKFVfwsyZA
	 ZSBkcn0oY3PmBvcMS+9veB1iq0WZOr6uHQT5L5Db27ho/ICzbfVKjFcHqJgYReD8k3
	 63pYC3s2lW0nA==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 14 Dec 2026 08:52:21 +0100
Message-Id: <DNKAJM6Z73NV.2HCR6O8RSDJCT@kernel.org>
Subject: Re: [PATCH v3 02/14] gpio: regmap: remove gpiochip before tearing
 down irqchip
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Petar Stepanovic"
 <pstepanovic@axiado.com>, "SriNavmani A" <srinavmani@axiado.com>, "Prasad
 Bolisetty" <pbolisetty@axiado.com>, "Tzu-Hao Wei" <twei@axiado.com>,
 "Karthikeyan Mitran" <kmitran@axiado.com>, "Mathieu Dubois-Briand"
 <mathieu.dubois-briand@bootlin.com>, "Lee Jones" <lee@kernel.org>, "Andy
 Shevchenko" <andriy.shevchenko@linux.intel.com>, "Long Zhao"
 <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-3-mwalle@kernel.org>
 <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
In-Reply-To: <CAD++jLnR-yw2tE5k7-vt=nVdcGEu0LOg1V77PVWZF5V8mEMECA@mail.gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Linus, Hi Bartosz,

On Thu Dec 10, 2026 at 11:29 PM CET, Linus Walleij wrote:
> On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> =
wrote:
>
>> From: Long Zhao <longzhao@ambarella.com>
>>
>> gpiochip_remove() calls acpi_gpiochip_free_interrupts() and
>> gpiod_free_irqs(). Both still need the irq domain.
>> regmap_del_irq_chip() removes that domain, so remove the
>> gpiochip first.
>>
>> Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device"=
)
>> Signed-off-by: Long Zhao <longzhao@ambarella.com>
>> Signed-off-by: Michael Walle <mwalle@kernel.org>
>> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
>
> There might be something to Sashiko's comment but I believe
> you can judge that yourself, from my PoV it looks good.

As far as I can see Sashiko is right, but that's a general limitation
in gpiolib with external domains using gpiochip_reqres_irq().

IMHO that should be fixed in gpiolib and it should provide a
gpiochip_irqchip_release_domain() or similar to keep the gpio_device
alive until the external domain is gone. Any users would then have
to call that. Bartosz, I'd keep that for a second series if that's
OK?

> Reviewed-by: Linus Walleij <linusw@kernel.org>

Thanks!

-michael

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCax+gNRIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gSLgF6A+ediN6qf2B2PurDeeH9Pi0qTwhv2pRY
ToVQCluloUyJjR04IHmF9MR2HI8F5XuvAX9yx53/9CPkRnOwgxreOwO3fggGAS07
Rw7udFU/wCeRhSGX2rs2AtXIlcRzGmx9spc=
=piab
-----END PGP SIGNATURE-----

--1f0322fff084410a1b1c7c46c4a235c8235440a5069ad3774955a6a1c4ab--

