Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934A4606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fb+w5+vW;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AdzdtZxe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eZvP6rFoPSp1Vg/ZAFOjBcJAjY1Te4MeUi9wXAhm1Kc=; b=Fb+w5+vWZJ3GOd3e5Z4t4vqlF/
	rn0bDqKAKN97ZAMDd+qlGFHuMLAczpCR9nD8zy8BqrNvUWBQ8+TW3OlW8EVCPOS6Zaku5qGpzHU9g
	XturR+x8oNHw54SJf7Rn5DkKmRF8uAHYE1EIVEM1/IEC/Qh8JQLW9ZanY+fMxdL+aLqR0hxE0rzKy
	gFF7IaBJgvhUeyKcCZFAQpFZO76Si+7ErY3E/uOh2zw910O0vAaGqxtpNKl+SpX8Vbhjf7U+7hcAz
	DLzkVVKQe5yM0kwDqo5lf2tB1Pfqw/UqR0f9MhrrY6Ay0sBz15n85wWNZUqj6lBTUC6FEYhWWQEuB
	arzSScWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWRt-00000000yaY-1DVA;
	Fri, 04 Dec 2026 16:47:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWQx-00000000ySX-39mq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:47:22 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5BBB914BF;
	Fri,  4 Dec 2026 08:46:34 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 059CC3F632;
	Fri,  4 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796402797; bh=WgfteHrzPjwVkouNYF3P3UF9+aGjCFApCbI2W1Pw+UE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AdzdtZxeQmyWULLkc15Zgs2LcJFLWEUz6xjpoFcO6btvR3JhyG6wgYkWghEsD+PRH
	 EvjCZsTCRdLYh0GB0Bl9qtJqWB1GesyQpVwdYSzaLIgU9iIWyKZj89PRKZv/YnOW9A
	 I5pVfEj78JBlboIhy+YspbDBsnLWNUYYABmwdw2g=
Date: Fri, 4 Dec 2026 16:46:33 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, will@kernel.org,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Daniel Cashman <dcashman@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH V2] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for
 42-bit VA
Message-ID: <axLuaaPxp64rNIWk@arm.com>
References: <20261201034834.700673-1-anshuman.khandual@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201034834.700673-1-anshuman.khandual@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_084720_978374_9B74753E 
X-CRM114-Status: UNSURE (   8.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:18:34AM +0530, Anshuman Khandual wrote:
> The existing ARCH_MMAP_RND_BITS_MAX value of 27 for 42-bit VA (64K) pgtable
> configuration allows mmap() randomization range which exceeds the available
> user space address space constraints.
> 
> This can cause mmap() allocations to fail when the maximum randomization is
> enabled. Although it still requires CONFIG_EXPERT for ARCH_MMAP_RND_BITS to
> accept values up to ARCH_MMAP_RND_BITS_MAX.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

