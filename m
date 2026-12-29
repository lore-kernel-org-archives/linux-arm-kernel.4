Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24068606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 00:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KES6bxNB;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dudJ7btt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9srTApaii9fxdS7JZq+/UFGRTmFbhlLFqIR+QTZojfM=; b=KES6bxNBPPUpwem+YFQqT2Vdnd
	HGbr0dcUa9z7i3Ryx4tjxhx92E/Oij0pBjSpfmFl4+Jgri49EbSV+r0rXspcxU0klbAGTa8P0KQRD
	Td5xpyBC610Mpxwpo5GZZtsSTDGaPLMd4pW029lzfQd6Y9O1QExTIgSua95Z0tQpB5TynI6tl0H2J
	wYA88DMMMnvHtsLu3fToz7iD0Ti373BCKyoh6tzOiCs2ghb7NihQQZQN97P9gtdG0INTcjQh6zKjk
	im4G4dgsF040ZBtldH3d31Qdpmr7LwmPnDwuLPhtcopGJQzMTxYCMBoz5/uLshYV0RgAzneuwTVNQ
	2CnCDprg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLB7-00000003CjE-2arL;
	Tue, 29 Dec 2026 00:35:01 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiLB4-00000003CiM-3xP3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 00:35:00 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2D30DC12D6B;
	Tue, 29 Dec 2026 00:34:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A320E608A6;
	Tue, 29 Dec 2026 00:34:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BDEB011550051;
	Tue, 29 Dec 2026 01:34:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798504493; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=9srTApaii9fxdS7JZq+/UFGRTmFbhlLFqIR+QTZojfM=;
	b=dudJ7btteKcZDxSZsL8iiHhYW41Up0erQyQUSjZFpqoEdkm3yNaC0Y8uuSf7pXPnnznhsq
	SZcn/yHztOHn/y8X3SESnMvvYu6iKrE3JMttYcePpQ5hryLE/0fwPyV9z3uLh2EXQc8QE6
	ZjdI1dr7e8GxkO5uTFdc6h+xg3bULDyHZdhxor9D+dI4JgWUXpKGdgUKLSE3TpEAe0jRaF
	Vbm91jRrSvmQaNlEx/4yAIZo4FA3vPwbXsPyYPN79nm0EAxgYAUO/TKMPhapyF8h05506/
	cdAbNKpoIdKFUOpkMmtwqtwUby+Hic/satTZxXApCdashzgi0qLWKKlhrJVTtA==
Date: Tue, 29 Dec 2026 01:34:50 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Cong Nguyen <congnt264@gmail.com>
Cc: Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org, linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: ma35d1: fix permanent clock reference/enable-count
 leak in probe
Message-ID: <179850444188.2685085.8444413253925143468.b4-ty@b4>
References: <20260914131850.2331670-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260914131850.2331670-1-congnt264@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_163459_148524_75AAA126 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Sep 2026 20:18:50 +0700, Cong Nguyen wrote:
> ma35d1_rtc_probe() gets the RTC clock via of_clk_get() and enables it
> via clk_prepare_enable(), but the struct clk * is a local variable --
> never stored anywhere, and the driver has no .remove. So on every
> probe, success or failure, there's no way to ever call
> clk_disable_unprepare()/clk_put() on it -- a permanent leak, and since
> CONFIG_RTC_DRV_MA35D1 is tristate, each module load/unload leaks
> another one.
> 
> [...]

Applied, thanks!

[1/1] rtc: ma35d1: fix permanent clock reference/enable-count leak in probe
      https://git.kernel.org/abelloni/c/76604790c6f9

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

