Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BD4606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFajmyuu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogi5ymbB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4533l4gF+huwkNewMYT6RTDRK3nF0AZBfmkiONtU6Fo=; b=PFajmyuuQZxuSNZCSJsJ3DA+VM
	vgxrKBsTuP28UnuJJU/w6Cpoi6l0hXkhjwGGW2g5RmlOwSCcuROCBQZm4eOZSEq/TC8520YdzcyQR
	DgbCJ8mgMV0pl95xpNYIQRZjnBk81gMr/InJ+nV5m3HXMoULULgCsYhnG/cuHbGS0P9SwGetWx1Dw
	oJfnvaplEEtzLTKOCKrr9FcimfAhCLCZIYk8GXmI6SYBlCZl2H/UIrMkk9u+gIZ4phGYm6gT3/f8c
	CC+Eb4bWxCBobvUwKl1YEbVbTk9jAb12H30yBhFrULgAqJcqOAsVcTfqDF3wbeDFTBxwDhLXmkwTA
	hp4l09mQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclzh-00000005GUP-2z72;
	Sun, 13 Dec 2026 16:00:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xclzd-00000005GPw-3xkK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:00:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0E4C6612BA;
	Sun, 13 Dec 2026 16:00:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289471F00936;
	Sun, 13 Dec 2026 16:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177608;
	bh=4533l4gF+huwkNewMYT6RTDRK3nF0AZBfmkiONtU6Fo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ogi5ymbBJLMXf8uX4hhYDcnvGqcMdxJ6zUBr0CPuWp+gQxtPzTGtSau71o05WPpyZ
	 m3C0PVAb1PeWa5VgRWIieh8V8Ev3pmXLIbkAh/ToMBIqVk2Q7oP5uF0gzwoS3Aqwai
	 AD8vd9pCZMHMqB/BE7SxveMJXk0ZCaAd7fP9N9I1nw5PG+kbHqlbqwlB9e63AsUsu7
	 EjqeQviY7kpk4QK8BBuC4XAgMHKovgAChRHww/weWM2oCl6+esslu85Id4v5dHBYbr
	 QUoE3r3wtodCf64CmMpz6ay/vvxWC84F5ygwXubBsScqFNPehYsMBbfcZLmQQsqSaH
	 2vamgFxAW9/6A==
Date: Sun, 13 Dec 2026 16:00:03 +0000
From: Will Deacon <will@kernel.org>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64/vdso: Drop the special compat vgettimeofday.o
 handling
Message-ID: <ax7BA-HHsVfW_lWJ@willie-the-truck>
References: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:40:42AM +0100, Thomas Weiﬂschuh wrote:
> With the removal of VDSO_CFLAGS_gettimeofday_o, the special build
> command has become become unnecessary.
> 
> Build the compat vgettimeofday.o object with the generic rules.
> 
> Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> ---
> Intended for the tip/timers/vdso tree.
> Follow-up to https://lore.kernel.org/lkml/20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de/
> ---
>  arch/arm64/kernel/vdso32/Makefile | 12 +++---------
>  1 file changed, 3 insertions(+), 9 deletions(-)

Acked-by: Will Deacon <will@kernel.org>

Will

