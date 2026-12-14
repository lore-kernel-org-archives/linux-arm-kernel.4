Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501DE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 01:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pzoO4kKI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuIKuecX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SKInqKg8FL/rDh0W9+J4Xrfe92ZfFq9hEuB0F1B5bdw=; b=pzoO4kKIHfYaAtAQen6ERBKXDL
	VD/K8J2/Ln45GOiWXVwDndZ+JEP1sTnqTqICoefReWNu0Z3GsKQKHRrmMzYAYjS7oqtQRsF+X/G2Y
	FwlI0XgQ1PMPMDwLz4lRTW65AWqY5cu+/HGhEYXixuGsyGLBGUnInPBwMf9oM0QTKJ+SthYOriSK7
	19pKAojRF18fJD34qEoqmQl+nqVDiYE3632DWij/6T2FjUecSA7nvpalji5w+jXPqfJtRTZySZ9RZ
	4uMrsMXuysKcHniHQF2DgDO0GMSir2aiUgQVuSv7tQ+pGRCZZWm466pOIrrXUd+VKNaVgg8VP/K0/
	fo4z4AVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvCs-00000005yMP-2s5B;
	Mon, 14 Dec 2026 01:50:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvCq-00000005yMG-485v
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 01:50:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 575114409A;
	Mon, 14 Dec 2026 01:50:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0422A1F00936;
	Mon, 14 Dec 2026 01:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213024;
	bh=SKInqKg8FL/rDh0W9+J4Xrfe92ZfFq9hEuB0F1B5bdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FuIKuecXd9XTsTjuKwH4hGA+iLOxwYO7UppGsljWRHFC/9d7Q5cjSxwTEVg1byQ/r
	 eUIeONvi+7FyXvQoLazqHSp6uZ0DAOM4/xJ/YNLJJmS1bxuT473fGYSK6mhGuzQHyv
	 /aVPov26EUyup6QDupv+lr7821sQlSCARYAnIgAcrhYr3XwZS4e6zKXLKtuU44gad+
	 bMg7elWUlwRbrl4es1P69BdFbPpZVLpavkfHWX1e1CD3kfngtkrbyc/9EN8Y/43MdO
	 gXRwznFG7qDRtIozKbAI8EtVmkM/jxuL19pmXnLK/eCcvflfm+CeiBMbGhLGahBRfT
	 3KG9m6cL5FL8Q==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8046C37FF9D7; Mon, 14 Dec 2026 01:50:20 +0000 (GMT)
Date: Mon, 14 Dec 2026 01:50:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>, mark.rutland@arm.com,
	kernel-team@android.com, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions
 with KVM to fp-stress
Message-ID: <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
 <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="bSxKquQE6go9uvXZ"
Content-Disposition: inline
In-Reply-To: <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
X-Cookie: snafu = Situation Normal All F%$*ed up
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--bSxKquQE6go9uvXZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 01:22:37PM +0000, Will Deacon wrote:

> I think kvm already has selftests with a harness for running guest code,
> so it feels like we should probably leverage that for the actual
> fp-stress extensions. It would be good to hear from the KVM folks (esp
> Fuad), either way.

I did consider this, and did actually try that way a while back.  In
general my experience with selftests referencing code from other
selftest suites has been that it's a relatively frequent source of
breakage, the typical pattern is that the tree being referenced will
make some change and not check their dependencies (or not check them in
all configurations) leaving things broken for a while and/or making work
for their dependencies.  That tends to bias me towards wanting a strong
positive motivation for linking two suites.  The selftests build system
doesn't provide much support for this either, and KVM builds it's
selftests in a slightly unusual way too.

In this specific case the actual KVM interfacing is fairly minimal and
is a bit disjoint from what the KVM tests are trying to accomplish.
They want to run some guest code embedded in the test program and then
return to the host, typically with some interaction between VMM code and
guest.  This wants to run guest code from a separate binary that ideally
doesn't interact with anything outside itself until the host gets bored
and kills it.  It felt like it'd be a lot more work to bring the
fp-stress loads into a model where they play nicely with the KVM
selftests framework, and I think you'd still end up with something that
looks a bit weird compared to other users of that library.  There is
duplication but I'm not sure it's in things that are likely to change
much, and the effort in bringing the two existing sets of code together
just didn't seem worth it.

--bSxKquQE6go9uvXZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax9LXAAKCRAv73Ows9A4
icU5AQDCfhpts6EpW0PR6GhV71S3Y3tJR3lbIZ2a3ovcatth2wD/YFbMAEd1mG1M
BcdCl8rO5Zv3a1UlraTIg7Uz0XifWwk=
=Y9PU
-----END PGP SIGNATURE-----

--bSxKquQE6go9uvXZ--

