Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78958606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oevD3Pc1;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pnjIeapd;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dm0Lem4X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=; b=oevD3Pc10WhOKFPBL4EsKX+T7d
	0U2E7IN5AZJIMwBBhgYxKdt7BT788oC/3KmSgFqx+cQtBs78li57F/q+69eKXG9KFZtyClyV6A31j
	ZXEJQ4C3trxy8+oMD7aCraMH6mxAQulTodp14tixRZ4u28YSzXbs0JCrlReWZihq8L3mnKvM9t/8k
	MQN4EcNJr/WSPJ9RMnEmkooVodNvKKx+Wy1It6nQBBLWFBDaSKgNZkv55fOIMU0J9C6NYmBsW2iX4
	hWdntGNcZ54NiZO+5o1LlZSAKt4uLVu2L6GEn/JBKl+1xNWcD62HZhj8/wBSg2K+SzV/a6+llpiMi
	M/zUhZeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlnR-0000000DH0W-18Bx;
	Wed, 16 Dec 2026 09:59:41 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlmw-0000000DGRA-2huz;
	Wed, 16 Dec 2026 09:59:12 +0000
Date: Wed, 16 Dec 2026 10:59:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=pnjIeapdygfQGhbd3xuht8m7BK4WgCPjdEsgqyz9gwNoAE3E00o6ESxyh435ceCMYHHm2n
	3W7he2MIgf5RqKQhJ5XaAaSBt5j0R4ej+jr4Nsd4AEBXDFdCj7B8CfsgQ4N+rZNq1s+Uvi
	eA8PVYSRTMhjfMVzaZ10Luw86sIPp7Wzhf6xZsPJCLBmo1odQ+2OO5nN3FH5so3LAOqWk5
	zHxK3ucQ/XVvHoaZqA2FLWPTSh/h5rTQ14R37TTc7Ed62+BDGa6WLB5H491irr+X20Esn2
	bE09RL1Iyxt00i2MTJ4lhusVVX3J5D+Ue9RRxyBfQ1o8r3LBxR0z0ytm5leoBA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797415148;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MqF9BbO99Po4d6YtHmqdu5y9cOMnolnQXZV+wKRQqg0=;
	b=dm0Lem4X6fOc17DfeGcDakQN0dsuoO0NB5D9+xMmwkOrBzNX0N7QCBX7PmBpZjZIPnJDwV
	mhd1cTyalEE5rWAw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Jerome Brunet <jbrunet@baylibre.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015911_487817_82306BE7 
X-CRM114-Status: UNSURE (   5.91  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-13 20:32:22 [+0800], ShanShanZhang wrote:
> meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
> in hardirq context.  It reads the IRQ status and command state, reads the
> command response if a command has completed, and acks the pending
> interrupts through the MMIO regmap.

Would you mind merging the two irq handler as previously?

Sebastian

