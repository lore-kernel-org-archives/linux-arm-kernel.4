Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E93F9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tPC2cl1v;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KDImeCO6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jEYIdOMvAFTloE3ts3EQ7J6dicFeRKFOM7AqN32FokM=; b=tPC2cl1vB7cx1P3iK4NN6FWdkA
	2sidKdfGxh5FnfrH4ieDuPzazIBULS5EWMLBc+uBb7EBb2B6OxlUvPgTIBwKqXm522mRZU/8m5mbu
	8UsUWcHjdX9jByol9wuCQDHgbvnerKSVi0kgepe5Em4YaelxbPdyHKVC6kUMkDaefmNCuAHQkUZO8
	mHJo5nA9+Yo1FouBJQ8yWKDMMDmn04+8ehylA8aOrSobnf6Dt9PdUcqHgz4AD53jQhBmp2etKK8jO
	/B7HxZhhkQVEy6e/uRcSLVZLu8iABN5PAXVYP2U8SGMFbNz5YwPRpDX+IOdOzQdrG8d1YFtLVBmYe
	T90OUbug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc92U-000000024ow-3l9I;
	Fri, 11 Dec 2026 22:24:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc92T-000000024om-39qy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:24:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 32AAF43B81;
	Fri, 11 Dec 2026 22:24:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC991F01562;
	Fri, 11 Dec 2026 22:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027869;
	bh=jEYIdOMvAFTloE3ts3EQ7J6dicFeRKFOM7AqN32FokM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KDImeCO6Qyq4BEUNf3/iWMlvfaeTe4vYd5ZgGToaV/lghyEkD31LTk+X3Be0nhq05
	 pyxx3aQxbfAvJTw1MqV18aWUqVDFZYfjTzs11HKMJ6Z2PBMrjyVllfNw6tMi5aOa0T
	 MXXRIGb+X8OHCWUT8yMyTfBB9tCWZ206+HOkAc23sPl5sJEVnwac7WL9MocEkWBiSJ
	 AggOIiXVK+ntfst0l2EUELcgrrUboGE9KmA8ZK85Rd221HlGNNz1cCXUFo7Dh8p0/V
	 oMJd5oJS71QuCK8grAvGGfCIWyUDFPsBSo4RuDtlFrqJxUzCqNbPAWsPfUfFofDwWj
	 mmFx7rNCfvMpg==
Date: Fri, 11 Dec 2026 22:24:21 +0000
From: Will Deacon <will@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <axx4FRMNEwMseO3Q@willie-the-truck>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axpsPsUK67f2h7HA@google.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > on the page and donating it to the guest. For a page in CMA or
> > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > holds its pin on the same folio, the migration fails and
> > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > That vCPU's KVM_RUN then fails.
> > 
> > Rather than return to the guest to take the fault again, which would
> > repeat for as long as something else holds a reference to the page,
> > retry the call once under the mmap write lock. Other vCPUs make the call
> > under the mmap read lock, so they are kept out of pin_user_pages()
> > during the retry. A second -ENOMEM fails KVM_RUN as before.
> 
> It feels like we might as well take the write lock directly? The hypervisor
> abort path is serialized anyway.

Is it? It really shouldn't be, so I'd rather fix that than make it worse.
Which serialisation are you referring to?

> Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> solution either?

Yes, I think that's a better fix. If the VMM tries to map pinned memory
into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
to stop making progress when it tries to fault it in, but that's on the
VMM and the system itself is fine.

Will

