Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3163606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fQ5ja/4N;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bvyRz7q3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QYnf0UUofW/whqFks5/aE7igHFwKrahCRQxMMhWXSqE=; b=fQ5ja/4N3i3PCFMicbcOebgfXc
	P+MxrhZQl7IwmGidtXs+Q7nf5KFQPnBH+4+Ej55XcIiCW9v0/TghASxtryLCQQG1FIUdNzOrsB1tZ
	Z8sGKztediyM3n721T025iRypi2yd+LGw2hdY6ItFpRKK6YVLMrrWybHjGlqASU1gRMCiJXv/zTw+
	ADdJKz2ulCoAfO9oCVg/g0FLWtVIMBema5RREvaKduDqYo8vo2crN8fbu9y9ipaQSL9Z5dJEeycmf
	iPiaweVAcny2IYaaKJAK11flezlKwYfLN577vxcGFYk9HdimhnasqPALAgJJs1bZ6NKez3czpTWlq
	nCEJNe3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbahU-0000000EPvZ-2cwM;
	Thu, 10 Dec 2026 09:44:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbahT-0000000EPvR-06XJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:44:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id 94D1C4167D;
	Thu, 10 Dec 2026 09:44:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 97C361F0092B;
	Thu, 10 Dec 2026 09:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895870;
	bh=QYnf0UUofW/whqFks5/aE7igHFwKrahCRQxMMhWXSqE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bvyRz7q30lKHxiCKMelL2z5s7SDH3p01GWCMbqyghjn7k7lV9ArtqXZsU/y3MMsvp
	 otqyPsR86UxfIDklCnPDFUou3M10hta8xRzWM1/hw7wGgnPVStIUPjH+KtQDmrMsT+
	 MZdSZOBAPVAU6VqExnfK6HYvARtsR62bRSgg8DkB0a0L/ZaMwvUEOefbUQEaoCHM+R
	 M6/8z3nlG0WI2ClKA3vAEWo7+Zhcu5UT662/IL9ZIO4mDz1QDjIgGQDTjpSUQAzavj
	 XbiAicIeD1bL6fGU0boH1Gql8F48q5nBzay88LyCaLHnQFqXYPgqS7CiX+Z9+QydsY
	 GD7jrlyvNilLg==
Date: Thu, 10 Dec 2026 10:44:26 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	James Clark <jjc@jclark.com>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <axlxU3dL_SMTyOGo@arm.com>
 <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:35:54PM +0800, Chen-Yu Tsai wrote:
> On Wed, Dec 9, 2026 at 11:18 PM Catalin Marinas <catalin.marinas@arm.com> wrote:
> >
> > On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> > > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > > > likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> > > > same problem with a 7.3 defconfig kernel.
> > >
> > > That is true of defconfig, but not of kernels built without ARCH_QCOM
> > > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > > regression in 7.4.
> > >
> > > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > > with the basic approach; 2/2 does what Johan suggested, dropping
> > > generic_subclass so that the driver's probe can defer before the
> > > device is configured; Sashiko found no issues; I have been running it
> > > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> > > not been reviewed by a USB developer, and USB is not my area of
> > > expertise.
> > >
> > > Bartosz and Catalin would rather not revert, Arnd has not commented,
> > > and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> > > -final. But nothing is queued yet, neither the revert nor the fix.
> > > Thorsten, could you help get a decision?
> >
> > Before deciding on the revert, have you tried setting
> > CONFIG_GPIO_SHARED_PROXY=y (default m)? It should remove the wait for
> > udev to load it.
> 
> I think that would equally work. That is what I did in my local config.
> 
> The problem with CONFIG_GPIO_SHARED_PROXY=m is that USB when builtin
> scans and enumerates everything, and if say a USB hub has a shared reset
> GPIO, then the onboard device driver is going to request that and get
> deferred probe. The USB core then fails the whole USB port / parent hub
> probe, and retries again (almost instantly). This gives you an USB message
> storm and probably never gets to mounting the rootfs to get the shared
> proxy driver.
> 
> I did send an email asking about this, but no one answered.
>

Would you mind pasting a lore link to that email?

Thanks,
Bartosz

