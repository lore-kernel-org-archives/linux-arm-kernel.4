Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCA8606A685
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Xm64xT0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ehJ6z7S8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=; b=4Xm64xT03Y05qz
	316CAXVRwCnefmVj2KdO7eCFAcYk6xvCsswhYUW4shrcDmBFq+NCJ5Uhg5R93vFW42LvWHw3GmnIR
	HOzdJWqB94Xd3mbvt6yYJLJuyUmpmVWQ2I/4JGHpdq+1BPkawO8rEQK6ZISEnZz8SnRn9QsbXVy7+
	YrPE/SosNepPwOAQQAIgFx28sLnj/YTCW6dWGtfAAOyxP7u4rL53kwhnIPmtCHmC60fATbsLwSVn7
	GfLb1pw4hG6b0cC/25e0OpOsY7repNWBfFBukMI70gsvmLvoQbJp4fFj8ImNI6S58mnQ6YT6+0h5L
	bIATTqnM2N0rVDXtqIBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj94s-00000006vBy-1XFU;
	Thu, 31 Dec 2026 05:51:54 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj94p-00000006vB9-3q7p
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:51:53 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso3349487a91.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696311; x=1799301111; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=ehJ6z7S8aKw41IUHUklrONjWkVn6WZ6Cygs7wmd7pf09dChxl4Qgc+F0h7iU826GUT
         JyTiGPSQyz7FgRnFPOYcUWjUO2DT5D7wgrq+CRY3M6SUFHTm4s/UUNbL9ixdAyKcZJUz
         5sY3i9oOgswDZAepiVl5CE10r4q0B6DuPrkqbvzNFsENpgCEhemcsIKzp6DDl+iVEz17
         ZfaDQdstzNVUuC6vzwt52Kpc/6jgKq74lGKsLV9HSFzulmXPLr1qyKVE/YmZaMKlHz74
         58O0YuPCS9kHmdwXN1Zug+ExXXbaMcXauDlq9ikkaB5fCW+q6pjLRBSL++Cu3Z6XdCWQ
         aMmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696311; x=1799301111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RRCTGZOSQaLCzjxO/yX3A3daJQikVX76Hu63k/peOHA=;
        b=yMeaIhMvSS7dUyVkpgDkejpNGk10Ds+MTqA5nbWULXn7ddhXFrspytuu4cgfY0uJf1
         1cLmaW6d6R8cerOQFXqkNxDtyqh8Ffi2aMPQlvTkjytWFyP202DG6O1eaSGEgqfJ+Iw0
         moWoWLhpGX1LPBrECgQUs5SNvweJtHgpmofdMFlB0uqEH+58e18PmxbmH9mg5AP8dw59
         vGfXSIxXx2XJgxxgOVfw+IY7Gr8IlzPe2F2uF0DnIpDJB9Ay0mMuMNcxRFJjE4cDIIVa
         BUXf8koh3j7pZYMlXwCZD18/AZpvVEa0YTfJOtPePrz5RLdzc0Sn3kzQBN2C6EQ6tCUE
         awzA==
X-Forwarded-Encrypted: i=1; AL+hErHVYCL+mZapvUxRinlQjVyIzHTB0AlJYsX9zp/MATzxRPFy4oI0him3sQmnvi8Zz0VkreElS+pUTFpq2x9aGBBp@lists.infradead.org
X-Gm-Message-State: AB4q+uFIh7JIr29VBDguS8kQT3UwliVw7b+7dGkWjhRYkzEXzayZWu7k
	KcmiXCI9T7oxhID/FTNzio4loUpn2rprhg1vVRFw41gILpj7NuagGjmj
X-Gm-Gg: AZFdTZeiH2Q4CZCEzE2l+ETaRBpb6mhnoXddcurv8TJDksTLhExdh4z4fnAAcEFNv71
	4w3H40Q+jaVI+V++lGC1w4NX/IpiYMARfkO8TlhuhE6+iVHrqX2zO/upFDWzfRHNsF2OR6fqZQs
	4aypk97arsoQGkkOIIkMplTwU42wMUTpdrbEMJPSoMG9yCjX5B4ZlVjNMK7eGuPK6SCOtzJYeQd
	27Rl4YlZQsMcVZorbBhiPuqYGwfSjbCXEeFbnpRV6AdSrbvE4VhsmcH0n8DdJuY/dpdIupOOc/C
	F+pjbKOSf7/ch1s1m+pjpMef/2gWDHyDXJ3LG8emlnLs+hMjWh0kz4G3a1DUnMxcCwD5xfhHM6d
	fW1PUqnpVs93kqjnWVOUQv2nmFkGUdnbacCzxsXgZI8KAZAhCQFGdqD1UjKFKQbDEfPziSOCrNJ
	NVbk7wqvIV2UosjHeYyTsFALmEqUFyuJMEPmZUdakl56kVuwz7O0InKTZFwdcq5hnl0tjABbzeu
	kEdYpwfNjdUSsEorOtqsdFAcJPDrkpzgOY38gjayIGIchmXEPJvOuzReARGKWBT5QRyRLa5QgZH
	wiP25jfFPlvOuDAmA+VZg9sbqqCfFYtg5io=
X-Received: by 2002:a17:90a:c097:b0:3bb:b5bc:ef80 with SMTP id 98e67ed59e1d1-3bbbb450b1bmr15362663a91.14.1798696310685;
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm63618791a91.0.2026.12.30.21.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:51:50 -0800 (PST)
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
Subject: Re: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_acry_remove()
Date: Thu, 31 Dec 2026 13:51:43 +0800
Message-ID: <20261231055143.2176681-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-293000@kernel.org>
References: <20261230153458.1757591-1-0xbeac@gmail.com> <sashiko-outbox-293000@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_215151_964154_C68506B7 
X-CRM114-Status: UNSURE (   6.27  )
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
>   remove()

Agreed. aspeed_acry_unregister() only stops new algorithm lookups and
does not drain queued or in-flight RSA requests in
acry_dev->crypt_engine_rsa. Freeing acry_dev->irq and killing done_task
before crypto_engine_exit() prevents active requests from calling
crypto_finalize_akcipher_request(), causing crypto_engine_stop() to
stall for 10 seconds, return -EBUSY, and leak engine->kworker across
devres teardown.

In v2, I will keep crypto_engine_exit(acry_dev->crypt_engine_rsa) before
clearing ASPEED_ACRY_INT_MASK and ASPEED_ACRY_TRIGGER, freeing the IRQ,
and calling tasklet_kill(&acry_dev->done_task), and switch from
devm_request_irq()/devm_free_irq() to plain request_irq() and
free_irq().

Thanks,
Yuansheng

