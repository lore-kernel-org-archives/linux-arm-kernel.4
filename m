Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AD4606A6A6
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhGHffNl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5KiiXEz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=moy80Buw9tFmFfm80TmIh4hCfydDMyj2wqj32S+NB+o=; b=XhGHffNl/nKAaO
	3eZFg5jsvF8PS6dZyuChlvdm6AB6dWgXXweSfC6/a5Gyl+dO0odJ6D7VHW/PaF0/5iS1uuucqpoiv
	t5WEPfrGNaoz23bJflBicAKbu6Ymi+Wip9o1ofblkXHfRlpkuezpixPZFfcg8iFu35rHjFYVF4q14
	gm1AG7YfP4rO4UE12vPaqxj+pXDOk5NFJUsEBJU0+fSwVSe4MWGv1QLeXB5ty4FgFLczeBfFlJ9gV
	/iwr6k9EvvNjNe383uMpn7vJG88cPWApN+bglFyi2OHwWTViyFRMvr4ezwq41lpGngjombLiPCot6
	WS8AJ5rq5gbEY0xQ83aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYI-00000004y4P-1sdU;
	Sun, 13 Dec 2026 13:23:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXz-00000004xq4-27DP
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43CCC436C4;
	Sun, 13 Dec 2026 13:23:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514D61F01569;
	Sun, 13 Dec 2026 13:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168207;
	bh=moy80Buw9tFmFfm80TmIh4hCfydDMyj2wqj32S+NB+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D5KiiXEzlGJEECpcelzEzGcCHMgDvbH9pxvjBpc5QeqwhTsBNJrCXEfo/jPVoAUMQ
	 i8MT9ha0wIbvtIcMtfkxcMAKBbOmQE2t5Q3w5v+BDQ4umjmsUG1bu/DESKQjEEZZq5
	 VkwgKPkIiaDpOPiuA158r5a8C7wwIDKqrDYpDeXDyU4h9pbjPyrhdDHMbHIwo72BrU
	 luPHTwCbeKTipPffYe3S15aG0d/iOHDSH7Xt4nwUwVBuRoUiXg/CXrdYB6eCkbaaAj
	 NXuvSq9Fkq6fc5iS/BjxE36/4bEl9u24m/bgBg24inh44eUdhbdH1XVsuEE8rmwb4z
	 bokHsGwLhecaQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Kevin Brodsky <kevin.brodsky@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Add boot requirements for POE + cleanup booting.rst
Date: Sun, 13 Dec 2026 13:22:41 +0000
Message-ID: <179711367092.3165855.16463983729509982399.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-poe_booting_rst-v1-0-bbae0ab68498@arm.com>
References: <20261119-poe_booting_rst-v1-0-bbae0ab68498@arm.com>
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

On Thu, 19 Nov 2026 18:02:41 +0000, Kevin Brodsky wrote:
> Mark Brown pointed out [1] that my series enabling POE at EL1 does
> not update booting.rst. Turns out, we don't even have the
> requirements for using POE at EL0 in booting.rst - let's fix that.
> 
> While looking at booting.rst, I realised the formatting was broken
> in many places. Patch 1 attempts to fix that, while patch 2 actually
> adds POE boot requirements.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/2] docs: arm64: Fix RST formatting in booting.rst
      https://git.kernel.org/arm64/c/ae3150801945
[2/2] docs: arm64: Document booting requirements for POE at EL0
      https://git.kernel.org/arm64/c/0380e1119860

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

