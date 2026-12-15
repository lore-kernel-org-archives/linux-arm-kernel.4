Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8638606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ktLkcIxb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnPjmXzB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ekLNzf31R3PX0Y/ARjMEbd2eYFeX8eyatazvsAK1Qwg=; b=ktLkcIxb0hbXaoD+PVtU4DpHCb
	H2XYur1ZJLfprtrBsKgAj5FFnlEXDx+8/UDN/O6kzZ1Zz9rRPCj3joq0cQ/bit/5fQhVRy0XdCaWE
	t/CmaCMYGkf3MsecU8eLpU5ObMBsjfisqitsC3ve/b4ZNjDLkbz8t+I5yK35U/2s8YDc+H66V+Sbz
	7G9jarmWMr/dezkUSphi6hWJQZzpj7EZ2GTMM0k5YTlFJ+RxtYewTvgi99J6hQc+2YYMEqbaS0xFb
	8zh8Qp7aEH2f54doTt4e2Lyj1CzEfH8O2/EcyuavzToUAWx+czmXa5f9zLmhR+EV8ZnsN4EBpTWOX
	py/4egzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPmS-0000000A9W1-49fB;
	Tue, 15 Dec 2026 10:29:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPmR-0000000A9Vu-3w45
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:29:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66B374042E;
	Tue, 15 Dec 2026 10:29:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE891F00936;
	Tue, 15 Dec 2026 10:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330551;
	bh=ekLNzf31R3PX0Y/ARjMEbd2eYFeX8eyatazvsAK1Qwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnPjmXzBpw8APx502MMHcvUk9OFV4Gl9jpYix4B5QhVgVbWrpczt3HajFCj3jjmhv
	 SFHtARrx+DyZ2dNbZe3U/DohTCkx/F1oSmEIKAPjITem91mqGUTlPwY2cp8mCzZIak
	 SRjAMtlBwARxeUyTYopDjImFHVP2fId8HVLkeGw2hUjtHHrYOec+vdKWNSFuD+3vDt
	 n1J2gphekyjLLrpEPqFNnBwo76q2g8rHaO+cjlmRiUeB4AR3DLGBGyna6U/YFaOo03
	 B6zSR4oxMA29xw6EtpnFTGvHxlNZlLJBaCA/ie3IKmK/AVjEfbgHaZAbVViEOcWwZR
	 V1Mo4uU/5qrig==
Date: Tue, 15 Dec 2026 10:29:02 +0000
From: Will Deacon <will@kernel.org>
To: Ankur Arora <ankur.a.arora@oracle.com>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	bpf@vger.kernel.org, arnd@arndb.de, catalin.marinas@arm.com,
	peterz@infradead.org, akpm@linux-foundation.org,
	mark.rutland@arm.com, harisokn@amazon.com,
	sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
	zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
	rdunlap@infradead.org, david.laight.linux@gmail.com,
	broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 00/16] barrier: Add
 smp_cond_load_{relaxed,acquire}_timeout()
Message-ID: <ayEWbuFOE1_TBwcx@willie-the-truck>
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116082437.66739-1-ankur.a.arora@oracle.com>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 02:24:21AM -0600, Ankur Arora wrote:
> Hi,
> 
> Changes in this version address comments from Catalin and sashiko/bpf-bot [19].
> The major change addresses build breakage in unrelated modules and changes the
> exit path in __smp_cond_load_relaxed_timeout() to simplify providing ACQUIRE
> semantics in smp_cond_load_acquire_timeout():

Your "[PATCH UPDATED v17 nn/16]" inline replies utterly confuse b4, so
I'm just replying to say that I manually picked patches 1-4 and 6-8 into
the arm64 tree.

That gets us the API, which I want to use for my parallel CPU hotplug
work on arm64, and means we can work on the different subsystem callers
individually next cycle.

Will

