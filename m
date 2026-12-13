Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B18606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DTcSW9s5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if7hbdFm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WMRhRnP7MxTnnsdqYyh0RjCkAcydxczk+6pNl9ausWs=; b=DTcSW9s5yNsXeG
	C9aKmEphQXKnWRlQbHw5zHOq1DG5vY3tuSe4YH908NS6mnW1MR4xLOt8fwXwh8MerKJ7D1p7x2mIi
	f+pgg3xLa5IhsuHxmLKNKa5CwNWXcWScZTn5ac/l0la8zWgur9enLl6Tb02nI4YD/N5Fooa8r/fEe
	a8hmsuCVhcCcpGpW5WjH2p+tOo988hV3L63hiPg7kroUXR1WAtK7iiTrrb40rKLgshcnTNlEfcjF6
	tiHFKGnjkyxRBd+zcvcagHaMEysOU7D9r90eTf6I9L+dqZ761wSNHZCsxLGyZpoCSdTq8uT6zImmY
	p35toPF0fXiW9xiXZcFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYI-00000004y4D-1Tmq;
	Sun, 13 Dec 2026 13:23:46 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXx-00000004xmh-0soV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDD3B40C37;
	Sun, 13 Dec 2026 13:23:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 732501F00936;
	Sun, 13 Dec 2026 13:23:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168204;
	bh=WMRhRnP7MxTnnsdqYyh0RjCkAcydxczk+6pNl9ausWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=if7hbdFmuK6LxqtEQd0zm1uNMfxI+/6ql5OcQEN87amrwnVZ2alD28BM9olJcgWYH
	 jJ4G79aCSiNOEJSNZuO8QcbNNO8eMeLV02vzVy/8LjXL0MdgOSl5/4gZKve/rVC05h
	 YGC0Ywg6Q3rOWaeJC+PWZH2cFaf5u50O36MxeqkIfuIEQdFDKut5Lc0oltyDv+HMWY
	 6DVbZL1nfok7be8hHJtwIAjr9AOYNB2FnHu1CSAfON2GO4GqANnsFfsyvzXjNOs1/7
	 J3YQrlubfEzIU3fU8FNxNJUBggjuQeIBmBC02NGLVIbqqPsq/rlT241Aq/T3fXgT66
	 AvG0IJIsTeKmg==
From: Will Deacon <will@kernel.org>
To: mark.rutland@arm.com,
	hu.shengming@zte.com.cn
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	pawel.moll@arm.com,
	arnd@arndb.de,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhang.run@zte.com.cn,
	he.qifeng1@zte.com.cn
Subject: Re: [PATCH] perf/arm-ccn: Set up the DT base before requesting the IRQ
Date: Sun, 13 Dec 2026 13:22:40 +0000
Message-ID: <179711104667.3139529.9158589590717962036.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113163430071vxN-ZVM94Ib9cZ18HMyHa@zte.com.cn>
References: <20261113163430071vxN-ZVM94Ib9cZ18HMyHa@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 16:34:30 +0800, hu.shengming@zte.com.cn wrote:
> arm_ccn_probe() requests the CCN interrupt before arm_ccn_pmu_init()
> has initialised ccn->dt.base.  The interrupt is level-triggered, so a
> pending overflow (for example one left behind by a previous kernel
> across kexec) is delivered as soon as devm_request_irq() unmasks it.
> arm_ccn_pmu_overflow_handler() then dereferences the NULL dt->base:
> 
>   NULL pointer dereference at virtual address 0x198
>   pc : arm_ccn_pmu_overflow_handler+0x20
>   lr : arm_ccn_irq_handler+0x13c
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf/arm-ccn: Set up the DT base before requesting the IRQ
      https://git.kernel.org/arm64/c/54f966e1f481

I dropped the changes to the comments, as I don't think they're really
necessary. Sashiko points out that the irq handler can still generate a
WARN_ON_ONCE() if it fires prematurely, but that's better than a NULL
deref...

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

