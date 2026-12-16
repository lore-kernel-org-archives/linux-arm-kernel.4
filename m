Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11911606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N1T7hahv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VufgHcPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e2LbsshVUBJXwh2ElKKYlwmZgvPpORCijGeyU+BjIqI=; b=N1T7hahvB0V9GOCH6qXjhYvFKU
	4yq49bK2JdOLPgPs5kCnvIMW4C+wHcKUl1DD06DGsMgqQjSQu32kdVDYPlYl7VUmrWuRLXqnJbWZ5
	9ddomNzCge/J3mat3i85L31NCccZ0JHmkti3FiEJtodE7pn+FUNoCoLnFdFKKUNLHjPw2p3+ab9C4
	Puz4eHmtgRY/iD2DCQ34C7ofQ80ce8t+/WUoFn1lx9wzekE1dqR6dFW4W7Omm/f/gYVIVo59ydzCm
	24vkbVb7vvRM/l+39VsYnVEjtyiK3M380h+QvYK807ohjRf3ohEk+Z9L6OjMMVOF1Z135TEmxN56u
	YwJ1cH+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmrt-0000000DVWD-0Yjl;
	Wed, 16 Dec 2026 11:08:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmrr-0000000DVVv-2F4u
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:08:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id E64F4401DB;
	Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 52C851F00936;
	Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419298;
	bh=e2LbsshVUBJXwh2ElKKYlwmZgvPpORCijGeyU+BjIqI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VufgHcPNBSykWO47piqSDpAeQbtk+XNURBbBH3HsfdhTrxaT8ghWO9KvMO36GB/Ze
	 ch3oOm9LTOaXxyUQve0xodUEikROhzu0YLxtSCb2h2LYPzNTPMazQ3JLdXOkzEnbO9
	 dPiarnpQSTrAvVbMkj7CI0R/E74n3SD9xHQ4i0KKkeQ7t9NSALMoUI7NHhGtNNXQoZ
	 G+c0+qL2GO/U7ma479zF25dycn37s+vDv/g3QLpJdSPnLDqyrx6tNXOTt285DZKpoE
	 hcxKbqy4Reklsb+j5PFygcbvl8FDNYAmeaQWuL8Jf0p+Q4MpEaG//4eyRqqQVfn+D5
	 G7B11SKM+v30w==
Date: Wed, 16 Dec 2026 12:08:16 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, 
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masahiro Yamada <yamada.masahiro@socionext.com>, 
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] gpio: uniphier: Use raw spinlock for register updates
Message-ID: <zkiiw3lq4533rl37ozmi2ib6zuboeabpunqh26kpbysmhtzrvs@ndqtzonbvmvd>
References: <CAD++jLnGKRRcsR7JRXGT6A0G=BRc9-GTenYv_9AGM345z+3=fw@mail.gmail.com>
 <20261216064457.101474-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216064457.101474-1-shanshanzhang711@gmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:44:57PM +0800, ShanShanZhang wrote:
> The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
> .irq_set_type(). These callbacks run with the IRQ descriptor raw spin
> lock held. uniphier_gpio_reg_update() then takes priv->lock with
> spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
> an invalid wait context.
> 
> Protect register updates with a raw spinlock. The lock only protects
> short MMIO read-modify-write operations, so it is safe in atomic
> context. Use the scoped guard helper to keep the lock and unlock paired.
> 
> This was found by static analysis; no runtime trace is available.
> 
> Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---

New iterations of series should be separate threads, not replies.

Bartosz

