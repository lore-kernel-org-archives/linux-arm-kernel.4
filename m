Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BEoR2DGC;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T6w91KVK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BQVTpfUMaCVodguqAEMNcQM+ediYG+RB6FB/XA3T60Q=; b=BEoR2DGC1K5sFp
	N4xB9Hqap2h5+Od2eOw+3DHiCqM3eufvPw5rhRTXIJCBjELe4tnmjMy8v+GgWhrjDJOx3sD10iXTN
	afvRo9rRYfTe/1FE8T8kLDCyIcUsSGWL2R7fUmR6jrAIByDPDW4Y/ckHY6s5xiqnqObQNflFk7von
	grbDV30MSEbTfZTDqZyCKd40I8W9HXX27pASRsg4dashTTJUEhz5gR5sk6SodPB7K/NMuhEse82NW
	TYcBMgwihDUTAMgx61vZYflm+dwgPb8ShlXaTW606cIGuzHabf31rbRfwYUt5iOMKkKMChj5NhttT
	DMwgN5KiGfmM+rgeoNNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd64x-00000007fl9-2dvp;
	Mon, 14 Dec 2026 13:26:59 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd64u-00000007fke-3xS2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:26:58 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44A12143D;
	Mon, 14 Dec 2026 05:26:53 -0800 (PST)
Received: from [10.0.154.42] (e121487-lin.cambridge.arm.com [10.0.154.42])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CE1A43F632;
	Mon, 14 Dec 2026 05:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797254815; bh=TbEJbL/zIYe4ybOEfnvNsPfe2xR1+15eOTMh60ROUKI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=T6w91KVKoyx1aKw97pcjSREO4bVg/dHkSH3wHqkiuWG3FPStLQUsBJ1b/jvE1l8Tp
	 O817/3NzlWReagsR03/o1yosisDyxBLQBX1X5Ya5SUWL+peqR3nMFH2nJvsBWiv7rG
	 5Jckr8PLX19tjlGIHMhHCLqupwNmQ9ZgcCL5JlR0=
Message-ID: <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
Date: Mon, 14 Dec 2026 13:26:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
To: Yu Zhao <yuzhao@google.com>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261211011419.3785272-1-yuzhao@google.com>
Content-Language: en-GB
From: Vladimir Murzin <vladimir.murzin@arm.com>
In-Reply-To: <20261211011419.3785272-1-yuzhao@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052657_048849_F7C06E19 
X-CRM114-Status: GOOD (  12.13  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 01:14, Yu Zhao wrote:
> Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> reserved memory") rounds each memblock range inward to page boundaries
> in map_mem(), so that a no-map reserved-memory region that isn't page
> aligned doesn't end up in the linear map.
> 
> However, the sub-page fragments that this leaves unmapped at either end
> of a range are still free in memblock. An early memblock allocation can
> then return memory that isn't in the linear map, and the kernel faults
> on the first access to it. For example, a 128-byte no-map region at
> 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> unmapped but free, and the kernel crashed early in boot when it zeroed
> memory that alloc_reserved_mem_array() got from there. The page
> allocator isn't affected, as memblock_free_all() only frees whole pages.
> 
> Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> allocate from them.
> 
> Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Yu Zhao <yuzhao@google.com>

There is another issue with sub-page NOMAP still remains [1] open.

Ard, Mike,

It seems that conversation on [1] ended up without any conclusion, or I've
missed something?

[1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/

Cheers
Vladimir

