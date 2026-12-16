Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6283E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KtoALs7Y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8l++OEi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sjB/7Rc7mx+qmonMNQPQm4AMJsUupJ/5OkJSx7j/w3s=; b=KtoALs7Y70/vkJZ4UsQ191ZzOp
	8vfbYm67UT9yJd+fpgy/RoYtbKFesdHMSOTWnC2Y/qaVnJV1jWS/SIU8McZkyDtJnPQTLwGb2Zh8Z
	dsXrfCyEu/VfFvSqUh3RQbBEp35fKcKxbJOGhL+Qgt5zMlRwlANbrQrCZzFyx/OykLQHi6Lktz9LK
	lijG28g4PqMiO5IPN1qDjopTtxksiSWVfoBa7o+XixAsdylcHcSQn9fO3VAefRZNFoEEP/GF9omAl
	Zu2cpgnOjBN+rXChDalUrV2VwCx3YCq5KK9QM5RdiFCPopUa0GtJuMZnQHEqdSHF7dLw3vjOtLANA
	FX9it7YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnxt-0000000DgvY-1w2o;
	Wed, 16 Dec 2026 12:18:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdnxt-0000000DgvJ-0hy1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:18:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C8C2612C7;
	Wed, 16 Dec 2026 12:18:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBCFE1F01562;
	Wed, 16 Dec 2026 12:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423516;
	bh=sjB/7Rc7mx+qmonMNQPQm4AMJsUupJ/5OkJSx7j/w3s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=L8l++OEiLy3JZtW/fqAMT0nXyclirPImgK0mnrXj6r8J2zmazAhkycJXpMZh+zAzU
	 AN8Vm0Nx8KlZw7E0PaFNml/B43i4yGXY4cNiC/sc3lZLGg4FCSZ9uKUCsk9vXKdYEW
	 hbztdXzvGrnwlvKIUOCEY/MhnHWjmaKhKk1SFujkYmFh9G4XwLctKot3A8P5DgIocR
	 yy/XltPFxWXLsB2224eFIazmX2hhvNMqkY7nwnzTI0NlzEzISP81RUfmsUdrVqNs0+
	 MlKL2Wq0tiXYpevzTQ3qNiGOW3EU1DAc7bIhni/ZuxNcElPmHlt4LkpsHd/meaYWC8
	 yYkFqPRAZVzlQ==
Date: Wed, 16 Dec 2026 12:18:32 +0000
From: Mark Brown <broonie@kernel.org>
To: Mark Rutland <mark.rutland@arm.com>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64/fpsimd: signal: Require ZA context when
 restoring ZT context
Message-ID: <7b414def-2b30-422d-9e22-8bbd9de3fabd@sirena.org.uk>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev>
 <20261110221836.3265929-2-bradley.morgan@linux.dev>
 <ee1998f2-69dc-419a-b388-dd4e08cc68d6@sirena.org.uk>
 <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PwviX1nrYW7vrvJD"
Content-Disposition: inline
In-Reply-To: <ayJ_5Rllw2va3CUw@J2N7QTR9R3.cambridge.arm.com>
X-Cookie: Auction:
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--PwviX1nrYW7vrvJD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:11:17PM +0000, Mark Rutland wrote:
> On Mon, Nov 16, 2026 at 10:48:26PM +0000, Mark Brown wrote:

> > I supposed there's an argument that the signal handler might've intended
> > this but still, this does feel more sensible:

> > though as the Sashiko report identifies we still leave ZA untouched if
> > both ZA and ZT are omitted from the signal frame.=20

> For the benefit of others, I don't think there is any real problem here.

Yeah, I don't think it's a particular issue either way.

> Given all that, I don't think any code needs to change. The
> documentation is simply wrong.

I agree that documenting the current behaviour works just well.

--PwviX1nrYW7vrvJD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsigZcACgkQJNaLcl1U
h9D2wwf+O5Z7oxSKcNYU5KJEvJWktab26kyE9+9xRh1PX5Nd7Od6V0seqk6bkdmt
5B0WeyF5EhG8tljPIpBoddlvbxcN1nSaemtoqePrcZaL/laiN/8EVU79lPV6phVe
EVXTijMit8jQroD4Zw3mQE9mAeeAJUWWhQVX/NliGRb3LvQHCbfjs/zphvfDBsPf
kxLaRwxKfoWAI4VTaUPbM6u7f3BOXQhqMmG5Oo2PyT8OM09JMolJ3KeKp+UDO5a0
lYtVvRCQWSNYOu9q3ibGhpnphvqMphr7clMLTFE8/vetn7mOoUstGm5SZVrTkAJ2
8MAiHtyRStp5e4wE1bDKY/RTdQ2Huw==
=bOF7
-----END PGP SIGNATURE-----

--PwviX1nrYW7vrvJD--

