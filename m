Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AC7606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yhCSsfbh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3V7Dine
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Xp9AK2YsHR6hCwLjw7guWSkkshXhe6KCIlBt1NnzFA=; b=yhCSsfbh0Ml1ueS5dLByTV04KU
	q0V8m61ZQgnU/SdPNqZ/NFj1PxGsQ2nthlfFlxWZ0TdEcVQRygUhnerDGcZ67INaSY7XVOLgTGiGU
	pGgNZSg4SKFex7/L1DeaNjmpsvsljChuThWMkm2R9l4B6r3LdSpMW3CLqA7J7Wax2/GbBAEucx+jA
	0as2eJyxdSRt922am4x4vrdNbDt4U5aagK+zyjznmiMp77Cv3faNIFRIdnBIuJDRUloJL7B9B3Roz
	56MQR9wSoN62sGZh5ecSN6+L3wR3UV4ktb5pWkTv7bjUVLbkbShCBMfM/ErHLN2rXzjWtJiY+6hL3
	G0vJK1iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebtg-00000003HhM-2Oxl;
	Fri, 18 Dec 2026 17:37:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebte-00000003HhC-2Klg
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:37:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7D7B613F1;
	Fri, 18 Dec 2026 17:37:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60BCD1F000D9;
	Fri, 18 Dec 2026 17:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615453;
	bh=9Xp9AK2YsHR6hCwLjw7guWSkkshXhe6KCIlBt1NnzFA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R3V7DineVu5P33vF3eNOf3JMuFCfo2W4eDKgXNa4tDVXuQsX2w4CG3AKxMuhhVvuI
	 sBFt2w4LY4UjgxcsKiHf73iwZJi45A4+FMUK6bycRVMNZUyZsbX9q7fuLe0/GRw2aI
	 KAN2AGamTc4S/DjL8x7NxiOF1bUpX25hZqPrtK26V2IqVl7YB7LXcWvyiAP4PeEHmZ
	 BCA2+iifDPQRRTdMIkJMoDsa9A+IzdnaNYtmaWuBtFv00bNoM12z2VHtNABYonNqI7
	 CpIBQIHNKHUG7fNrfMbv0y3Qi+cfZv4G8qL0xFRvYg4AUtTaHYHFBzvuGs1QxcRpVk
	 Aj/XHM+cY7fpA==
Date: Fri, 18 Dec 2026 09:37:33 -0800
From: Kees Cook <kees@kernel.org>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>, Oleg Nesterov <oleg@redhat.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	arnd@kernel.org
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
Message-ID: <1797546499.250ce2131ecbbea3@kernel.org>
References: <20261209223459.3959288-1-weihsu@google.com>
 <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:13:41PM -0800, Wei-chung Hsu wrote:
> Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> the original send):

Thanks for the Cc! This looks right to me, it's what arm64 does in
el0_svc_common(). And I think it was me who broke this:

Fixes: ad75b51459ae ("ARM: 7579/1: arch/allow a scno of -1 to not cause a SIGILL")

I had an LLM try it on mainline, with an emulated i.MX6 board. Without the
patch, syscall(-1, 42) returns 42, both with a seccomp filter that allows
it and under a tracer that only looks. With the patch, it's -ENOSYS.
Filters that return an errno or kill, and tracers that skip an ordinary
syscall, work as before.

One more change that's maybe worth a line in the commit log: a tracer that
turns a syscall(-1) into a real syscall now has to set r0 itself, since
the first argument is gone. arm64 is like that too, so that's fine with me.

No need to resend for me. You can add the Fixes tag and a Cc: stable when
you put it into the patch tracker.

-Kees

-- 
Kees Cook

