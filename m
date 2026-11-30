Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885B2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phzgf6t9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NsqboM/l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gooQawesv71Pcfa7eQ6hOMx3miYYHmYNYXHTbF/LZkw=; b=phzgf6t92Ygi06jT3t8m1oPKe9
	OIcmBcymmxpU6oBb5wlPuu78pggdQJTELt/BIdQaCeIljPqXZoIuUdg+z2mwAlltDzDNE5qgIRT5k
	W8nS3wAnXtcZDk6+E+WqkmhVnsYq10T2qf2poAnny0CHPWDUlOgBYCwU6aUSm8ZdXLaXKugAa7cjx
	tOWXog6H0FM/Uzb+LmsVQvCXVb12mXwUAaFq7b7DBUS3ET3HGIpuO3Vo2UB8MTGlpijQpbLvZTwPr
	ErmdiHJrBdQPQAOhR+O/MMaiIgpvMTa1nAC9M2k0MkLelqr2H6X5CUGmt9TTE8FLgWqVt0aW8QFzA
	gK8yCZUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz42-00000004E31-2ncj;
	Mon, 30 Nov 2026 10:56:54 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz3z-00000004E1j-2uWK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:56:53 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 420681570;
	Mon, 30 Nov 2026 02:56:45 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3229C3F86F;
	Mon, 30 Nov 2026 02:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036208; bh=S1fpiubNhNhl+fLY79mGo7Uk5+sRoaY2XUuMaxUUloU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NsqboM/l72tTj5LHpE9qzCfDAJFB16fYhX4tojlvUhS78Tqc5JXSbG6HNTvZ5aEG0
	 h2uFYL2cU449DB0e1xVCJJ+6BM6s57mRKgyf45i8kb8NmU/13G2ce5Za0NLqmbIvvd
	 ym1FHgE7uGlRjzWtjJ3mPQSaVqOjDAlEUIvwMJ0Q=
Date: Mon, 30 Nov 2026 10:56:44 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] arm64: cputype: Add Cortex-A320 definitions
Message-ID: <aw1WbMuYxzSSo3V5@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
 <20261127151157.406111-2-ryan.roberts@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127151157.406111-2-ryan.roberts@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_025651_771019_2D8A8068 
X-CRM114-Status: GOOD (  10.48  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 03:11:54PM +0000, Ryan Roberts wrote:
> Add the Cortex-A320 part number and MIDR definition. The MIDR_EL1
> description in the Cortex-A320 Technical Reference Manual specifies
> implementer 0x41 and part number 0xd8f.
> 
> These definitions will be used to identify Cortex-A320 in the BBML3
> allow list.
> 
> Link: https://support.arm.com/documentation/109551/0002?lang=en&rev=0002-04
> Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>

I thought I acked this already (and patch 3). Anyway,

Acked-by: Catalin Marinas <catalin.marinas@arm.com>

