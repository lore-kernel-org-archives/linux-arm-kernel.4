Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB9C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CanUtQWA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpF/CSo1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=; b=CanUtQWAtjUY1E59SEx12bFguf
	oB8odvKftbBepRnMewIfykddDXUCkCSlIE3FqAGc/JqhOCCG3hGuod7oyAZC+r8lgpNaif6PJ3THa
	NaK0CJ8NywKf49yjM++C2vVY+oJiYAEm+6xW44j1Y81YYiaCNmz5Wzm48cuW1l6Ps9ovQ3N+WJMwI
	qNFblm+L/ZORj39wSELj/sJTAsU84F7Oh1odf9dkkLWZMh6EidBk/9dde4bf1q7VVDbQNkiMl6FR7
	kQMr2WWpPgX3T3WX2oxCK9BfKMzmVPUAIg7D4jZgaoJHKK9E8IOTFpy1Q4Z3LB2wEQ11uUQlK5w9V
	agRHFS3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczP8-00000006Iur-1xRr;
	Mon, 14 Dec 2026 06:19:22 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczP6-00000006Iuj-3Dcc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:19:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E399437C2;
	Mon, 14 Dec 2026 06:19:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93331F01564;
	Mon, 14 Dec 2026 06:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229160;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PpF/CSo1yHeplSWDjkPJdMgqUnUv8lhx1qN9xKAPP5el5VehAHnOswXaTnlXkuWGe
	 V+qb0IVoQjB/uMVcYnp+eEU39KtOQz45rRD2rKPzi/oIGn30QgkjXuwYEXv/81zKJp
	 3bTARvAhu4Eftu1j1SkbaIjmd2IkGHCuUgi52aybGjkFVcObe5O0KOVBOFOR18dz2Z
	 vsMef95HVH4MEbRQzKdRclH4Gz26k27HKV8ByG/cs9XQ8RDPz/5652ht6PRlvpwyhJ
	 uTfoB79JtnkzcudphzYKHMtHhTMSgFghVuamqFUPb+Pfx+siRnrr0C+AcZPswtvgpL
	 05BUcOBAk707g==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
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
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
Date: Mon, 14 Dec 2026 11:49:03 +0530
Message-ID: <yq5ao6ao2xm0.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

Borislav Petkov <bp@alien8.de> writes:

> On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:

 [ ... 25 lines skipped ... ] 

>
> But I'll take a look at the whole set applied to get a better idea of what
> you're trying to do.
>

I have v12 ready to post. It splits the changes more finely and includes
some of the x86-specific changes I discussed in my previous email. Would
you prefer to review that version, or should I wait for your feedback on
this series before posting it?

-aneesh

