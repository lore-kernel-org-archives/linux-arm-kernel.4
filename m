Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C4E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3lA+vYi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PacP/6U7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=; b=M3lA+vYi0/AGaapyx9KWcYfxE7
	WyVMNi57suwI3P9Kh1aE+dUIUjB1qZ7dYt78yYS7dEDssg69SEUoWm5es/g3jDw9JfITGQTE+ypa1
	JYbk8UWEwnyzq2hniSOJlq1h6SHQY+ciOUbV7f9ImQNfxBny+an5YjQ6wfDbSxv2WZDt/adnv2kR6
	myoVEZVO+PGGcIOKnPnItOtAk0DdFU1mvysWGvKs9sOVj5N+eo5NyvgWZarFa9PGSxK/tzqLshgZZ
	ZeYrezWh8uVaYn+FkSspZokh67OVvTo0cHCM/NsZq2YM58CkybLSDuIqTPzhIGiGKJ784bTj1wyqE
	AMfMWDaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj3hq-00000006g4x-06Ov;
	Thu, 31 Dec 2026 00:07:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj3hn-00000006g4o-3jgp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:07:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDA2260087;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7C31F000DA;
	Thu, 31 Dec 2026 00:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675662;
	bh=JrUOK+q1qZHtjKT//dvnUM++mlqbjtBSWxa0OIPCpfs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PacP/6U7ec0LnKnaXSGrxFDNmsZGR9JfxfySAEn4l6Nu0Jn5M2Kxib4o7Z4tWTtzE
	 icVSLmHR+4EgihfDaaEm+QWw6Trr6HvJQo+XP/luBdcYRH3Op8arbGYgdizV/98otC
	 eSAJ5hqLpTe8hNPk8EO6FLjYYLBlQQ64O+w6QbksePZ5lkPEiVb71YRBTxSl9Jha91
	 9zX254WGWShaBnIbkShWChVdUuCvEp0D4o7QjufQZWnTn6jCZoLunQY5Tey36v8Dq0
	 uumy6bAuXW9LOKW0Bc7MXV0VTx0d6Z3bUDwyZb31MNfa/FnS7PWVONDNVPYkkmZT0w
	 KXpcjX8QyLY1A==
Date: Wed, 30 Dec 2026 16:07:40 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org, linux-s390@vger.kernel.org,
	Breno Leitao <leitao@debian.org>, Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>
Subject: Re: [PATCH 00/40] Migrate remaining arch-optimized AES modes into
 lib/crypto/
Message-ID: <20261231000740.GA139478@quark>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
 <20261229203230.21820-1-laveeshb@laveeshbansal.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229203230.21820-1-laveeshb@laveeshbansal.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:32:30PM -0800, Laveesh Bansal wrote:
> On dm-crypt with the workqueues off XTS was no slower. ESSIV reads with
> 512 byte sectors were 6% to 7% slower.

If it matters enough, we could add a template-free implementation of
essiv(cbc(aes),sha256) to crypto/aes.c.

But IMO we should not nitpick the performance of obsolete stuff like
this.  ESSIV is obsolete, as are 512-byte sectors.  What matters is
AES-XTS with 4096-byte sectors.

> I checked sashiko's Kconfig point on patch 15 and it holds. I ran
> olddefconfig on a minimal config with DM_CRYPT and
> CRYPTO_AES_ARM64_CE_BLK and got neither CRYPTO_AES nor CRYPTO_XTS. I saw
> no such problem with a config based on the arm64 defconfig.

kconfig backwards compatibility is not guaranteed, and transitional
symbols are cruft that have to be cleaned up later.

A lot of algorithms have already been migrated in previous releases
without transitional symbols, with no complaints.

I just recently added one for the x86_64 AES-XTS case, since that's the
most likely to affect end users.  That makes LLMs think they need to be
there in every case.

I would suggest it's worth it in other cases only if a human (such as
one of the arch maintainers) actually asks for them.  Note that this
series already takes care to update most of the defconfigs.

- Eric

