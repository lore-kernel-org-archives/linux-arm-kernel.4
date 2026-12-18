Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD887606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 18:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ij8646Wi;
	dkim=fail reason="signature verification failed" (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=k1HSVaGj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=on/P2y0P2uSAETY1psYak54A6Sih9jGNhtLy+S9uBaI=; b=ij8646Wibn3kok
	6k2exPH8MFDk9hc+lQd5WcXVIaX8MAAFoi5hZqFKWP050/b5OO7IITlHxDcFgUoqyPuyDKx493ooi
	sSeOwoe9mxVpmR3O4rTWBpwsSO1FYLupKlWBzuWuFKPtSY/EvhKX4ytwLpkKqUioUcsR6v7ywFlGc
	53OrdicG+CJ330CK5tVCANGlYyycn4ut/5rA4qaEb1xIToFiLsv4Md4UEtZV2jFYHgyaecDysCS1Q
	Lo4Fsg8i6q1zevLP4u3sq3zByaIQbKhEjU5jK6qJ4FrtNGQEznyYWq+Q8pPV024JQvqzdgws0gurx
	Vk8oAOnFh9wKTNAsNyAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecyX-00000003QmB-2yPD;
	Fri, 18 Dec 2026 18:46:41 +0000
Received: from mail.alien8.de ([65.109.113.108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xecyU-00000003QlP-2f0g
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 18:46:40 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BB71A40E00C2;
	Fri, 18 Dec 2026 18:46:35 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id kz_bqBqb6V_i; Fri, 18 Dec 2026 18:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797619592; bh=YhXQh4C3ups0WAttcX/G1osdpeoHG3FxzNZPQ1tWEng=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=k1HSVaGjWBI58CYBpaPs/Y21aX0qEXbBNeoCeHT5F3Lc5GfDL9YE1InTEuLRtj/Lf
	 iuIxcFOvLvAom6HvlUqz0iXMnvp9LbCMaeK5uWxLPMs1jhTwWGpjdMrazPKGNCx2J9
	 YvyY03snNcY9CbF1aFCGspUfqgudGj8ehPtifZkj9rjM/DqGmCBl5jK1M4Lr2AxIDU
	 tgPiyP+Tm061LSHKh3ZToIRAHkQhGwahx4JPGX9lpFT88bO3t1sMM3NRXCX7jGwmN2
	 sTMw6OEFEEhxuLk6eSdhiFFw3Gj5fXPaLTT+jgqOlC1EezrXHw6RodgHLfI7XJ2swW
	 GrlIKKRQKwp6JOoQr4NQE5FhZcDHdd/dAvDm59llCJcQtaIJbfC7xAoLyWjGZUaUXw
	 YV466U7d+EpaPo/gwCr808Fs8G9aJWj+YgArA5yzsdoWhIHOTjCYeVkTGPjb/P0kms
	 16y88yJ1QdDW9WHKIcnHOCC45PckLnThE7wzX1gX7merXqNQndNPgCnI9ynlZ1mx45
	 Ys/lUyoi6DVfveIdIflY7ic/ASIJy4Y/S5OqTCzy9cwv0sjXxAIprSKzg81la/XfQ7
	 gBAsk7mvt79kXKlHPL02WnQ9TnOLWaeJrGwXqHH/rIaolB7VFJ4oEbYh3C6rviLRWk
	 Lth1qBlTa7PUVA6H9pyTrHWs=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::1b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 9AA2540E01B4;
	Fri, 18 Dec 2026 18:45:48 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:45:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5a4iccjt8z.fsf@kernel.org>
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_104638_862245_95853192 
X-CRM114-Status: UNSURE (   8.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assis=
ts with the
> private-to-shared conversion.

No entity like that on SEV. Only for some special handling.

> The connection to zeroing is that the contents seen through the shared
> mapping need not match what the guest wrote through the private mapping=
.

I get the feeling you're making assumptions without looking at everyone e=
lse
and imposing some of your rules on them. Stop it already.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

