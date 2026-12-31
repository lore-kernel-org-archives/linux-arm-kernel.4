Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0BD606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fWWL8IVq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iqukCYl9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=; b=fWWL8IVq/QRdpZ
	it4D9bptsuZ2tdBFs9X00IukY/YpIRq9KwoeyiL9Gavn7vmBleBG3oud7RuV0hcA5iI2bG1NwOKOW
	xaS/ltq0Lub79T3i7jn0vqRaTKiFPRfaufxAIA4zkrBNKI/csNWRbxM7yRvQhrq7Jg8GnFsu4mxje
	qV0MSNUwzYFMaFIzsx7GI3m6Gw2Rqfsvx0qrdbewFkidz8f2yprlohzZDS0BAFTYCpAnhK8CDWdBr
	1mBkj4CT5mwmvQLt9tZzmweN4fb7lVqBUhkjYL0K+jOSb9D2tKWC9tQPmNdXIFCrQcHbFl9v4GKdV
	G+v9oG3xJn+uYmgWISgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj952-00000006vFa-1wdS;
	Thu, 31 Dec 2026 05:52:04 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj94z-00000006vEF-2v7l
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:52:03 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso3178189a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696321; x=1799301121; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=iqukCYl9qhxbJMtwSzjw61cLaQ4B8Qp0Xf319Ao+ci3Odk7xBR/q7qOVqC4T5yhWHf
         oscqTqtlH6C/he1FEo9pQg21x8o6y38CqeAn2U3wmf6eiWP+rIf1J1UJj5MUTCC1AW7C
         yygePl3972Exth8g4q5Cuw7/3hEO0jY/KDKeuDS1CWUe8xFQy5SjZzZApHAJpLDXEuzV
         GT5MmN53nnT4uj9PTEU9xR+X/2itNyxlNuAUZQBZ+MKvS+KNqDCzkvQkwBBnkNQQ6UOf
         qN/8A2M5toFV1NttTS455D6Mknq6Pz6uJO7t6gbOc4vGvY4utaLWHCKCzl7Un8JVwsg6
         Ik6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696321; x=1799301121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aBIO8XP8xmdkvivVJcAOW0ku6mN6eMEKNTcSuaO5LAY=;
        b=Y65odsiodUBEWvi5n8gdpQKBNsYHJ+RmhCRMgZtXaXB/CTcOdJbal6j3XpjOeGsK6q
         oKToYUjmeNBCiZ80SAdvQoi+QltKwayIpIfJqdyn3FqXOkqAi6+XEOxKQK1hwIyrImka
         BoqXjBzpgaEsIzB8DLeiVDBL/rExYtwp8g6+3/IMFoyRyweF7QPlbQbeu5tmw4zgpBoU
         K9WHu/GA5tidGvyjbaRiM2by2uGkj3HuX1ELVVIgRkeXu7lC3J2/nL7xDDxvteMUTblz
         qnGsly6JordyKC0WABlZyubxZahF6cipEBGvRa4P/HmntKLi4S+U8UZVPQ0wHictUSUa
         mvQw==
X-Forwarded-Encrypted: i=1; AL+hErFjl0gp3tPjmNhYwEI5ApFn7pO/57MzGILj/jrj30tHgB/Y2tUgmnkOoSX0r2Iys6P8VAU5RH0hxjlFUmYb5ger@lists.infradead.org
X-Gm-Message-State: AB4q+uE5zE1fRm3J+Ah1PNds9AiX9srmqn1Dk7O1EBDXMF2W96meRJeA
	aaE/9bZ+aQu8FVmNNjFwlw+PrDpCSNoMpw8Kkt1nmhidQqR8E+GGBVMxvbr+apNGbsU=
