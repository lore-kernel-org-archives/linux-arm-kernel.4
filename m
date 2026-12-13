Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3D1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eZBaxSjY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6sQmsBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TMFAvAWDgUsBY1bF7N/DgtPLzzrueJ3JDh09u/9tcnY=; b=eZBaxSjYoXACfO
	NToIBB/SAg7rCjydrCPs5OhOiZCgZHIgb+8ML3TPMEPYYjCfKgx87qmnmNw1JPNYb0sLgthsRTu8R
	rzqHssi3o9+9QRVskSOqm3AJTBI6OwzWwXd/GGwfgavw3xxEPVk29n70BFLc/AntZ0Cli6xPRGteX
	knEP2Qh80ulpirMfKOFXKK7S9/geuvtC4uJIhptxykjptmwpqHqx0jU2MP2ZtIfiXoIlXnJ66AlRg
	iz1HvGL91pU3fF/7kndqKb/tqDhWJ/LbO5almHINzPTDPgv01MaRJ8L3Y+cu4bodVsMTpRp4wI1p5
	ksl4GI+d7tXTBSa09mmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0U-00000005eft-22dT;
	Sun, 13 Dec 2026 20:17:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0K-00000005eJK-3AJV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:17:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 365CC61351;
	Sun, 13 Dec 2026 20:17:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751BB1F01563;
	Sun, 13 Dec 2026 20:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193027;
	bh=TMFAvAWDgUsBY1bF7N/DgtPLzzrueJ3JDh09u/9tcnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J6sQmsBFb3lSKLKm5WwISh6Bdp+CNLmJ3qHTXi9w3vRuWKeq2GIb8f8DAWW1s4CCl
	 k5gLOlZhTUvU+ScgI7MeaoBJnbwFF22B5+LOrULJdYlmi7Ka/2FxJ5yaAPty9QiAaU
	 m5+XSkw3mExY6HOmscHrSxFRa/UpKTy+XgBuO+aZ10GeXI/QvPJZPNjQtsPRf29IWz
	 XmQmf1BQptw5MNdiQh7XASzX0B35VJ8BZfK5sW8L4dTz4CsVciv1srUlglS7MOQfvH
	 TrvdFlV4/hyEdwPqIylijdRnG2F1bn2A+iUelGecwcOnD+usF/zcxPefoRykvuStGH
	 BiXHG8sKw7sTw==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Tal Zussman <tz2294@columbia.edu>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: mte: use folios in __access_remote_tags()
Date: Sun, 13 Dec 2026 20:15:50 +0000
Message-ID: <179717335961.1222213.12628636193167651611.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261031-arm64-mte-folio-v1-0-a8bc2960d11e@columbia.edu>
References: <20261031-arm64-mte-folio-v1-0-a8bc2960d11e@columbia.edu>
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

On Sat, 31 Oct 2026 16:44:52 -0400, Tal Zussman wrote:
> The first patch converts __access_remote_tags() to use folios. This
> removes the last use of set_page_dirty_lock() in arm64. The second
> drops an is_huge_zero_folio() check from a branch the huge zero folio
> never takes.
> 

Applied to arm64 (for-next/mm), thanks!

[1/2] arm64: mte: use a folio in __access_remote_tags()
      https://git.kernel.org/arm64/c/b3620c09e13a
[2/2] arm64: mte: drop the huge zero folio check in __access_remote_tags()
      https://git.kernel.org/arm64/c/056040978a30

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

