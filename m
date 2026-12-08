Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9AA606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cZXIlg9i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDmZjWKX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vEeIuG/OP9MY6HlGaa0gjwi0RTcPQT67RjgihrlvWjM=; b=cZXIlg9ivy5s2e
	hBC1ZWk5E1LxQuDxZcN2VwgAHHKFOr/hrMZ6Cwfcr6X1FuPnsjqUWDJ3rHoMS7AShadvrYxku5uzn
	cpZFvn0OrHvyVbOP8bpjJx6tF4dZvYq9/uhkgAif360KkJmh8qq9uJjABJPDTs3ms9CP3uE0Dn55S
	GZz091JzuDgdLkdI/cQhGmMf6NwMUvC4MpxvqqTzkwT5/IlAku8voygxtAfjfOuJcxsiDstKLEHEg
	YuduAejHgNce/o24/WAvl3CYLj8Peh0qAvDNjQiibqIKD0IbinReaJCxT4RRUAI3dZrgMxrl9fDl3
	uH3ao9n/o1mKIWldHu0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawfP-00000009KFc-40i0;
	Tue, 08 Dec 2026 14:59:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawev-00000009K4I-2MEM
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:59:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07B0B4006B;
	Tue,  8 Dec 2026 14:59:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBDC1F00A04;
	Tue,  8 Dec 2026 14:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741952;
	bh=vEeIuG/OP9MY6HlGaa0gjwi0RTcPQT67RjgihrlvWjM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MDmZjWKXkzvy2f2PA/klNyze2T/s1urFpcc9bs+KZBtuMniZMp4a7ejOCAotuhWx1
	 k9ysnfHTXME+/a2POPNaUXO/NFOSNJRJLsS1wGu8ngy+d79RRj6qA7nUTxQAs7YBLu
	 wglVsqYRbRbYjwhQ0BO/IoS/ItGYfpdJUSNrq+TN2/un873VtUriJ9nBIUN+TvfTlT
	 m8EhoUPHA6Qm3SkiXxWKDFL3tOUtLJL0VE5ZWhyHexrRsSoAGBTyB2gcFBfz6xjo9d
	 fzEcdo8FHgNGBMqx43+/OFPtAgGI5+wKXJyYWFAOUNgbDHduyr7aIeakTKENJYeQPZ
	 GX3k8i70XA7vg==
Message-ID: <abb8117d-a482-41f5-83a4-a2b54f1fd771@kernel.org>
Date: Tue, 8 Dec 2026 15:59:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: qbman: flush the private memory before enabling
 QMan and BMan
To: Vladimir Oltean <vladimir.oltean@nxp.com>
Cc: Anthony Pighin <anthony.pighin@nokia.com>,
 Madalin Bucur <madalin.bucur@nxp.com>,
 Claudiu Manoil <claudiu.manoil@nxp.com>,
 Camelia Alexandra Groza <camelia.groza@nxp.com>,
 "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 lkml <linux-kernel@vger.kernel.org>
References: <20261203160158.766599-1-anthony.pighin@nokia.com>
 <AM0PR04MB119140B526AAAD4A5DC387C19EC4B2@AM0PR04MB11914.eurprd04.prod.outlook.com>
 <axGb8nky2QhSX8xx@lxl00025.wbi.nxp.com>
 <1e16caf1-c4ee-4af5-bcf6-5faacd987703@kernel.org>
 <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axfUutZFkegEAACs@lxl00025.wbi.nxp.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

