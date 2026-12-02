Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19277606A323
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2aVhbNIj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JXBCmX2g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Plm7rRpbz92cX/l9ccn3hFcNBlAnAHEEpO9NylTeSMY=; b=2aVhbNIjSppuL8jsTMiSljhKr+
	qNzzUy+GrfRWUQbMafen+oM0LkxvjrJlVVnJraAEaF8Nd1GX2I63KL609p0OxE6npOs+dy7VFTtSs
	Uw9adcUtYVD9UzFcu7Xj6/4ZLZivx2DbhYYDtpRe9RDpqWfakfdVxkCupXgk8yxwVjsZn5IlOR6Jq
	b8rx1lkaJ3e9POpNHnjo6sOmBkqtLKSWwyFwHa3ERmRhTtDqBpspldf/qxIIoi1t4yWzJdccyPkuk
	hlJBL0k+0VVBRmMsg/7X+D1VRETZx/DwwbhASXEmrIhzkJfQBcsf8aYMajfj0g5qYuFyEjLWuLoFK
	aInZl+xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkrW-0000000BfOV-2Mt2;
	Wed, 02 Dec 2026 13:59:10 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkrV-0000000BfOL-0M2Z
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 848C76125B;
	Wed,  2 Dec 2026 13:59:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1565A1F00896;
	Wed,  2 Dec 2026 13:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219948;
	bh=Plm7rRpbz92cX/l9ccn3hFcNBlAnAHEEpO9NylTeSMY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JXBCmX2gFicY7BLC0Dw7TGxk3IRqFIQ+dgj/08931Tq3ZUktsM379p034MYW1I27g
	 +hIUpbVx89+COZSQy6IibfhtUr2xw/y05yjbeTDWwMBnm6lWnsbq8r8aavEqDwkMXj
	 bYQfh7ltWcZEoPFvHoOA8rhDhoU2ZRGFWi9SbxI0izT/woQXuBw0QdKEzI4UgIRJTP
	 kQdhEf51tN+oOkB6mSSXv3u1uwc0JcF9plnisCVHxqy8CiFhNpyc6DmXpokwuq9A0m
	 KMt0xIiaFk8/Gqrs6PhtfR4wM+TTlZRDcTrtGG7eJjCgu2Mb+EcMlyzyBSE3jRwpOK
	 MuoFbAZ8dPWWw==
Date: Wed, 2 Dec 2026 14:59:03 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
References: <20261202103853.3885406-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202103853.3885406-1-jjc@jclark.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:38:53PM +0700, James Clark wrote:
> This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
> 
> Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> This exposes a bug in onboard_usb_dev, which loops in deferred probing
> for about 90 seconds during boot, and systemd goes into emergency mode.
> 
> A fix for onboard_usb_dev has been posted [1] but has not yet been
> reviewed. Revert this commit until the bug is fixed.
> 
> Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
> Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
> Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
> Signed-off-by: James Clark <jjc@jclark.com>
> ---
> I am sending this revert at the request of Thorsten Leemhuis, the Linux
> kernel regression tracker (see the last Link: above).
> 

Honestly, I don't see a good reason to revert it. The commit uncovered an
existing bug (didn't cause a regression due to its own bad logic) and this bug
has a pending fix on the list (how far are we from getting it upstream
anyway?).

We don't typically do this kind of revert-fix-bug-re-apply back and
forth with new functionalities.

Unless there's a good reason to not queue the fix right now, I'd prefer
to wait until it's in the tree.

Of course it's not my decision to make so treat it as my 2 cents.

Bartosz

