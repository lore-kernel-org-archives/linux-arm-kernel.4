Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE63606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ukSSxYVZ;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=slHOqiKE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=; b=ukSSxYVZUBMVaRCYyL3ATbKa95
	x9p9wGRRD6MQ08IMwRFp/6rfAk/poaJ1Xnz3k5fUuiJQjSGRZpsMqAOl1oyDnnoPNcwFxJu6LpjjK
	HqI0Sxp+E17UsDs0BTXUUcIRlfdael8D5xGHpgQPw6DG9PWd3Rj6QNE512bltzFNTm+4vl4kpgGG1
	5mnmv+ah7t+bD1quQGudgjaIbHsx6j1n58zIwj1gBZ94mxUpQgZqm2g7OWuRzZk7Kx83OAo68Zhv9
	XslVeNojf9S1o+2/LKeW7cfIj1iJfNgfe4LOlCdeTk31G562vrnpuKSQYJyLkolK99tWWKGUwftMn
	26SNQzAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKh9-0000000Ceu9-14te;
	Wed, 09 Dec 2026 16:39:07 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKh0-0000000CeqF-3hgr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 16:39:01 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1032624f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834337; x=1797439137; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=slHOqiKETDbxMphnLHPenB4Is/izO69aWQNtN7w5Mquyhpb1Q++6IktT85PRKaV8B/
         pnpkXnvbl3JVSwkmXChErYwFBNfOc9mAGVktlfwa4hC7HOlOh3WG758ZQPerCMgAF6sI
         bD8rfb+OaSQKoSeR/K37YST+gmsNBcR/lBr2w1B3JSuDxVM8OQ/m4h7eAexnrSAFLCef
         BRXG8qAImK+82Nady9nN0scPkJxa53Dfm1CLAHtpGel2Xeyl/VRRrrKI1/ePax04/hVa
         eF+hKYSUe1MdVyimVQVCyeI8VCPyNivrrfRvGpc+GI2ewmrlV3LccmDr8C8w1mtpL/dI
         GZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834337; x=1797439137;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8bkR9SWuUyNVWWruHwLf0Rl1ncyS79qtFsk5MqR6xm4=;
        b=B2Ii9qxyu4rFRKzcxa/1+z9nnCf5Id+okS6++h7Pm5oVKm58P4JQpxvAYiNGhIrMz5
         cA8U3PxzhLGgUTC5cBDUUbOWs284BAhJBd7towETKX+iOV/F+oB92rRSICEPPxiwmmKS
         fGdGCvaHH+rYRHa/eR757G5/fsHSWiN+zCh7ZFMnIUTbhFVSKbgEcQX7g8vGpjsJC/Rn
         BHD4AeFP+TrSJhBVYCREt/MDPu3gNb/WNSLEWSXtFSWtQNVQ8iT2NexchzZN88lOa9/6
         hZJ+ZBcLXe7DSIETUKwzEEM6oyyDG72wDSqKdJlLLHZpHFEari/0nlQHtlm+o1ATLAdZ
         J4OA==
X-Forwarded-Encrypted: i=1; AL+hErHWR5VA598V2TFn8bR59t/CmDQvyIlJJmKhF5QoW3UDioHILcexzV0bqSt1tgrZuY7fTn1x2i3phiZAYJL0dNvz@lists.infradead.org
X-Gm-Message-State: AB4q+uGCZzSGSFD+n4XpoHnidmR1Ky2OqsePwGeDmXCVGMly1GsWmFSS
	yXK9G35pXveLaZPhQ5VagcEqF0WiefaanPAsLCVWCMvDxV2eZ8o+K8oxNSqDqrWMpjE=
X-Gm-Gg: AZFdTZfYExOJZYK9o5Ys89/qVEYF6KXWcSimqpoRW3f/G9hbVevEG0jr4sbz/+hhGtR
	XphrW5waZXn1K5hnp92KjUJUjShJTh/chasi2lQwOHk/G2ksOCW0WjIJKcgDpUW4Czo1pHRvPZx
	BrkIQZXr8yKCm4WnIp1YCaeRYJozx+i5O42uUQhlO6u3IS7v9ffPxq+jNFujwjkKMUHpNhbZciW
	3dYYtKY3+euZy46fWaBWfqkoV94Z01H6Kxd5goQjV7lP4Uhzvh4+M1Iyzo9jPM8v4nzINUNsQ0s
	7U5Mya0UboE/izxIr/REs59QnaJY6M//NqyUlhQy3k37YC0HANufip9NsOxeYC09DKZyWl8dMvj
	l5HmlbGCv6y3J73RWqZCrC7yMb9q3yodbIxyDqbPJI9zKGuWaPk/IDmwnSbIlN4Y4wIsdJD0Blc
	rCbgYIuBDsiHU/hg0tLUBU7wsxwVY/jRX0wnHw5GAAc/gxIMf67Z9NRCmYpKFnBXJJ6Oi1CfF6n
	EMD5mAIcHnGhlKQ8o8mxgXwceBri/Oujv9rHTpOSNBlemll7/tSCSNdfIdOOJ8LBimbQLIfLnrA
	VVuKUo+CRve8lySE1mMTuB2oQbFr4Cl+c4qqCQ1A9I+FaIArEvDzvUPy0KdhgPDZdW8xDlbYaY9
	8phheysjrhQjf3YeBlqXOOIeuqeho4FaEvb9Rc3TEXzUPujYHQj6EdDZzXTk7pr2qBNmLH8q/SX
	Qk2P5u2KbFRgfP
