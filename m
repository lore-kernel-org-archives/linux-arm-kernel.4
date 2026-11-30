Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E3B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FlApiR8C;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0IWJW21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vQNDhwRZnt+xP/llk3CJUiyi+0gs1e6Wl6P2mNKzgiw=; b=FlApiR8CVcd8uX8RJJNyfKakFq
	R9kGQvUOsWuZZO4qFjzUOYx0QGHC9MdWf/YUsKkml3kyDdn7C59BgDwuSejC43vEcCGLlKVusQVW/
	TCUNrMWiCjzBgInUcj3ip2+G9EmR0lcTU8PxFqyGOL75dAnI4N7Wp9ipIIfVoX66mpaLZp6EzFyUd
	4yO0FzKnO2Jjv6Y1Qo8X2JyxXZPkBkHz5ooO6JJgamJCY25h97gLkmfNhHDNSifYmM2BOk0OVWKAm
	yJb23HlqiecGGwP/mmDXi5dZXA0rFNejvk+vVRCfRknC1tSEHUr2ClmXJJf2K6A+G+Z+oC9nRCTPt
	GefyxgmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMD-000000044Ot-1ujD;
	Mon, 30 Nov 2026 10:11:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyMC-000000044OO-2dQR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:11:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 4DC7044204;
	Mon, 30 Nov 2026 10:11:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AA4EF1F00896;
	Mon, 30 Nov 2026 10:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033496;
	bh=vQNDhwRZnt+xP/llk3CJUiyi+0gs1e6Wl6P2mNKzgiw=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=H0IWJW21pseHbQGoeTqzutMZefDntzvHz4qxs9pVbz+viZwerr+j1Bgy5cYpSTzG1
	 Dldhcs6FTuFOxdw+PR6Onkv4PCG8WrAffKt0MGJsapfGFLL5Ruev1C6itQ2aLb48z2
	 YkeOhAfJeTl88QqFccZlYGrsokeDBc/nGHk2pbscQsNaXPqce5Kx/dZzHauDGTMTu8
	 QsdXz4mVOWX7ai94FGC9gvn/QJm45oJz1bYljIGut19eg5pWdM75PsSAEVmAzHUUC5
	 OuUx7RDcPLTsegExfTZXeXxdFXlCES1WEM3OMgFlNvFJyYmd3n4Bl63Ca04CyWEZjy
	 nrVi89T/UzLBw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=3e880f54ac31f98a4cccbd8d91560845270ec5b1517c2b4b5c0cc82cc06b;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 11:11:31 +0100
Message-Id: <DN8GQJQ5VN78.LXLQGM39SKVU@kernel.org>
Subject: Re: [RFT PATCH 04/13] gpio: axiado-sgpio: create the IRQ domain
 from the gpio-regmap callback
Cc: <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Petar Stepanovic" <pstepanovic@axiado.com>, "William Breathitt Gray"
 <wbg@kernel.org>, "Linus Walleij" <linusw@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "SriNavmani A" <srinavmani@axiado.com>,
 "Prasad Bolisetty" <pbolisetty@axiado.com>, "Tzu-Hao Wei"
 <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>, "Mathieu
 Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>
X-Mailer: aerc 0.20.0
References: <20261126153600.299724-1-mwalle@kernel.org>
 <20261126153600.299724-5-mwalle@kernel.org>
 <ae29adb6-cddb-4c5c-a6fe-2de197b0292c@axiado.com>
In-Reply-To: <ae29adb6-cddb-4c5c-a6fe-2de197b0292c@axiado.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--3e880f54ac31f98a4cccbd8d91560845270ec5b1517c2b4b5c0cc82cc06b
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 10:39 AM CET, Petar Stepanovic wrote:
>
> On 11/26/2026 4:35 PM, Michael Walle wrote:
>> CAUTION: This email originated from outside of the organization. Do not =
click links or open attachments unless you recognize the sender and know th=
e content is safe.
>>
>>
>> Use the new .create_irq_domain() to actually create the domain. This
>> way, there is no window where a NULL pointer could be dereferenced in
>> the irq callbacks.
>>
>> Switch the irq host_data to the gpio_regmap pointer because it will
>> already be needed in the irq domain callbacks. Otherwise, the
>> .create_irq_domain() callback would have to set the sgpio->gpio pointer
>> which looks odd.
>>
>
> Tested on the Axiado AX3005 SoC using an SGPIO hardware loopback setup.
>
> GPIO read/write operations and rising/falling edge interrupts work as exp=
ected. No regressions observed.
>
> Tested-by: Petar Stepanovic <pstepanovic@axiado.com>

Hi,

thanks for the test! In the meantime there was a new version:

https://lore.kernel.org/r/20261127145232.814492-1-mwalle@kernel.org/

Could you give that one a test, too? FWIW, I'll address Andy's
comment and replace the open coded domain instantiation with
irq_domain_create_linear(). Basically this one on top of the v2:

---snip---
--- a/drivers/gpio/gpio-axiado-sgpio.c
+++ b/drivers/gpio/gpio-axiado-sgpio.c
@@ -476,17 +476,13 @@ static struct irq_domain *axiado_sgpio_create_irq_dom=
ain(struct gpio_regmap *gpi
 {
 	struct axiado_sgpio *sgpio =3D gpio_regmap_get_drvdata(gpio);
 	struct device *dev =3D regmap_get_device(sgpio->regmap);
-	struct platform_device *pdev =3D to_platform_device(dev);
-	unsigned int ngpio =3D sgpio->nsignals * 2;
-	struct irq_domain_info d_info =3D { };

-	d_info.fwnode =3D dev_fwnode(&pdev->dev);
-	d_info.size =3D ngpio;
-	d_info.hwirq_max =3D ngpio;
-	d_info.ops =3D &axiado_sgpio_domain_ops;
-	d_info.host_data =3D gpio;
-
-	sgpio->domain =3D irq_domain_instantiate(&d_info);
+	sgpio->domain =3D irq_domain_create_linear(dev_fwnode(dev),
+						 sgpio->nsignals * 2,
+						 &axiado_sgpio_domain_ops,
+						 gpio);
+	if (!sgpio->domain)
+		return ERR_PTR(-ENOMEM);

 	return sgpio->domain;
 }
---snip---

-michael

--3e880f54ac31f98a4cccbd8d91560845270ec5b1517c2b4b5c0cc82cc06b
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaw1L1BIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/iYFQGAipqNgnmU5Cvj85k4smacDVtJ3rzoAvSu
uxDeGO80ZVBWVs4Dh7NBCSunZQvogPf7AX9Fnl1Sinpsln05tBO5y35CTAxk4J4d
y+WO2xVNVfABPxanDUGFoCK3WAOB97Pp/n0=
=b6Lm
-----END PGP SIGNATURE-----

--3e880f54ac31f98a4cccbd8d91560845270ec5b1517c2b4b5c0cc82cc06b--