Le 08/12/2026 à 14:41, Vladimir Oltean a écrit :
> On Thu, Dec 03, 2026 at 08:14:07PM +0100, Christophe Leroy (CS GROUP) wrote:
>>>>> +/*
>>>>> + * QMan and BMan access their private memory without snooping the CPU
>>>>> + * caches, so no line of it may be held in a cache once the hardware is
>>>>> + * given the region.
>>>>> + */
>>>>> +static inline void dpaa_flush_private_mem(void *ptr, size_t size)
>>>>> +{
>>>>> +#if defined(CONFIG_PPC)
>>>>> +     flush_dcache_range((unsigned long)ptr, (unsigned long)ptr + size);
>>>>> +#elif defined(CONFIG_ARM64)
>>>>> +     dcache_clean_inval_poc((unsigned long)ptr, (unsigned long)ptr +
>>>
>>> Technically here, dcache_clean_poc() is sufficient, correct? Cache flush
>>> is what we need, not necessarily invalidate (there are no subsequent reads).
>>>
>>> Note that we already have this distinction in the existing dpaa_flush()
>>> and dpaa_invalidate() macros. These are only implemented for PPC, however.
>>> I am not requesting you to reuse these macros on arm64, because that
>>> would create a larger change than the minimal fix for the issue.
>>> But once cache maintenance operations are also implemented on arm64,
>>> dpaa_flush_private_mem() should be replaced by dpaa_flush(), not by
>>> dpaa_invalidate(). And while on PPC they map to the same primitives
>>> (hence the latter being mapped to the former), on arm64 they don't.
>>
>> On powerpc, shouldn't dpaa_invalidate() call invalidate_dcache_range()
>> instead ?
>>
>> Christophe
>>
> 
> Good question. You've made me open some PowerPC manuals and look this up :-/
> 
> On PPC we have:
> 
> Instruction  Function                   write dirty line to mem?                              invalidate line from cache?    supervisor privileged?
> dcbf         flush_dcache_range()       y                                                     y                              n
> dcbi         invalidate_dcache_range()  only if Memory Coherence Required (WIMGE = 0bx01xx)   y                              y
> dcbst        clean_dcache_range()       y                                                     implementation-defined         n
> 
> On e500v2, e500mc, e5500 and e6500, dcbst is implemented identically to dcbf.
> 
> On arm64 (A53, A72), we have:
> 
> instruction    function                   write dirty line to mem?             invalidate line from cache?    supervisor privileged?
> dc ivac        dcache_inval_poc()         just surrounding areas of range      y                              y (EL1)
> dc cvac        dcache_clean_poc()         y                                    n                              n if SCTLR_EL1.UCI=1
> dc civac       dcache_clean_inval_poc()   y                                    y                              n if SCTLR_EL1.UCI=1
> 
> The dpaa_invalidate() and dpaa_flush() helpers are there to help us
> annotate what kind of data cache maintenance operation is conceptually
> required (without a clear 1:1 mapping to assembly). In particular, we
> perform dpaa_invalidate() on those structures where HW is a producer
> and SW is a consumer, and dpaa_flush() where SW is a producer and HW a
> consumer:
> 
>                   CPU core
>              read  ^    | write
>                    |    v
>                    Cache
>   dpaa_invalidate()^    | dpaa_flush()
>                    |    v
>          QMan/BMan software portal
> 
> Note that the lines dpaa_invalidate() touches should by construction
> never be dirty.
> 
> In practice, on ppc, flush_dcache_range() maps to dcbf which already
> both flushes and invalidates, so it achieves both dpaa_invalidate() and
> dpaa_flush() behaviours simultaneously. So there's no correctness issue.


Thanks for the explanation.

By the way, looking at all the discussion around this patch I understand 
that it shall not be applied as is to soc/fsl tree, right ?

Summary I get from b4 adds a Signed-off-by yourself which I think is 
unrelated, and I also noted you rejected the Tested-by: from Anthony, 
which is also weird.

$ b4 shazam -l 20261203160158.766599-1-anthony.pighin@nokia.com
Grabbing thread from 
lore.kernel.org/all/20261203160158.766599-1-anthony.pighin@nokia.com/t.mbox.gz
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 15 messages in the thread
Looking for additional code-review trailers on lore.kernel.org
Analyzing 0 code-review messages
Checking attestation on all messages, may take a moment...
---
   ✓ [PATCH] soc: fsl: qbman: flush the private memory before enabling 
QMan and BMan
     + Tested-by: Anthony Pighin <anthony.pighin@nokia.com> (✓ 
DKIM/nokia.com)
     + Fixes: 1f9c0a77278b ("soc/fsl: Introduce DPAA 1.x BMan device 
driver") (✓ DKIM/nxp.com)
     + Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com> (✓ 
DKIM/nxp.com)
     + Link: 
https://lore.kernel.org/r/20261203160158.766599-1-anthony.pighin@nokia.com
   ---
   ✓ Signed: DKIM/nokia.com
---
Total patches: 1
---
  Base: base-commit 0df89587a56e0f0392a9d5380334fb87ec4f2690 not known, 
ignoring
Application de  soc: fsl: qbman: flush the private memory before 
enabling QMan and BMan


