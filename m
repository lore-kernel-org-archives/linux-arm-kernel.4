Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BA7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xec/a9LC;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=fifTbgEq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=; b=xec/a9LCOO0zWePlgFLuJeblak
	aWvcPlGDddxrqAp/QWqgeEZzDMw09ytuOVkSzutPF/AcG4NICIorhCRmdOctlzDingX8WDIjr+pkk
	WsnkFtNPAbOd+u58lcPFW4nhYtHPLsmwjFSNW1FLgiX+DrxjXixX1b8GEBGHn35jHiE5JvkQVL4zJ
	0auvM1mKmJq+2wEoy8XemfoUvqox9JuMF+GXqVXU/fkvkKVMCxIWVd89Rxmj3APuzH3ocblcFGpgT
	dyKt54RnPD1cyOAE3lWbVv03ur3KslS0nCr/uN+clpYI/nC6R+DBiIa01LXLIS6Ajmlccbrjhfzmv
	BQcTtNLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaJS-0000000BfqB-04sh;
	Tue, 15 Dec 2026 21:43:58 +0000
Received: from mail.alien8.de ([2a01:4f9:3051:3f93::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdaJN-0000000BfpS-47vb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:43:56 +0000
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id EB7AE40E021D;
	Tue, 15 Dec 2026 21:43:49 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id bPr_Qg5zY02i; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797371026; bh=G2YIxl464PIDDYPjDMor1fzJYcELCQzOx0IYuMHdSYA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fifTbgEqaeAVyOyfFpOPMC5YVsbi82SIYvPb0TGy0104Ngq64ON87BkvzB+guNF89
	 mA9u4Ntdf+UIvlOPMihk4bInCmeEK8R/vevB1txBWKx/TRLul4pfJISkGdRnvBsKRM
	 IP5aviZ5R03J58NpiCTdRD/qQEUK0z54xg4QHg+Cna/w86ukuX1XHWYIrG/xKQuAxx
	 oEkjQi7JfKNUcmbYALQv/f8OB/qRdHmUYX0Y+X4+i7DSLSk4+apVDaMTECAc9xYYmq
	 HKJ83jaCu3W3+noOQuvwszag/PargdL8LrYMNfbvlEtivS9wasVsswDEHzcFo/4u7Y
	 RuseWl/lpaYNO+A5lK5/09YlHdb6kP5r9pXjRO00gkvehEone3jhye9BAKoqHgpOu1
	 mSC3HMasj1NzTp5MXiyTYB+GYKAFmwGdP7RxLLc6CLB+iwMev37xPh66soSlNdXBlU
	 xrdV+15AN7SdMMBJ+hpMYHesDvIHRE5zeegcglNf7B4j5LStfqAa04Ay7cGy+f3ado
	 Ws2tGCPE725aNPkVzVW5UONa5EEpR60JLseMRbwVOTXHei3xQablvyyJjNaZm+dYku
	 x1/uCFfTSljG46fMEbZ02gOOn++GXnk+xJgnEMYhD17gEieOdbd7oh5O0y66U5iJQ9
	 kmvMywsKMZABCMCZvFsx5fx8=
Received: by mail.alien8.de (SuperMail on ZX Spectrum 128k, from userid 1005)
	id 55E3440E023A; Tue, 15 Dec 2026 21:43:46 +0000 (UTC)
Date: Tue, 15 Dec 2026 21:43:46 +0000
From: Borislav Petkov <bp@alien8.de>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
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
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
Message-ID: <20261215214346.GCayG0koH39qO5YH67@fat_crate.local>
References: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
 <yq5ald5s2x7i.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <yq5ald5s2x7i.fsf@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_134354_603837_BF670F27 
X-CRM114-Status: GOOD (  13.69  )
X-Spam-Score: -2.1 (--)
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

On Mon, Dec 14, 2026 at 11:49:03AM +0530, Aneesh Kumar K.V wrote:
> I have v12 ready to post. It splits the changes more finely and includes
> some of the x86-specific changes I discussed in my previous email. Would
> you prefer to review that version, or should I wait for your feedback on
> this series before posting it?

I can look at v12, that's fine.

On Mon, Dec 14, 2026 at 11:57:45AM +0530, Aneesh Kumar K.V wrote:
> The reason I avoided that approach is that we would need to add the new
> helper to all supported architectures, and there would be no users of
> set_memory_decrypted() outside x86 afterward. If you feel strongly about
> this, I can use arch_make_cc_shared() as the architecture helper and
> update the series accordingly.

If set_memory_decrypted() becomes x86-only, that's fine if the code has been
converted properly and you can't deal with x86 cases because you don't have
the hw, you can't test, ... that's fine, we will fix things up eventually.

Thx.

