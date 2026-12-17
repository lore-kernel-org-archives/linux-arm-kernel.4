Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C4B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aXTb5A9e;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y31QzxPa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=U8L/6YH4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=; b=aXTb5A9ePI6psM4V93wYxWqe79
	UWCld4LuG4r9kP1LcRp3kBAYS8sD6m1EWzvaElIQ+23Uf+pqlP1YtF0nCXjvgeXUfTR53JKmHQA+Y
	NT5+QkEpJts/oagtSIMj/jJVNfXFISgYUhb/rUGLqZWV5wIQXZBpitEr7sKGGDyoCgnopynVudUCq
	K/fvLZ4RtdwXlcor/Xq+4AaeBy0qvrTtxVktkJUKkam6yGH4KNGiFMJbUuB4C9LXNzS1BFSihoyIe
	Lr4SZolyVmqr7HxS14Gfc7sFymn84AudbeGPHR22ioUPv3nH7IMJGSwgjMGFBc0zxUNsY7B3AdwLG
	/hKideUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBai-0000000GtOA-1LL4;
	Thu, 17 Dec 2026 13:32:16 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBag-0000000GtNL-0HP7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 13:32:15 +0000
Date: Thu, 17 Dec 2026 14:32:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=Y31QzxPaAxk9VZ0vw/+UrPKLuf4EB5mYCtUyK4AqVMDmTq5H1+kXMKgXcKzpZWyRjmTvuv
	huhhsrZxiV9hCZ4OWdKNJwGzP6ePox0m0pBaeJL7Bsr6Wir90+e4UeMgIFi5u2qat6rsfh
	H6d2LeQAT4Ty6/bxKB1QkifFYImzK9ETgqxuA+KMQw8N6UlZhlcKPzHvNjJhNwT+hmB79a
	Eqh2cm3XG78XQKWELwoTBBLX5D1ZN70OPGwDWVjSjKq3WyF1QT0MZ5A6scT1qs29e8geBg
	OMUoePSVVH5JNIbSBOhxgk7PfuOSZhgOUUrZYX1kwK+Nz1KwJWmYkCxBE2NcEg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797514331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=g8fJg8nM5xl2wuR0BfsfkU3jeX3o+kuHPxxIrPdXCas=;
	b=U8L/6YH4gd9Xqv8pK/6QeVBtxWtA0wSHP1nFgY/U7db2O8HzuBmg16Ynp1Yj+oCfXDc2Gs
	axA4U/+y81xNLfBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Sasha Levin <sashal@kernel.org>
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
Message-ID: <20261217133209.3GRZ7Rdr@linutronix.de>
References: <20261217130431.2742015-1-sashal@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217130431.2742015-1-sashal@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_053214_247963_DD04F5FB 
X-CRM114-Status: UNSURE (   6.01  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 08:04:31 [-0500], Sasha Levin wrote:
> 
> Found with slockdep.

Just to be clear: this is not a new tool, this is just a typo, right?
(coming from the typo king).

> Fixes: c92182ee0b5a ("drivers/rtc/rtc-mxc.c: make alarm work")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

