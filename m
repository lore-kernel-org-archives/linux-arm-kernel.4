Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590C1606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4+yMkTO9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:To:From:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n+efrGlkVRl8Tupy4GMXshThn+e/qPVFuA3YJdvb+RI=; b=4+yMkTO9IeXfx/
	3gK3a8nPR4CdX7L/0q+PChjQxRHvG3pNvDy5IIwAgV6pejrP3cmgWTBikck9ol0+UQ+uiNgQ3tqqd
	dL54mh784mXy0HuftmMGVsX4GgT55l/fd6g7sa5lvlH+vSpReQwU6qZHDjDmG7MhFdiraszAgaLfb
	9irgbL1DeP4D0viBMgFgFHEkqOkfVDULcyUsEYSKN8YSDW8ufEUJld57dl0MXd0gKsgoXJ83UmkV9
	je12b48BYvgopmmGCZXjLDoMQB349I+IDNGFxfBGJiFgBGXbOz795K9EKNyw4o8ZXSUPTzlaw5ksi
	SPgsc4Xdom52ywqUtY2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgWA-0000000Fqmk-1rer;
	Thu, 10 Dec 2026 15:57:14 +0000
Received: from 0001.3ffe.de ([2a01:4f8:c0c:9d57::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgW8-0000000Fqk9-3QKd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:57:13 +0000
Received: from localhost (unknown [IPv6:2a02:810b:4320:1000:4685:ff:fe12:5967])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.3ffe.de (Postfix) with ESMTPSA id B79C1626;
	Thu, 10 Dec 2026 16:57:00 +0100 (CET)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:57:00 +0100
Message-Id: <DNH6CIDZFJIK.18XP7RYSJRP46@kernel.org>
Cc: "William Breathitt Gray" <wbg@kernel.org>, "Linus Walleij"
 <linusw@kernel.org>, "Bartosz Golaszewski" <brgl@kernel.org>, "Petar
 Stepanovic" <pstepanovic@axiado.com>, "SriNavmani A"
 <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak"
 <joseph@telaak.dev>, <linux-gpio@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
X-Mailer: aerc 0.20.0
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-7-mwalle@kernel.org>
 <axq8Pr82pi6mn34v@ashevche-desk.local>
In-Reply-To: <axq8Pr82pi6mn34v@ashevche-desk.local>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075713_020580_43001659 
X-CRM114-Status: GOOD (  13.02  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 3:50 PM CET, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 04:53:04PM +0100, Michael Walle wrote:
>> The most common use-case is to use regmap-irq together with gpio-regmap.
>> To make life easier for that and to avoid code duplication, add helpers
>> to create and attach a regmap-irq domain. These helpers are intended to
>> be called by the new .create_irq_domain() callback.
>>=20
>> gpio_regmap_add_irq_chip() locks the GPIO line while its interrupt is
>> requested. This assumes that the hwirq numbers match the GPIO offsets.
>> If a driver doesn't follow that, there is one without the locking called
>> gpio_regmap_add_irq_chip_nolock().
>
> Not that I'm fan of gpio_regmap_add_irq_chip_nolock() but we may address =
this
> later (if it's possible to address).

FWIW, the next version of this series I plan to convert all but the
sl28 (and the max7360) to the _nolock variant, because there are
subtleties which might break things, like the one sashiko found out
for the ws16c48. I'd leave it up to the author to eventually convert
it to the safer one and just keep the current behavior with this
series.

-michael

> Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>


