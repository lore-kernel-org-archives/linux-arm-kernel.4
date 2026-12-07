Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41722606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n9EtTnKC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKKU7n4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:
	Subject:To:From:Message-Id:Date:Content-Type:Mime-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JI6Vrvg/XyvnO2YZna9/3pZoekK77I/lJTuwUNfrTDg=; b=n9EtTnKC7nn/jXfldo3SIfrsU4
	bQiQGEPcHkA8Juy828ygVTxEnWk783GjT1b3nmznS+r6sTcgtTO1oIEDjB4e2jbfmZBhrZOJ2Q6b2
	sWkUD+NmRtSYmktN1Su3WXY0EcwMhsNk8iJ1/Zh6ZeyQmSF/VPSBD8M56nBAG0/IcNwaCVLMMxRmf
	AIMcOHuKv60cqGkYuyfAvV8OzBAX6aFUUqAkjRo8RVUc2pBXsZj8WJP2JB6+e/oGf8E+Fo8t1AKpD
	wunvqaPAuHBPkDqs9mbR6vJiX16JBf/Fvjhg9ZGo/EB6+8PtSh7BpbgDfzrIFaNQyp7krGhL5sFIQ
	fse82VWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa8X-000000065SI-1izi;
	Mon, 07 Dec 2026 14:56:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaa8R-000000065PZ-1Pne
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:56:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 14095440DC;
	Mon,  7 Dec 2026 14:56:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6A1661F00936;
	Mon,  7 Dec 2026 14:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655371;
	bh=JI6Vrvg/XyvnO2YZna9/3pZoekK77I/lJTuwUNfrTDg=;
	h=Date:From:To:Subject:Cc:References:In-Reply-To;
	b=iKKU7n4uYr90i5LEATBiffeFSt8cnmbN/+w+vqlSSkmAiJzHrEbw86DLxgSoKXBAw
	 j/S59nkyXTAT4Hs6B5GQeiV69yRnwIpe8lfxosE2yD2rTYb5YREvgQN0EsDN7NZl5j
	 L7y/SqX7damGby1S3koTqwm2KUy5a5RcGKt/jem2sD52H0LaBX7siz/10hth8RxFNJ
	 5/gXMOVhVo7EQo/jaGYqzLZ2C3Pcy2CwnNXdhEad1SRBq6i7B+rwRsBewSIv3PXKGO
	 sY1x2rNQNM4GhvJpvqB5YJVgjVsJ2/zqA09mhIhUXVcTKPtBSlIMPZXCwd0gyP6Apm
	 wmX2NkK0HD8Iw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc;
 micalg=pgp-sha384; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 15:56:06 +0100
Message-Id: <DNEL696AEVHT.2RW8EMCXCTX21@kernel.org>
From: "Michael Walle" <mwalle@kernel.org>
To: "Michael Walle" <mwalle@kernel.org>, "William Breathitt Gray"
 <wbg@kernel.org>
Subject: Re: [RFT PATCH v2 00/14] gpio: regmap: IRQ domain cleanups
Cc: "Linus Walleij" <linusw@kernel.org>, "Bartosz Golaszewski"
 <brgl@kernel.org>, "Petar Stepanovic" <pstepanovic@axiado.com>, "SriNavmani
 A" <srinavmani@axiado.com>, "Prasad Bolisetty" <pbolisetty@axiado.com>,
 "Tzu-Hao Wei" <twei@axiado.com>, "Karthikeyan Mitran" <kmitran@axiado.com>,
 "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>, "Lee Jones"
 <lee@kernel.org>, "Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
 "Long Zhao" <longzhao@ambarella.com>, "Joseph Telaak" <joseph@telaak.dev>,
 <linux-gpio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
X-Mailer: aerc 0.20.0
References: <20261127145232.814492-1-mwalle@kernel.org>
 <20261203173032.636221-1-wbg@kernel.org>
 <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>
In-Reply-To: <DNEDHPNYPS70.3SK6JNILO0ZRU@kernel.org>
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

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 9:54 AM CET, Michael Walle wrote:
> On Thu Dec 3, 2026 at 6:30 PM CET, William Breathitt Gray wrote:
>> On Fri, Nov 27, 2026 at 03:52:17PM +0100, Michael Walle wrote:
>>> There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
>>> now lock their interrupt lines and cannot switch to output while
>>> they are locked. The remaining ones already used the locking or now
>>> use the _nolock() variant and retain their current behavior.
>>
>> When are the interrupt lines unlocked? The 104-idi-48 features only
>> input lines so it won't need to configure GPIO output. However, I want
>> to make sure we don't regress on ws16c48 which should be capable of
>> switching between the two modes as users desire.
>
> request_irq() will lock it and free_irq() will unlock it. Do you
> actually use it as an output while it is used as an output?

".. as an interrupt" of course.

-michael

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iKgEABMJADAWIQTIVZIcOo5wfU/AngkSJzzuPgIf+AUCaxbJBxIcbXdhbGxlQGtl
cm5lbC5vcmcACgkQEic87j4CH/j9pAF/TJzVymK7reihCEJ7riJemW/CiDPQ8kSF
9kb95wHVFDeqge7y7cGjV1bSeDbaH8QGAYCKDjJ7xYe9AKYVAIQXkO+Abvj7bGqk
S96rDG9kL4DJGkXDLzrLbPrfXWrvS0LhvHo=
=JuWA
-----END PGP SIGNATURE-----

--c7405e92c91239aefe962e5a2f582b309e7ff2b9d9e0e426aad52bb7ddbc--

