Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DCE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DRkhqiTK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In0Kcxxs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ysAK0UXYzDLXdyPbYZdwafYbUKkzi113JN+oWxq4vSg=; b=DRkhqiTKq5u5sJ
	ozrUWuaAg5kssOwU3vJXB5CIZhTNfzEhojJATQfP+xEVRWAcpM8C4I5DqfgbOGdIUs1U7Fn0ufMHd
	QerxHWV1zul8NqvxUQV2CqzOo9M7eu2Rbt+lQvKm0u/u50PiqhbRBojM26wLLi6OqB1TojkC4VweR
	7Unu886vf/DqI3Uc5XT9iXJkaU9qY8Ze358asJyrg95a9ze2fBlzDIPIa+J6whKwBFNFqreVXqw/5
	BwRYTqbKGlN33IxVYJNgI1LcypKpleMbjopo1A4B4jvJ1Q+EriyjfxFdqCKgLS0vATa4UCoigWbr/
	B9FcgKlgSgJ3Gpu1obCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoO-00000008s4L-3QQr;
	Mon, 14 Dec 2026 20:38:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCoA-00000008rtI-0qEe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:38:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A0CCE6142F;
	Mon, 14 Dec 2026 20:38:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF721F00936;
	Mon, 14 Dec 2026 20:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280685;
	bh=ysAK0UXYzDLXdyPbYZdwafYbUKkzi113JN+oWxq4vSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=In0KcxxsAa5hkp/sIBtwMsbmJFRwLvJmKmKYA4s4nkf6xSRcqbJdyZzO4vhhGMsAk
	 2iF71yyXZwh+KhjdGCTHBY6RPvWQdSysAuncAyVcitBtRbXzXCdp59TAmnpfeuJ2Ft
	 Yxs5qOFXMfWbzPQkoTDWNqLM2NYK9NfztyzqWV0O0KBnxJ7bi6GZehHtfkiYZI3bFP
	 SHDeScwSZg4ekdyVn+lF8ZYtMfGGCazlaBHw/d8OLQRGaA8t4D7bmXC51T7a50OVD7
	 s4JNVgpRgKV7+4laEsztKTuKlVwJEeye7LaDrjswNYFhg8Hb9nfABYJCnqJ1ood/oj
	 UNtEoRCwAbI4A==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	oleg@redhat.com,
	shuah@kernel.org,
	kees@kernel.org,
	luto@amacapital.net,
	wad@chromium.org,
	peterz@infradead.org,
	ada.coupriediaz@arm.com,
	linusw@kernel.org,
	kevin.brodsky@arm.com,
	anshuman.khandual@arm.com,
	thuth@redhat.com,
	james.morse@arm.com,
	yeoreum.yun@arm.com,
	vladimir.murzin@arm.com,
	broonie@kernel.org,
	ryan.roberts@arm.com,
	liqiang01@kylinos.cn,
	mathieu.desnoyers@efficios.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Jinjie Ruan <ruanjinjie@huawei.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>
Subject: Re: [PATCH v21 00/15] arm64: entry: Convert to Generic Entry
Date: Mon, 14 Dec 2026 20:37:29 +0000
Message-ID: <179727323586.54263.7007415632310764428.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111114225.3977243-1-ruanjinjie@huawei.com>
References: <20261111114225.3977243-1-ruanjinjie@huawei.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 19:42:10 +0800, Jinjie Ruan wrote:
> This series converts arm64 to the generic entry infrastructure.
> 
> Currently, architectures such as x86, RISC-V, LoongArch, PowerPC and
> S390 use generic entry, which significantly reduces maintenance burden
> and improves code elegance.  arm64 already adopted generic IRQ entry
> in commit b3cf07851b6c ("arm64: entry: Switch to generic IRQ entry"),
> making it the right time to complete the conversion.
> 
> [...]

Applied new selftests to arm64 (for-next/selftests), thanks!

[15/15] selftests/arm64: Add ptrace single-step and rseq syscall-exit tests
        https://git.kernel.org/arm64/c/344b57a4f763

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

