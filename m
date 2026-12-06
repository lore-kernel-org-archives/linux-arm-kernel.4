Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C306606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 22:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2oMuN1i;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLV/xvKN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R+Arm+YD8E38aqd6iOnNpbZC1Vmt1pw+zoDyfpsulkU=; b=t2oMuN1iE+28UQ
	rJO6o/Hw3H9EfqVnPN4YaKFCh7wg3PO833hB2+A/35uMNk6x/SKP3Z0nOo7/oCO4kHJcVD14Ot2e8
	Odu6Fd4bJzHq5xpyuxKzjAb19LpZQ+TSON6M0fsKWq1dRtGbyemzNIiX6dNS/107kqqxJop1Ft6Bw
	P6hRSUwh2v2KwfjH4x2sHl7YGTQ7wWOm2Ygy30EZP6qZ+P9s34t5s8g0TXsR3YoHAe6swxfXuBh/R
	8HvJ/c8Jrq1lKoXl/jcw1M9xYYTyEdQkFYxA3cfPPdLf9L0XksvnevubtQ153zuYfZAA+MTiRvrHg
	sAzTcyxr3khKsSCgokCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKxB-00000004B7J-0wiN;
	Sun, 06 Dec 2026 22:43:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaKx9-00000004B7A-2Zn6;
	Sun, 06 Dec 2026 22:43:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BFFE4342F;
	Sun,  6 Dec 2026 22:43:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B0B1F0092B;
	Sun,  6 Dec 2026 22:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597010;
	bh=R+Arm+YD8E38aqd6iOnNpbZC1Vmt1pw+zoDyfpsulkU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GLV/xvKN+NejAhCprRhUKGM0fBABmmW5QqFC+LFHERdxfrL1xClG2UxZ3EPjxpLPW
	 IyHDBxCAPSQVP8jIf3qkP9Y5QtJGfF02Bd83uQcGRBu+jmIbVpBJojMhLiHL+fL8kE
	 N8uDopTtw7opRJ7tcgTeXADoJKZBYM72jEP2S7/n9jFe5G5K0H4dvKXICxCaEdFSip
	 cxh+CsablGdwfjoYcnoE9zLusrNAaslYzYbMbOUGxdslEUTb3m4MEhQfEkHf/rakjU
	 biQoUDtHa/GJy5/7f54wXk9S6Qi/Q1Ehf0S3fMO80lcAJ3rA/b/JW/EYQcuXP1nqA6
	 l10OpIynNKL4w==
Date: Sun, 6 Dec 2026 22:43:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: akshatrawat095@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno Sa
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Heiko Stuebner
 <heiko@sntech.de>, linux-iio@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: rockchip_saradc: disable vref on resume
 failure
Message-ID: <20261206224323.2efe3caa@jic23-hlaptop>
In-Reply-To: <20261204202812.1049983-1-kapoorarnav43@gmail.com>
References: <20261204111238.425-1-akshatrawat095@gmail.com>
	<20261204202812.1049983-1-kapoorarnav43@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 01:58:07 +0530
Arnav Kapoor <kapoorarnav43@gmail.com> wrote:

> On Fri, Dec 04, 2026 at 11:12:37AM +0000, Akshat Rawat wrote:
> > In rockchip_saradc_resume(), info->vref is enabled before preparing and
> > enabling info->pclk and info->clk. If enabling either clock fails, the
> > error paths return without disabling info->vref, leaving its enable
> > count unbalanced.  
> 
> I'm not sure the count is unbalanced today. probe() doesn't release
> vref or the clocks in a remove() callback; it hands them to devm:
> vref to devm_add_action_or_reset(rockchip_saradc_regulator_disable)
> and the clocks to devm_clk_get_enabled(). So with the current code,
> after a failed resume:
> 
>   probe:          vref enabled (1)
>   suspend:        vref disabled (0)
>   resume:         vref enabled (1), pclk fails, return
>   unbind (devm):  regulator_disable() -> 0, balanced
> 
> With this patch the error path drops vref to 0, and the devm action
> then disables it a second time on unbind, which the regulator core
> warns about as an unbalanced disable. pclk already behaves like this
> since 560c6b914c6e ("iio: adc: rockchip_saradc: fix missing
> clk_disable_unprepare() on error in rockchip_saradc_resume"), which
> predates the devm_clk_get_enabled() conversion. A following suspend
> would likewise disable all three again.
> 
> So whether resume should unwind at all here seems to be a question of
> what state the driver assumes after a failed resume. Jonathan, do you
> have a preference? If unwinding is wanted, I think the commit message
> should say that it trades the leftover enable for a double disable at
> unbind (or the devm teardown would need to know resume failed).

We should balance in resume. Once that fails suspend is not called on
a later suspend path, but resume I believe can be called again.
Thus we'd get an extra resume.

If we happen to get a failure in the resume just before a remove, then
indeed we'll get an underflow.  I'm not that bothered about pretty
handling for that failure path.  IIRC it's not fatal, we just get
some error prints from the regulator framework.

Things get messier for runtime pm, but here it's suspend and resume
only.

Jonathan







