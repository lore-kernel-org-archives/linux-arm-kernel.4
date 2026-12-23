Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3F1606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwizClic;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvPSB9TJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PUWpeVUMkKJZ6Yb11k0ZC+tUzBjZpSpMgDYiCEwTMzY=; b=hwizClickWaj7y
	Qvh9+vL8OtBQlZBKedvp34zk03dZ2OpVG0s28698u2xVjbZsbaouV2S07im5/Ul83+Xt+zGfzlcvC
	gkFgP5ayqs0Hc3pX+5d/+OPk05S427HENvpWYMyGXrR/4NaqlvAwfD5hXwL9fEyx/Ctvy/5cw4IY8
	zJtJTNybZ/dsfQBZ7ysMIACeS4lweXQHkX86Z8JgxbkgaGqfE9gdUQZr0xcxrQGqYjSbOEjZWE00p
	OOk6ZsYuNWt5DyNJO/82UVMnhQ8up+Gv3sud0W6wFp4lWP3wP+8wLVyd7ExKfULx+byW0dfTOOesk
	uwJ03TlmTEBmTCVe6F6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJmv-0000000D057-1NEB;
	Wed, 23 Dec 2026 10:41:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJmt-0000000D051-3sps
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:41:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E124A605C2;
	Wed, 23 Dec 2026 10:41:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEAC1F000DA;
	Wed, 23 Dec 2026 10:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022498;
	bh=PUWpeVUMkKJZ6Yb11k0ZC+tUzBjZpSpMgDYiCEwTMzY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hvPSB9TJGa0VlKKKn5qPACkekJ7zJp+tKtyubGfvPK4hOm80SWKGh4Iybg99s9Jjf
	 LWGdGs+1VyUIyJJf6rU8JEOF9Fx9cnqVQFe7aUlhgnjU3xmsNOtuxWbRkvXDgXR23u
	 vwKErsXI9Vnp+ofA2Mo0/MtXX5DM+7EParqsrRsfU71TlLtSDrFAUudDRnVfaIJJki
	 5cKGcIqBsWMVC0FYN4dhF4RqI42wNvyO5faH0duh7aPd+xiRNjwEffPerGfqhGnS0k
	 5v1V8kjs5Zaaa/VAfrSge35Nt8hhs2LncgvBZhVFGzljRaTsDHM3UCqJdbASL0qKsB
	 MmSVqK6296E1g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 13/22] objtool: Refactor elf_add_data() to use a
 growable data buffer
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
In-Reply-To: <30172a41e4e4c3647a016c8294e79d2d38dbc3b3.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <30172a41e4e4c3647a016c8294e79d2d38dbc3b3.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:41:34 +0100
Message-Id: <179802249415.22970.17238209467953024747.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=344; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=f0yddKSgQg8IT2/aHUhywteIwjFzvPs6x9T3humhZ58=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmztpfGvTrjZhefd6jx65P775IwlJ2ZJ+WdPmTd/waQLa
 2uMjUVedjL6szAwcjBYiimyvN7rLGc4JddAs/rdXZhBrEwgU6RFGhiAgIWBLzcxr9RIx0jPVNtQ
 zxDI0DFi4OIUgKnOOsz+P2rrKom5U0VnTH7NICPA8crbKufbB6W9c84vTZB4c/XxcyeT6ue/jOX
 fnTjMdFG5+/zUDcvsq/YuLtHXmmff/nvF5wmH4sRVBfbwrNcuTXa6YrZonZ2F+YYHDSelT//vN8
 s66+uRcbf8Sle9BI+Mh/lV8x1/Fh1fHSVWnuqX8CQm9+UGo30TOayvGpbvz4hi/KzwVFhDbP/sg
 rT0vSpmevMCfoa8n6U+q/9ScWqTU1F+SOvlghf5rpX9CodWa5/jzuquPzpPyuP54ZvsEt8vasSo
 FqyOOeSj6D1Bqe315O81/T+uWPDJMM62/nl/58RWxyCOR/ea9zmte6FwPrSPUc6Z1/0v77HkBoe
 LintmAwA=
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

On Sun, 13 Dec 2026 23:28:05 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> Instead of calling elf_newdata() for each new piece of data with its own
> separate buffer, keep it all in the same growable buffer so the
> section's entire data can be accessed if needed.

Reviewed-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav


