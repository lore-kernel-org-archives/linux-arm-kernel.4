Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EF5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZATOnPBT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNEoRvMs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tYa4yxeN9EQw+0Gw0J6yNZ5SLBN/4zu1WX2O0Ox9EsA=; b=ZATOnPBTgElhfCc3admLq37drp
	qo7jm5iez0XMVuXCx8AEiVWBnZv4Oez3PGTaHVBScDZVk+A32bphMQiLKhEoa6Y21il1TaMMtC+RA
	8auBt+zrIRTZ4LztGmfhcTFyltBJUyBvaMddWbvBciLo3OkF9UUel45NCef8zEyrkWVh2yu9BAui9
	99CckiS/R0Ob55reWDwuGuFuY+SHUHXqH59qAXjfUmgA7cVTWjuJLeIs+FMb3aJIduCwxFtb0Vs/b
	tcLw/o2Jecrd0R/izPJd2D0IXqE2A1HjHIedjwog0TfEDz73gyvEca8jvh22n9eBpcvaLEwXqpTgk
	xuKY/sYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbagQ-0000000EPlv-1ZsR;
	Thu, 10 Dec 2026 09:43:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbagP-0000000EPlk-0sNT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:43:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 6B05F6127B;
	Thu, 10 Dec 2026 09:43:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 40EED1F0092B;
	Thu, 10 Dec 2026 09:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895804;
	bh=tYa4yxeN9EQw+0Gw0J6yNZ5SLBN/4zu1WX2O0Ox9EsA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gNEoRvMsetkAx1nYoxZ7zZFM8GIAPB80Iq7bapGm7zjA+2U5kJRUxcdM6oLFaKpex
	 /V+tkUGncnVYFCFr8ZunxheU/4CkZr8j8KHEpwgnbg1cJW5deR/qgnc4B/82SEqWLg
	 zdXbX3TcFJaFEisqp6FntD50+zlWvH7xQXnoGkuN60fjths/b2YIvyn5AhcMOSPtce
	 BNskY6wt1TkemR2WLlg6nJRP+qDh2rWrzyFwtroiccd89Kl2Syi9ilusjIhad86b6T
	 ghYA65hAFIFiisPIO6uwRzKpzX2BiDhBKX+RV6CK7m6oBzH536/QUOXADLLMlRsJFf
	 rHmfv1cYwll1w==
Date: Thu, 10 Dec 2026 10:43:20 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Clark <jjc@jclark.com>
Cc: Thorsten Leemhuis <regressions@leemhuis.info>, 
	Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
	Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>, 
	Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
Message-ID: <ms3rjh6wzagmtxgz65rc7szs4m4t4gczxkuq2ifhgow7s7zbnm@c4abevgyjfhc>
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com>
 <20261209080241.628879-1-jjc@jclark.com>
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
 <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
 <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
 <20261210094139.870791-1-jjc@jclark.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210094139.870791-1-jjc@jclark.com>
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

On Thu, Dec 10, 2026 at 04:41:39PM +0700, James Clark wrote:
> On Thu, Dec 10, 2026 at 10:24:57 +0100, Thorsten Leemhuis wrote:
> > > If a revert is what happens: can I ask whomever will take care of
> > > getting the actual fix upstream to Cc me on any discussions and
> > > preferably include a patch re-reverting the defconfig change in their
> > > series?
> >
> > Sure. Can you maybe quickly mention which "defconfig change" you mean
> > exactly, I looked and was not totally sure which one your meant. Or
> > James: do you known which one Bart meant exactly? Then it would likely
> > be good if you could submit a v2 that with a second patch that reverts
> > said defconfig change for now.
> 
> Hi Thorsten,
> 
> Arnd has already applied the revert to soc arm/fixes (2b7dcba3ac9b).
> 
> I think Bart was wanting me to include a revert of this revert in a v2
> of my onboard_usb_dev patches, but I don't think that works: the
> onboard_usb_dev fix goes through the USB tree and is a candidate for
> stable, whereas the re-revert belongs in the soc tree and should not
> go to stable.
> 
> I'm happy to send the re-revert to the soc tree myself, once the
> onboard_usb_dev fix is in mainline.
>

Yes, I meant to say Kconfig, not defconfig. And yes, please do re-revert
and Cc me once the fix is upstream.

Bart