X-Gm-Gg: AZFdTZfavpFeaKkGc8ScIfEjlmL9MfWbwGwSyXyEivnmP+7Ul5r1tBP8Tz3LFeBeoB/
	1bZgCTayRdcBREo5WAy1xoWXFzf88AnF4AB6zZr0WuoW9CtigMWBjS9E5v8DJtEpQ7DA26CnQ0i
	Qob4IqH793s2ZUufmcVD+o1aJaqFbV8eytKl5wjxFhBQqsFBL1p8B+MyHwnXesbfMpgzlmUYbLR
	kJSEqQQdEScvo2qO7/YwHchzFRQZbSN9Bld2YCzoxRDL8ZEv0BqfAK1aG/IR4yo+ZgRDOKnJw0/
	G1sEqj1UnbV/A0QvaZAXNl8oNkzVUGYpZWQMp96ZngbzgcLoDNHSFDtohwIS+q3spRWiv3nRPFR
	Znim3hCIJR1NJSepof6W+8KjTTmn1N6FhtNckEw8A75O1lecWFFho3X4Jeg/kzgFygdOQ/OO6xu
	JCmJpTd8GLihew3p8IApU47LyDGpRyGWUDP6c3+ArvpYZWVdsqk7s0HKV88SRpetAbt3nrouRFZ
	iBuRpCfs9LlmLNgv3g4/u8dDDD+xkpYHsHIz3sf9xA8Ss7wM3K0InScw5ovNxX81++QIGma7XGX
	NfaAtbNGD/SGp7wmtHXbrCsl2v7N0q1lrGo=
X-Received: by 2002:a17:90a:d2ce:b0:3bb:758c:9d51 with SMTP id 98e67ed59e1d1-3bbbae9fa73mr21119327a91.6.1798696320639;
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm62095671a91.12.2026.12.30.21.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:52:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Corentin Labbe <clabbe.montjoie@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: atmel - free IRQ before tasklet_kill() on remove and probe error
Date: Thu, 31 Dec 2026 13:51:54 +0800
Message-ID: <20261231055154.2176781-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293019@kernel.org>
References: <20261230153518.1757883-1-0xbeac@gmail.com> <sashiko-outbox-293019@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215201_754730_0A2DD60E 
X-CRM114-Status: UNSURE (   8.28  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the review. The finding is valid:

> - [Medium] crypto: atmel: devm_free_irq() before masking HW IRQs and
>   quiescing tasks

Agreed. Unregistering the algorithms does not drain active or queued
requests in aes_dd/sha_dd/tdes_dd->queue, so detaching the shared
level-high IRQ before quiescing tasklets, DMA callbacks (such as
atmel_sha_dma_callback() unmasking SHA_INT_DATARDY), and hardware
interrupt masks can leave an unmasked interrupt asserted with no handler
and leave iclk enabled across devres clk_unprepare() (or leaked in
atmel-tdes).

In v2, I will switch all three drivers to plain request_irq()/free_irq(),
serialize clearing AES_FLAGS_BUSY/SHA_FLAGS_BUSY under dd->lock after
clk_disable() (matching atmel-tdes), and add a shared
atmel_{aes,sha,tdes}_quiesce() helper used by both remove() and err_algs
that:
1. Drains in-flight and queued requests while the IRQ, DMA, and tasklets
   are still active, then marks stopping under dd->lock so handle_queue()
   rejects any further starts and the ISR/tasklets/DMA callbacks do not
   re-arm work, start new DMA, or unmask interrupts.
2. Runs synchronize_irq(), kills both done_task and queue_task (fixing
   the inverted kill order in atmel-sha), terminates DMA channels with
   dmaengine_terminate_sync(), and kills any tasklet that a pre-stopping
   DMA callback may have scheduled (queue_task in AES/SHA, done_task in
   TDES).
3. With iclk enabled, masks all hardware interrupts (*_IDR = ~0U),
   disables PDC when !has_dma, resets the block (*_CR_SWRST), flushes
   the posted writel_relaxed() via an *_IMR readback, and only then
   calls free_irq() before disabling iclk.
4. Balances iclk disable if a timeout still left *_FLAGS_BUSY set.

Thanks,
Yuansheng

