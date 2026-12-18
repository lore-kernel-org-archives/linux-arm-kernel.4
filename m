Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9BE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 07:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ohLg7VqN;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Dc9rFxbu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DObOP/DI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=; b=ohLg7VqN7+v6YTvdxZHzzgjWIi
	JgbdVPsmNATgUZxyp8eF3xaZY1Yw1ekyGx9yeW0d17kHYKdLfDsJqxRQgNGLKteu0fw7lR/NPOOYk
	X8VXAmlj4YEI9alNYNJqPSd17D+JEA66VvNUnMFfd2nm+hLBpj+YDqqYbAAx/d+2ZIq29pZevpeL2
	EuVXW1Zi0aVSHdDms9c8QXAFit9dImA/uYTBIqS7stLADDepkb4smUrzXoHHtH0122Hngkiabwdbx
	+Fahb73hj08upUKnWtQoUsx4FNgcRFecQ9jHgKx60t15WuoHj+QZ176ygz4jHrMYyMWIqwjtJ8riM
	cZcXUPNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSPq-00000001TSn-1m13;
	Fri, 18 Dec 2026 07:30:10 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSPA-00000001TPF-1YKx;
	Fri, 18 Dec 2026 07:29:55 +0000
Date: Fri, 18 Dec 2026 08:29:23 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=Dc9rFxbukN3EFsYltjbTFqCMtOIqbR6VCZJhfaU47JW29V+nITnqxBiPTwEFaxo9SrgMYv
	C2YS4oZ3917l8aBYHG59NfsszeBFCaeNFUC7iFJRSRRKZbSSkIh7eZW96CER1CinERdmge
	O7iTpd8DxfUm75XUsA4CGRnC137zLYQgVkxKkZwePl5onwYkYorQNp+6HQDvzvnazhfeUp
	k/33bR/OYIWz31X5QvWxN/RM3wCjN4zsFh9h+ssrVDePgIPd74BPpLC4dsV+OUcYaqdbEQ
	4mabV7MHYgX7bnjN2auWqPu4AzLWrrJXsHngYd+9CCuMjIyxP01+LF7bwQLFQg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797578965;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hna+zYby5CVx/vdZvW0de6PM10ulhQAzwYanYdEdTBA=;
	b=DObOP/DIN9vL7ADyXcxHLFUc12OT79TD/7scMt3fyK+z45PAUBy7m5sSoRerF/TfmK1wVP
	WPdKyPjaguoi8iBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
	martin.blumenstingl@googlemail.com, linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, jbrunet@baylibre.com,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev, baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Message-ID: <20261218072923.kODyqLs7@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com>
 <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
 <20261213123222.218791-1-shanshanzhang711@gmail.com>
 <20261216095906.F5Gj0r-y@linutronix.de>
 <20261218015817.473074-1-shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218015817.473074-1-shanshanzhang711@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_232929_064437_59973EF8 
X-CRM114-Status: UNSURE (   9.55  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 09:58:17 [+0800], ShanShanZhang wrote:
> Hi Sebastian,
Hi,

=E2=80=A6
>=20
> While doing that, I noticed a possible race in the existing driver.
> The IRQ thread saves host->cmd before calling timer_delete_sync().
> If the timeout callback is already running, it can complete the
> request while the IRQ thread waits. The thread then goes on to use
> the saved cmd pointer.

Right. But it does "save" the pointer, it "reads" it.

> I changed both paths to take and clear host->cmd under irq_lock.
> Only the one that gets the command handles it. I also arm the timer
> before releasing irq_lock so a fast completion can't cancel the
> timer before it's armed.
>=20
> I'm planning to send the timeout fix first and the IRQ handler
> merge as a second patch. Does that split make sense to you?

Yes. Two issues, two explanations, two patches.

> Thanks,
> ShanShanZhang

Sebastian

