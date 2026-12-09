Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01544606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E8SrbuHk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVuqSmj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bWOF+gqKAw9UEBJma7QsIx0pQihBOSVcWW3nh35Vpwo=; b=E8SrbuHkQMvXj2CMmsBhjVjjT0
	YPUnr23LCDORcdKvZUnZm4qVslWWn1sxVxYzOWWYh/NAGXWPTBWorztIomdyVi5yaTKrV+kjF3JQ2
	N1K9WexH0AJk69Kr7CN/TYE9vIm4SjonRODhmGA+4j1endJsiYujCi21nbxeiV/AGPklL9QaRy6C0
	bhOqX0XweCPsG4g9lk2+UcaZJFhtQADPIrPphfOU7I5d5tRfg/qL88lnPQAEBkANGr5cZ245LZTtC
	vsIFSD9Fi4frprYslcFUn9uufgB9xbx+m/53f1TLVeVFFmacsYD2JzSZjiilzTI36qxItj2U06X4P
	Z6kir1Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKSe-0000000CcJA-2WdC;
	Wed, 09 Dec 2026 16:24:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKSd-0000000CcIa-2Cjn
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:24:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 413EB43452;
	Wed,  9 Dec 2026 16:24:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196EA1F00A15;
	Wed,  9 Dec 2026 16:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833447;
	bh=bWOF+gqKAw9UEBJma7QsIx0pQihBOSVcWW3nh35Vpwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oVVuqSmjZ3qAGQkwYZAcXEWpbuEFXvz+4551/yBQT63iv38Rt4E8mR5+qauhxxwYn
	 UqnZiAg53EAKjDI3nilg1p1x9Q4nehNTAEj7ylsQKBEAg3TbtOn/9BHnmJ9Q1ESYTH
	 JBK92W+d4rhb34xbDc0cuEeo2a1diEMdGSVO0rEyMg3bD5nsrLAFX+Ul/NR8rknHg0
	 yMBetsBWYjJKyn+hAgG5oaC3dbQfpYswlpDgjOhP1H0287qdLJvytuGrgniLOID4/x
	 4zqb+/gDIBzzJtBb8XjisXouRTHv0qTBLAqbcFoNX5Y71+Lv2mTZ25fu68ni17wtit
	 uzqMYLhhEYf9g==
Date: Wed, 9 Dec 2026 16:23:59 +0000
From: Lee Jones <lee@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?iso-8859-1?Q?Rafal_Milecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Linus Walleij <linusw@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org,
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org,
	Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
Message-ID: <20261209162359.GP12361@kernel.org>
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
 <179683320689.90236.9542022765678895560.b4-ty@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179683320689.90236.9542022765678895560.b4-ty@b4>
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

On Wed, 09 Dec 2026, Lee Jones wrote:

> On Sun, 22 Nov 2026 21:32:25 +0100, Linus Walleij wrote:
> > This is another of these big upfront design binding and driver hoards
> > that is the consequence of adding new SoC support.
> > 
> > My stake is to be able to boot and test a full featured Cortex-A7
> > system and the BCM6846 XG6846B is one such system on my desk.
> > 
> > It's been cooking for a while in various prototype forms.
> > 
> > [...]
> 
> Applied, thanks!
> 
> [1/6] dt-bindings: mfd: Describe the BCM6846 PMC complex
>       commit: d26e66e5b7d3fa7bd30e260d412403398d6d4cf0
> [2/6] mfd: bcmbca-pmb: Add a shared BCMBCA PMC3 PMB transport
>       commit: c18d82452f2d36cdc1b2a5e42455f4b3862bc36b
> [3/6] pmdomain: bcm: Add BCMBCA PMB power domains
>       commit: 5c9ef8259a920f6eb202635f35afbf33dc108bd8
> [4/6] reset: Add BCMBCA block resets through the PMB
>       commit: cc44d6ff598735aea99d210b69c592798b27e4bf
> [5/6] clk: bcm: Add BCMBCA PMB clocks
>       commit: df90afa04a10eb8b2a0e89b12c8a158af0e53094
> [6/6] hwmon: Add Broadcom PMB PVTMON monitoring
>       commit: 4efdb1cfdcac615db6f06325aa37a0a8fda4dcb6

Sent for build testing.  When all is clear, I'll send out the PR.

Note to self: ib-mfd-clk-hwmon-pmdomain-reset-7.5

-- 
Lee Jones

