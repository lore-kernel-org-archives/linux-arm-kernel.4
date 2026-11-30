Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D1D606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mp2PsI9y;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSdj7u1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BxOfD0cU2AX9pu44qV7Hnki5RHvGZP4t4eCWp5zVTuo=; b=mp2PsI9y/LOO29DIEmldHp/mNT
	uclPmUdETZZyBcEKBbeW3hrS+U8e8Pmilx6+VLP49E09j2079n5YvEJVax5vC5QCj7HKLANxzjUbB
	0HZnC7WqnUC6yQun5JQilneheD50UD1MCz0B2/cOD88x1nb/et97K1BbrEr80WRSylM7w8zQPzOr4
	k0nfRi3w54m1h1Ujmkbmr6lbuk2AZqdeBbqWat5jG0bp2hFr9zXjwYZm6Tr9B87nR2V6hPW1fVjbB
	pIhShHuFs8klg7v99Jgd40642ZQN0ySCPaSANiNTVJp7xUzsn/mokPeiaVYZy3XFLI35i7m6eyFi2
	fqJBMQOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4ja-00000005Lh3-3GZf;
	Mon, 30 Nov 2026 17:00:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4jZ-00000005Lgw-1yqu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:00:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A3B4D605CE;
	Mon, 30 Nov 2026 17:00:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D011F0089A;
	Mon, 30 Nov 2026 17:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058007;
	bh=BxOfD0cU2AX9pu44qV7Hnki5RHvGZP4t4eCWp5zVTuo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSdj7u1S9Pc2+0KjvenzJbmHmZXK0YaQXjX0IFy4Ks/iiuGaIX2qEI8fssKPCYF/q
	 xynGZmNuB3iFYmGvfxZGUo9MNlHc+oQQsQx/FSy2Bs3/btT5vNli5V/6olIx2GTWBK
	 TiV3XN8uJsJAk4Xu5w/ylF4kIJIMgAYFGbtx77FV6F4vSiWs9W8i9bqJp7SVwjnLJ/
	 BNd6n9zBML6ZAMLPfy3/cl9ux+ack5sNAevzzJhcL2XLfRHD5NDtz4NuoMBNRGHNJu
	 Loi/hV5Y/D3DHESh98qQSJa6H6zqH2ck3LqYbSR4HV43i1l1t3UwfvrGinU2KmctdZ
	 7mST/I5Zdo1fA==
Date: Mon, 30 Nov 2026 16:59:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Leonardo Bras <leo.bras@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Peter Maydell <peter.maydell@linaro.org>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	kvmarm@lists.linux.dev, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v22 03/16] KVM: arm64: Manage GCS access and registers
 for guests
Message-ID: <08d60b3f-e2d7-4f55-826e-c6bff6d01552@sirena.org.uk>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
 <20261130-arm64-gcs-v22-3-80454edf47ea@kernel.org>
 <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="4efnste/3EAePJzl"
Content-Disposition: inline
In-Reply-To: <aw2pE1a1aIPOD4RY@LeoBrasDK>
X-Cookie: The Moral Majority is neither.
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--4efnste/3EAePJzl
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 04:49:24PM +0000, Leonardo Bras wrote:
> On Mon, Nov 30, 2026 at 04:35:44PM +0000, Mark Brown wrote:

> > GCS introduces a number of system registers, on systems with GCS we need
> > to context switch them and expose them to VMMs to allow guests to use
> > GCS, including forwarding of traps for the EL2 registers with nested
> > guests.

> As per [1], feel free to add my R-b.

Thanks, I felt like I'd changed the patch enough to want confirmation
that you were still OK with it.

--4efnste/3EAePJzl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNq44ACgkQJNaLcl1U
h9D9wAf/bnimoLkib/MahQjO9MxHqUku+ia2gNik+WiMK0o+npSX6yYlJ3sV1J0c
Su3+fiGe1Y+6MjqSfCSg61lSzuR1dnttlcsDp2wwB4uxKfhvmdBFiCafOSz450Kx
oiqADiWL4uiHH3XbULecHOMQLxscRdAjxCE83iMdAIaOKaXdwk5jEFevKIwEKqeI
oqqnQ73lJ77xs7lg30WgKunBIUEjDoSc6LCXhLSOR+dgnK9tOJ/IsKKD8yv/l4dE
6yyZ9JTzSaGUYaLphPBuAcbDRCBoboDy1aGpnPwkm84HLbhfROHBC5chxgap/3Q7
7Uc+JyFO9BTJnp0SjvcrLjBJi5FIMg==
=jZ97
-----END PGP SIGNATURE-----

--4efnste/3EAePJzl--

