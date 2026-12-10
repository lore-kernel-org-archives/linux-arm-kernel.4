Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CA7606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YthoSkGJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfw9hYhV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=; b=YthoSkGJ97/QYEUAeoi5cobMbC
	VOHDAtNYckYPEpRpyu67ulACHo2X1IWz2osR4S6N8FMyRZ9jpMo0Fl201S1Mobx28S2W9GHxHUOsJ
	TOUiRZ9/iPkX8AJ6xjftIltjN07/VzYBoYvcvbwOsOCiDAytHyZV7xQKCMRxHckHT8hw6S3Afvm3N
	hgIpdFAHnJkCKgy6RVJSSSsiVrFTnDdn2qCTv2JXe2gaBpVBo1aTIAMbSXrlqO2r4zfo6m8nuz0+T
	BByBX+Rz90Hw5mfPr4VPoTOKwHaW4VQVOjXQI8zWzHGd/sX5GReFc5cMcfH0nnK+7Kj7XVd8ahm75
	wK+0pP3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaZP-0000000EOJD-3ots;
	Thu, 10 Dec 2026 09:36:12 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaZO-0000000EOIw-1ZBm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:36:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 26598449DD
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD921F00A14
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895370;
	bh=YSYg6PdgycBPvh1IDZ/kN3lfmMumLP+Ty0dE5GGDx7E=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=gfw9hYhVqoUnUtfu6fT9zvXOQ2uNT+anMxZCfOL9gHWpW1AWfUh29kQNVDbt69uNH
	 1cMhPfGVK7RXyR+z/a97tCSOPm7Ujf3xB2HjI9zUoZeK8NUgAzAfQp5A0uDaNNtSIh
	 cJPQkXGeXAl4rVycIHfQptSv3GvaAQkMXfEaf/ITHNCFRGsTxPFmIhfkVun0u4KHTR
	 /ZevAs4TeqJy+OvNHRzxqVEGs6faQwgigIMQn4PjKWIyDyn/W3g2SuN0d5JVp+FHkX
	 Lntv0dcVb7kSnT9rWz11DZOfhXwcQKYRqkN4si2/jawsUTFkgHQhmjcGCLTt9V4SDB
	 q5i7VMGiePviw==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so5095711fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:36:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE92tUB1e6TtjNFVjnaVlwacZ4lRM4fmg47+g5S3jpWfkerhFo1d1MaBNexTtPwIBbcTtP3VMAu/SYPd+/2WbJz@lists.infradead.org
X-Gm-Message-State: AB4q+uEFmiY5VDQ9mRL62ge8+lpf9gp7oD5q51Qk6AQBkDl7z2zpyatM
	SGF1+X1jMc9YA6HfDB2mXCy43nQtvmqTy64AjOuBlz26VfWYnYEafi7Ix1oCBLvB251ld/SfRaY
	jj+wH6LM4stjUhwWQiYjnB/SXkq4rdtY=
X-Received: by 2002:a05:6512:3184:b0:5c0:160:6dae with SMTP id
 2adb3069b0e04-5c3b4bb20f5mr1475567e87.24.1796895368407; Thu, 10 Dec 2026
 01:36:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202103853.3885406-1-jjc@jclark.com> <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com> <axlxU3dL_SMTyOGo@arm.com>
In-Reply-To: <axlxU3dL_SMTyOGo@arm.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 17:35:54 +0800
X-Gmail-Original-Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
X-Gm-Features: Aa3M54rOyL0fCynz308kR2SYKP-TbxHNsbcRaKrq_GNvUfZNRuRZbgEGDmRBAvU
Message-ID: <CAGb2v67yz2bZE_fL4zDSgig0mDjmz2bqXROiTvw6MCorwK--0Q@mail.gmail.com>
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: James Clark <jjc@jclark.com>, Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, 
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

On Wed, Dec 9, 2026 at 11:18=E2=80=AFPM Catalin Marinas <catalin.marinas@ar=
m.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:02:41PM +0700, James Clark wrote:
> > On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
> > > I agree. Before this commit, HAVE_SHARED_GPIOS was already selected b=
y
> > > ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
> > > likely in most distro kernels). So I'd expect the BeagleY-AI to hit t=
he
> > > same problem with a 7.3 defconfig kernel.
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
> Before deciding on the revert, have you tried setting
> CONFIG_GPIO_SHARED_PROXY=3Dy (default m)? It should remove the wait for
> udev to load it.

I think that would equally work. That is what I did in my local config.

The problem with CONFIG_GPIO_SHARED_PROXY=3Dm is that USB when builtin
scans and enumerates everything, and if say a USB hub has a shared reset
GPIO, then the onboard device driver is going to request that and get
deferred probe. The USB core then fails the whole USB port / parent hub
probe, and retries again (almost instantly). This gives you an USB message
storm and probably never gets to mounting the rootfs to get the shared
proxy driver.

I did send an email asking about this, but no one answered.


ChenYu

