Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B616606A329
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TLp/ZYIF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYPQNo80
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Tx6+UOEwVwaoQ+qoPeAIR0GBOMFYtDmCll/9MlAOREA=; b=TLp/ZYIFMcuqQT
	5wFazK7gFmVlgRxSOhiYYJddrxQeEfavNqn6QOHyp+eqlYi2iJYWp4kK+im/Sw4YYrvIOrdVaRxk2
	DMg88gSYmZTRaYlvBMbk6EZmUlieWElDj43KLnIBFSUOcvCK7WM9ux3KAXIKi/eLotXKPD5f53UpI
	RE/PBWeyjAfFit11owIU1x0s1h/eHbqe97e1opmVx/4GRAW6kvQoe325uL7br7cWmPwOD89aWwa9S
	l7olJFbxE899W/UvEarzo95PHEjHF1J0Uvu05QYwgM5SgOySmJfy537Lddye5q1ObsxA8uKa1oHw8
	tUfDvVA15HKPgJUHD/cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXc-00000004xeL-3wx6;
	Sun, 13 Dec 2026 13:23:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXb-00000004xeE-1gi0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C91A043DC6;
	Sun, 13 Dec 2026 13:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8EF1F00936;
	Sun, 13 Dec 2026 13:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168182;
	bh=Tx6+UOEwVwaoQ+qoPeAIR0GBOMFYtDmCll/9MlAOREA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WYPQNo80nE7lClUXt0vKarpl1NmclEIDUmeyC5ffajdn73YZ89DFurUrbvLJOhSVL
	 QZ+CC//+AI+4vPSsIXmsaIWbqZMed9/KOUoGaWmZHLgg7gGo8EKhCQ9g4VRVsGn7SR
	 o4BVXenUSwBRJlGxINknRZLn9xFXheyZM7AGgH0+lKyCgDCXHFtqB30Q9u67DprmqL
	 4rrYZwHxthvYnU5EXWbAg0nZPpMFmQ4GZweC3rZTQrR7rZH2Ayet0yCNisyRLaiZLg
	 r/KztEswwb2Dm59nJztji7vjqRpo0RibpFHQMRnjPDn5GJG9IQevcaxiEEHKDWP4HA
	 b84u+iVvKX5IA==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ard Biesheuvel <ardb+git@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH 0/2] arm64/boot: Some relocation tweaks
Date: Sun, 13 Dec 2026 13:22:32 +0000
Message-ID: <179711408626.3198916.6851215820198472420.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123144633.2725921-4-ardb+git@google.com>
References: <20261123144633.2725921-4-ardb+git@google.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 15:46:34 +0100, Ard Biesheuvel wrote:
> Fix two issues I spotted while playing with the startup relocation code.
> 
> Ard Biesheuvel (2):
>   arm64/boot: Handle RELR relocations more efficiently
>   arm64/boot: Discard NULL relocation entries
> 
>  arch/arm64/kernel/pi/relocate.c | 5 ++---
>  arch/arm64/kernel/vmlinux.lds.S | 1 +
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> [...]

Applied to arm64 (for-next/boot), thanks!

[1/2] arm64/boot: Handle RELR relocations more efficiently
      https://git.kernel.org/arm64/c/721dd95f3882
[2/2] arm64/boot: Discard NULL relocation entries
      https://git.kernel.org/arm64/c/4f52cca06e99

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

