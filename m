Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35862606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 20:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aydrdaIt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNc/9Tmu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=W3gmBnN2QjuJjuaG4Wv5shobRcplend13jAUkpCfEdg=; b=aydrdaItsDiNdtlur2cpZOTMDv
	HRVOzuqE6bE5Cue/SGxYWI3M1IH0i6Fz0MfNVfHB7U0JBzFZjY4uz/x7Cwi1qCH7psfNLXijqtTL5
	UZXjsuhtApk/88aMMtmPkYf7R1ZvRcY5tC9SMf5ME1eXz2s8vsMnslyRbi2FZ8DFgRMKR+P6TLHzo
	z3aMEVpZohcfv0IfbJeJWg9zbXOOcop6Hl9xA6JGreecXs7fLzdrxZJsDKNXqzuUuH5iyo3YaYrpt
	z+NM5jTJZ5E1RXGOuF/pt5v5gNmv4MhS9F9EckfmwN9OL/D8lEAaM5hdHxdnhMFDPn8fWSmtJjCUE
	GWLJpowQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjow-00000009Al5-14f9;
	Mon, 21 Dec 2026 20:17:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjov-00000009Akz-0oaP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 20:17:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1797760107;
	Mon, 21 Dec 2026 20:17:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6D11F000D9;
	Mon, 21 Dec 2026 20:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884239;
	bh=W3gmBnN2QjuJjuaG4Wv5shobRcplend13jAUkpCfEdg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kNc/9Tmu+H3/VhXOhCwUUkyFxPlJh/9c5ndA4caueY7zNPMtiSvVJBrnE8xg+Y/v7
	 UU3WSj+YTuTR/bhJv7YRHt9nfTJ/OlouXanfUTHN+VaCIqzZmuLNAmYNwUJmd9SvVI
	 ozISsOMVV0hxRAzRjL3UzxY5KwmrCSKMvlEL1v8W/yf6JVTIafIVR87dNJhokcEjxY
	 O+c8iUx3SvqEk9e2ot8KWSIoDgsTP4mooqfRMDGVxaWSrFl2sl/4QSsr9d5cekbEq2
	 SaIl9oVR3TJFeqjixr33WxH81dK1wF3Vt5oPrQSdNgSlZLVKmKebqmUQ+4Gew126ov
	 y5+5mi+cxnRAw==
Date: Mon, 21 Dec 2026 20:17:14 +0000
From: Conor Dooley <conor@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Paulo =?iso-8859-1?Q?Jos=E9?= Rolim Braga Filho <paulojjj@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Message-ID: <20261221-unshaved-given-fc1dffa0be13@spud>
References: <20261220223254.3478569-1-alastair@d-silva.org>
 <20261220223254.3478569-2-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Rfd8MCzqggzUT+uI"
Content-Disposition: inline
In-Reply-To: <20261220223254.3478569-2-alastair@d-silva.org>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Rfd8MCzqggzUT+uI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Rfd8MCzqggzUT+uI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymJSgAKCRB4tDGHoIJi
0vk7AQDaoCXlCUlned4KONPdJMUdHFGSdwJQdHpyT6Nb1Q6PUgD8Dx1j4wViHJwW
4NGZGT825NtXSxjjwY8GSgwRWphYZA8=
=zYw2
-----END PGP SIGNATURE-----

--Rfd8MCzqggzUT+uI--

