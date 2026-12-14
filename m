Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122C5606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zIMj5cZP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C8A60IBV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KrSgAuoCvjzc3XYfZ5oEhBOl12PJIdFgL3Z46U4ycek=; b=zIMj5cZPcOaCa7
	0MuQqLgLC3r+32WXU8BTDDlvoXg9505vS90Z9sdeR+EtAaidnBr2ktZdu6yBOVW+p4N/sItxMXxFU
	uTptp6jfcjLVhRIW4ixr9AKqM19acqcaFi3rlWBzwBFtYcI01KIpKYZpVx3cWiMLGWwNUVN2PtyM7
	LbeyPz8pBIeF6/VevLSIOuJs5mSIPQw3sEoEnj+951zfc6D90b9jhknMOLIOduROtddCjhUE2aElQ
	wvG5p0/i0p4206uaC0m3NNG7UnMHGD0jQAcBpf7r17Wphy6nGp+HNlvjiF4SYSSMLmlLkAKaHFMw3
	DO4zeRNL1ObHqf8zIU4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCo2-00000008rl8-0K1F;
	Mon, 14 Dec 2026 20:37:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnv-00000008rfZ-1Cir;
	Mon, 14 Dec 2026 20:37:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92FF3451E4;
	Mon, 14 Dec 2026 20:37:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093541F01568;
	Mon, 14 Dec 2026 20:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280670;
	bh=KrSgAuoCvjzc3XYfZ5oEhBOl12PJIdFgL3Z46U4ycek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C8A60IBVjtz0St3OFU3Kwnywd+dblEwWz13TMw59IxCmkIUiB3AJDozsclJJzlHHX
	 Jml9T1yRNK8eGuQ/pJk/pQJZOMZv2gDLTmWkaJe6mnDFioGoug3GXvk0YGajkv7q+g
	 +A87vyYNAR+9WHsBpES0eFPUE9mwOtl0T+DiZ0gwB8v7EyTyKgQvdULY1Uwm22Ijdi
	 fTxanEmMM5voTaIpmMx+gzqPGeMMt7/n9/eyemggLiYjxIG0mU2+uC1jBcTz2Q+uiz
	 d8bMod9UT9uXibIlom6AICk8I6cOSszPjxz2yem1FRLRPBJbv23q0s/TKZxbnKlPnQ
	 LO19XLnZnwmew==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Ben Cressey <ben@cressey.dev>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Kees Cook <kees@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	kexec@lists.infradead.org,
	llvm@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Zhaoyang Huang <zhaoyang.huang@unisoc.com>,
	Jeson Gao <jeson.gao@unisoc.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] arm64: use typed entries into copied code for kCFI
Date: Mon, 14 Dec 2026 20:37:25 +0000
Message-ID: <179727125263.4171692.6889828823123459426.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111-arm64-kexec-nocfi-v2-0-ddf0c4aa326f@cressey.dev>
References: <20261111-arm64-kexec-nocfi-v2-0-ddf0c4aa326f@cressey.dev>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 15:26:03 -0800, Ben Cressey wrote:
> An arm64 kernel built with CONFIG_CFI=y oopses after "Bye!" on every
> kexec that relocates the image. v1 [1] marked machine_kexec() __nocfi.
> This version types the copied relocation code instead, as Kees Cook
> suggested [2], and does the same for hibernate, as Mark Rutland asked
> [3], so that swsusp_arch_resume() loses its __nocfi. Only kexec faults
> today, and its fix does not depend on the hibernate patch. x86 follows
> as a separate patch.
> 
> [...]

Applied last patch to arm64 (for-next/stragglers), thanks!

[2/2] arm64: hibernate: use a typed entry to drop __nocfi
      https://git.kernel.org/arm64/c/4418fef96505

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

