Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE245606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kz6cJqQ3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs7Gqfsx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:Message-ID:In-Reply-To:Subject:cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=omA0B5pNt7KCh8iQlvIXpBp4i642g4gI3SktY13iXGs=; b=Kz6cJqQ3qu+3q0yFxZPxJ1kOtM
	fxgV7hNBYTn+RtvxvRbDUq1OET13r8/bEadvebFtqilGjv0iTwphP6v29FH62hX6JADBxk9htKaSI
	MEANR4tnQOYcPIkv4cahUN/NfF0tHO0uHR3/0TtfIBHBLEt2BVI2R1ky0ZrQkSYWZUsMn6ji3l2Wi
	Uf2TgsFIfOiCnf7QWmrAC4jN1cZsjj74fDQwQyKiKXqgCOHSbuFbz0nKVfxhasFrt7dWp1RLzCyag
	x3FwQgDDDPEWmkXVWofJaWSZCluHSd+8sluAv2zKM/AW9rT5xB0AsoLWus7HuXfokMsh4sKLBQoeZ
	fay4LZ/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL9f-0000000D6j7-3oKd;
	Wed, 23 Dec 2026 12:09:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgL9f-0000000D6j0-0F9y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:09:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B47554396B;
	Wed, 23 Dec 2026 12:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E1D1F000D9;
	Wed, 23 Dec 2026 12:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027754;
	bh=omA0B5pNt7KCh8iQlvIXpBp4i642g4gI3SktY13iXGs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hs7GqfsxVC8TZF4HK8JJs59wwTwuB60xpZCKuEIVUdyO2YRIdD7MiBFSjUHOccMRs
	 CNGKYkG8LJ6cWimV5JRkuOYMuJPw/VDOUTfy4jhw3mFQCrrL8FDI2PAk0Jd6ILfo4Y
	 ztNEi1O/bY+EeBWPIUGlFz1S9TuVVpF4fusnQpXNkpAhRKW5yclvNJYblXLz/8rcaQ
	 ddfBggJGc0uhb2M3SECgHkuPOVdgufKFuWFZW5wdRLz7JOjol7oDNRA5VMb66FgQtg
	 aQMj2G4Z4u9aa2ma0S/DHT5Aag3PiiEnVC6sjums5iXcSQ5MNeKRG03FwbN+WiMTVD
	 OZdq8uwSyoJVg==
Date: Wed, 23 Dec 2026 13:09:12 +0100 (CET)
From: Miroslav Benes <mbenes@kernel.org>
X-X-Sender: mbenes@pobox.suse.cz
To: Josh Poimboeuf <jpoimboe@kernel.org>
cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
    live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
    Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
    Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
    linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
    Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
    Herbert Xu <herbert@gondor.apana.org.au>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 22/22] klp-build: Add arm64 syscall patching macro
In-Reply-To: <be0790732a9e9c69f465b0543b91cc69c5ad02f5.1797232818.git.jpoimboe@kernel.org>
Message-ID: <alpine.LSU.2.21.2612231308520.496@pobox.suse.cz>
References: <cover.1797232818.git.jpoimboe@kernel.org> <be0790732a9e9c69f465b0543b91cc69c5ad02f5.1797232818.git.jpoimboe@kernel.org>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026, Josh Poimboeuf wrote:

> Add arm64 support for KLP_SYSCALL_DEFINEx(), mirroring the arm64
> __SYSCALL_DEFINEx() pattern from arch/arm64/include/asm/syscall_wrapper.h.

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav


