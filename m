Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230B0606A338
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfEB7vQm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmwiwCNf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M+bxKH7e1vs2bMb2CYpKnTXVeCCzWfiVgobmPmhtJ2k=; b=QfEB7vQm20OhZ62wN1y2CHNSOO
	U5GKTa/jT/xaebIwM+bk4aJQd4/hD3xI1TbOr2GNpPeawnhiZE0n/88FeMJ+R+Ij482X3LcWpJQ+y
	mCNpuiJr6jWkxz8r5BoiQrel23JASfeh6YPsRZ8dwCvOsojiLgEx53/gD3FqVGoIIMRyy/k+SuzYU
	oPsVJq09M/ZVT1mjr4ziIpb++bLW0VoSIZqQu5maW3Y06j+mF/x8hlSTLluwRWon/wM76xae0lW4O
	7lCnPHeouCZp6pfdMKwpZx3+VOgwEXpfa5g4k/Z8vgE+PkwB8LUHBb5Vj3s30gWfKQYGAzxNkIwPY
	JAoCx2og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFrT-000000001q6-0x75;
	Thu, 17 Dec 2026 18:05:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFrS-000000001py-0otO
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:05:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B153540E4D;
	Thu, 17 Dec 2026 18:05:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5566B1F000DA;
	Thu, 17 Dec 2026 18:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530749;
	bh=M+bxKH7e1vs2bMb2CYpKnTXVeCCzWfiVgobmPmhtJ2k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FmwiwCNfEfwnSVKbwTZVPZfLd9XwJxX7C+eCcok3GgnjN0PDiL2lCL7L1s4rILSwH
	 BxUfmgX2snAfmVW9VqQSmtJBq5/Ev43aB4b44l5F7fjeyAjZe972yqY9j7h5aXiSKu
	 VKigoPG4Z2KNc3ApqaYp9I8ts36HjGxCFhJeO5vi04KqRWgvqFJRvW0n767wr0M2oY
	 kHRf4N5Z+riPuIFPstewXDpa7/2d+NqUUwoP5lcMFgQpITVw10cUURtNIvS0TMAfLB
	 S//5vvwk89UifHeJ4lwJJWmGkIgzjXZigLLKEQIBROSww94697cp3EXGN+3f4Ae76V
	 KMm3R4KJqtOeg==
Date: Thu, 17 Dec 2026 13:05:47 -0500
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, Yauhen Kharuzhy <jekhor@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-rtc@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] rtc: mxc: fix recursive locking of irq_lock in the alarm
 interrupt
Message-ID: <ayQkezPInu-025wL@laps>
References: <20261217130431.2742015-1-sashal@kernel.org>
 <20261217133209.3GRZ7Rdr@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217133209.3GRZ7Rdr@linutronix.de>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:32:09PM +0100, Sebastian Andrzej Siewior wrote:
>On 2026-12-17 08:04:31 [-0500], Sasha Levin wrote:
>>
>> Found with slockdep.
>
>Just to be clear: this is not a new tool, this is just a typo, right?
>(coming from the typo king).

It is a new tool! :)

slockdep is a static checker version of lockdep that hooks into the kernel
build (make C=2 CHECK=slx-check), uses Clang's AST and control flow graph to do
something similar to what lockdep does.

I'll push the source out probably after new year's when I had a chance to clean
it up a bit, right now I'm just sending out fixes for the initial issues that
it caught and I verified myself.

-- 
Thanks,
Sasha

