Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08FB2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bwIgU/d+;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CNh8YYlt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RIw4iVCGASLBr3VRjf2x5D1vl3ClTzVAKV/rFlM6Eaw=; b=bwIgU/d+OAqkquvrt6xySW5/nI
	AIvJ7yxE4W7rgE/sQOMw/ZicdwItopUDHOe7BrPy/u45yVzuYHK8FA0N2pfytHekjMsYv2DWn/jyr
	Omxg2Det9Q3lenpKEt/I7+yIl8YqpcfWNdAxEbPrHJk+ZI6VqusFiC021UNSGC2fZtfRQHmhVKQAH
	v5UzrbC9hMQ9c3Xr/sKSuw4/I3LlWtfgWIXIxsb70HdkblYr0z0qb2FYb5laRcDFl3mldfFMb2B2F
	AVkz+C6uOTW5nWhnv6JbP8jTJADiuqPCMi1ToP5ahzjIzuIcRznBCyQ1giBK9GfH2nQAoGCyzx9O1
	mLxttGTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghXH-0000000F1av-476T;
	Thu, 24 Dec 2026 12:03:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghXF-0000000F1ad-1z7R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:03:07 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1C1881476;
	Thu, 24 Dec 2026 04:03:01 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6594F3F85F;
	Thu, 24 Dec 2026 04:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798113783; bh=/H9iQEE3oaYc61PAKZPgHsimtadWqqn0gIgd90WA/pk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CNh8YYltzDpdjxak28R2u+eF+uVAYEWY/nehLiXuU4gfTgOrq/zF2Nek8QfCzg++j
	 ocrxd+gkYL5RdwdURWE5HdKcPeItr3aJ4UmoDHm5fnqiccj9BbYTb3rZwJAXWXozRN
	 6XPkR380HEKaOIv+XBb7Ma1WpSsoYPFdqpclQc3s=
Date: Thu, 24 Dec 2026 12:03:01 +0000
From: Leo Yan <leo.yan@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.orrg, rostedt@goodmis.org, mingo@redhat.com,
	acme@kernel.org, namhyung@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 2/4] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <20261224120301.GW7232@e132581.arm.com>
References: <20261222204206.847953-1-andrii@kernel.org>
 <20261222204206.847953-3-andrii@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222204206.847953-3-andrii@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_040305_634734_65AA0DDB 
X-CRM114-Status: UNSURE (   6.91  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:42:04PM -0800, Andrii Nakryiko wrote:

> Use __builtin_frame_address(1), the frame record of the function that
> regs->pc points into, so that pc and x29 describe the same frame.
> kunwind_init_from_caller() does the same, and commit c607ab4f916d
> ("arm64: stacktrace: don't trace arch_stack_walk()") notes that
> __builtin_frame_address(1) is safe on arm64.

Tested with both aarch64-linux-gnu-gcc 13.3.0 and Clang 20.1.2.

  perf record -e sched:sched_process_fork -c 1 -g --kernel-callchains \
       -- sh -c '/bin/true & wait'

  perf script --no-inline
  sh     806 [004]   121.219563: sched:sched_process_fork: comm=sh pid=806 child_comm=sh child_pid=808
          ffff80008015ae50 __traceiter_sched_process_fork+0x48 ([kernel.kallsyms])
          ffff80008010bf60 kernel_clone+0x318 ([kernel.kallsyms])
          ffff80008010c514 __arm64_sys_clone+0x74 ([kernel.kallsyms])
          ffff800080055c18 invoke_syscall+0x50 ([kernel.kallsyms])
          ffff8000800557c0 do_el0_svc+0x68 ([kernel.kallsyms])
          ffff8000818da3d0 el0_svc+0x58 ([kernel.kallsyms])
          ffff8000818da2cc el0t_64_sync_handler+0x84 ([kernel.kallsyms])
          ffff800080011634 el0t_64_sync+0x1a4 ([kernel.kallsyms])

Tested-by: Leo Yan <leo.yan@arm.com>

