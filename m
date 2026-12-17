Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16149606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 15:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E3x+BU/b;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKq6UBzz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=; b=E3x+BU/bunE300gkOYTJLkgQLh
	4Naw5URi1TNNjUrY5kG2A70t7zF9Dh0zt96YS3e2qiYMDNdLjvzl0O/omovhVQNpIcl3c/WVLKpES
	TEFSywGB+UZsMuZPUQbWk4nQEwiOd3eWuEJLSQpuj7MN7r391fctldg5UP4DbRIpR0vvqFH7xSOsI
	3qP5uAYsaQR9sSFGn1baTSuPFpbzNOmK/W0QQTHpY8qoMuN2S92+B68obA4O084iSEGvGXonb6p8S
	kn3Va2OLY2Ym8a87h8P4Bo1igYK6U3MSuLdxy0UYkwFQ4WGUbIg9nph2UPNju1v4an77oEs6XQPas
	CAOtas7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDdJ-0000000HEcJ-3SQo;
	Thu, 17 Dec 2026 15:43:05 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDdI-0000000HEbz-2NU8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 15:43:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB61940C34;
	Thu, 17 Dec 2026 15:43:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98711F000D9;
	Thu, 17 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522183;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QKq6UBzzcBh712gjIdKs4IXl2fjxgQyLDqT6/9bl0LY6BtexPYsBx3wri1n+Ab4O5
	 5CMQvh6dpfvNcCZ6yuN3xZ950h9u9WZ9qkLrEfbEPufbt+9RFEJMpAY5cGLj2Ucpc4
	 bLQPBaCC+N28mL9VibSELeIbYUSy8XjP9VG2FPyxvrwRoUqp02xEAAjsmA0mSoLYUY
	 n0Avn2lo2UbWX8ab0lE+B3V5lS1JFfXxglRLjg0dOUg1hxdg3BC79FGv2Ffbk9M7kf
	 GfWlKLAfEt7+9Xwoi9sWwSTu+FTu4t9lv4e1fQr7K8MCTmhTqC/WdOPkqZV8/SIOWw
	 MQ8JqpQB4YPbA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Date: Thu, 17 Dec 2026 21:12:46 +0530
Message-ID: <yq5ay09nj4ll.fsf@kernel.org>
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

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/16/26 18:42, Borislav Petkov wrote:
>> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>>> I meant the CoCo firmware stack. As you can see from the existing x86
>>> callers that need zeroed memory, they do memset() after a
>>> private-to-shared conversion because the conversion can modify the
>>> contents.
>> What CoCo firmware stack and what does that have to do with zeroed memory?
>
> IIRC, there are SEV (or maybe it was SME) variants that don't hide
> ciphertext. They change the memory encryption key on conversions. Reads
> after this see the old contents, but decrypted with the wrong key.
>
> It's not quite right to say that the conversion modifies the contents,
> though. It _looks_ that way, but there was no actual write to memory.
>
> TDX also _must_ write to the memory as a part of the private=>shared
> conversion process. You get machine checks without them because TDX
> endeavors to hide ciphertext.
>
> Aneesh, I also think it would be a valuable exercise to collect all of
> the "encryption" users you are targeting here and explain what their
> properties and constraints are. That seems like excellent cover letter
> fodder.

I will do that as part of the next iteration.


-aneesh

