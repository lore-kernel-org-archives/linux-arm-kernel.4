Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD0C606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dN23JWZV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QrkEMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=APNqGp3mf34qDrr5rsdlnVGX8vGmSsRhxQS6cLceoxk=; b=dN23JWZV71nhkr6bLPlmfpaMbw
	mJ/By0EICrIbV/yYdC2uo9klOZnIDCFTtszEi9O5Y6uprRiqq27PWx0RxIB2+ubRSDdNL8IcrXMkd
	D+hpo+zMg34LNDxCRX6Ymh75Px+crIy6278gGcTBjxji8Rk8QNymNPLXuyZ/pG4K3nEmIYoe4i92k
	reg1Gf6v63TUEHHgO6NgCUA+xomlWnR5jBlC9mCZOQq3yuHwK6mf08X/9CKm1502YaPwe9g3r5ca+
	eEL36hhdI+yinpSUM2Tkwb9NKAVtTYr3xjR9VKEnT58S68sbtEeWVUg2tNGLRdZZ8k+Wrf7lA/xDM
	7Q9LdhNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae6N-000000070v1-0zze;
	Mon, 07 Dec 2026 19:10:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae6L-000000070ur-396Z;
	Mon, 07 Dec 2026 19:10:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CEC6162066;
	Mon,  7 Dec 2026 19:10:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4C31F00936;
	Mon,  7 Dec 2026 19:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670616;
	bh=APNqGp3mf34qDrr5rsdlnVGX8vGmSsRhxQS6cLceoxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z5QrkEMpqSN3qfVpO80I7Ru2hnlw3CzJKO8HhFUBe+PCkYE8EGmQGI/l6LT/b+oYV
	 S628zA5utKclJCULvw0qiV55f9lT0bDZyEfuTy9cAWvaTEejznJNKV8LWpa5vB/TQH
	 TNBg6kWfgJjLME1+40Hn8F5evYkXNfk6Zn/NJFtShu0v9xS2RETxiT+r7FW9eFzCKV
	 /LnDeptAA45LFat3/KfYc7Q9qLyVA+NKxMWpmS21TU4r3C3jY5mifgQyantQ0iITZi
	 HjE2SxsLIxly+LqOoS/foA8CNksqo1ETN87o0jVOToounku0jA055Az0Tnvp6WBq8q
	 45YG2trqCX3Vw==
Date: Mon, 7 Dec 2026 19:10:08 +0000
From: Conor Dooley <conor@kernel.org>
To: gaohan@iscas.ac.cn
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Guo Ren <guoren@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Samuel Holland <samuel.holland@sifive.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Maxime Ripard <mripard@kernel.org>, linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org, Palmer Dabbelt <palmer@sifive.com>,
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-csky@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	linux-riscv@lists.infradead.org, Han Gao <rabenda.cn@gmail.com>,
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 07/17] dt-bindings: clock: sunxi-ng: document the
 Allwinner V861 CCUs
Message-ID: <20261207-phoniness-civic-01b822807d17@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="B7DpnPHPjT161UQv"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-7-5f227d05c20a@iscas.ac.cn>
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

--B7DpnPHPjT161UQv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--B7DpnPHPjT161UQv
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcEkAAKCRB4tDGHoIJi
0tswAQDFx7LwkWFHu8cFvfRbXj6Y+kZuwzj4P7xoDbBliFcF7AD+JKL14J12+OAE
EOADIblNzQwp2WpcW1ys7ImIg/xJnQ8=
=hwRm
-----END PGP SIGNATURE-----

--B7DpnPHPjT161UQv--

