Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C70606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zD8leOaK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZvez0Cp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w4Ibvde1fnbBq6wyzP37uLoYBpkLWmTSVqnA3y8oS/E=; b=zD8leOaKGZUwL6
	S0n2f8JV93qymBlLy4zA2prAs2YV+h/OZYr2VBA4ufYoYnRueWHWF8wJT/o1fz+LhYPEtHqnr8RZZ
	oOh9vr+ZoL0n3kEN6JQOTPFmTrMxxoMbmAnYzlupPoYOyIopUPGFWteRbMihX4uPZTcElCDimASUl
	NQtS1IaedafsFZKaOeuAuNv1ZFeLpwnbTl7QGiABxHPZgQo/3RqNS1l/f2BMNMfJx4OtObEk7oU3Y
	UuWvD6ZsbimhMvMQb2eHvXm9GTsNuAvOmyBXaXsuWBHTSRwlVzQz0DBu+HVH5XU3NvAqBBPLQUzYP
	c4qPQhok1uSOTm5F+yGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkTK-0000000Cxz8-1F2R;
	Wed, 16 Dec 2026 08:34:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkTJ-0000000Cxyq-1otK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:34:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CBB17453FE
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF9BA1F01571
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410088;
	bh=w4Ibvde1fnbBq6wyzP37uLoYBpkLWmTSVqnA3y8oS/E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YZvez0Cp6Kq4iYmsRLmhaYBz3BkOjrQNJE1TB17oHcVdxnDTLKnkIs1yv2JWtJLf9
	 2hBchCtojQmTXCIEKw7uzalGSqziZvu7uUIsxbERE11P+fB1JlbRKVnXcaixCI9V29
	 TCMmMBHASaaIBqqA1rveENzoRDLIE0MQslFa2oYygCJb0qdtkKYspw0OIfuj7szGsd
	 tq8qrN5kMg8hncrLLutnowCo0zDAsh1CmaOD7p57xk13yIL24jNPEDseoRfi5ZRRdT
	 O7HBLErMF43Q517cdwbzyN1kI1arS15Wwk9TgleHXgsiqIv4pcHa78AfTKkprcPLat
	 RQIZUaiJdV88w==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3974c774fso1375092e87.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:34:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFzqUzCsZqtr0kx+uTvPaWf1P7rRJBdd6hqfHZn4quXlJgFs9sr9LRpMY5bruXZ3B5RAy/jRbVDv+wOro9qKRgw@lists.infradead.org
X-Gm-Message-State: AB4q+uErx30pIvEYuNvj/xYZIpNxknDlxp2Juq8xJORpKo1Hocujc0FC
	0a8cWg7B8TbtzvT9CGo8UHlC72FGJIjbCM2KtGSRDFctDdGcGiT0OqMc5AbZRym7aT+xXkolMab
	Zc74tzmsuM0eB7tkqMpmGvOiqHMfiLG4=
X-Received: by 2002:a05:6512:3b88:b0:5c0:bca:77cd with SMTP id
 2adb3069b0e04-5c54dd37c8fmr459171e87.42.1797410087494; Wed, 16 Dec 2026
 00:34:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-4-mwalle@kernel.org>
 <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com> <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
In-Reply-To: <DNKASRC6Z54Y.MPBXYMCMCK68@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:34:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLn_euZ5Gw+usN2A8m9YZneD9_UxsgS_LtCBq7Xr0g1oNQ@mail.gmail.com>
X-Gm-Features: Aa3M54r7KXCQ4gffsS4YR5kd_kon04RArpt_AuxnV1wVLM9PG03eM8G-5xpKcfg
Message-ID: <CAD++jLn_euZ5Gw+usN2A8m9YZneD9_UxsgS_LtCBq7Xr0g1oNQ@mail.gmail.com>
Subject: Re: [PATCH v3 03/14] gpio: regmap: add callbacks to handle IRQ domains
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Petar Stepanovic <pstepanovic@axiado.com>, SriNavmani A <srinavmani@axiado.com>, 
	Prasad Bolisetty <pbolisetty@axiado.com>, Tzu-Hao Wei <twei@axiado.com>, 
	Karthikeyan Mitran <kmitran@axiado.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Lee Jones <lee@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Long Zhao <longzhao@ambarella.com>, 
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Long Zhao <zl020895@163.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 9:04=E2=80=AFAM Michael Walle <mwalle@kernel.org> w=
rote:

> On Thu Dec 10, 2026 at 11:36 PM CET, Linus Walleij wrote:
> > thanks for your patch!
> >
> > On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org=
> wrote:
> >
> >> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const st=
ruct gpio_regmap_config *config
> >>         if (ret < 0)
> >>                 goto err_free_bitmap_output;
> >>
> >
> > Maybe insert a check here like this:
> >
> > if (config->irq_domain && config->create_irq_domain) {
> >      pr_err("passed a domain and also asked to create one?\n");
> >      return -EINVAL;
> > }
>
> The check is added few hunks above - except for the error message.
> I'm a bit reluctant to add the error message because it would be the
> only check that yells ;)

OK then!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij

