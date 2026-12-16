Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA268606A326
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S8LoY9PB;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZVrDvcP3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xwAJiZQY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=; b=S8LoY9PByvJzXu3qQWAk76Ix7/
	RSjrU9I6E7ttV7GVIdFJ4QQSnB0vtTCysIN4m9g3AR/JGe4oBojlq6I72k1xBeRaT/BTPMpaa5yDX
	pebcoJ/ALY0TfkXOQ3mt2d0Y+arNf2FZxcSnbcCUpeYJJzmWBmdKoKQ8FFfvZvXR1GdA2ru++MUU1
	CVQEPgayah9ERZQsgtaEgi/s6Jk7E2cVJ1BHnhN6y/5aaPVmI2WWx21ITXrT4++i7HBCAwPR3Oz9m
	gd4Wvngfgy37Ds/IBQQk7gd2X/t/HgiU9s8DzNURcut+5Ew2K2ASdcWstW7tLPyAu0GgDL+G7fbd1
	MMTsOPsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlRx-0000000DAgY-269y;
	Wed, 16 Dec 2026 09:37:29 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlRu-0000000DAfl-1Be6;
	Wed, 16 Dec 2026 09:37:27 +0000
Date: Wed, 16 Dec 2026 10:37:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=ZVrDvcP3704yzZnXYhloUSUF4S4Y+MxB91iysAsxY8RxQengG0WSOsxWNpgckj/BFUTLOE
	Ox6DIFd5BKXy6KB6RtmFjKK1GDPKSera2Zjlhv46ozgoNpJlLzFwnT++eW+/wdrgO89eUU
	bBX88N2KzG6IRyk71I687emla6xS2Bh7apZEsruyk0q9Om8wlM2fzNJocSkP71AaoR5CWk
	FFn05uZR8GB0crYz/OzTDhnkqyTQfHddL1iaTwp/texqCxqUbvVTIJgvN/+d0P8JVHUzFQ
	mHvjHPqH7SoAZdNnVHTHpy11JvaY2YGBOzDOR4pGCiojOhyuFQ/hQ7+UUeNxTQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797413841;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3sS+jQ8aeLMQFoQBQaBDcqplcKDlEXIAG1kMINCdQFc=;
	b=xwAJiZQYDJbDTRqyOwxC0rySFh3U9177eGQ+Eaw2mAi16/FEBCx9z/iQDPYYifFouVPUCf
	bzUM/C3XcCQdNwCw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded
 handler
Message-ID: <20261216093720.atTIVJpB@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209161130.Qz2Vnt0p@linutronix.de>
 <20261210070207.367475-1-shanshanzhang711@gmail.com>
 <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
 <20261213111611.209378-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213111611.209378-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_013726_508196_03369527 
X-CRM114-Status: UNSURE (   5.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-13 19:16:11 [+0800], ShanShanZhang wrote:
> Hi Martin,
Hi,

> remaining value here.  I will drop .use_raw_spinlock in v3 and update the
> commit message and changelog accordingly.

I don't see a v3 yet. If you do repost as described, feel free to add
| Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

> Best regards,
> ShanShanZhang

Sebastian

