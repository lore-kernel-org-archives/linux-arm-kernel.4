Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462F1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MMWQVa/W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbtDi22Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=; b=MMWQVa/WD1EVLc
	5tyvQRn6txPZv75FEYaH0VWNsCjJ0rcRFF27csms8N9fW2DSHQkrMMGX+M6m5/3ZOXjENGCE2kZJ5
	RDlFhBtMAFgdcmUkcKyJJWToBy+EqGtBwhql3IS/80fu9AMJwYBSFgK6cP8KAvhyrprGuTy5PhbbJ
	AzshZKl64LWjlIyJnNKw5vd9Fea2QKTmskWECVID+A6Cj9TZutsfbaQrW5jEAbx/q4Nf9pc+BEIyL
	JcGkyEhT9p03C7aP0bOIoA8iS/Kihv2kGWwbbAa7rQQp8Al0OU1mQBimXTMAJ/iGKpTTcZ+9eP4d4
	irHRrnfpONKbWXwbBBqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj94h-00000006v9s-0mfZ;
	Thu, 31 Dec 2026 05:51:43 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj94e-00000006v9V-2LtM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:51:41 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-3282db206d3so13618150eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696300; x=1799301100; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=TbtDi22QGq5TTOanxNgbl7yBrDjOX5Q5KXmW74cE5pJmdZiJXbM1rCx9ryXwWOH/G3
         NVIyuQAQUFYGKxVpbwPjA9/l7q3iiZ05la5JqjQcE9oR80ASq3y+2nl2XlUDNELEDCTq
         4dqxJjInnJ1cgtvbIPA3F5NK+ZOW+9/SqFCD4Kp60yx4S3DzTScARH9sBpwyPTtJGvVB
         nXvFPbHDGRStgE4Q2BfUdN/DEmkZk1urvSBxCzugfWf41PkM7M4AxWozCFlqAzpJjXUc
         dIJlB4MAs6d6UeaAbpkKS+rJeB54nLRkZ613OjbzSPz3vLzEF+576e9cFslHln5uSmgl
         PASw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696300; x=1799301100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLoV1YjyRi/v2SRDg9rH8glWOqWVSvJIL+QToXRVoQw=;
        b=s/grlpSIFpupQ+UNkddOLGb2EApNSIxtt9zifmA1RepkqNzL7d1QgxD0ZqDF7r9PoQ
         amVAZlmCkB9CEzPVfvNT5C8NMd2bc26n76vLzGI2wCm2dl5HEm7RG5TLzGtbMUNk/CQg
         7dn89frFuD9UO6NdSND6QKPBJiapmHKP/HcAwwbAlvTr4CiYQJZOkC8bQkGduDqGbXZJ
         +UG9/TsY5HXdXavccRxZ7ufxHil/IhGBtpyqSPOUgwT8UojBjbkWuBWf8RiZ8EUfQSf2
         UfBf+sotJpJu7Ien3BWrZClPRtcU36nOPhP3LiEitV1dqwHmmChlQLHJ+JIuETV9M3UC
         T70g==
X-Forwarded-Encrypted: i=1; AL+hErFMjtiJnuFdMhcWUcEOEbsRu6uwJVLhlae7VOfR+7LBgnfwS4NCdK/lwV/i1seJq+9B/W3l0fsk7IqTcfJnKxAV@lists.infradead.org
X-Gm-Message-State: AB4q+uEfhcbVy5x0L98aer8G/OUL3232VWxshuKbnWpnQLacgWOUfGTa
	PhoekxXjyq7+CkOaBoNPatEbMw2zfwUsOWNqieuIVQo5bT6Vu1xDVrI6
X-Gm-Gg: AZFdTZehriKz7S6ASgFUrNmFGqThLw8S4LrNTgbV8Ybf6CIlfsxgtQOYiQha0NKMRCg
	/dPSTZHep0IKiB0r1E4U7ubq67fcci8Z2YrkmGenx3MbCNrrafYoRky0h5cnQeXF9KVL76KfE5S
	N7t0oTpDVWT45HOcCirRSEJfopdUyvhfLFL4latNwDy3kUvKn0oNuuzot4qgSD1GJAN2DsMpw7c
	BQhSy1tX6ZpVe3hOx54yT5pCtsjP2kz1eteFjgrFzwXnXEGZ0b8bwBJgjPywthnKp17xCPJBd24
	ui1ckFZXbmFKg0SbQPcgxSd8+t+GmnYjnkVf7+SMjGtb3okU6FT3WQeSe40b027ILB017keV45P
	BClRk2ATyfg9guIA4BADKt+oMN9ktleqw4/7l8uKBFzC4itbj1W5fcOEjcv+fMdMRW5rC3snk3i
	9fUMk0SwOrD7sQS6QL++QCByPDSGo8QQMaTvBmkgCM9ye0KNOdzhjP2LJ+EhK6NBZYPbZYvFeCW
	zhftu+fqE3O/3lP2iZ37Bo5yL2zNsLwx7JdLqzdi+4o6kymJc7O0Qa+/i3AfFztJhNYXl9hDHAQ
	LZlC4PdqRy+ptmoaSL0FJAiyDWOiBEPh/0c=
X-Received: by 2002:a05:7300:2302:b0:377:678:2309 with SMTP id 5a478bee46e88-38b2790fa5fmr42575310eec.15.1798696299472;
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm90318100eec.3.2026.12.30.21.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Thu, 31 Dec 2026 13:51:32 +0800
Message-ID: <20261231055132.2176587-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292995@kernel.org>
References: <20261230153507.1757728-1-0xbeac@gmail.com> <sashiko-outbox-292995@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215140_604737_45DEC709 
X-CRM114-Status: UNSURE (   6.59  )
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

> - [High] crypto: aspeed: freeing IRQ before crypto_engine_exit() breaks
>   teardown

Agreed. aspeed_hace_unregister() does not drain requests already queued
or executing on crypt_engine_hash and crypt_engine_crypto, and both
engines depend on aspeed_hace_irq() -> done_task to finalize requests
and clear engine->busy. Freeing hace_dev->irq before
crypto_engine_exit() stalls crypto_engine_stop() for 10 seconds per busy
engine, skips kthread_destroy_worker(), and leaks streaming DMA mappings
while devres tears down the buffers and device state.

In v2, I will keep crypto_engine_exit() for both engines before
free_irq(), tasklet_kill(), and clk_disable_unprepare(), and switch
from devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq() since aspeed_hace_remove() always frees the IRQ explicitly.

Thanks,
Yuansheng

