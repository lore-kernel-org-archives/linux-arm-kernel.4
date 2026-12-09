Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D48606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 16:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RgvgEHtH;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=msXQ94Uf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6oZ7xSAn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=; b=RgvgEHtHZR8Hle5E74CXs4VBPY
	EAFiJrp2CplBvqQk2gIBSpTLuCDfZeQ3d/J4/uR5gmlxZPifMIw9lEV8WKOk5KB7VOxUjNtyQgCsh
	nWeX/e+wfHPUrLrE5tFEVTs9mnV0p9okhwLfzGhXouSX00y7D6hqOfM7DuMg7UPbK0OtqOlaNQdjs
	pUZs6lwyHeDAWduzpEX4D/K8NfscntNiXLpsbXrmHBojBSWataI1ncAdXYSGNlfHlR5etAg/kPoTd
	cP6a8LODbUsJsyO/J6IwxYhypp9oD3JHUwyGHz3+ODO1e59QWhnmIth7gEV5QV5MSCQ3YyuVbHq3b
	hYgk9hUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKGY-0000000Cadb-0vDG;
	Wed, 09 Dec 2026 16:11:38 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKGU-0000000CabK-1gY0;
	Wed, 09 Dec 2026 16:11:36 +0000
Date: Wed, 9 Dec 2026 17:11:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=msXQ94UfaF1nMFjMZp5ac9CvRePVHtoS5HFi7IrsXcgYPIaemlr7lWuT0ng7XJEh+kBZxQ
	Cb5I0Qm8WosX2Q9x5QCCNz999+9yMwOJomoCH3Ok9MfloTZ71Lx5HoZOqlhCfC6smhukqr
	AtFgDeUKDPWO3vW7ZDIhy8eh1LVnT9xWLED/b3Z8HRE8pvHVlvPaLVi4AYiD+tXSFfjemD
	SR4xtNMUuzhLqrjUze7iM00Ffsdzl2CJjz3lP4ZhHwZSi30964+t7bgrwg5R7y/FYAQhxF
	kNnCT0wYnIzJTXzk+ezVwYaQGyQXMAysNvsMnyOswPQTkJ1RuqGzH5qexkbAhg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796832691;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3LmOy+CAFhLe1uDd5r3pTqEu9S84s8yriyJqgr/8zX4=;
	b=6oZ7xSAn9GmE4AvFvzmy/l4UzfhNO9y389zSf6F3QE+xyIC+xOvsAoMGv9NGVUS4/qvaZm
	xgHsTIQ6yew7+8AA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Message-ID: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com>
 <20261209081634.ZQ9pFasM@linutronix.de>
 <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261209105152.260987-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081134_588221_1532BE2A 
X-CRM114-Status: GOOD (  15.72  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-09 18:51:52 [+0800], ShanShanZhang wrote:
> Hi Sebastian,
Hi,

> Thanks for the review.
>=20
> On Wed, Dec 09, 2026 at 09:16:34AM +0100, Sebastian Andrzej Siewior wrote:
> > However, this has been like this since day 1. I don't understand why
> > this is split into two handlers. Couldn't this be just one?
>=20
> The primary handler only reads ICTL/ISTA to identify the interrupt and
> wake the thread. The threaded handler then does the slow completion
> work: meson_mx_sdhc_wait_cmd_ready() polls with a sleep interval,
> meson_mx_sdhc_reset() uses usleep_range(), and the driver also unmaps
> DMA before calling mmc_request_done().
>=20
> The IRQ is not requested with IRQF_SHARED, so I agree that the
> ICTL/ISTA decoding could move into the threaded handler and the primary
> handler could be NULL. I kept this patch as the minimal PREEMPT_RT fix
> to avoid changing the interrupt completion model. I can post a separate
> followup for that if you prefer.

"prefer". I don't see the point of having two separate handlers. There
is no advantage. If you merge both into the threaded handler that you
could having the use_raw thingy but in this case it is not hurtful.

Usually the primary handler does handler disables the interrupts source
so that the threaded handler can run. Here we have IRQF_ONESHOT so=E2=80=A6

> Best regards,
> ShanShanZhang

Sebastian

