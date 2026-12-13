Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E408606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 20:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gae54u2n;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOJ+Lxj8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EbW2BGnnPHDFw5RHryi8dSolUt4032hRzsKfqgvtwCI=; b=gae54u2nXyYzvZ
	bxLnyHbsWz8QYASxnCNKUYgIFH7U4zgNH1BbO39dwx8mjs72x3KyvtQTvBJgx1DK9CH183ma6Fdd1
	bGrgi25SZB+TFpE3+89VdkD93vIOnzVYWfSYIRg0sMefdNH3D/jUVS0dtuhk4QcUuSpJR0BYYby88
	SvmlttHIXw2Y/GhYbXTRHb/LMDR6yL1BqjiLAM/Boz/cXXFAoCr+uokVimB0LVO3f0RklGpIOX11o
	uLCJpIke2S2SWFWEOoX/84kXGVIZPUZCXK0aOd5DWjGKzeroTES9XmtzEFnWEKzmZCTee08KlPgtZ
	Qe5K5qVy6qhLzn8aNM2w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq0P-00000005eTq-1oGn;
	Sun, 13 Dec 2026 20:17:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcq05-00000005eEr-3O8I
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 20:16:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FAAE4482E;
	Sun, 13 Dec 2026 20:16:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9811F00936;
	Sun, 13 Dec 2026 20:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193013;
	bh=EbW2BGnnPHDFw5RHryi8dSolUt4032hRzsKfqgvtwCI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OOJ+Lxj8nk7r7YDjYPG4U1nk+ETC/1fmXkt5ORl4C8df4sgyXgGa/BSn2iec9YoOg
	 tZzK9hEOAibJAMnlZZ9ZTp90Vw4ZQl0823lVP2V0P8QRFBGMAfGC0UIh2hdigu6tP0
	 5tDPhpZgSyHeM4EfNZMkvCfAcz/DVNdvCJqyidWTuKHnuPxiqsY/DqOun9rcJYhv2q
	 g/f/hZS+FQ9LgyI7qgbL23FxOvKZ0RwLXcQsqbWGxJVyEWhYUHg5eTiayCLOBi7R8W
	 gEf7OWmjoppNvOboo77GgauF3lt+ZeMzq2iz7np3J66dXouzSmeb17jEQKzmZV/gnZ
	 bPWU84R5ruq0A==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Nirjhar Roy <nirjhar.roy@oss.qualcomm.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Gavin Shan <gshan@redhat.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	ganapatrao.kulkarni@oss.qualcomm.com,
	jonathan.cameron@oss.qualcomm.com,
	trilok.soni@oss.qualcomm.com,
	ashok.raj@oss.qualcomm.com
Subject: Re: [PATCH 0/2] arm64: Add Qualcomm Oryon-104 to BBML3 allowlist
Date: Sun, 13 Dec 2026 20:15:44 +0000
Message-ID: <179717882111.1323724.13345929717068403775.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
References: <cover.1796810195.git.nirjhar.roy@oss.qualcomm.com>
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

On Wed, 09 Dec 2026 15:30:52 +0530, Nirjhar Roy wrote:
> Qualcomm Oryon-104 implements BBML3 feature. However, Oryon-104 does not
> advertise this support through ID_AA64MMFR2_EL1.
> 
> This series adds the necessary MIDR definitions for Oryon-104 and adds it
> to the BBML3 allowlist used in the C1000 data center SoC.
> 
> Nirjhar Roy (2):
>   arm64: cputype: Add Qualcomm Oryon-104 definitions
>   arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
> 
> [...]

Applied to arm64 (for-next/cpufeature), thanks!

[1/2] arm64: cputype: Add Qualcomm Oryon-104 definitions
      https://git.kernel.org/arm64/c/6f3e066b9058
[2/2] arm64: cpufeature: add Qualcomm Oryon-104 to BBML3 allowlist
      https://git.kernel.org/arm64/c/55e408b64cb4

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

