Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E2F606A331
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i0oUi+Cf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NcX1DPOI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JwUfGjY/ChaTxBhbQOpln68pv69DI7I0o/xSDXHRLIs=; b=i0oUi+CfQ8bobp
	NKP2gRaLh6zbra93xk7dqZl84mlHttrzgSvvffwcFqLwiDMvw5sjQNSKWAZXieFGViG4YGdJEFORq
	88dCzvBlt/NZ5gbqoZmopI9UKPGKH2RXwSmCFpr0k3uuWP6+RS/zI2VWoIpnn2ZoyzfUlqWJq2e3h
	3q5wO3ErO7CUlv5p8G7TLtmAQSxLA/ZcIAJ/RZ1c8JgajsXuurcw2mY6ornOh6ZCvT5bEACBhb2Rw
	dciEcbnafa5nPFnFsyCi1/E9YWRGy8CroPIiBzuu5rhpCos57SPU9tLz04W0nIvqbvl/+n/fLlKGy
	HQ0yqlm87+S+R1uqlrmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0Q-00000005eWX-2CDj;
	Sun, 13 Dec 2026 20:17:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq09-00000005eGW-1pcB
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 34CEE44E33;
	Sun, 13 Dec 2026 20:16:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C60761F01569;
	Sun, 13 Dec 2026 20:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193017;
	bh=JwUfGjY/ChaTxBhbQOpln68pv69DI7I0o/xSDXHRLIs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NcX1DPOIbQxjXhQKt9qFo7chy1+C1ts28MNc/c7EE5iB4OPpF9Hhnn+hqfHKitQnW
	 JK8/x8isBUKlwOU3SexvTdAnBVncfePb1K9e4U5jgheftapxB1INyhV7A2CiJ6h7bN
	 gey+RzfG9QuRhHvKMCVLt7YLbvEkL5RZpob0KIIiT258eY+rykzn3m0G8T6exw2c0P
	 oPc2yxJM0n7UyREivHGAs+WGqIOsiNv5qHJePP5B4MY32NG+V1hktqhjGyytjFoAnO
	 0ZD7OtetONdbrX1QPSDVe+aplO94Go1N/udpRbc7HLl/v/Jx8gkd++tzqGkY+KO9jA
	 k7R1r5aSIgR3A==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm64: cpufeature: Mark GMID_EL1.BS as FTR_EXACT
Date: Sun, 13 Dec 2026 20:15:46 +0000
Message-ID: <179717860305.1320772.1545329952091628522.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208-gmid-bs-exact-v1-1-a3aef6ff4131@google.com>
References: <20261208-gmid-bs-exact-v1-1-a3aef6ff4131@google.com>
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

On Tue, 08 Dec 2026 16:01:17 +0100, Pierre-Clément Tosi wrote:
> As STGM writes to naturally aligned (4 << BS)-byte blocks, if software
> running on heterogeneous systems were to use the sanitized value of this
> field on the CPUs with larger BS, it would inadvertently write outside
> of its intended region, potentially causing corruption or unexpected
> faults.
> 
> Similarly, FTR_HIGHER_SAFE would cause software to skip over blocks on
> cores with smaller BS, an equally incorrect behavior.
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/1] arm64: cpufeature: Mark GMID_EL1.BS as FTR_EXACT
      https://git.kernel.org/arm64/c/f5c50f9babcc

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

