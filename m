Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D2606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pz2oKsKv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWjZB7gy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wb12n7l6qbZYAPzqMatynFEpyM2fq24GfinECZG0FSE=; b=Pz2oKsKvC2CPABFUbk453Q2wSP
	dEf0SPv4Pdd6DSwUct38sbRVsN7pVpx4beljCUfRRo9wl5mZItSwUwrTi5TTPDLbjBezmLcLozpGq
	pOATuKl1eKl3dicboXzZ8yP5gpW9HvV8g1NZxbO5Zmh0D4sITQAmgtH6ONbV3MJtevEKKpkWxI+HK
	WA5QqebEXuqxXJCowFrXUqz6+GsJpuDnNhXidTrz96xo24BbSbthPcHsZXWNTb/ax/+QGpU80TUnj
	i3Q2ZWO19ZbuCYa5svBEK6Q5OiZRfEVsXOL0XQvINocLi0jd2YHybO4Tg/1VdXpxSLGcKy2zmQNAD
	Ya70UsEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbISY-0000000CEAq-2OQe;
	Wed, 09 Dec 2026 14:15:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbISX-0000000CEAX-01JB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:15:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 15A5861CED;
	Wed,  9 Dec 2026 14:15:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id DE8A61F0092B;
	Wed,  9 Dec 2026 14:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825751;
	bh=wb12n7l6qbZYAPzqMatynFEpyM2fq24GfinECZG0FSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iWjZB7gyHi2Ax+F0f7ZHZxKpA7c6mtIWaYfoaryCtsEVuIJ6cUtsrAwT/YtkXS3z/
	 kfKNXRWu4s71JGHVNPEl+xH7hF/CyeVVEffIKBrusTjPP4oBlU3tdAuyOQ/DyPwNda
	 biTe2WIaNWJ3gQr/Zgbt1/xaAZ/l3oVoxfUe8Z4uWXHxhPrKGYJUP8Ojm2AFle9yat
	 0IkDLZ6Thxg7OKrwOW7iVsZM6KHoY2nP9Ci1My/F/XXSvc0MYZZWlgBRuJR/cq7o2V
	 IS36PexMw3bPGCktS+FTRyNiuKkDdFldL2eeVgjQeI+dfOs4NY93K5QpuX6Ji5s0Ev
	 hD7pQGx+P87iA==
Date: Wed, 9 Dec 2026 15:15:48 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Arnd Bergmann <arnd@arndb.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, James Clark <jjc@jclark.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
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

On Wed, Dec 09, 2026 at 10:10:35AM +0100, Thorsten Leemhuis wrote:
> On 12/9/26 09:02, James Clark wrote:
> > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> >> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
> >> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> >> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
> >> same problem with a 7.3 defconfig kernel.
> > 
> > That is true of defconfig, but not of kernels built without ARCH_QCOM
> > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > regression in 7.4.
> > 
> > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > with the basic approach; 2/2 does what Johan suggested, dropping
> > generic_subclass so that the driver's probe can defer before the
> > device is configured; Sashiko found no issues; I have been running it
> > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> > not been reviewed by a USB developer, and USB is not my area of
> > expertise.
> > 
> > Bartosz and Catalin would rather not revert, Arnd has not commented,
> > and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> > -final. But nothing is queued yet, neither the revert nor the fix.
> > Thorsten, could you help get a decision?
> 
> Please go with the revert at the start of the thread. This afaics is the
> safest option at this point of the cycle. And I might be mistaken, but
> I'm pretty sure that it is what Linus would prefer (among other from
> what is quoted in [1]). And he will be unhappy with all of us if we do
> not fix this for -rc7 given that we are way past the target time-frame
> to fix regressions he mentioned on [1].
> 
> [1]
> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed
> 
> Direct links:
> https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
> https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/
> 
> And sure, the real problem is in another subsystem. But the developers
> there didn't get around yet to review and merge the fix -- an applying
> it now is likely more dangerous then this revert (or is there a bigger
> risk?), which just brings us to the established base (which Linus
> usually prefers afaics[2]).
> 
> [2]
> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth
> 
> Ciao, Thorsten
> 
> > [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

If a revert is what happens: can I ask whomever will take care of
getting the actual fix upstream to Cc me on any discussions and
preferably include a patch re-reverting the defconfig change in their
series?

Bart

