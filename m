Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E841606DDB7
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M4ffA7cn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX92JTIa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77YW2hhuQ5AvdIprT6cqIX981BgtT9MVOqa+9OSNVBw=; b=M4ffA7cnCyTYD/mRa1eSiOiuwy
	CkioFDiDCCESuZmlVK+n0vzTER0NO7hT6w5qNfLvkf1SdrvHt21MwSqQoxSNEnNN5x2v/dWBzSU5p
	13OigsHS4r9K8sACuOefvH/Zd/g+J/OazAWmz6s9Yb8FxR32scCCqYY8FZ86uzrhA0SVbAQ2/j1eh
	iqaEcZr73UtGAXubPRvcG22sramNfJjoUfUcRwWdohiri2XMhaGU/e5XE8x/haHRErHGSAUwclgr1
	96hFh7XJACOI5PAYRR2AovWm6jtGBK6Q+65LGouLPSuMXOYTxxjmOiSQLEFnWV36Hk5cDyn655Zst
	nnAnkEEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22D-00000006nks-0vrW;
	Mon, 14 Dec 2026 09:07:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22B-00000006nkK-2Qcs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3B15945255;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 688541F01566;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=77YW2hhuQ5AvdIprT6cqIX981BgtT9MVOqa+9OSNVBw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kX92JTIapskMF9fgIKHeMgPpWLEy83VyNBwZUyDVAPx06kxvg2vXwUAkDZGKSOYl1
	 uHEoPa+JoCI/Q7iz48QWaLq3NMVBZFZaSXON5OzI1fgemZ9c/QViLCOVUKcQ//+ps0
	 h7jLc6kpBRi+x9DytADY1dW0Rl80noYddVIUcuqasi22drj1k6v7k1Q0F2aXgWf4/5
	 CCudDoZxDiIUmVdL0vyIyb5DnREPKvr8/P2Dxs9D7BUw3YAephESkbgwtsQi0BB0JA
	 F1mjcZvJDjRf7ihNIYTJDXe10Zv0mf/hBLl506UYdIyZ0X6FBT9A2ulNmkcFO41ayQ
	 xp2l6RluPRSxw==
Date: Mon, 14 Dec 2026 10:07:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>, 
	Linus Walleij <linusw@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: st: install the irq mux handler after the GPIO
 banks
Message-ID: <20261214-fictional-inquisitive-chowchow-fa6876@quoll>
References: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082919.2497310-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:29:19 +0800, Yuanfu Xie wrote:
> st_pctl_probe_dt() installs st_gpio_irqmux_handler() for the shared
> GPIO interrupt before the loop that maps each bank and initializes its
> lock, and irq_set_chained_handler_and_data() activates the parent
> interrupt before returning.  A bank interrupt left pending by the
> firmware then runs __gpio_irq_handler() with a NULL bank base and a
> zeroed lock, and the fault in hard IRQ context panics the kernel.
> 
> Install the handler after all GPIO banks have been registered.
> 
> Fixes: 727b0f71a56d ("pinctrl: st: Add Interrupt support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d); the patched object builds without new warnings.  The
> patch applies to v7.4-rc6 (292ac9b693fa) and to the master snapshot
> b3b75d4f18c4.  No runtime test was possible: the driver is built-in
> only and needs an STiH407 device tree, which the x86 test kernels do
> not have.  checkpatch --strict is clean.
> 
>  drivers/pinctrl/pinctrl-st.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





