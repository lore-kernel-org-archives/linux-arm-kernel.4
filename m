Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190EA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6byn6Ft;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=RC+xRARt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xifqP7wtB8aXpmO+7Pi8eMe+2ECPBzHBkGsJoa070Rg=; b=P6byn6FtUTTFJHJ09UgtpiYjqp
	xsNklkexzoqbxeXKTrPolFFM2V7oHIvpoR8/Z9/xnAZPY3/p6VbBNdF8xXsAZOX2ak48TITl6912v
	uCcuwBbEPZcush2il1DWk/UlBQwDvYSHxdDclckXDLsGYAWLYXw7Woqqvv7Ye88MaovTbwI1bLgPe
	BuAE/nXZhux6bz0rOZ1jQN5/XC17W4hHlpcpp1slH/7hYFrFjlBpZYWeRjr8oG4NPhu8rsvMIw7qs
	muyOr8J1KGeY5Mhva3OO72uJTsCsjOoKGHkS8S17lo2lajZhZA+qsC+8QtY+l+XjdlMcbPhPOjdSf
	d91Tdsmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds5P-0000000ESi6-48Sk;
	Wed, 16 Dec 2026 16:42:40 +0000
Received: from mout-p-201.mailbox.org ([80.241.56.171])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds5N-0000000ESgQ-0WPk
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:42:39 +0000
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jqKTN0Tb0zMlvp;
	Wed, 16 Dec 2026 17:42:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
	s=MBO0001; t=1797439352;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xifqP7wtB8aXpmO+7Pi8eMe+2ECPBzHBkGsJoa070Rg=;
	b=RC+xRARtfkFSpvkzb3tR93W8H4QojKS9DqASqiwZBQq0ubkAM5OIQWE867i7STRn6KE0H1
	tGWLi3GEF9//T5OZjS5aWqa27YKKtAqYCihsDGg4iVgytR1BRHx5X9cB8vc5g9aoo5m3YE
	ABx/M1PonGzlDL7BQMyc8FNPKSm73BkdWmJwAnOh2ZsNwKY8rFXNNkU0qo4pIa6ePsDLGn
	RACcSpVvyajYpo3f+CVyFaBDl/fFAzErc8pytQEjXj6FNTABwqUnE2Ihnnh6yQ+8DuJZYc
	hVcbvtPkAkGJOEIsJO8fMK0KzS7urSjTBYTP87rEr8JOb5uTOUYbnXyiUzTSjA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of linux@timmermann.space designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=linux@timmermann.space
Date: Wed, 16 Dec 2026 17:42:29 +0100
From: Lukas Timmermann <linux@timmermann.space>
To: Henrik Grimler <henrik@grimler.se>, 
	Lukas Timmermann <foss@timmermann.space>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
	Sylwester Nawrocki <s.nawrocki@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] clk: samsung: exynos5250: Ignore trustzone clocks
Message-ID: <ayK8d8uD1HtIuc6z@archstation>
References: <20261128-exynos5250-clk-tzpc-fix-v1-1-fb0d9ba7b2fa@timmermann.space>
 <20261207070112.GA19324@localhost>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207070112.GA19324@localhost>
X-Rspamd-Queue-Id: 4jqKTN0Tb0zMlvp
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_084237_608212_83932D84 
X-CRM114-Status: GOOD (  12.86  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 08:01:12AM +0100, Henrik Grimler wrote:
> Could you please add information about the crash to the commit
> message? Did the error(s) happen occasionally on suspend, or every
> time?

Will do it on the next iteration. Quite obvious in hindsight, that
these infos are missing from my commit message. Just for information: 
The crash happened every time. The device seemingly goes to sleep
but errors out late in the sleep process. UART would be disabled by
then.

> Have you investigated whether all 10 clocks are necessary to fix your
> errors?

I didn't yet. It would be interesting to find out. But on the other hand,
I would argue that halting any TrustZone clock is an issue in of itself
as my guess would be that TZ doesn't expect to get it's clocks partially
turned off in any case. This only happens because no driver is bound to
these clocks. So it seems like a side effect more than anything else to
me.

