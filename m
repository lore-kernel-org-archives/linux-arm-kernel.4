Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916A9606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yAXdKxW4;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NZ5+DLSl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t8MQUGrDjClOZU1nHUIKILCt/shkjbTefmiB9REhvDw=; b=yAXdKxW4qForILDq/isXckrYpy
	LDNmRWYpRuRlcV6c7eCiHniHEAyXx2GrUWEiGJwKbRYInhcd+dWb5PRc2XM3+BU+q+obvELhw3Etj
	eKy+LNswz2dnBTNdJ15u0cUNNM4hsc2RCs32ma106cCuZEDWTz49dMtO+IsVX7stJPBhKl6U7c5v3
	OgMawYpf7gEwzC42Ied1UeTcAItuAajFL3FPkAJPyIaOXRGPxFb/pDEA9YzsdcNDCvb/02VoIkkn7
	5ag9jjejtdYK9irQx6PX2AupA0ZTPmODRWBPt8PnMdH7zLoMJxq2I+zpheTfPtiHSGDlJYa0RSlPb
	cJaGEOpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XT-0000000EVj3-2UMk;
	Thu, 03 Dec 2026 12:03:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XO-0000000EVb8-2ylx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:03:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 12D2A45698;
	Thu,  3 Dec 2026 12:03:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F481F00A02;
	Thu,  3 Dec 2026 12:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796299426;
	bh=t8MQUGrDjClOZU1nHUIKILCt/shkjbTefmiB9REhvDw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NZ5+DLSlPgwbYJ24CMftQFXexi8zHmmo4XzF57YvqN/GNI1jR9Xejk8A/zAPGAvko
	 CG3IAF8AhCIPXqmuZ39B6kdc0fZbaPtyk3kv/LImabt4AQZPNzzJKX4BsvELcHNqDp
	 aQw7QHHOHIWxKI6bY0ly/GROKxZxtDO4wsGBKFjI=
Date: Thu, 3 Dec 2026 12:56:56 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, James Clark <jjc@jclark.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <2026120325-preseason-excess-b507@gregkh>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axFXhmo9SIPVT_F0@arm.com>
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

On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> On Wed, Dec 02, 2026 at 02:59:03PM +0100, Bartosz Golaszewski wrote:
> > On Wed, Dec 02, 2026 at 05:38:53PM +0700, James Clark wrote:
> > > This reverts commit f918e380449880824c415a39214b553aa7f64d5d.
> > > 
> > > Since that commit, the BeagleY-AI no longer boots. The reset GPIO of its
> > > on-board USB hub is shared, so it is now handled by gpio-shared-proxy.
> > > This exposes a bug in onboard_usb_dev, which loops in deferred probing
> > > for about 90 seconds during boot, and systemd goes into emergency mode.
> > > 
> > > A fix for onboard_usb_dev has been posted [1] but has not yet been
> > > reviewed. Revert this commit until the bug is fixed.
> > > 
> > > Closes: https://lore.kernel.org/all/20261030114705.3159093-1-jjc@jclark.com/
> > > Link: https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/ [1]
> > > Link: https://lore.kernel.org/all/1f23ba10-a4d1-4d59-b869-1d29975cb852@leemhuis.info/
> > > Signed-off-by: James Clark <jjc@jclark.com>
> > > ---
> > > I am sending this revert at the request of Thorsten Leemhuis, the Linux
> > > kernel regression tracker (see the last Link: above).
> > 
> > Honestly, I don't see a good reason to revert it. The commit uncovered an
> > existing bug (didn't cause a regression due to its own bad logic) and this bug
> > has a pending fix on the list (how far are we from getting it upstream
> > anyway?).
> 
> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> same problem with a 7.3 defconfig kernel. I'd rather get the
> onboard_usb_dev fix merged.
> 
> However, it's Arnd's call since the patch went in via the soc tree.

Worse case, I can take the usb patch now, and get it merged into -final,
if this is going to be a pain for any other platforms.  Just let me
know.

thanks,

greg k-h

