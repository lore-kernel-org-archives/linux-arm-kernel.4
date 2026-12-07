Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7539F606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fMyVpgCK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNobs5XB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Cc:Subject:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XdEFzg9J7NyMyBwCK342gyHeg7oHs9rbheNLjnlEw9w=; b=fMyVpgCKjliYL07fbmWeA4Nphp
	rJuADVQXnPjk8pc0U4hiQPN6/0wyPCu+K6d5AVFM3ltVxoa+zONDvegwyP3Z2mHvt2LcXFJxKuGDD
	pOaxRwYJQMw+5gUa8nF8G7vUXGGSqsKVxtkYnePlUIrZSRUqToBuQ2stf88SNzzssdPowa7FoFq9m
	RPZuPUueniQjkkF4VuY+3DBYwxE08PC8++yimIMxCIRbbX1XMtLxTXmmjlowePIvc2BY32CgvTT4M
	aqksV/3XBmbAYCoGs260sU+B9GRpqWiZMInB2ASRGElIYf3KPG0lYY8uzHBJ5TmqgQFD2cDY3nPwh
	2p9/131A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUw-000000050Dk-0yti;
	Mon, 07 Dec 2026 08:55:02 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUUv-000000050BI-07i2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 384B161EA3;
	Mon,  7 Dec 2026 08:55:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 62E851F00A12;
	Mon,  7 Dec 2026 08:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633699;
	bh=XdEFzg9J7NyMyBwCK342gyHeg7oHs9rbheNLjnlEw9w=;
	h=Date:Subject:Cc:From:To:References:In-Reply-To;
	b=HNobs5XBw97tE4/4aPF80kix8bQkCrg3pe9tR+Pb9I9/s9WAR0SrPJK106fZCV0Nh
	 8VBZURpCOCdhtKD1GzJmxlpWxQC7jNRlGp/7kWbVJ7wPzX7V3WZiQNl5CAWBwXyPxC
	 xC57wmrTcg7CsvKu2SvON83htvweDXSCM8/1xIvYGgZJercYMyjCWgd19tWL9SPCDJ
	 WiPE7ryCiiPIIxL5OuOysqKM/bTFEqOBa7TmhhwFxpFSQ3115stXCaELMe6llB32NK
	 7/D752MahrZV8qVEWyO3yd+XUa6Tjpam91+ILBKZYi/EY91MEPRFrTO9kTGPZhomq7
	 7JmaRxvjF/hqQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 09:54:55 +0100
Message-Id: <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "William Breathitt Gray" <wbg@kernel.org>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261203173032.636221-1-wbg@kernel.org>
In-Reply-To: <20261203173032.636221-1-wbg@kernel.org>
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

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:30 PM CET, William Breathitt Gray wrote:
> On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
>> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
>> now lock their interrupt lines and cannot switch to output while
>> they are locked. The remaining ones already used the locking or now
>> use the _nolock() variant and retain their current behavior.
>
> When are the interrupt lines unlocked? The 104-idi-48 features only
> input lines so it won't need to configure GPIO output. However, I want
> to make sure we don't regress on ws16c48 which should be capable of
> switching between the two modes as users desire.

request_irq() will lock it and free_irq() will unlock it. Do you
actually use it as an output while it is used as an output?

-michael

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxZ0YBIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/gGjAGAkU7rnObgThaebZOcGp/uqB4sFEu5QHfJ
HzmWvoNDkt7pxJL5oJB/sXFhGJS1WSFMAX9YZ7BRX02GkjzHlJcb0g3Qj/dNt0jn
SCmhc9ci8BQ24ODwnXHSLPOaCoMPWgAELmY=
=mN2/
-----END PGP SIGNATURE-----

--159a4cdf12264ee09dc6ae8772e4f36da78cb56c17e44911c58500340bf0--

