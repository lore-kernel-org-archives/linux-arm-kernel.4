Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D4A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mX/wQmqa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRVcLCml
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=80WiByFl8fxsqdo/BSqsMohR0/BnEaFP3f+naJnif4c=; b=mX/wQmqaxFtKVioHeWAKKSkZZf
	5oVan/cOJytTmzRKWUC6Sa05KbTwqhKgQyJN1zCMrxcl90ODCpz0+MM6YzoP0x1ALLuk4v5PcJXht
	l7FgyNBMj0g6EeJS5nX6w4F9z+adyryG03iO0vdEl8Hl3ygx72yxINox3RBMGxAtUbkr6roFLdj9G
	hYfL6yk3outxWpuY9JW4ifR/1R+bSeA8n/yhmYVdejCwJ4iu7/sgYYJPGlP0T8QqWchzo/bXU31Ov
	cGlbUl3JZz4B9yaWOGlG1Y7yNqGZnY1G+yKqSeVinXadzUfLGfBsXyqarqOzAWOwm8V6lrhw+8dCH
	aV9feJPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3lG-00000007EOH-2O5z;
	Mon, 14 Dec 2026 10:58:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3lB-00000007EKr-3T4D
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:58:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CD555605DB;
	Mon, 14 Dec 2026 10:58:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57011F00936;
	Mon, 14 Dec 2026 10:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245904;
	bh=80WiByFl8fxsqdo/BSqsMohR0/BnEaFP3f+naJnif4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CRVcLCmllsBuIq1KAwhHwlKz42BnaL/Rk6TFuHOKpiUEUmBjldfVXqSd1ITB9+DrU
	 /OgnXU0XLSd9TZ2YxTx5xFq0vmxFGfFVKvGeLJEOsLGUdv5Htyf/HCrraQux94qMzy
	 3lvQZ8wS4hlPQDIl1T+MVj9Wh7AwaT/goQDN1mk2DQWdOPKdS42XgPX40D0BJOXVjL
	 VBs9Q7K/0EyIQPoFmAyYZKKE3lLPlsQG+YvMwau1AhOoAfop1YTq7XPgfWIaSzoPE7
	 S/6v70Wl6e0VsBJmKvhDsIB5YZsLesd83SYTffp7G/4JN/Dr5aaBtLrcEZI5nGS/U1
	 R0Nd4ij20g8EA==
Date: Mon, 14 Dec 2026 10:58:17 +0000
From: Will Deacon <will@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Message-ID: <ax_LyYftvekbzc5t@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
> This is basically just a rebase of v4.  I hope to merge this set soon if
> there are no objections.

No, that's not how this works. Lack of objections just means nobody has
had a chance to look at this, or they don't care enough to review it
ahead of everything else.

The most likely reviewer for this would be Ard, but you didn't even cc
him.

The arm64 stuff needs to be reviewed before it gets merged, at which
point it will go via the arm64 tree.

Will

