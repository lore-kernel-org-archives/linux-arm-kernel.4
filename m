Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEC7606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jGra32sl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V5ubIhXw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CL3dLvY+EgG6S/TmNhK8Em6zw7OLBgYEF5dysbw2vjw=; b=jGra32slZ8tSNX
	xS0UXfkXje2OcOCj1SsJEv8MDmSQkexLYNyI6rlDw5hxFlJiMmsdrSrMoRm81YufMH0Lm4+FWV388
	rVYO6CXaLm1E+iKAVHpcNKW67kS0h2QPfIIABVJSUZIsEz/kI7dE3dtGuui8PRQENyvs+t2w5CUeD
	Uxq8tySOW9jVtCyA4ei0vRP1t6t7VNz7YgiBjr4KHz2+QI5GmzNviO2ae//7qpsNzEP8P0jA+gAxT
	rb34pjGJoclLe4Zr9i98Qsu4ILuMdqFqmxVm/4dtvqE7m2z6+AKYoBzPVdad6cI52JKE0ABICNeQ4
	5rHCNdge8fl4TjyGs5AQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNBZ-00000004IAE-0Xpa;
	Mon, 07 Dec 2026 01:06:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNBY-00000004I9p-1biR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:06:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB85D419AA;
	Mon,  7 Dec 2026 01:06:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2849A1F00936;
	Mon,  7 Dec 2026 01:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605591;
	bh=CL3dLvY+EgG6S/TmNhK8Em6zw7OLBgYEF5dysbw2vjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V5ubIhXwdM4wNvcF/FfOCiqWU80TIHDZiHbLYKru5AHEAGsWBOmf5lz6Y7u8O0lMc
	 xKfZb1d5ekCvUKxVdYTPw4fJHR8vAUQjbe/jlnZuirBkefNRiCbHp2JqNxrJUURIfK
	 f74mnSOGt8rAICNy0UN0Zlnt0kvG0vh8dn9TYodQ203zLBx8IhxIU8Ol3Kd7Mrh0O/
	 HWE7rOPZwVJM3IXJDMZgmtkJ+S1NQvhlQUJ3PegFa6RG/CRr2ERyQFDs/tqvdcnXH8
	 lGW7mHwKO583veIGGS2/AJN2MDbqyRyy13cP+D3xMhWLvV5zkrxEEYvZVbzaWqVCxJ
	 +97wa1Xl37yKA==
From: Thierry Reding <thierry.reding@kernel.org>
To: Hemanth Selam <hemanth.selam@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ARM: tegra: fix typo "fuction" in comment
Date: Mon,  7 Dec 2026 02:06:19 +0100
Message-ID: <20261207010623.877028-2-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261006060149.44677-1-hemanth.selam@gmail.com>
References: <20261006060149.44677-1-hemanth.selam@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thierry Reding <treding@nvidia.com>

On Tue, 06 Oct 2026 11:31:48 +0530, Hemanth Selam wrote:
> Fix a typo in a comment, reported by scripts/checkpatch.pl using the
> misspelling list in scripts/spelling.txt.  Only a comment is touched,
> there is no code change.

Applied, thanks!

[1/1] ARM: tegra: fix typo "fuction" in comment
      commit: 80d074abc61b

Branch: for-7.5/arm/core

