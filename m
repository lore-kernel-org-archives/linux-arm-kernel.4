Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9363A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GB+Q8ucU;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uNZDJe0G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/FCFJG3XtrKygvnB1fP0GsMO6ugd98jwV/08jWVY1Qs=; b=GB+Q8ucUmu06XjkcyJci1k6Ho9
	Hoi8OunrLlqc7KWd0wsBpH9rvkjIollHKd7xkWe2TwMHFFVLpy0abYePYXQpE4A7upJIo7DfoMza0
	Di+b06fQZobVMSSBn5xIrCk+SCMHyMlIRhg3FouYU1RCewiUX6j0OOkl5LsV5ZEBenlnxFwcMy1hD
	U1jbsletmolga088STGTZua/Qq+9pzFkfzlT3On07iC5s4znwBD+JgKtxRDVlvvTIVmMfMsKMMqvL
	NySxtMsWGUDzXCHCpI2yVgA6ElRTA9x4n+e/monDRmrPiB02S9UhQvSo0Dw3fiSU/tFIfZg8PZsMa
	2jyLTg1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJRV-0000000CPjZ-1PQd;
	Wed, 09 Dec 2026 15:18:53 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJRS-0000000CPjA-3rmX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:18:52 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 558E21476;
	Wed,  9 Dec 2026 07:18:45 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D9FA03F632;
	Wed,  9 Dec 2026 07:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796829528; bh=21YdKU++IkWeunfzmvJWJWfVzG8D6Ez37UZgfQGNbTs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uNZDJe0GJN6WUok4I7QPBYtdaxBMkM87zMCY0RZQLZVgGmBeiqs+HwAR2XmKJuy2m
	 EQhXLPCJHq75efwfwZfwwAoV7AoUrv+0ejD2H0TjG0EqAdiEnKUlCiDVu5B5IZQLeK
	 YSUgvo7vTGgwWQ6I5M4XOy5VMKAZPXqBJM1DIDGw=
Date: Wed, 9 Dec 2026 15:18:43 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: James Clark <jjc@jclark.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Matthias Kaehlcke <mka@chromium.org>,
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <axlxU3dL_SMTyOGo@arm.com>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209080241.628879-1-jjc@jclark.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_071851_020828_25E4A8DA 
X-CRM114-Status: GOOD (  20.02  )
X-Spam-Score: -4.4 (----)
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

On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> > same problem with a 7.3 defconfig kernel.
> 
> That is true of defconfig, but not of kernels built without ARCH_QCOM
> and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> regression in 7.4.
> 
> Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> with the basic approach; 2/2 does what Johan suggested, dropping
> generic_subclass so that the driver's probe can defer before the
> device is configured; Sashiko found no issues; I have been running it
> for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> not been reviewed by a USB developer, and USB is not my area of
> expertise.
> 
> Bartosz and Catalin would rather not revert, Arnd has not commented,
> and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> -final. But nothing is queued yet, neither the revert nor the fix.
> Thorsten, could you help get a decision?

Before deciding on the revert, have you tried setting
CONFIG_GPIO_SHARED_PROXY=y (default m)? It should remove the wait for
udev to load it.

-- 
Catalin

