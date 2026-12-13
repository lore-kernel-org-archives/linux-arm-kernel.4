Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA69606A681
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IEE4Q39l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1hK01Gy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eSay4ANMDGeUGCkumyfI4UA5XBmlG2ljNYSPWRmVqEQ=; b=IEE4Q39lyWGR7d
	moqZ5YtXcoTD5lDYOM0kc4Eqw+aSD0ZDNWpYvIcJw0vkKVqOWvWl+ZDgTfF1uM+hKuqFs0eJ2eLgs
	CyT9YTgW0D5lP2bbAz4HZTcvyl3cDzkY5AuAvQD/gwTZ/hXg1zzH0jreXKXwHXCUM2JWzFl1ZtsW0
	08AX/3nVK4mE0d57niDomOYRVDJBxfBvVLdvY/QwU9YysNth2WvfQQHxpsvpXtP+UqzdK01feHtRv
	gpdcJmng0TuUdqyusmy7SVlLrZVQL01zXHh8bQeL/uUcR+Z2Ye+GYxOpnRXhYtiNbfijN6/VoohQV
	WseWDhmTSc4160EUpgwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXx-00000004xmp-0Ojn;
	Sun, 13 Dec 2026 13:23:25 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXs-00000004xjd-0EVL
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CA3CF4148A;
	Sun, 13 Dec 2026 13:23:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D72DB1F0156D;
	Sun, 13 Dec 2026 13:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168199;
	bh=eSay4ANMDGeUGCkumyfI4UA5XBmlG2ljNYSPWRmVqEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d1hK01GyrJz1F4PqWI5AjPuflpw77TguM31V7lPgm0gv1w0eZK3ISXQgVPEs2sMAo
	 BZ2FJs8m3qJ0cY+jId4ZQ0AJYyi5kkPhGUFg7PlifyS2iCdX0YDLRo2Z1x7mtUtU99
	 AAZOf4uHWUh7Do8Dib1nRz0jQ+IMygmFDW/18pQm3TdLsZR3Md6DcIgcad8UA5dDhU
	 rXmOWTlcyTDgTAX0guQcBwoXPCp/PS3gk2z+14VYYT/YkroWD2b7kPbB4yEIdAurcB
	 fNvVPBMHiUBXp8BjZ9AqZmRqQ6vOdDMQquHCP9EicKzFx9PVqsfqjgBJ76y/VW/EpC
	 n/uURHwNj/IMQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: cpufeature: Check the override in __read_sysreg_by_encoding()
Date: Sun, 13 Dec 2026 13:22:38 +0000
Message-ID: <179711302040.3158133.2611114150305988429.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261113095701.2042858-1-fuad.tabba@linux.dev>
References: <20261113095701.2042858-1-fuad.tabba@linux.dev>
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

On Fri, 13 Nov 2026 09:57:01 +0000, Fuad Tabba wrote:
> __read_sysreg_by_encoding() backs the capability checks a secondary
> runs before its cpuinfo is stored, and folds an ID register override
> into the value it reads without checking it against that CPU. A
> secondary whose field is below an override the boot CPU accepted
> passes verification and comes online without the feature.
> 
> Apply the override through arm64_ftr_reg_override(), as the cpuinfo
> store does, so that it only applies where it is safe against that CPU's
> value.
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/1] arm64: cpufeature: Check the override in __read_sysreg_by_encoding()
      https://git.kernel.org/arm64/c/7680d04ff484

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

