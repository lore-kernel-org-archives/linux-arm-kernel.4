Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E73B606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0SYvT9o;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt1dcAz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HUSmWaDOvu7djSZKhPaMCsnnftpBd/iXiSG8C7++r5s=; b=K0SYvT9ozy/a1F
	N4Fj0ZHoQ351lPejQQ94IueKdUHQAXX46HLFUbT3IIev1di0csCBVSnXVy0nGgJrlKoCS19SpgYri
	vfW/KUd5WnGum5tkYaBevW8WJRcKZxr0D5v1qMIZ5GLUyZJEOcm7OH9TPzGEmaIq9PBpYoh4FOR+k
	KtMxeQSEqOKZK+q81Tij1e4MEw4Z6kYor+BLv50F1J+GXe1VY/n5NK/M5Jcq+4m4VAYUaiFbdLa/k
	78qGyvsQiauHzXsbgArnUIURM70vEZgUfBhMEww94AOXwRwHBLV2js25864MFx2R2D7AzEeAaDfAx
	aaF/5IGuOXXN6MkogAiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNhT-00000008CuF-2jkP;
	Tue, 01 Dec 2026 13:15:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNhS-00000008Cu7-1VMI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:15:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DA27143687;
	Tue,  1 Dec 2026 13:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F7F1F00897;
	Tue,  1 Dec 2026 13:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130913;
	bh=HUSmWaDOvu7djSZKhPaMCsnnftpBd/iXiSG8C7++r5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dt1dcAz6+xo+M0esPlFH6RIAsxz0l8W7s/ABcDJPkcO+doWTWazMqW3svSlgOE5eX
	 asmfWZb1c1KmXbfFi0z1OU+DuUylA2cWlwjRok6voFHoBX5NovG/U17N6reDvQOi5o
	 tMtJk/AEzAoPP6A0QP1ZeNxnpf2fQrsJNbZKHFzR3VXSfxXEV0+gBo9Y9iaLmGAovU
	 TDsD9NaC1Rovd6ctWYzjy7C3jTLl8eLMyvZhvRKARLRp2GKfzg3zDEyCTH/6U5+2Q6
	 /4KDQfRj3sqBhUJHGUsBsAmuTg1hxyONFFw59J7Fou9tImLRgX1RF3KhP+plIeEaHp
	 bbcvSfNKqM7VA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Eric Curtin <eric.curtin@docker.com>, Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 42/43] tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page
Date: Tue, 01 Dec 2026 22:15:09 +0900
Message-ID: <undine-1796130909921256725-183858d181324141@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261201015240.1017259-43-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com> <20261201015240.1017259-43-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Eric

On Tue,  1 Dec 2026 01:52:14 +0000, Eric Curtin <ericcurtin17@gmail.com> wrote:
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in BUILD_BUG_ON() or as an array size or
> alignment.
>
> In trace_uprobe.c, MAX_UCB_BUFFER_SIZE is PAGE_SIZE, so the build check
> against MAX_PROBE_EVENT_SIZE now uses PAGE_SIZE_MIN directly. In
> undefsyms_base.c, size and align the static page[] with PAGE_SIZE_MAX;
> the memset() keeps using the run-time PAGE_SIZE.
>
> No functional change for compile-time page sizes.



>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>
> (cherry picked from commit f68b4569af533a62d3da83ffb3141256868d1c70)

Please clean this cherry-pick line.

> ---
>  kernel/trace/trace_uprobe.c   | 2 +-
>  kernel/trace/undefsyms_base.c | 3 ++-
>  2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
> index fb7991543db7..d7ae99294bd0 100644
> --- a/kernel/trace/trace_uprobe.c
> +++ b/kernel/trace/trace_uprobe.c
> @@ -1019,7 +1019,7 @@ static struct uprobe_cpu_buffer *prepare_uprobe_buffer(struct trace_uprobe *tu,
>  	ucb = uprobe_buffer_get();
>  	ucb->dsize = tu->tp.size + dsize;
>  
> -	BUILD_BUG_ON(MAX_UCB_BUFFER_SIZE < MAX_PROBE_EVENT_SIZE);
> +	BUILD_BUG_ON(PAGE_SIZE_MIN < MAX_PROBE_EVENT_SIZE);

OK, but this drops the background why and what this BUILD_BUG_ON() checks.
(e.g. if MAX_UCB_BUFFER_SIZE is changed, this may not be updated.)

We can introduce MAX_UCB_BUFFER_SIZE_MIN right after MAX_UCB_BUFFER_SIZE
definition, and use it.

Thank you,

>  	if (WARN_ON_ONCE(ucb->dsize > MAX_UCB_BUFFER_SIZE)) {
>  		ucb->dsize = MAX_UCB_BUFFER_SIZE;
>  		dsize = MAX_UCB_BUFFER_SIZE - tu->tp.size;
> diff --git a/kernel/trace/undefsyms_base.c b/kernel/trace/undefsyms_base.c
> index 37310baf706b..01b4f1913d61 100644
> --- a/kernel/trace/undefsyms_base.c
> +++ b/kernel/trace/undefsyms_base.c
> @@ -14,13 +14,14 @@
>  
>  void undefsyms_base(void *p, int n);
>  
> -static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
> +static char page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
>  
>  void undefsyms_base(void *p, int n)
>  {
>  	char buffer[256] = { 0 };
>  	u32 u = 0;
>  
> +	/* PAGE_SIZE may be a variable, which the hypervisor provides */
>  	memset((char * volatile)page, 8, PAGE_SIZE);
>  	memset((char * volatile)buffer, 8, sizeof(buffer));
>  	memcpy((void * volatile)p, buffer, sizeof(buffer));
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

