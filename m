Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FD3606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EZ5oCN0E;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIDTx5dH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b6DeeCHwF37lqDCBSxlT9rmf3lnzs6L5Dfn/bXkF9iY=; b=EZ5oCN0EwPHgGD
	urawuqAT9j9apcylnklv67xShLjenAZrb7i3FPCVz3m3OwFjtPsbI7cGxtR0WwC44SOeH5ECU/bdq
	GFTrWEQ4TfLrD4ZdEdmhlMf02FVDhkrZjFnCT8Hk0ynoXH5M8DaIOoEjh5q89+mmERdIRWmBak8a8
	GwPA8QTkwkOmo85n69xMxlrJkObrEYaO8xPAW5rrhAw1TbvoR/Rx9r/hxgthQbPKWt6CpbO+1DO9+
	64ZshE46qkgX1Nh6d138f5lo6VT2K/uZlKcRyHRYDqFRKeWxdkCXIGzdFtIi+HfbQtJEgof+8Evyv
	eb/FLhFpVEKPtd2yCi2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXw-00000004xls-1zWG;
	Sun, 13 Dec 2026 13:23:24 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXm-00000004xhL-2LKA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 53E5441591;
	Sun, 13 Dec 2026 13:23:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B711F00936;
	Sun, 13 Dec 2026 13:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168194;
	bh=b6DeeCHwF37lqDCBSxlT9rmf3lnzs6L5Dfn/bXkF9iY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIDTx5dH51xqks4m12cXT4C2HwafJT8b8YUtsQuibzijgckY5ZKsDg9Y8dmg1H289
	 jvcCQGXWSoI1S8fUllmOklgAHNoKuIDergw0uUsPSCOny+GNGZOU82C0LFExwxSYx7
	 b4vWgGrdqzZuepRiA3pD1sHM08AU0H7CDviDN3sH/HCxpva0sOhfmr8wbg6EJU/LJr
	 SxesFlJq/7Mk2fndMHhklFEGX+XIuw6uV32/zkit0c0nXWwtMb1rVXL9IqjTbRGIZ3
	 2r23zZ3tU0ne1AuEvzEHvlEkwwFAtx50yvv1rTEDuHwT1kbVSyJW3eCl8W5ezcPLEZ
	 MYNjgSDLZPM1A==
From: Will Deacon <will@kernel.org>
To: catalin.marinas@arm.com,
	Bradley Morgan <brads@mainlining.org>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] arm64: entry: drop the unused tmp2 argument of mte_set_kernel_gcr()
Date: Sun, 13 Dec 2026 13:22:36 +0000
Message-ID: <179711419957.3217218.8984086195684698537.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261007185512.2.mte-tmp2@mainlining.org>
References: <20261007185512.2.mte-tmp2@mainlining.org>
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

On Wed, 07 Oct 2026 17:45:01 +0000, Bradley Morgan wrote:
> mte_set_kernel_gcr() takes a tmp2 argument the macro never uses. It
> used to, the body passed \tmp and \tmp2 to mte_set_gcr, then
> commit 82868247897b ("arm64: kasan: mte: use a constant kernel
> GCR_EL1 value") swapped that for
> 
>     mov     \tmp, KERNEL_GCR_EL1
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: entry: drop the unused tmp2 argument of mte_set_kernel_gcr()
      https://git.kernel.org/arm64/c/acfbf6869f80

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

