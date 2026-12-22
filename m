Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4FD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/7LCZcf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTPFzntm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:Cc:To:From:Subject:
	References:In-Reply-To:Message-Id:MIME-Version:Content-Type:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=; b=z/7LCZcff0GpMdVE2UM/0jH5Mi
	eMN1xmCsg8pPBWJlnnSH/1NMVbUSP8ttzGsTRp6/CsSvCZ94FCPeD5wcsL4IoOIKcopbY4PvZq5w2
	Zzp+X3nMSwiPoAs6owH3AmE//2vsumTksuOSl7wrqTRH9k51bUWf4GLQujEGJ+BT4+tbcsaW3oiCA
	6FfV889f1m05X8r6I5IRUsiSB0NOwQh74p6fprlRIagwnzQvUxQolNPMg5a7kyz3UnOimv/f28hil
	xrA/bgbZkdM+CcxJnxOOfNGnjoZI7d7zC7LtP5mC2GnB59MGp0xQvTliO7amlWxskzAQ4FTYb2ltd
	n0KuB1ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6wh-0000000BZwc-04Mu;
	Tue, 22 Dec 2026 20:58:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6wg-0000000BZwV-0EVv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:58:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C82D8407AE;
	Tue, 22 Dec 2026 20:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5BC61F000D9;
	Tue, 22 Dec 2026 20:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973133;
	bh=wOX89abaI9ShWE3JetmOKuSxOVl9TcM8YL8+TmwiRkU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dTPFzntmR07Af6QM/aAQU5nF65xy2xoM6845RqXndYVsLqz85wBc0s8SdTi1T6epc
	 4O8XGUYtf4LOXLffO9RsDVEnTVjOUvvtH1rmppxBXsatksvLUlYVcmt48kUI+pMsOf
	 5ux023I32BRdA5+GHPeGtwqC6bsJog4+Jamj8wd/hXkhFlOohGLmIPdjbBr6hJgFMd
	 ZBptQW08EYxX7wHGfaqfzVVEeokx18wtcRJ7Hj/QudgBLneU1xWsmE7gwQs/MLKYSb
	 ekaXXlQXrDmBLh5yo65XTFvTjn8FzqYcogIrO02EHLqFOmCT1ys1g+DTRleqyVdXQ6
	 4nWEd9nBEQS3w==
Content-Type: multipart/mixed; boundary="===============1046511804571981957=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <c99f41b52f1586afd7bfde2c13ddf09fdad20a3e151ff548471a56b004555241@mail.kernel.org>
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
References: <20261222001419.2966196-1-weihsu@google.com>
Subject: Re: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: bot+bpf-ci@kernel.org
To: weihsu@google.com,linux@armlinux.org.uk,vbabka@kernel.org
Cc: harry@kernel.org,cl@gentwo.org,rientjes@google.com,roman.gushchin@linux.dev,hao.li@linux.dev,akpm@linux-foundation.org,linux-arm-kernel@lists.infradead.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,weihsu@google.com,stable@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 22 Dec 2026 20:58:51 +0000 (UTC)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1046511804571981957==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ARM: Enable 64-bit freelist cmpxchg for lockless SLUB

TL;DR: Nit only: the ARMv6K/AEABI condition is duplicated in cmpxchg.h and the
Kconfig select. The review suggests using !CONFIG_GENERIC_ATOMIC64 for both.
It says this isn't a bug.

> diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
> --- a/arch/arm/include/asm/cmpxchg.h
> +++ b/arch/arm/include/asm/cmpxchg.h

[ ... ]

> @@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
>  
>  #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
>  
> +#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
> +#define system_has_cmpxchg64()		1
> +#endif

This isn't a bug, but the commit message describes this condition as the
inverse of CONFIG_GENERIC_ATOMIC64, and the same condition is now written
out here and in the Kconfig select.

Could both the #if here and the select in arch/arm/Kconfig use
!CONFIG_GENERIC_ATOMIC64 instead?  asm/atomic.h already gates the ldrexd
atomic64 code with '#ifndef CONFIG_GENERIC_ATOMIC64'.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51162830483
--===============1046511804571981957==--

