Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89927606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 18:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xQdjaVq/;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=QhYv9AlK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LzdMerJuR8MfaZrjdAIQCIQH2augzSL6FIoUDMd2Io4=; b=xQdjaVq/nrcnQrl3bYX0sPa56E
	u3PfahQx0Qi4G3UKymxJT+pdxdxfdVH8Uo3/5ypR8xIdFnFcgMHtDK/oCH6N+tfnaxJeNfjmD6FH3
	dAp6aJOsnHONfIK62eMwtKHEOiV8ZH51GHI83bbnBhjdUR+qGcPzmomxt95r15Dxc7Y1lFRO8odUA
	ODtFKpSYAsCzKRmwECtziU+RJ0rmirzBtcYHZHxdHgEQ9PoBYqebg8hcwyHBox/DzVjTu/Xgob5QK
	elJgKQ2EOqOstcGhaCHW7Hw+rF1LrExhACMSdkRpoH6iEyJTI+2fMMs1ZRMO5lxFFrvFbMAR3Q7ND
	rVBClJUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg52l-0000000BKAD-1D7N;
	Tue, 22 Dec 2026 18:57:03 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg52i-0000000BK9r-1xx5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 18:57:02 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 196DC152B;
	Tue, 22 Dec 2026 10:56:56 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EA1A53F628;
	Tue, 22 Dec 2026 10:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797965818; bh=PVlvRUTwJs6SK5jCuDH6kYgBW+MPkMsTkbywscqmbII=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QhYv9AlKA8niPXhkvCgEG6lyJCPaxavYBXEAYqqST+RBSqjW9WiWENGPC/pswRBa7
	 FAR+aVw2YWGmfiJ5oZZQQVx3OvC9S1x5QA6xASNqlRQNfeHUMJtA+3Ophs6pLA5qDF
	 QvxzVZZIjrP2jc3Pyl2KGJDPgsnycGMK/NdqaGcE=
Date: Tue, 22 Dec 2026 18:56:49 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Odin Bjerke <od.bjerke@gmail.com>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Mark Brown <broonie@kernel.org>, Dave Martin <Dave.Martin@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] arm64: probes: Reset BTYPE when simulating an
 instruction
Message-ID: <ayrH3DEVrdq5HAlN@arm.com>
References: <20261215104727.74721-1-od.bjerke@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215104727.74721-1-od.bjerke@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_105700_634005_F5D9CB9F 
X-CRM114-Status: GOOD (  12.67  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:47:25AM +0100, Odin Bjerke wrote:
> A simulated instruction leaves PSTATE.BTYPE unchanged. If it was
> reached by an indirect branch and passes control to a guarded page at
> an instruction that isn't a landing pad, the task gets SIGILL. For
> example, a uprobe on an empty atexit() handler in a program built
> without BTI kills it in exit() if libc is built with BTI.
> 
> Reset BTYPE where the simulate_*() handlers set the PC, as
> arm64_skip_faulting_instruction() has done since commit 0537c4cd71e3
> ("arm64: BTI: Reset BTYPE when skipping emulated instructions").
> kprobes shares the handlers, but has no known trigger: with
> CONFIG_ARM64_BTI_KERNEL, every indirect branch target is a BTI or
> PACIxSP, which kprobes steps.
> 
> Fixes: 8ef8f360cf30 ("arm64: Basic Branch Target Identification support")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20261214184053.7427-1-od.bjerke@gmail.com/
> Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>

The patch looks fine to me, matches the Arm ARM (BTYPE becomes 0b00 for
everything simulated here other than BR and BLR).

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>

(I guess if there are no other comments, Will should pick it up after
holidays)

-- 
Catalin

