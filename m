Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BBB606A333
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bWhzOYuz;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=mxIlumE+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=61z2PYqfeehJKMxM4agBiaDiAYC/85ENVP+3RUE1YCk=; b=bWhzOYuzADLduQ
	HxSejIOaz1DkN6ojlelugvRAjFQFSxazi2GU/20bN0h3zTxWcXazQhmLexLfT5NkrFzzkani5lITo
	DkeiTjPkImPOzqif6Ck34ukDLqUS1JtcToHOF0B5zNFHY22TfJGDE8KJYs2kyzhF609k+wEX+nQD2
	Ax9K6L5PhcwxTnM7fuMpEbOqpV0AXQQWMCbqtuQlyMG30rHAhxIv1UL1o9hVFOdyv6aq+3+jj6OXa
	fFby72TXffrG8DEn52wBd9UkRzuZ9uHfvb1nuK21EUTAXJxjkPQmNZPSxhHHxjCtYM5HjR5EqlFBL
	wbBz0SmK+oSRZiqWwsFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAIB-0000000FNbZ-2hL0;
	Thu, 03 Dec 2026 17:08:23 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAI9-0000000FNb1-0bm4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:08:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=61z2PYqfeehJKMxM4agBiaDiAYC/85ENVP+3RUE1YCk=; t=1796317701; x=1797527301; 
	b=mxIlumE+dfq2yZ4V7MAiUQOs3VAWel1AH8V7I+rMDtIaeTGn29Yy68XGipUnV2iKh7rs28QuXwV
	r9XHMpQ6awaPNlpDjUpVNYljHC7X0mS6AL/wbvBMMb7reiy6GVPLc2FLI1n1Dznh+3gl/GbfrWeMC
	Hm+AOknObygfvGIQ/ySZJY7D1UiyHXGCvTS+S6Ep4Z5V/NUkq/qRf0ujYnCiah7Aw4ZmxM7tszFQ3
	rkpREMhT7u4I1VBkneSs9DAei2Yt06CXTr2MpNysI/Yanhhf3HT3ZmlygYrp23UX//xcEroHCs4IS
	ZTLaP/o2/F+hUv+iI7ichRvXHILFgCcrkoYA==;
Date: Thu, 3 Dec 2026 18:06:59 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>,
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, Sicelo
 <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via
 ti-sysc
Message-ID: <20261203180659.4f15bff2@kemnade.info>
In-Reply-To: <7hbj73ntym.fsf@baylibre.com>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
	<20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
	<7hbj73ntym.fsf@baylibre.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_090821_190110_A32EFB4C 
X-CRM114-Status: GOOD (  20.82  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 15:28:17 -0800
Kevin Hilman <khilman@baylibre.com> wrote:

> Andreas Kemnade <andreas@kemnade.info> writes:
> 
> > ti,hwmods is deprecated, and the power management there is working a bit
> > different than the one in the ti-sysc way. So if something is changed
> > with pm incfluence, it has to be tested on both. To reduce that maintenance
> > work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> > suspend.  That was caused by a commit enabling i2c access in later phases
> > of suspend until the noirq phase. But that causes some state expectation
> > mismatch between omap_device.c code and the i2c code leading to the
> > following:
> >
> > Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> > [...]
> > PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> > [...]
> > Call trace:
> > omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> > _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> > dpm_run_callback from device_suspend_noirq+0x208/0x594
> > device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> > dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> > suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> > pm_suspend from state_store+0x114/0x130
> >
> > Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>  
> 
> I've queued this for v7.6 (after the driver change is merged), but I've
> dropped the Fixes: tag locally.  If I keep fixes, it might get
> auto-backported to stable, but the driver is not tagged so would not get
> backported.
> 
The driver patch has also a fixes, but with the noirq fix in omap_device.c,
this conversion to ti-sysc is not needed as a fix, so it does not require a fixes
tag anymore, so definitively the right thing to drop the fixes tag.

Regards,
Andreas

