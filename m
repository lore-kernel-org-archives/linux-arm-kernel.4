Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D513D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UbmRbNW8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRLJv3kW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pJYBEfCrn1K6QLYYlaqAXwRC3BwpunE2JJaSDz6qPy4=; b=UbmRbNW8gNbTn/EB2sgm1rYXYI
	3VM3AToPV/jWAGCVD5op6fh/FisR6eAUNN2qlSqitBgpIENbEb51A7Z4WxsaZrLZkek62fr1lMX2t
	e0E2WZ+xTm0RNAELgDnay5e1GaEKbDEMETyYw7NdZ6mPuRFCh+ij0O+H9ZzIkAuVIS4ZwAvmRbdiY
	t/2MFWa+6iwrRkUlelPr/rrLFF9Kkl1irXErh8uRhle4fJkUBLM7e6s859VK++3Mw4xOsCoJZQObC
	f6TmGeGXMPnNEw2ezHX3vc6m7deT3rerhCqhZR1toXQExyyMt9hCzU7fS4jP4ennLf+KZly/iOok7
	mhNDh6zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbui-0000000BplW-3CX8;
	Tue, 15 Dec 2026 23:26:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbuh-0000000BplH-2Bfn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:26:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E35394169F;
	Tue, 15 Dec 2026 23:26:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E6C1F00936;
	Tue, 15 Dec 2026 23:26:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377190;
	bh=pJYBEfCrn1K6QLYYlaqAXwRC3BwpunE2JJaSDz6qPy4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HRLJv3kWGMZ7D395v3GqgR32+XfSYWMuhqaf9thpijDvbez9G8u+fj0GjuLASlpkb
	 mzYahvpDAZZlI/34ij28TiREpTPfJpAVmNphRAKRVn4mX+P1fZDR3EShp8vdMC75Ha
	 jGnyiZbd+cg1A/GC65wOeKChBVuSZPGU4A1dHMhU3Crk0ztz3ba++o65SPy1uHbLpZ
	 5PNtbOS5J5R3OLI/KidsdJX1IWM0rVFP24/Esc3UF838CYNOWz0rLnTuMqH98nW2nr
	 gDSROVe5RRqKFLKdoPo781rK73qvKqhTOoj6Kg1h5F+F7qrwhmSheAKQXXbIRtFTcV
	 48Sqo2roYXM0g==
Date: Tue, 15 Dec 2026 23:26:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	kernel-team@android.com, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions
 with KVM to fp-stress
Message-ID: <5ac51c6f-9bde-453a-9858-60e85dfb1150@sirena.org.uk>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org>
 <179710104258.2795047.9674963313956268958.b4-ty@kernel.org>
 <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
 <20261215202100.1264462-1-fuad.tabba@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vgljfRiV/EPgk8xq"
Content-Disposition: inline
In-Reply-To: <20261215202100.1264462-1-fuad.tabba@linux.dev>
X-Cookie: Slow day.  Practice crawling.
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--vgljfRiV/EPgk8xq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 08:21:00PM +0000, Fuad Tabba wrote:
> On Mon, 14 Dec 2026 01:50:20 +0000, Mark Brown <broonie@kernel.org> wrote:
> > On Sun, Dec 13, 2026 at 01:22:37PM +0000, Will Deacon wrote:
> >
> > > I think kvm already has selftests with a harness for running guest code,

> > I did consider this, and did actually try that way a while back.  In
> > general my experience with selftests referencing code from other
> > selftest suites has been that it's a relatively frequent source of
> > breakage, the typical pattern is that the tree being referenced will

> I tried porting fp-stress-vmm to the KVM selftest library, with the
> magic of AI, to see what it would involve. I think the library is the
> better place for it, but it's not straightforward, as Mark noted. Other
> suites can't build against the library, since it doesn't have an
> equivalent of libcgroup.mk, so fp-stress would have to run a binary
> built under kvm/.

Yeah, that sounds about what I was seeing - it's not impossible but it's
a bunch of work, most of which is in the build system, and the result
has clunkiness that it's hard to get excited about unless you do even
more work.

There's a project here with kselftests providing libraries in general I
think, this should be easier than it is.  I do have a backlog of half
done kselftest build cleanup stuff I need to get round to, but that's
all for more basic issues.

> In this series, the duplication already isn't free. The IPA size is one
> place where the two differ (see my reply to patch 8). If other suites
> could build against the library, moving the VMM to it should be easy
> (famous last words).

Having done it it's definitely not free, my thinking was that the cost
was pretty much all up front, once it's there anything that breaks it
would most likely be an ABI break or extremely shiny new architecture
that's a lot more invasibe.  As a VMM it's pretty dumb so if there is a
generic enough library it should be able to fit, it was the getting to a
library in an ergonomic fashion bit.

> FWIW, I tested this series on QEMU (VHE, NV and pKVM hosts) and on an
> Apple M4 (pKVM).

Thanks!

--vgljfRiV/EPgk8xq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshzJgACgkQJNaLcl1U
h9BaCAf+MMwT7CMroTymYy6TTQvju/VTKn87q8UcLW0SeahP2hU1DQfugEgooEPU
Lk1DAjlA2wBPBBsL1v3Khb/UxNmzNZ44wk0m9yLwLXZqtKTfaMGZWDZp69NxyM6D
pTcheGInbSKi+MjSb0O5AxFWiTBtYSkQlZCos6rqqzXiaBk9l5h92+zc+cAn3dPa
c1s6veujd+RMwJMQD5BnoOycSqgu23DWbzc5cj7SQGSeHxeYcVa0pX4sBc0H4Wy+
6ewfmDdEHfslNO0grxegIDm39L0KZABnJgdSvBpCOA6Blaui6v7SzKqn0umlkjKg
eF9suVWL+/BI5ws8igHDhgKF2ustcQ==
=d9gt
-----END PGP SIGNATURE-----

--vgljfRiV/EPgk8xq--

