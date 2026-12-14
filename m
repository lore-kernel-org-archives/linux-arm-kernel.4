Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F008606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wj3+TPln;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpUNHwoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NB/NM+8w3Hj89Tn8mb26M7Jv+iH0gLmWfiXQezPpiKA=; b=Wj3+TPlntqaDWW
	EZLblOGHDYsEuYepw22ir6RB0uv1xCIhP3MfOyqv7oIC4dQcamyiOTfjeOwf8sMvuyKcfzAQvzwRu
	UbhV31E5vs0DMPbqqIhBMj4I//FVrssFT9T4D04wnheMYUDvSTIm/QKdjqqWxhdbgwp1C6vIJPTet
	kmDCC/f2bwLSA8zSXW+fG3r81ZYcV8qhvZOeiGKMuwLrVPKReOzXkmz7HlJVzuqvWjh2mdOo1g7LS
	tFjkOrx5uwNJy2k9J2zZ8ExSUOjlxw1iuHWSYcO/OnZgimxFIXivhv0RAc7ttUXbEy+A/IysFX0vo
	ePH1qa5TOreSuyWqAaFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCo2-00000008rlg-1Jn3;
	Mon, 14 Dec 2026 20:37:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnz-00000008rj2-41rt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:37:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B6C86115E;
	Mon, 14 Dec 2026 20:37:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CC61F01565;
	Mon, 14 Dec 2026 20:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280675;
	bh=NB/NM+8w3Hj89Tn8mb26M7Jv+iH0gLmWfiXQezPpiKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpUNHwoLi0E110JdziwzIjALCtKZJUJYcrzlN3sHfG9xr8SSN2Zt0K0+8UtotlfL9
	 8vcV38ucsyE5A5W3Jg9DWw1YaLgFB0T0tq3O1yJDBgAjQhUaGZgL85ktdp8GmzKmmB
	 RawcSouxY0BUd1KeovQ9hsUHEFpg2iMsb5pttdrItXd4AMEw3ql4bhYKX9G+37RqP/
	 L2BNyHioHQ2B/o2FPNcWANcHflJ3+yn1Epx3Jgt0NQdnkfLML8Bvf1mtJ+nP33AgW6
	 yqYetcel/KXmpSjnwQY3tCX43ywf/SZJM5syRS2i1PU72PfIfKFaloAtxOJu4gu0h4
	 VSzRlEOzAZZIQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 0/8] arm64: Optimize PSTATE.TCO-guarded sections
Date: Mon, 14 Dec 2026 20:37:27 +0000
Message-ID: <179727100452.4167726.3611479214517149330.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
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

On Tue, 08 Dec 2026 15:56:46 +0100, Pierre-Clément Tosi wrote:
> This series is a collection of changes around PSTATE.TCO, aimed to
> increase the runtime performance, simplify generated code, and improve
> readability and maintainability of the MTE support & KASAN integration.
> 
> It is extracted from my previous series [1], which I'll abandon in its
> current state. There are a few more changes (patches 4-5) and [6] was
> split up to simplify the review process:
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/8] arm64: Clear PSTATE.TCO when enabling user MTE
      https://git.kernel.org/arm64/c/09981d35219b
[2/8] arm64: Skip TCO toggle on uaccess with EL1 MTE off
      (no commit info)
[3/8] arm64: Skip redundant TCO clear post-kernel entry
      (no commit info)
[4/8] arm64: Flatten __{get,put}_kernel_nofault()
      (no commit info)
[5/8] arm64: Limit nofault TCO section to single access
      (no commit info)
[6/8] arm64: Check MTE state only once in nofault access
      (no commit info)
[7/8] arm64: Introduce set_pstate_tco() helper macro
      (no commit info)
[8/8] arm64: Move arch_suppress_tag_checks*() to kasan.h
      (no commit info)

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

