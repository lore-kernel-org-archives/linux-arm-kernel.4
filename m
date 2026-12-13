Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9088606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpB9b9iD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojfE9nPf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dEoSQHu4f2mJKO4WTidDy11gBzL9Z18dFSsZ+90TpL4=; b=vpB9b9iDLsbnwN
	fdfTM+hsdBDSvi75TQP4AtZTliH+lwR0OpkWuFfmzLI7QeQSSV0RqF1C+1F5gmrkx9ocI6LQiiDHw
	rZi0AEQITUI7sBQub4P2TdZlM3G8OZf3Ps4IatQM9+HN2ivz6cdVqGKbbP1HqFkyDNGxaFkc6nKjI
	cTzm+HTHYTkJcNdHQDpk6Cnhnvuri3ATF9V/K9Vn8y4W8vIx3RLSrsFlGCC2L35by8UhucoAfHTxS
	4IdEMdsPNWWqUkUzas3Bz9IZ2OAkm53z1D2Xl/lVO28JLDXxOhhdN/764o8QR+29ddpF6rFyI0eYN
	jJE07kBnQPYjboVp0g5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjYI-00000004y5i-3bVv;
	Sun, 13 Dec 2026 13:23:46 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjY9-00000004xy0-2wO7
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 29B136123F;
	Sun, 13 Dec 2026 13:23:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE471F0156D;
	Sun, 13 Dec 2026 13:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168215;
	bh=dEoSQHu4f2mJKO4WTidDy11gBzL9Z18dFSsZ+90TpL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ojfE9nPfJRagwzPb4P7TLFCknM5UiO8YQI+IRWClxZC+gXTL2yVDMyniNdfVMdJ+S
	 CWyUGcN5FVIOFs0tlODZrYIKyqNZIDTqfWiFTdxqRRqdTbyxLNz2GbzKnjmZUMETe1
	 GAdDw1EPZNGw/O/ZgdMf6g09SiEpdD7eiMYzZ8vSexZpbPp7gKWWnt4BGIcI08Lwro
	 pIx9mA6ZEGxrCdeA9DmM6lt4I1wWRpieF8FrOO+wpVX2WIO3+scAAHx3Be6Q9JoKOu
	 sR4nXJjFl69ZrUHcFgcRV8/3TfXbbIo+u0Z11Cqzpjl5agKz/r0WJvBXhTOSsdzu+d
	 j3yMCMzFE0lzQ==
From: Will Deacon <will@kernel.org>
To: Ji Sheng Teoh <jisheng.teoh@starfivetech.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: catalin.marinas@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] perf: starfive: Fix potential per-CPU memory leak on probe failure
Date: Sun, 13 Dec 2026 13:22:44 +0000
Message-ID: <179711016910.3130200.9292157172352121501.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261111-e5624093d6-perf-starfive@mail.sdu.edu.cn>
References: <20261111-e5624093d6-perf-starfive@mail.sdu.edu.cn>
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

On Wed, 11 Nov 2026 20:23:16 +0800, Guangshuo Li wrote:
> The per-CPU hardware events remain allocated when a later probe step
> fails, although the device-managed PMU structure is released.
> 
> Allocate the events with devm_alloc_percpu() so failed probing releases
> them after the interrupt handlers have been removed.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] perf: starfive: Fix potential per-CPU memory leak on probe failure
      https://git.kernel.org/arm64/c/243776f9c143

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

