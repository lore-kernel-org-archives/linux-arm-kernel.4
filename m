Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F1C606A689
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 20:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qJBbp56t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0xPAk9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=OgOEJbndgeH3WWa4EUWqwKTIo31lkAdXn4na1RNs4lA=; b=qJBbp56tzdI2l2
	jYEPYFodpJDajPixsgLJ2Vy6g4NmyuX54eby3OOPMjBlXjqNifGfFX6yFP7IcOSJNhWhi6V9tsyuW
	9PknoaR76nTfFSQwiBOtGKAVtIV/YLk8ICIHZGCfpDrn5sv4H8jIDTcKSW2EQuYpgjaSvyttr2J+5
	8oI6QaYlmadz0cpSGSfgpQKTR3r8NP0Kr1LwfLU7k2M/uawCt6/JmsmpfQMUiv7SFY2t2JKbEjt0G
	QGR+1p0nXnCu8/1vPquZhg+hD6CRc9RlLc3BHzU7wCtBNHpEZnmEn0VPh3HSmW2bSaeNh7THrAyx2
	2VwlmPWExQQnCGxzGKRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOIk-0000000DFNP-2kwN;
	Wed, 09 Dec 2026 20:30:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOIi-0000000DFNF-3GGK
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 20:30:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 493414167C;
	Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2975A1F0092B;
	Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848208;
	bh=OgOEJbndgeH3WWa4EUWqwKTIo31lkAdXn4na1RNs4lA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=l0xPAk9X0Cfde8al0Q9XOD+6DhynXL2S5SWwYlNpsnCmZgoey0yaoews+PnKtZRNp
	 jLEKZNYNIH7XzvfOLuMWUmaj1gbfJKUNEvVbRPM9DUccYitqtGojQ/6+HQbOp6bOj/
	 uAL22vPARY2schv1M/0rzTN6YRMsWJ37aXE5jKFy9QZmxhiVyBIcdULUD9T+f5tLzd
	 fElCTaTmQkl1+uv2XIlN4ZJ+cyfjjfSH6SI2dhyV+lMNfJe/9UN5XEFBoELHNGz0B4
	 r6DRuvefGY1JCDDr5eTLUU8UimqOG51eNwuhD8pizH1q9XSa/SGdqaPLADgGDKTlSz
	 HXbTphoY2PaXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CC643809A8D;
	Wed,  9 Dec 2026 20:30:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH bpf-next 0/7] bpf: Make calls of subprogs cheaper on x86
 and
 arm64
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179684820690.2611242.24677919979573062.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 20:30:06 +0000
References: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207030454.1522917-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, puranjay@kernel.org,
 xukuohai@huaweicloud.com, linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Mon,  7 Dec 2026 03:04:47 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> Programs are split into more and more small functions, and most of their
> data is in arena. JITs still treat each function as if the kernel could
> call it at any time: CFI hash, ENDBR, room for tail calls, a load of the
> arena base and a full frame.
> 
> [...]

Here is the summary with links:
  - [bpf-next,1/7] bpf: Load the arena base once per invocation
    https://git.kernel.org/bpf/bpf-next/c/d6785657aff3
  - [bpf-next,2/7] bpf, x86: Emit short prologue for subprogs
    https://git.kernel.org/bpf/bpf-next/c/d5db017c0c8b
  - [bpf-next,3/7] bpf, x86: Turn calls in tail position into jumps
    https://git.kernel.org/bpf/bpf-next/c/2168e4adbd4b
  - [bpf-next,4/7] bpf, x86: Use return thunk for ITS only where it's needed
    https://git.kernel.org/bpf/bpf-next/c/8be7f373bff7
  - [bpf-next,5/7] bpf, x86: Combine pairs of insns
    https://git.kernel.org/bpf/bpf-next/c/474b13e1a2f7
  - [bpf-next,6/7] bpf, arm64: Emit short frames for subprogs
    https://git.kernel.org/bpf/bpf-next/c/9a560239f15f
  - [bpf-next,7/7] selftests/bpf: Test JITed calls of subprogs
    https://git.kernel.org/bpf/bpf-next/c/dae273fc1747

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



