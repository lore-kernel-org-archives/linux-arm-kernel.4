Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A59606A325
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUpfd3cX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYxIsQuN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=; b=SUpfd3cXYKkxFngJenWuKw5xsL
	0LG0PFr5HYc2Jtn0jbMSkLbk2CaiW7q0htuEaA4GRQaGcwY/5fkfJKgG2jASWTE7iUsTMGpx2hMkl
	cZR/6RSRTbD0bhjnSJS+UTgVXImqgauzisIy3XlGJaV/eLfoxcztX0D1dvAdpJVogDJpM7pFghVks
	fRCKsTx+Ylpg9qWSGgBCjk81/O5fn30ZmaWCyx3Qe/41Ji4jFBWO5vvvYUPXlgKjSe1oMK5TvMRl+
	kZ6DPOH6d/41vHo63/om1ByQFI3WmYGSZO8TH1dfwKEy8HV2N6iwgtkrGSP5wYt1q8FUtG92wO63u
	iexncCyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbak9-0000000EQNJ-0z4f;
	Thu, 10 Dec 2026 09:47:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbak7-0000000EQND-3fIS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:47:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 557D744D8E
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327001F00A13
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896035;
	bh=d252zlJeW28k/sFH/uqU8jyTKHrLke77vcAOIToFG4o=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=CYxIsQuNUy+2lJau4SLOsHcHqDPr9m2I0j0UGsKJ1yd8sLnooDjub7fKljnCdCEmW
	 ghGvJTuesL4qJ5vYDhoC+NEGd0f0SQwsN7uZfb6TIXCSJl+N6Df95VbBkoIU9UByB2
	 9+DvJ9pp/TbzJF5kixoquTXzbBqVnKBihNxvoTsJihxGizXQXci7uNTTeo0Fjq0X9s
	 9I0xobg/sAhZMAggrtQEs3Y98kuKREyT1n8BqF8lzlz+QbwtBWPp7nfVJlH1f5QzMm
	 t/MPi13rUNmgAE+4/TDkLXnTYi7fZVNCj2boe6mpLCCVWLGhjF0Z3KB4BOFZC3Gxht
	 5cSseUYixw5Iw==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b00804c30aso7114011fa.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:47:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHiDRtck5I63wUnsTqchpcjvz2atVK6iyBLNGo2Uaa7b6mh2uHxbwouOSNpOLV2pc+Nook6hc+87cv4W1F2K5or@lists.infradead.org
X-Gm-Message-State: AB4q+uF9uHFr4cAo9q2iyiOhODw6e0BZR0FxI5BY6o8zNHP3De1F7uz2
	PAbXFJcRl81cZPnkKNPxZxWmmvtg8w1uqCo4b0WTDWjbB3zA4l8jsYIdkmA2k4SSby1PfbH8QZK
	SqzR1wgF2VHyRS/jic4h7IovzMIMpIag=
X-Received: by 2002:a05:651c:199f:b0:3af:ef88:e442 with SMTP id
 38308e7fff4ca-3b079d68d0bmr4816861fa.1.1796896033659; Thu, 10 Dec 2026
 01:47:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com>
 <axlxU3dL_SMTyOGo@arm.com> <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
 <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
In-Reply-To: <tx6ogborh3xlrz24giltsf3zjadqdwd6welanb73yalymalyol@zsyiixck4dyt>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:46:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
X-Gm-Features: Aa3M54pqURIi_OylA-KGXpAxJ7uVJWvVO52E6ad3-u2I9Mgcy51tiWNncHHlgIk
Message-ID: <CAGb2v64uc-ZSbqTZp_4mnv-y7D3qe+zQDGxCV+yoceDoO5Em9w@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>, 
	Arnd Bergmann <arnd@arndb.de>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Will Deacon <will@kernel.org>, Thorsten Leemhuis <regressions@leemhuis.info>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Kaehlcke <mka@chromium.org>, Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 5:44=E2=80=AFPM Bartosz Golaszewski <brgl@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 05:35:54PM +0800, Chen-Yu Tsai wrote:
> > On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marina=
s@arm.com> wrote:
> > >
> > > On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > > > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > > > I agree. Before this commit, HAVE_SHARED_GPIOS was already select=
ed by
> > > > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (an=
d
> > > > > likely in most distro kernels). So I'd expect the BeagleY-AI to h=
it the
> > > > > same problem with a 7.3 defconfig kernel.
> > > >
> > > > That is true of defconfig, but not of kernels built without ARCH_QC=
OM
> > > > and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> > > > BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> > > > regression in 7.4.
> > > >
> > > > Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> > > > with the basic approach; 2/2 does what Johan suggested, dropping
> > > > generic_subclass so that the driver's probe can defer before the
> > > > device is configured; Sashiko found no issues; I have been running =
it
> > > > for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 =
has
> > > > not been reviewed by a USB developer, and USB is not my area of
> > > > expertise.
> > > >
> > > > Bartosz and Catalin would rather not revert, Arnd has not commented=
,
> > > > and Greg offered, as a fallback, to take the onboard_usb_dev fix fo=
r
> > > > -final. But nothing is queued yet, neither the revert nor the fix.
> > > > Thorsten, could you help get a decision?
> > >
> > > Before deciding on the revert, have you tried setting
> > > CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait f=
or
> > > udev to load it.
> >
> > I think that would equally work. That is what I did in my local config.
> >
> > The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
> > scans and enumerates everything, and if say a USB hub has a shared rese=
t
> > GPIO, then the onboard device driver is going to request that and get
> > deferred probe. The USB core then fails the whole USB port / parent hub
> > probe, and retries again (almost instantly). This gives you an USB mess=
age
> > storm and probably never gets to mounting the rootfs to get the shared
> > proxy driver.
> >
> > I did send an email asking about this, but no one answered.
> >
>
> Would you mind pasting a lore link to that email?

This was in mid-October. Here you go:

https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ=
4-Ew@mail.gmail.com/

I got sucked into some other work and didn't follow up on it.


ChenYu

