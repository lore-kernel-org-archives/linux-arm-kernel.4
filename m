Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BD3606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3cdApXRb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy7Aa+RT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wiogHTePqFIuaHL3WHlgc7EMOJwLUjFsQaV35MBfp3g=; b=3cdApXRb+OezFwKUkgNaPvTLXh
	89PLWnLgsLuz/jPKX0bW7sClQjcOzft2HXVWXe6SDmVrQ84WgYevBvRUpc7WkNd6RVhM+dRm7P1Rp
	WhBPaRxA2vWxDEQ3wiYNACvEx0oFnLIJXg0Ar7wvQ4PWiA5TW1kq/Csr5CG2T9cGq0Op89RIIM1xH
	fnThGtPtsAwYfdJ5RYt6PpAVuIPPXjH6FMHsF9PZ+WAwBywt8iPkTrW975dciA2N1odREM2v9IgWW
	Zf41kfsTr9Jz4GdI9kkd4iHfd/yAaYysJwguFhqBMfaY9ZNQgRKPceGDRMNRCeORh2LjMWKQBgmLI
	KKuvOeng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0ui-0000000A8l4-2LpF;
	Tue, 08 Dec 2026 19:31:48 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0uf-0000000A8h3-1zbI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:31:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E293E60A57;
	Tue,  8 Dec 2026 19:31:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A94531F00A13;
	Tue,  8 Dec 2026 19:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758304;
	bh=wiogHTePqFIuaHL3WHlgc7EMOJwLUjFsQaV35MBfp3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cy7Aa+RTt8X0evKlsXHmBE3eGGgXu4cjrrsWc6klephztJ5dJBCOFvSRcmfv+c1Vx
	 MWqCUjHo/S6/xCyQQ3kwDWypMipE4XlzCERIa2vxEG/avco43dSdACjPKCJGZlqTzv
	 ACYfPssv1bW9SUxdAJ5Kye1yvvv4yIPKP72lJDk5yA5XrllsQ4W3w8Hlce6f/Ji6yF
	 8zySFRSkvg+uB2ycxZIgletrd8vCDFHJ3ShY137+vzPxVk9iJdOXKrb/fvh84bPXQ8
	 mVodRh82v9fr8hOhAkl6+3jhze4Mu3kav71/7WVcwP+oANEryp8tob6999GdJqYRxL
	 Omelhbvnf/7Lg==
Date: Tue, 8 Dec 2026 19:31:40 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, arnd@arndb.de, daniel@thingy.jp,
	romain.perier@gmail.com
Subject: Re: [PATCH 2/4] dt-bindings: arm: mstar: add the M7642 and the
 FFALCON 65S535D Pro
Message-ID: <20261208-caress-richness-4338e41b2615@spud>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-3-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DBgXFzadGn0bWQ8r"
Content-Disposition: inline
In-Reply-To: <20261208073144.2257688-3-emfox@debian.org>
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--DBgXFzadGn0bWQ8r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DBgXFzadGn0bWQ8r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhbHAAKCRB4tDGHoIJi
0m+JAQDFKWCC81cBfsDNKSK0TE9AaBEjKjNqsn9bu8g1QbwzNgEA3DE/ctusXRBs
tCG5vw6P2uRzWxS1OZjDMo8BKtzOrg0=
=FAkl
-----END PGP SIGNATURE-----

--DBgXFzadGn0bWQ8r--

