Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C753B606A690
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 22:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=28A0ll3v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNrRs3KH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8VT2XTH4b257jUKM9vcw7rp30n3gbRDm8O+EYj41kNk=; b=28A0ll3v7U6I9X
	rNqP0EQRSwQxP3O9Fzo5Ljk1/VsMtTBEuB6zG9SOvDZe1FVuqSk44kWYktCWavXPPScLylfJYlIv9
	wyezyg5lqg3P2NM3N60hAmmO9BIeqCft13ks0NaP4sC336kgQVnvaa85H9gOVe7R6HSqDsNbC4lD8
	iaMMnjlr9nYXLcONGRUE3Ry7NcWHHrlqrdkRAOuvkZly48Qetda30Gh3obdmI1O6547VXasFtlLgG
	VY+0kkUq29EXYWSTnx2oRH92CJJjnZiwrp69xgnAnDP2I5mYb6LaZtAi4jOqL4IvhtUjeNQQJrjAO
	aX3zkHiL6dLrFNpbh/7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbml0-0000000Gn5U-2s2R;
	Thu, 10 Dec 2026 22:36:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbmky-0000000Gn5E-389U
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 22:36:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5717545591
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ACE31F00A07
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942216;
	bh=8VT2XTH4b257jUKM9vcw7rp30n3gbRDm8O+EYj41kNk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KNrRs3KH0NQpJbQtpAg+SaUIMyh/zvLDly78IHZOPCJFVXu5VOOmatvUDip3m6lda
	 8Yc4D1LLtci+Ulkjinx/TOhzPI202QMwrBpRxHbtdnrZxPlyTCt5+ydk18TI/nq9Lq
	 RkY/vqcWk3E9MPGoIDAi28eY38Ox4rDxlbEyl6aRLZSq+BOER10Y/FhGkQa2oTD+u7
	 jxVI1nJnTPsRWzWKkUOLN2RMC5YG5w/XVnPLJmCyQOkA3JeyNtgJrpRe7SpAySmxM2
	 Vye5w0n6h05pvGQx7AI+/7CjzLp0BUR5GPI/ULjV7PzZ8P922IhafzF6v1lqXdk8CE
	 +F2voejY768hA==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b00804c30aso953031fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:36:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElGSmWEsIa4np29WQ5Oxgx+0JOTgCt7EZseaSZSC4q3d5w6bWCxDs3HfWR8kvC6Q7/ZHqGtmaj0lAQixvzK7Rx@lists.infradead.org
X-Gm-Message-State: AB4q+uHH8JwdF+XWfDHWf8y+itilB58cNB5E+RxYImlKIcdt318jNKiV
	td978KQwA2P9dcCk7V9yjME8vplTU4DDRNMi7hSYi2+2KKZfcWaSXlbhkSgRlQ6rfLUV9SgbGY4
	DUeIs4CvZGM0AOnKMRMLbXEbwK+lLHY8=
X-Received: by 2002:a05:6512:ba9:b0:5c3:9c32:696a with SMTP id
 2adb3069b0e04-5c506e6caabmr18087e87.32.1796942215029; Thu, 10 Dec 2026
 14:36:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209155314.2686390-1-mwalle@kernel.org> <20261209155314.2686390-4-mwalle@kernel.org>
In-Reply-To: <20261209155314.2686390-4-mwalle@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:36:41 +0100
X-Gmail-Original-Message-ID: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
X-Gm-Features: Aa3M54oRoitKvaVy5oIb8zGJvq6nTtE0V07r5Oiw96T2z4aesYHms23XQSFao6I
Message-ID: <CAD++jLmx=xYwdsvbuMMvZ_knweMm2MQ3iwZyGvKbwb-6eEWbvA@mail.gmail.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

thanks for your patch!

On Wed, Dec 9, 2026 at 4:53=E2=80=AFPM Michael Walle <mwalle@kernel.org> wr=
ote:

> @@ -545,6 +556,16 @@ struct gpio_regmap *gpio_regmap_register(const struc=
t gpio_regmap_config *config
>         if (ret < 0)
>                 goto err_free_bitmap_output;
>

Maybe insert a check here like this:

if (config->irq_domain && config->create_irq_domain) {
     pr_err("passed a domain and also asked to create one?\n");
     return -EINVAL;
}


> +       irq_domain =3D config->irq_domain;
> +
> +       if (config->create_irq_domain) {
> +               irq_domain =3D config->create_irq_domain(gpio);
> +               ret =3D PTR_ERR_OR_ZERO(irq_domain);
> +               if (ret)
> +                       goto err_remove_gpiochip;
> +               gpio->remove_irq_domain =3D config->remove_irq_domain;
> +       }


Yours,
Linus Walleij

