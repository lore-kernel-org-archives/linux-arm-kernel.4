Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC32606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HR07qXF+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXEy1keS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TgkQMsnqlYkrqDzDBkt5TnSxfcw0z2R1s35a/av/RmA=; b=HR07qXF+woJKWvmEeXaHmIG7Xz
	HB5tSa2YryEh6NHNs9P8/afiX0zYMXV/XUDH7vX8ZmeMG1gYSLD6aJ0Gp0nCNYiUcAmNJtFq490Gz
	7h1icxRCqcOf8H7YDQIQ6vSFrJvJLH+TknNuyvkeWWjTfaEfDnym6tPkLEAoSVWJC5Zij9eiCrpM8
	7phvJDyBvv53Rl8Yp6jsq65kq1EHYZmyShpOdEqGnBa50B55qLE1/bv4aY/VA4I+2iTL9uPtyEOa1
	YIh8PXtzK/72Uycu48unHUCjFGA4yZZ1YWtOjZ7s2kQ2I2S/zodmBm5ctOOo6KfrYnGNCN6O/4H5u
	bGUF1hhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae7S-000000071Nt-2P3C;
	Mon, 07 Dec 2026 19:11:26 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae7Q-000000071ME-1oe6;
	Mon, 07 Dec 2026 19:11:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D219E623E1;
	Mon,  7 Dec 2026 19:11:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7479A1F00A04;
	Mon,  7 Dec 2026 19:11:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670683;
	bh=TgkQMsnqlYkrqDzDBkt5TnSxfcw0z2R1s35a/av/RmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EXEy1keSxiDH8mijS0mfxr22bWiMfq6qtNiIvYMPilYTVc7+EOUZ4pzBIgORK3Tnv
	 1e6zatTDcTy+1ueogo56ZWrH+DaypLur0R1uO/l/PCpG7eGiXJKR2JnyeoW/MdShgo
	 GiuTE+x1xWps22WH6DeC2em1Va8wZGPDRGm1an7pvoH6VHQ/FrSNrNCgD7hu+w0lsb
	 kGwYR1P9xxATPCoXvSX6xEaqVLpljv/YCN8St0qsClb9GCVmAyWNiK5StBAgjiGGk2
	 91Dkseba9V5RM8LlOha0XawZUC1HBhhpVZvPNz20WeW/hqXljdl5th6VUr6Qv9D1vQ
	 yllo7xTiK97Mw==
Date: Mon, 7 Dec 2026 19:11:15 +0000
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
	Maxime Ripard <mripard@kernel.org>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Palmer Dabbelt <palmer@sifive.com>, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-rtc@vger.kernel.org, Icenowy Zheng <uwu@icenowy.me>,
	Han Gao <rabenda.cn@gmail.com>
Subject: Re: [PATCH v2 04/17] dt-bindings: interrupt-controller: add the
 Allwinner V861 ACLINT MSWI
Message-ID: <20261207-engulf-refinance-7a2417f28ea7@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xjT98qB/WW3AmHRp"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-4-5f227d05c20a@iscas.ac.cn>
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

--xjT98qB/WW3AmHRp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--xjT98qB/WW3AmHRp
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcE0wAKCRB4tDGHoIJi
0viyAP9HrSLDJyHpl6zEUGHF2bZ+l7oGPZVL/u8jfZm1KwpWIQD/Rzo1GJ9NNnYU
6L5ehmHLCloT+qhmT5cLnvQexNbkQA8=
=PIbc
-----END PGP SIGNATURE-----

--xjT98qB/WW3AmHRp--

