Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1384606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 19:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xwgfgb61;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWauaAEH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iCeRIcmAg1JnTd5APA/3y1gT7t6zrQYZKtjvXzSse98=; b=xwgfgb61znosNpZL276FaQn/Kb
	KBqejnxd8BV8s9YAvsCD8Xy8ltkVtQOFmaSVfzmofVwo0eR2SYGRUXzrsrAOhjtGobG/AgdYXD+2y
	h2//xZfNFUVnpFe8Tf7u4SX9D7mpuudleoi72NWnAnF5CYUZ+1Va/NltnnParTTC354ozmbFuGF5L
	yPRjXwQFKQCOsBpY68OIw9UGFuCuXrCZLMyHpzXxN5Tc7WvNZq9iVYJ05t/0MVuObsbmbXs4ecde3
	q1YBVXZ1lHjiIogqiPxmIL+eYdEk2TZ9aVOaM9QGLP/4uq8dxEtwJRAdWfOBC0fy6/BXhWT+PaU4K
	XmSP4vRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj8J-000000097D1-3KA0;
	Mon, 21 Dec 2026 19:33:19 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfj8I-000000097Co-208u
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 19:33:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9349661E0B;
	Mon, 21 Dec 2026 19:33:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7470C1F000D9;
	Mon, 21 Dec 2026 19:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881597;
	bh=iCeRIcmAg1JnTd5APA/3y1gT7t6zrQYZKtjvXzSse98=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hWauaAEHHYPKAqgw9kUlkh6kUgbtAMH96bFqu42ouO2Zx9/qrGxxmOPP48uDzbSON
	 S22fvgA/00iDy64Qm8ejDTqlVPOLCJzMqMp7CynhdguZYhDyYgBWXW0GH+7jXolPiY
	 54HPviMIjCzKoyw8XH3XbpEWcsCTd2N5lnogPmmLlr1NrXoUHP61UG/R+z1hkPMcCA
	 lPhUkxsAyIxZ0evI+f7cU5wocOwp7+9UKy1txHiHJYBAEzSZh5pYn8BCWGxhVLFmTQ
	 qVxC5s0cYj4RaOslWwmhHer07niGl6gYgtRW3ndgnWnSCdeTWheuyG/e83ibeeHo78
	 r5MgyxE3h7e5A==
Date: Mon, 21 Dec 2026 19:33:12 +0000
From: Conor Dooley <conor@kernel.org>
To: jiangtianyou189@gmail.com
Cc: bmasney+clk@redhat.com, s.nawrocki@samsung.com,
	jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org,
	sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org,
	peter.griffin@linaro.org, linux-samsung-soc@vger.kernel.org,
	alim.akhtar@samsung.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: clock: exynos7: Add MCT, AUD UART
 and SRAM clock IDs
Message-ID: <20261221-frozen-stride-3ca005e3a8df@spud>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
 <20261221-clk-exynos7-peric-mct-aud-v4-3-9de60e4c7917@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LT/DPKoem/zO3b+M"
Content-Disposition: inline
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-3-9de60e4c7917@gmail.com>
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

--LT/DPKoem/zO3b+M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--LT/DPKoem/zO3b+M
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl++AAKCRB4tDGHoIJi
0qDNAQCH/6xJSnNPJ8jOyoRUux6juU2MRcIBfngfV8tVM/dD4gEAtxqbEnOmYn3+
fvcxj640XLp30Zbwq92yy9s01AmRXgE=
=NCuI
-----END PGP SIGNATURE-----

--LT/DPKoem/zO3b+M--

