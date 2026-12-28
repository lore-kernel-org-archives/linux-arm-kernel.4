Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B339D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uEAOGar8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGXCtxXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PDGjuDZOsW1WMOcE0ez/71bzRIv8WM80jHxt8uDfJ9o=; b=uEAOGar8ItPLKK4b8oQ0ejeUwB
	aKj61RVOKmddWVUAwfxR1cg/Fz+owpEWSDeLzejKZNpjzFClwEpXk6M/WpG0kc26AAJcWqGdvINVZ
	yLCVUVk6eRw0DrEWQS8FgQDKl9X1J4nuLTzT87midOJbkXgrNhFy7w2bCZbK9GH7pCAb+NTV4nvB5
	wxBvzOky0nfYSjymgrAqYDL/VB5hjc4SWPHQHCksiSqj3xojQcC1+RcopYcISo0OssWO0k3h1HCfK
	gFpa5xUKlJVoWO+2w62I3uflSoreP6GX1/Ia29Pl1QwviGA7Outsn0eBboKaHqLJx7/+PAp0jW0L8
	YFduvxcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDTN-00000002Z2r-0NyA;
	Mon, 28 Dec 2026 16:21:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDTL-00000002Z2i-3UQK;
	Mon, 28 Dec 2026 16:21:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED18D6135F;
	Mon, 28 Dec 2026 16:21:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592211F000D9;
	Mon, 28 Dec 2026 16:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798474878;
	bh=PDGjuDZOsW1WMOcE0ez/71bzRIv8WM80jHxt8uDfJ9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KGXCtxXkTOjNIgIlIJtfrz3O+NxC7s2xNyjMkBfQ3i7lO0ds0dfuEsKK6GwwgmWfM
	 iLxTa1YYlXWjdmH6Zy15erL969HcukgN+qycfVxUETBomXq2VO0k+2RY3XV/VHEdef
	 vlcEIdkW06rwv99fZbktkWGNYM23UaqsG2Qmh5odH++RkyqUXo0LmbrRwegh+bV+W6
	 uRrX4dqQXh08n65GREIeCibGVdv3SUpT+7Fj2TpI1IPz4SUNrMw0RzHjln1Sx8Jqcp
	 fO7tprB5SacuM8cuB5wCLwfUL3CdvaNarx0T5V3C1wlPyMOuk62PwC6Xfn/H/nNP7z
	 ytzSemMoL6Kpw==
Date: Mon, 28 Dec 2026 10:21:17 -0600
From: Rob Herring <robh@kernel.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@debian.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
Message-ID: <20261228162117.GA608749-robh@kernel.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 03:25:37PM +0100, Uwe Kleine-König wrote:
> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
> 
> 	...
> 	 88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
> 	 88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: brcm,bcm2712
> 	 88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
> 	 88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string brcm,bcm2712
> 	 88.87
> 	 88.88 The installed operating system (OS) does not indicate support for Raspberry Pi 5
> 	 88.95 Update the OS or set os_check=0 in config.txt to skip this check.
> 
> and then fails to boot. While some people report that os_check=0 makes
> the machine boot, it doesn't for me. Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.
> 
> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible")
> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
> Cc: stable@vger.kernel.org
> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
> ---
> Hello,
> 
> I'm unsure if the binding change should be in a separate change, but as
> then both commits should go in together, it feels right to update both
> binding and dts in lockstep.

I'm fine either way as long as separate goes in together.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Rob

