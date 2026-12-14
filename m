Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC127606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uluyMTkR;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YwSY5hh7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h8O+GCUnkDwPumDTfJHM+H4qm2hoa/g4A78pQRr4gKc=; b=uluyMTkRNvQdHDR8+jqvsCwasn
	7ZNx443GAYkgj8/vHWF3/L252Bft0SLFLpPX1RitZURoyju3Dwm9WhtvuK3Mn92b4SQSdFmzk6/SP
	yb6E9A86k91qs1hU/yhvBoLM9hSzRXR8rIjAJWtIBQvQuV+Z2I1AmYNwu3F0tKpnfXW4Q2nyHhRnY
	Stczbu6vCMOb18rzey1YdwXFa40St0YBWjr9YeVaacMF5ANg/Kmsis5WH61/vFQRv5dmM6oWaK471
	1ilr1kldhmPafZH8VlxBELJ20DGjNw1/eoiJErm7IGRPvr6YJ6IVBHcT9E5Lw1XEmTO01gcIZ2TOn
	5tSctESw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5IJ-00000007VAJ-132c;
	Mon, 14 Dec 2026 12:36:43 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5IH-00000007V9L-05WE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:36:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FFEC143D;
	Mon, 14 Dec 2026 04:36:35 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1089B3F628;
	Mon, 14 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797251797; bh=z6xP+LFH6o3Tu+IQkRUUD5mx6BMK17wlooKFF1t+gUU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YwSY5hh7HPvHdATAM2fgfTtS4UrqFtnCjwb7M4kGXEkAA2cxU3q1rKJAyBwtwkXCW
	 fG3CZBKoY/xX7cGLmFQv50TXSLDyra2cFuMbXy33mIRh4qWR2qBpZvcu5XStKUfIrI
	 n5d8QSgcDlaiU3iF8jfrztlLbVCudzCwCoX9Y1W8=
Date: Mon, 14 Dec 2026 12:36:31 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ankur Arora <ankur.a.arora@oracle.com>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	bpf@vger.kernel.org, arnd@arndb.de, will@kernel.org,
	peterz@infradead.org, akpm@linux-foundation.org,
	mark.rutland@arm.com, harisokn@amazon.com,
	sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
	zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
	rdunlap@infradead.org, david.laight.linux@gmail.com,
	broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 10/16] bpf/rqspinlock: Use
 smp_cond_load_acquire_timeout()
Message-ID: <ax_iz8RG14Qmookt@arm.com>
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
 <20261116082437.66739-11-ankur.a.arora@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116082437.66739-11-ankur.a.arora@oracle.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043641_098663_25C44179 
X-CRM114-Status: GOOD (  10.44  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 02:24:31AM -0600, Ankur Arora wrote:
> diff --git a/kernel/bpf/rqspinlock.c b/kernel/bpf/rqspinlock.c
> index 1b249c6f0674..9e8f19afd7b0 100644
> --- a/kernel/bpf/rqspinlock.c
> +++ b/kernel/bpf/rqspinlock.c
[...]
> @@ -421,7 +425,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>  	 */
>  	if (val & _Q_LOCKED_MASK) {
>  		RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
> -		res_smp_cond_load_acquire(&lock->locked, !VAL || RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK) < 0);
> +		smp_cond_load_acquire_timeout(&lock->locked, !VAL,
> +					      RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
> +					      ts.duration);
>  	}
>  
>  	if (ret) {
> @@ -582,8 +588,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>  	 * us.
>  	 */
>  	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT * 2);
> -	val = res_atomic_cond_read_acquire(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK) ||
> -					   RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK) < 0);
> +	val = atomic_cond_read_acquire_timeout(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK),
> +					       RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK),
> +					       ts.duration);

Looking at check_timeout(), it does a check_deadlock_ABBA() every 1ms.
With ts.duration a lot higher (0.25s), I think we miss this frequent
ABBA check if we ever disable the event stream on arm64. Shall we turn
the above into a fixed 1ms timeout, something like:

	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
	do {
		locked = smp_cond_load_acquire_timeout(&lock->locked, !VAL,
				RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
				NSEC_PER_MSEC);
	} while (!ret && locked);

(similarly for atomic_cond_*; completely untested)

-- 
Catalin

