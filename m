Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kqn5xR3D;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FCh4Ze1V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mr/3ru0MHbinj/14Af0sXfl+4pj1NBXuaboDO4ECDyk=; b=kqn5xR3DuffFiJKv2Wdi7kz0GJ
	5yOeTRF3eLc0UW1i/GVg+frUyAVoPSmzAi21i5WuPr5IfO6J5ZQgTT+2c0NGEEmyL3fjkLYpnvJQQ
	Znupq8zxBX+ZvxL8ywjbiCNVPxzaiVjgFKrb7jKyeijJoEuv29FpzWjZy4akMTvIGPgIwsdtdZ0E1
	JFsqJRyn38e3vyZQADRahu7zzgypVbL4vcwIAOwuGl97g+IP38Y4LUaxfFmlqM2Vte630I8D72qwn
	upYGp3cVtLyMoF/PKg7ADBKfVIkNm9IxfRTnAp8NBgjIRAkswXW70N1fglBd0JsHqPVQbC77QOltp
	ulTHypiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmFs-0000000BxyP-01AI;
	Wed, 02 Dec 2026 15:28:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmFp-0000000Bxxy-3xQU
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:28:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4D2166254F;
	Wed,  2 Dec 2026 15:28:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E54871F00893;
	Wed,  2 Dec 2026 15:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225300;
	bh=mr/3ru0MHbinj/14Af0sXfl+4pj1NBXuaboDO4ECDyk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FCh4Ze1V7xv7SLJuRW2lEgXl1oNvfSQ3ck3hHMnUGqhl4dAuiejpeDc0YqUesApz5
	 CGZFB5tBkprCnEt/JF9/W9MyMzVttPGZ/Dgj2Is1JgkP71fCPnU7kFwP+mgUpclc/E
	 v0SyIiZZwBcOCF6dLmkXSU6TWI/xj3R0E0IsXihImqjNqlA82SEDfbnhGl4VuJjDR0
	 tRv20Oaqc05bfcESvpge8hBs4iWslmUB7PSTn6rK7Fgl98i4XJOzS/De9AD4Mt6nAI
	 iVCVoqcAu09iCPMlMC9prSdFch1LJp+y8mm8m81Up56G9XUgMj+9LQzPsT4Nd1uBn2
	 d6dJk/SEtC64Q==
Date: Wed, 2 Dec 2026 15:28:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Abdalla ElDoumani <aamsdoumani@gmail.com>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	Abdalla Eldoumani <abdalla.eldoumani@ucalgary.ca>
Subject: Re: [PATCH 2/2] kselftest/arm64: Check that PR_SVE_VL_INHERIT
 survives a second exec
Message-ID: <ad7f766f-c8d8-450c-a89e-79b934cc358e@sirena.org.uk>
References: <20261017182455.1884-1-aamsdoumani@gmail.com>
 <20261017182455.1884-3-aamsdoumani@gmail.com>
 <awnPKRtczyTiEcN0@willie-the-truck>
 <CAB8CcCh+kCbC=5mM6ueqObnDudAkXAw+dv3oG01MdnKUC1__5A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="hsu7jL5m3dfMutbo"
Content-Disposition: inline
In-Reply-To: <CAB8CcCh+kCbC=5mM6ueqObnDudAkXAw+dv3oG01MdnKUC1__5A@mail.gmail.com>
X-Cookie: Everything you know is wrong!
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


--hsu7jL5m3dfMutbo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 10:01:39AM -0600, Abdalla ElDoumani wrote:
> On Fri, Nov 27, 2026 at 06:42:49PM +0000, Will Deacon wrote:

> > Since this TODO list was authored by Mark (Brown), it would be good for
> > him to assess whether or not your patch implements what he had in mind.

> Mark, I took it to mean checking that the flag survives a second exec(),
> since one fork() and exec() is already tested. Happy to change it if you
> meant something else.

Especially at this point the behaviour should be whatever we currently
implement.  Even if it was unintentional it's been in shipping kernels
for long enough that it's ABI now.

> The early return in main() is there because the middle process is
> vec-syscfg run again through /proc/self/exe, and it can't print TAP
> output. I can move it into a small helper next to rdvl-sve and
> rdvl-sme in a v2 so main() is left alone. I'll wait for Mark first.

Using a helper like the other programs do would be much clearer and more=20
idiomatic.

--hsu7jL5m3dfMutbo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQOQ8ACgkQJNaLcl1U
h9ArvQf+M2c24v36Px5mY2/UOeUvL9VDzjsdnUwzasSC0ECEp99nqpgU154mcycf
tpfUQ7w3EyP1fi+SDQ7LcJgrHFYnJ+n4XObWjjVUn9z580DjhXcbCkKJ21lLLR3I
RYdHH4atz3ch/lzjkjmlJwCKboTmQUrFM41S1fj05btmXkxXfHLUJJZa8xJREnTB
4OENTsAwpGslYPF7sb8tuGxkpgRIR12X3/QhcG2UITiAegVywJOc+Qcg1+8uVODM
sRilFlTlLCsCu0Li0ibTLVOlIR+ORXmVEP7zpF647/RGE9SQJzsPKpXZX3UWpbkD
eRrjUl62xfT+UZ5TTXqUUAmxBAfWqQ==
=rWvd
-----END PGP SIGNATURE-----

--hsu7jL5m3dfMutbo--

