Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E636606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x2AY30ci;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHBRGFN1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z1ThKLiS5mguCzIb0ZU6UpcDNzkdd4gm2GKiK6xBARM=; b=x2AY30cioJehwj
	KQqIAGVCB9dfUxhhmr86KwpYQeeqbUyJewUXuUgDM6lX0P9U30HRcPE0/WNWdeaCv23rs6EF/bPmI
	JXAIuh7siM6lLYf9eDDBFMIZBirCspU1GkpaxrqEowMZHzEkNvdaVy6NoMtTRx1zWQPNsJGR+9+iQ
	BDZgkpiWo1RKG6jXedGprskSxBY0XJUAqhsGh9s/RCRyDJdEVoyg8Fc5jbrUkCkdlXGeSSmPTol3m
	XXTsJDjjOd34n9YCoFSLe8zbXykwV/zxxktCiPm8YjzeGxv1kZcXwwTuT9uCQlkrH/UHYpuCveYkF
	vZMVcOcjBJx8GmOFXXDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJb6-0000000Cyi7-2xZh;
	Wed, 23 Dec 2026 10:29:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJb5-0000000Cyhr-0QKj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:29:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77D5261156;
	Wed, 23 Dec 2026 10:29:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FE71F000D9;
	Wed, 23 Dec 2026 10:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021766;
	bh=z1ThKLiS5mguCzIb0ZU6UpcDNzkdd4gm2GKiK6xBARM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WHBRGFN10yIu+eEDOI7EEnGNjq7WPruJO/PSUZg+346YWK4GQsyL8HrqUcSBxirli
	 EULwLalWQEvHHib1twrZJK1JIkWjgITAINe6mOAqiV+XUJocP5xoW1QZnd/a6bMRHE
	 T8lEKXnVaRw61U0py1MqGALWb4CYD4D50N7kXzJrQVsPFDxWSeZgfR67dlAN9RcHJF
	 c+FTWY5aQMjUb5hbXN3jgsJgkpfuO3NpF4TPmFJ617mMgvZfDvi2a/SgsG2QjK7Nv2
	 LTNuJ0ZcNCj+jJl9JBSEuV71IdyiEkVJu9mDvfu6sdwNfG7YUzXwUqiNQgN8kVZKaN
	 sy/CeXHFCYsAg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 10/22] objtool: Allow setting --mnop without
 --mcount
From: Miroslav Benes <mbenes@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
 Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:29:22 +0100
Message-Id: <179802176270.22970.7187331566536641919.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=296; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=nWXXcAlCvKvFpPB8yetu8kyAWiOoXUYwc0gXZWELep8=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmztRc1ef2R954YfNTB/qub09FM66xZxgdcHU6NnlvKvS
 56SubCtk9GfhYGRg8FSTJHl9V5nOcMpuQaa1e/uwgxiZQKZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPWzt+x/BaZZXlTf+uDgR7717WpPG/Inr9eqlTf7MD1OZOuaXtYc9g8JDGGukYf
 tDb0dvF7WPVv4+v+sBvkUobOt7ZunvZp1uzLPY0Zv2zMhqSbhqha95E6vFlk1TwZr0X+rAhriVe
 dynDu5cUbxw1/RAixsZoYb/GdfbOzNKbnr/PbYRdlmpW8Wr3wKnbk13j6PmztzyjfezKppC6+d/
 1eydcfv1c4bdioV32K9ILkljzFM/tm+eObX2Rlif/Lmndi7Xsxtrk2bx5SMDxIrCzYl3r9rY7ym
 W3Sf82/H/1MjytecKfhXPuFRj6HCs9UqnWGVQafEHc9J5OksLD6qUPEu//ipWSsP2F/ZffrLma4
 3cjsOAgA=
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 23:28:02 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> Instead of returning an error for --mnop without --mcount, just silently
> ignore it.  This will help simplify kbuild's handling of objtool args.

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav


