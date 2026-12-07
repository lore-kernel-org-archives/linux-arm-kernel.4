Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB3D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 19:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37GVrUvS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ABMeRSXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AbR7xhrx/Vc1n3qSLTMr2z863AvXYMBaqzRFEQNW5Os=; b=37GVrUvS7+vhGQEyfFi+DjiboH
	Sg6lZUSY58P2Jb27sC/X50SEjTYN3emNAJhJLQ00gNCf7ee6ZQk1U4GFVsM5WICAlww4fuhik1ndj
	a6sDmQORKTsATo1WnYIgzIBTBscnxs4+gnIlQrVgcdanyDC+ugQKl3sbiEpVSkhwS+AZACHneln+j
	PdFVhsCLNbVcPYVtfo/GSWlQ1dUGIMQ6WWiI5/hyzv8tgl+xjg2EnKJC/aY3pSxvjYSNg7qqH4xYx
	fb9O2zgIzhZz28+lWyJT7YYCmdWXzbQS82NoKm7nrVi2TOVdCGyz0DMN+SJ/2aOtcyrRrswQqHNzh
	VJagQhSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae79-000000071AY-1UY8;
	Mon, 07 Dec 2026 19:11:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xae77-0000000719q-3S29;
	Mon, 07 Dec 2026 19:11:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40E9D62066;
	Mon,  7 Dec 2026 19:11:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0CD1F00936;
	Mon,  7 Dec 2026 19:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670665;
	bh=AbR7xhrx/Vc1n3qSLTMr2z863AvXYMBaqzRFEQNW5Os=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ABMeRSXTZwxr+l5px1eUxFkrzjCJIeKPUJozi1UcXm1j1uUefhRyGHnWrbndrGTjg
	 proT4jOcAvboYwgvzvxP4k+5eLlz/cu+BCxmJolJmhjUZJKd4DWCl1XA853GSBZVel
	 TXErFNVUYWVD6EkIt4aWgERb65DlRhwzZVkZAYanPGgEyHFVhme3HkBwHKkPTv+j9v
	 pAusZ36sWSgp335CGkwpwVpU3lv0nQl3vnEiuXpqWG0bPgGI2RdJsA1rjgV5u53akZ
	 eLnY5ODcJyICOoZWox7krdOaL0sJtj8e0f+7gzwDY920uihQRXWFTJkn9GX4rDUzsq
	 P9Mz6zu9slXhg==
Date: Mon, 7 Dec 2026 19:10:56 +0000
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
Subject: Re: [PATCH v2 06/17] dt-bindings: timer: add the Allwinner V861
 ACLINT MTIMER
Message-ID: <20261207-emphasis-hydrated-7b2391edacef@spud>
References: <20261208-v861-v2-0-5f227d05c20a@iscas.ac.cn>
 <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vc94Upp5Wc2ygsNS"
Content-Disposition: inline
In-Reply-To: <20261208-v861-v2-6-5f227d05c20a@iscas.ac.cn>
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

--vc94Upp5Wc2ygsNS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--vc94Upp5Wc2ygsNS
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcEwAAKCRB4tDGHoIJi
0gUrAP9KTxLuGRns5btflqNSyAUnvwlOV4iPRMnqtZiHcHGneQEAiG4+3n7CljWP
WURJq45fuO5rcGtpTQKY2BfmTc4v/w0=
=o6Qq
-----END PGP SIGNATURE-----

--vc94Upp5Wc2ygsNS--

