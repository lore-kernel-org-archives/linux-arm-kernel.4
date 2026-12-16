Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D00A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fl+YE8Lo;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OlmAG8GL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=; b=Fl+YE8LoJhyL8a07rnHNZj9TFV
	HQ2oN29amC9cxqmW+e4qWP5q5MqDA21cew7T/oImxIC2U/jScB6toWvaXjgUiOwkbEICdzoJ7v8Z9
	Xc35V3ZHiFU7LOTZ9epEBvq3KleppUU0RtzVMHQGalp3kf9ojxJ1ZwKcScmuz63y/88YqjXsW6BNa
	7AK1j2eCnic/EQNsRKij/ojLAw1zxzyMjkm/CYcv8FiM+58YPkzF6bxglUr4XoM/42q+sI4zspuHv
	Opxm6PiGIC7olJJTh9VjB1TwhRka3wVqS62WJTZC2nz+gGb97AsgOIdjDsiauV8ou/xbfuO+C+Jhc
	J//gekWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrsP-0000000EOR2-1JqI;
	Wed, 16 Dec 2026 16:29:13 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrsL-0000000EOPT-1v8x
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:29:12 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so514800f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797438547; x=1798043347; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=OlmAG8GLcT9mro7PgqPESh2WcWYcONB0wulstOW8T/TYCGHb5t3+xmU/Hkwq9oOURX
         Lmsd5Kse8XLRSsbIWoPsLgZnt9vJLWMIQblMJNcikdBlaiqmY9YkSpb2FZG9WeyD3Axz
         isIezUOBzwt9+z6mc1n9SelkuQdsWdcQk9S1I7LSglqQfTUzjnHg/5DJii4KAgdcT8hp
         /IloAyvQYApkWCBfetl2mjInzh2WMV8IZNqAWfIy1+541aNcKMvUCAB2n9XTabyDkcyN
         cyhujfydbhLNVqXkM+PSBhHtb8V+2/r1OIHFTCJ7PkHS2ZrXsqVNxAWpkqh9y+IZL3GN
         zosw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438547; x=1798043347;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PxQmRKP3Lz7M8obp+tzsSTOqI+Hy3A4QaQJqggxnZnE=;
        b=0p/GmL+R7bD42Y6X2izgBSLvFLKa/RVUppzO6wElMtkXH7R0XIMIKefXhtLVkryhqv
         KH/3qqTRwWPV8NvYrvUId7t6ibwuPk+VVUbMTRHFY3Tz/CriD/ExkDtby2MwI8/yZ2au
         pUFjy99VpWwqRjsXG+DW6vQIGYitNe96FQOxvPuHicZMDijrPB3+Pwix7us50tqvQ6z7
         rdzONxxrjbq5KJ10vk7GftmhuGR5wobZpFM9Ol6tPoztB9ZZkZM5Ni5AHzn3DpgELb34
         h6TJxmUBiYaMR1Q4+Ksbs8i9xX8OC4WPK8TT0Rei0G2ecnqxrfpbx7Ugrh3M5FJ8X+RN
         +hHw==
X-Forwarded-Encrypted: i=1; AL+hErGUYjjLGauoDUvsUPEUOOV6gTokKqFC0bRDVd2z2FgJn/9qieFN7SRrr4EW7CVsa0wWPLQW7jw9EtLW/A7Kc8hZ@lists.infradead.org
X-Gm-Message-State: AB4q+uFok/IvwiVJZZs/z85BlyOB63pPKAMcNSg0LzJ+qa6uxpAdDBjP
	1Ahp68dpPqweLBAFf3hLhkNFl554cmi9+PqXEfbfkUd+Lt7O63zkilcYzEVX9bURBtk=
X-Gm-Gg: AZFdTZdmIs9iZUVxAnrtmvm/HWPnZXIktQBpVBdMsMAHh9n/vjGQReM3AILG79SeAw7
	AWJDli9O+C90OOpYxaY/UqMAMqP/IS6Y3OmQ0GRzfDd6wpH5hoD6xwBIQ1KdCXLFK0cMhlaeUpA
	oqi87JjP0LqQd6w3QEiqyX+o159SdTq/csAXGsViMv2vWvFDT8EAQ3MmHh6flRd1/WZHPtF/Zgl
	ZfnJ3PiPP6bStVJzTia1LDRbKdDITN9pRqYMegmz3lgZyRdHQe1AaDRW2IpX4Uq4V7rLzPS9261
	BqgubNzpUG8GyAezxScza5Xvdkswvt+FIR4u7A2xQBUhwVxNVn7GRVKNv6BVP4YjqkhNf7hucA5
	UaVehwMWM/De6MO5D0yXwvd+YLctjqJmLHt4kAtquGJzl8HJiPz+qTKSvtMMfvD5D3mz7SjFMmO
	KHAyGDOOQYv469k3X6p1EgVCJLnCc5l8eVv6ZBnhDytsNtTTgnmWYKXfw+sKbdUyGRYHt9gY4XD
	aqpYNrAwDhX+dWrHMZrjkoQbAsas0rpDBuvExlZnW6zHraONBOPhiA8WdTasvSZZzncL0I1EuyI
	WOXNLRJ4MpIRWWwGfM3DnK9kRJT4RfiNfqdBfV+V4cUmDOdT0g==
X-Received: by 2002:adf:e00f:0:20b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4ea7f94cffbmr4144511f8f.21.1797438546962;
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm7191350f8f.59.2026.12.16.08.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:29:06 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 16 Dec 2026 17:33:12 +0100
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in
 a controller instance
Message-ID: <ayK9SNIlnMsjFjYm@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-21-andrea.porta@suse.com>
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
 <axlGTCowjV_hYpHy@apocalypse>
 <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_082909_530458_B4803C98 
X-CRM114-Status: GOOD (  24.89  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefan,

On 19:02 Fri 11 Dec     , Stefan Wahren wrote:
> Hi Andrea,
> 
> Am 09.12.26 um 13:15 schrieb Andrea della Porta:
> > Hi Stefan,
> > 
> > On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
> > > Hi Andrea,
> > > 
> > > Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> > > > On BCM2711 the last four channels of the DMA block use a different, 40-bit
> > > > programming model, and are going to be described by a separate DT node
> > > > whose reg property only covers those channels. The driver however
> > > > assumes that the register range always starts with channel 0.
> > > > 
> > > > Derive the index of the first channel from the physical address of the
> > > > register range, which is possible since the DMA block is 4 KiB aligned,
> > > > and only consider the channels covered by it. Channel numbers, and thus
> > > > the dma-channel-mask and interrupt-names properties, keep referring to
> > > > the whole DMA block.
> > > > 
> > > > Also describe in the platform data which channels of the block use its
> > > > programming model, and ignore the other ones: some device trees, e.g. the
> > > > downstream BCM2712 one, describe channels with different programming
> > > > models using the same compatible, and driving them with the wrong one
> > > > could corrupt memory.
> > > Is this a real issue with upstream BCM2712 DT including this series?
> > Upstream DT has currently no issue with this, that check has been
> > added to avoid memory corruption in case someone is trying to use
> > the downstream DT with upstream kernel, which could likely happen in
> > practice.
> during my time as BCM2835 maintainer, I didn't spend any effort in
> downstream DT compability. I understand the benefits, but this isn't
> something we want to support/maintain.

Understood. I will drop chan_mask and relative checks, then.

Many thanks,
Andrea

> 
> Best regards
> > 
> > Many thanks,
> > Andrea
> > 
> > > Best regards
> 