X-Received: by 2002:a05:6000:2789:b0:48b:4a2:8175 with SMTP id ffacd0b85a97d-4e04c5dfb62mr4223958f8f.43.1796834336880;
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e05c5fdeabsm6434270f8f.0.2026.12.09.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:56 -0800 (PST)
Date: Wed, 9 Dec 2026 16:38:54 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>,
	Jakub Raczynski <j.raczynski@samsung.com>, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Alex Elder <elder@kernel.org>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	mohd.anwar@oss.qualcomm.com
Subject: Re: [PATCH net-next 0/8] net: stmmac: Add support for the dcbnl
 interface
Message-ID: <axmEHndFqdMIrDTk@aspen.lan>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
 <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1eab8ca2-d010-4312-bcf3-b5b674e669bf@bootlin.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_083900_260792_873AC05C 
X-CRM114-Status: GOOD (  36.43  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:20:48PM +0100, Maxime Chevallier wrote:
> Hi Daniel,
>
> + Sagar and Jakub R.
>
> On 12/9/26 13:18, Daniel Thompson wrote:
> > This series provides support for the dcbnl interface. It is motivated
> > by PFC. However since the PFC interfaces are not standalone a lot of
> > additional infrastructure had to be added.
> >
> > As a result this patchset is larger than I'd like but I've arrange
> > it to introduce things gradually. In fact I think it could be partially
> > applied anywhere in the patchset and still offer some improvements
> > (especially patch #1 which is bug fix for something queued for the next
> > kernel).
> >
> > The first three patches are foundational fixes, although admitedly
> > these fixes also make it easier to add dcbnl support on top. For
> > these patches I hope the individual commit messages are sufficient
> > to justify each change even if it was not laying foundations for
> > the dcbnl code.
>
> Thanks for this work :)
>
> It seems some of it conflicts a bit with Sagar's ongoing work on
> multi-queue support :
>
> https://lore.kernel.org/r/20261124000415.4067701-1-sagar.cheluvegowda@oss.qualcomm.com
>
> Mainly it seems your series has assumptions on the 1:1 mapping between
> the queues and TCs, but it also will likely conflict a lot.
>
> Sagar, do you plan to send a new iteration soon so that Daniel can base
> his work on ? Or maybe Daniel you can pick these up ?

Thanks for the heads up. I'll take a look at this work and see if I can
see how best to align with it.

Is that Sagar's patchset likely to move this kernel cycle or the next?


> The rest looks quite good :)

Thanks.

Given this is a fairly involved patchset that I shared late this
kernel cycle then I'm "winning" if noone hates patch 4 and sashiko
doesn't tear the series to shreds! Anything else is a bonus...

Regarding "not hating patch 4", I went through quite a lot of different
and involved ways to handle layering up the settings before settling
on the current dcbnl_settings+better-helper-functions approach I am using
now.

In general I've worked on the basis that having helper functions
that read the cached state from priv and impose that state on the
hardware is a useful refactoring and will hopefully offset the added
complexity of handling another source of settings!


> > The final five patches fill out the dcbnl interface:
> >
> > 4. Is a minimal implementation of dcbnl::ieee_set/get_ets that limits
> >    support to strictly prioritized traffic only. Whilst not especially
> >    useful on its own is a minimal way to show how dcbnl ops interact
> >    with the rest of the system. On that basis #7 is the most important
> >    patch to understand how I have integrated dcbnl ops.

TL;DR - if you choose to look at any of my patches in detail, make it
patch 4. That's where the design is!

Naturally this makes the #7 typo above more annoying than usual (patch #7
became patch #4 when I synced my work with net-next and I forgot to
update this bit).


Daniel.

