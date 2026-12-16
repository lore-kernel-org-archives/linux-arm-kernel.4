Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE3B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSHmF6+K;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=JkaPklAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pQDgujTcaEC0qWeOtMeQXSYxMNllqvTE0F9kHLz4Onk=; b=aSHmF6+KI91aYHCg/cHpxdCVGY
	RAuZRhrx38lFHu+G4IqVRjOmoIZUELQg9B9uuDhFxradJg340EHps7T/w4WQ2lCa3x3vYTg4NudHa
	9t3TBRr50J6lX4o83tyiZKtqoVRjun1TVHR0GDIWJ0f9O7MnPViKILEhVzlHJb5UsWM94LOF/xH+e
	jzOiDjejQOfl0ZsttK0Q7pbjliMLAjxUKiXxINNdGNZCb9naIR2VIW81Q4b8NYMtEu9/jnPPj4AkS
	Lg/rU/XXFT7LtVCGXn31qP0AdrOWVE9PfJzlsouRI1q2W32+Gs/FioDufAB3eHyiqHT7fuS87swA3
	LjXM/msg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkdv-0000000CzZZ-47LW;
	Wed, 16 Dec 2026 08:45:47 +0000
Received: from esa8.hc1455-7.c3s2.iphmx.com ([139.138.61.253])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkdt-0000000CzYn-2WfW
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:45:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797410745; x=1828946745;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GJJ/rmpnfJ6qK4DxQCAsCYHm6uLRcHl5PcAFYkglWmc=;
  b=JkaPklABgFSwEE2et6P9x6WQYYRwyqx2yG3jZZNuCEofd5AaGosZvGkw
   vMg3EBaaSkIuN9kWYR8mQIxJbY/uXXeBlozIaj5V4g8OWuknteahRI8oQ
   QaQ9MxZFk3uPcFYJT5DJT++3tdRe1dcTNOeVFueIJ2JZ37PkkVo5l0pnP
   6nQ4UEetZHfKnSmcRTjcbXFapvSwPjfktsh5P4sP+CZ37pbhkM3Y4KOFg
   zIv2M/pSluY/BlPZiGdLWbfsWSoJHf9nWc7h5qF2VrDVe/H6hFBiw4ZK8
   TehTbU/QNlAMcSC2a5TtGW8wdx5eCDTzuG5lGumvEdYVuRP6IlQ/14Nf/
   A==;
X-CSE-ConnectionGUID: LYTpedG8T+ap9Fluju1rdw==
X-CSE-MsgGUID: 2BMokBEQSMOMOPD9P/PSwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="253622225"
X-IronPort-AV: E=Sophos;i="6.29,106,1794841200"; 
   d="scan'208";a="253622225"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa8.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 17:45:41 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id ED06C1002801
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:45:41 +0000 (UTC)
Received: from az2uksmom3.o.css.fujitsu.com (unknown [10.151.22.205])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id A92C918000AE
	for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:45:41 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.238.150])
	by az2uksmom3.o.css.fujitsu.com (Postfix) with SMTP id AEC3310005C6;
	Wed, 16 Dec 2026 08:45:37 +0000 (UTC)
Date: Wed, 16 Dec 2026 17:45:35 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Catalin Marinas <catalin.marinas@arm.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>
Cc: Yu Zhao <yuzhao@google.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, liulhong617 <liulhong617@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: mm: Reserve unmapped sub-page gaps in map_mem()
Message-ID: <ayJMRt_gwmNqAbVf@FCCLS0092175.localdomain>
References: <20261211011419.3785272-1-yuzhao@google.com>
 <7908eaf3-e0b9-465d-b0e0-7392c1c6acad@arm.com>
 <ayFnLzHvpB8I-nyc@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ayFnLzHvpB8I-nyc@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_004545_931698_E3FE826C 
X-CRM114-Status: GOOD (  24.70  )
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15 16:13, Catalin Marinas wrote:
> On Mon, Dec 14, 2026 at 01:26:51PM +0000, Vladimir Murzin wrote:
> > On 12/11/26 01:14, Yu Zhao wrote:
> > > Commit 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map
> > > reserved memory") rounds each memblock range inward to page boundaries
> > > in map_mem(), so that a no-map reserved-memory region that isn't page
> > > aligned doesn't end up in the linear map.
> > > 
> > > However, the sub-page fragments that this leaves unmapped at either end
> > > of a range are still free in memblock. An early memblock allocation can
> > > then return memory that isn't in the linear map, and the kernel faults
> > > on the first access to it. For example, a 128-byte no-map region at
> > > 0xffb87000 on a MediaTek MT8189 board leaves [0xffb87080, 0xffb88000)
> > > unmapped but free, and the kernel crashed early in boot when it zeroed
> > > memory that alloc_reserved_mem_array() got from there. The page
> > > allocator isn't affected, as memblock_free_all() only frees whole pages.
> > > 
> > > Reserve the unmapped fragments in map_mem(), so that memblock doesn't
> > > allocate from them.
> > > 
> > > Fixes: 7ace06a01efa ("arm64: mm: fix accidental linear mapping of no-map reserved memory")
> > > Cc: stable@vger.kernel.org # v7.3+
> > > Signed-off-by: Yu Zhao <yuzhao@google.com>
> > 
> > There is another issue with sub-page NOMAP still remains [1] open.
> > 
> > Ard, Mike,
> > 
> > It seems that conversation on [1] ended up without any conclusion, or I've
> > missed something?
> > 
> > [1] https://lore.kernel.org/linux-arm-kernel/20260908162033.74509-1-vladimir.murzin@arm.com/
> 
> I'd rather go with Ard's suggestion of rounding outwards in
> memblock_mark_nomap(). IIUC it fixes both this crash and the
> pfn_is_map_memory() problem. With the rounding in place, I think we
> could also revert 7ace06a01efa.

Hi all,

I ran into the same underlying issue in arm64_rsi_setup_memory(). In my
case, a sub-page no-map region caused
rsi_set_memory_range_protected_safe() to fail, and the kernel panicked.

This is another reason to round no-map ranges outwards to page
boundaries in memblock_mark_nomap(), as Ard suggested, rather than
handling these cases individually.

Is anyone already working on a patch for this?

Thanks,
Kohei

