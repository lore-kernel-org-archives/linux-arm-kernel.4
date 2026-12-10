Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D2A606A681
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gWTmpUk3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je9FYE54
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=juNdSw4IHlzjQlIaHfsdlD26fnbOtzy+FfBTtt85sBo=; b=gWTmpUk3L8mcnZFOxXB220W9Q3
	IO1xjjCzHULNf9T5M87P66jolKuptnlikcUKEN9H13kcynu6WtFTkhsWYIy9XgIPuiIhWthkNUgU7
	zk4z/BhiIGGKNSc5g46lfiYlvE7oXNAH5utehR5xsQs2E0FqMqJ4OBdLjLbIs36DlDZVi3uRWXm0a
	nZgoFpf8zegu/RCM+LqKXc0UqwVQdMYuYowWe7WFSaG2CaV4wWIo96uOv7037Pdylvnbpsb67dYov
	zLUY59aJ0uYVxmpeG1pyDrmjbrYtQaopi6FZi8vXA6rBL4FFpsIW3z0W10i5/7IavnZUVM2YffHob
	PQP/RR1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRo-0000000GDDu-0uY0;
	Thu, 10 Dec 2026 18:00:52 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiRk-0000000GDAR-1YjM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:00:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2505C4057D;
	Thu, 10 Dec 2026 18:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBAF11F00A07;
	Thu, 10 Dec 2026 18:00:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925648;
	bh=juNdSw4IHlzjQlIaHfsdlD26fnbOtzy+FfBTtt85sBo=;
	h=Date:From:To:Cc:Subject;
	b=Je9FYE542+DJm+pZpPhA+HXG6ylR/KOy1QdcK9DUdFyB4LBIsEcaUHYEPgbjZjeJA
	 QadaxfZSnUt5mXEWkOwrUZWQpjr0dauw+Ach4u8kzGaRryOkxwOyIx3oP3oOcRxmX+
	 UYML2iTzZr4D08DdjlLuw+yz52L8UFeiXREBL/3HMQjpjE4EOReh1fUuEb9i74SBnm
	 uSMhwhDAyRhX7TjurE5togY46N8jS4Ec4RaByVlkTM3dyQlpyE5IQw6w2ZDC7WgXC0
	 INrP0/3M92JWU96HjnZgDW6klsldf6l0lCpQAlIgtp8sNPpVRCel1iGv8+7hlUz8xG
	 4mBOpIgp8zEAA==
Date: Fri, 11 Dec 2026 02:00:43 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: soc@kernel.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/2] Allwinner driver changes for 7.5
Message-ID: <axroy3xDDCfHJRFT@home.wens.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="FzqgyoTFqPX7s1WG"
Content-Disposition: inline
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--FzqgyoTFqPX7s1WG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-drivers-for-7.5

for you to fetch changes up to 0579c829dab1bcc328a2b31cc4d39a4205d10c9b:

  soc: sunxi: sram: Release node references when claims fail (2026-12-08 01:53:19 +0800)

----------------------------------------------------------------
Allwinner driver changes for 7.5

One non-urgent fix to the SRAM driver to release OF node references
in some error paths.

----------------------------------------------------------------
Zhu Jun (1):
      soc: sunxi: sram: Release node references when claims fail

 drivers/soc/sunxi/sunxi_sram.c | 2 ++
 1 file changed, 2 insertions(+)

--FzqgyoTFqPX7s1WG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE2nN1m/hhnkhOWjtHOJpUIZwPJDAFAmsa6MsACgkQOJpUIZwP
JDDQ2xAAkhiVphkCNRkq2FcxhY0yknbti1zFiQ9RIRXJEERKW+21S+a1nx6gU3Nu
P2Aqw9A2ASolJRBBf6/1ruFI24SF0UuOUjDkPwklSlj/W2QIrw8GL/9qqCwKRoek
RJavosKs7ixiTiC1/prOv5OaBQ7AsZjq5OTsIGtKdo2RKFK9EuxDlNdIpP4YDnKP
RRrOy3Rw3GY/i2f0cxe+k7V/ZJ9qaemW7sR04lF2GwUZha5OpQuN04flI7TNknQn
uuATvN4ax7tRI/u1Sy1s4D4/wenuUCRCy71gjEi6MWmjEeKg4lb0xxrTWG7TM0He
+VJgkO7BXbwUVVQ5BpCYMu2JYv6lHmIeuAhHgPl03pX+W1gTiwjHQnDlWLwDycXy
EsK2zEN4axSlWeoFZbs34yx9BFpA6XpZ/A1gXNYpOBEbtHmRWrhTC0ka2wdzrWfr
UXBNfffbGWV3RoZ+YA6qq7G1oDwX58kzhPfVrC18J7288sPcvVpeLdsFcxR0GZNN
0disZEOn0UdbI3DS9JVXc0FcxojOTo3hq7b1227Nn/qr4/bspPL0cfndvxfkyvy7
8p5FnEIIV62JafThqt3OVstje+ThTr4XqK3gAjxYVWnnuNzaqkOLYp6vSowyeALo
BJRax62DE9NtakuwrqHJaugLz1m0NQp91WGLlsmaPmx5lvqATEk=
=KrFd
-----END PGP SIGNATURE-----

--FzqgyoTFqPX7s1WG--

