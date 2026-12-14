Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E71B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 06:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UZ0kpSzs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNdyNKl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=; b=UZ0kpSzsqajgdj1DH8AGRtSZvl
	NP6Zyy/xmNHtyUSbLdSfa3UiMWSKqHO+594tr1rq36zragZ2Fb+kjY7meIbA1V/Xnpb6A52ZkTM+i
	IRy6krqC05Jn+8WHEy0woZav3yQoVEpVnmroKmXIZ4ko2BRPjuza4oHFKKjcR5J7zlYhtZRZVnqtu
	pyJfDiU5FJqFsv4EYKaMkZT+vo3g1pggXzFLdwpofs4rO6DcB5f5VRsDjIOnZTP17inQYvsz5wFD3
	V4RjeD9mXxkzqgjUIhTPwU+W95vjdtUuVgZA0aGK+gqzmVvHgVSgMUCp/N2sODroukQPIGxFYEJAU
	YKlKxcWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczXZ-00000006Ji6-32ko;
	Mon, 14 Dec 2026 06:28:05 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xczXX-00000006JhI-3Kf5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 06:28:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E58CC611E3;
	Mon, 14 Dec 2026 06:28:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E94C1F01563;
	Mon, 14 Dec 2026 06:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229682;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TzNdyNKluGJlgg228N8iy3BlQLBSl5WLqw0BMuSctaO8eXqDn0nAFQOFcROqdht1v
	 SL6gJHvDYJLOiIuSPEh7/6MlK2MeZO6P+sgGAEyH//FvsiASA0+cqa1P02Jcj/n0TW
	 OCkHqVwjKIoV2YeqDZW39BPX2QA49xu83Qn9Hvrfq7Tw0RmdEy1+T+UpiArGa70BxE
	 XW5/HCn3j6ra+XfPXTWdU4Y4ZkJK4Gw6XE+R7qA8owBESuivyyCIgrulnZbSciNB45
	 qJc5eIaETgunJ4LFQ13oNnT1jyzdQ/C2rX10HMspP4g4y9tDElQDYYvuLk38K+gq3J
	 oNJOYr1pPRYKg==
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
Date: Mon, 14 Dec 2026 11:57:45 +0530
Message-ID: <yq5ald5s2x7i.fsf@kernel.org>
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
>> I took another look at the arch/x86 callers and identified additional
>> users that do not need zeroing. I am updating the series to preserve
>> their existing behavior by switching them to the x86-only
>> set_memory_decrypted_nozero() helper.
>
> I think your whole API design is backwards.
>
> The function is called set_memory_decrypted() and not
> set_memory_decrypted_and_clear_memory().
>
> If you want to have a function which does both, then you should call it
> something like:
>
> cc_decrypt_memory()
>
> or so, which does
>
> 	set_memory_decrypted()
> 	memset()
>
> and not redefine existing interfaces, like I've been trying to explain for
> a while now.
>

The reason I avoided that approach is that we would need to add the new
helper to all supported architectures, and there would be no users of
set_memory_decrypted() outside x86 afterward. If you feel strongly about
this, I can use arch_make_cc_shared() as the architecture helper and
update the series accordingly.

-aneesh

