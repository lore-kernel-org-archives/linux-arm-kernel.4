Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BB7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qrZG6k65;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMlwvhcG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=; b=qrZG6k65b5bIbN
	4roQ8igC6Hl6DjQnJMR8HP5JZyGITYALm2p1R1x1IJfZeejR2uwpgsU9na6/83xAJ4j4RSO+YezGE
	mGU2wJWrXwkrsxi4qfuPsM1tYC2cNTpVsFzz/DAUeR6zEc7syvgCX7bqCANW7pw9ggqQSiMYEPj2P
	oFS3fXdwcci9v2aIk8IpmsrYJPZSvzzUxWg2FRsmOyqB5tvlDcyTeYCXgtmnVxkwXWl2f8z6r84Q9
	0ki7gTpqrgUCIm8TBIULgl2j1SRFLL333HEh4PEahEn+d7XqunEPqL5FcuUMFTmF6qakC5TSzfkGF
	0GUXGerjFKSwcHkF94eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagNP-00000007TNu-0PXc;
	Mon, 07 Dec 2026 21:36:03 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagNM-00000007TMF-2KWB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:36:01 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso3544592f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679359; x=1797284159; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=FMlwvhcGac1LjZEvc+cwdjM9yECplFI0sfh9TM3z3zdUQydxYCOGmIs59X+CI3tFxc
         rKImJEe85ZuzPDatiOKPayJq8i5+pkiqHMH8+Bopu5BQW/jklrWVAYEDng2fLoSuRNIb
         exF1l3CkOufBbMcFhvOHNBTWcoPRI/yXoVgCkBRZySM+KA6jOWTcIeJ6XSZgTsF9l6ih
         IoyS5256jskRPyVzc5+loFMzP8sSusvAHaj161ZTSDF89dbjcMWbJLUKQ+fnjqkyyn8X
         9f0eyFtD+/HrSdWOgcJxZNUroinMz7HgTmfaTGH0eJ06SvI5UiebRbu+smXdwdzIlVdh
         jOnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679359; x=1797284159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=vPZ29ZUWPkxp3eOL01pMktxQNbrhilW6FUE7WDLw6UMTkj1arkzPjt8P77xY8dTJAH
         EaCeU5CcNT0iOxZvaxPCAQpDyPZlgA3zfoHWubeNttfGxGOjYm5iOfcDRLqpqAWzcp59
         NAZ3gu4o8ueWKfx1xnOgiO5MSVstEmV67Nk3e2rzsjllVlAhsPk8mWNS4Mn/k11g5jyK
         IcuWif/22lNn4hE8X1t7Opi4aY7xzjhJDKhdIA7V94Uk5yH8FSOktGxrTga5903mkshG
         HMYQ3EpoyAok48Q+jMVxtLS2Mn/78XfVI7we9EnkkGd1H/0vm499m2aW81kR3jnCT0IZ
         di3A==
X-Forwarded-Encrypted: i=1; AL+hErEZXR0ZT6z6hhzcsfUaYkKQZK3jRpSqX2XgyCrzaW0nFS0LyXHwDr6z3IOgSq2Kks1V2slCyriCq7bUM3j1p+HN@lists.infradead.org
X-Gm-Message-State: APuU4Z/OQ3kU0kYSADrZPYxHXd8GckJwqR/UNSO1FZ+1Ujcy/yzIjoAT
	7MBXvwriMDfKtXtGcaASD229kGjP9vE3jjf54NLSdu6H1cLDWUCcnqzJ
X-Gm-Gg: AZFdTZfgyCq/EyjmATnTg86+uqbPzsYpY5FQorkE0WwEmlNk9jXHlhK9yr1acVULS3k
	AKK27ra4VsEc1nn2W05WjjKzbGrqDpUKStdI6gjdQfpeJg4y33B9UCyDu/BmPn6hWuIjCsqRXwR
	OzQED7LeaW3dcoC9goFofPD8BDR3l974QKhDQrO4oHb51eXVKyRyWO3SFR2JLKjBHv4OQTocPHj
	HKEY+GQywH6V1mWm+wjvINJCnzEvcMxlNiZgfNEhvyoVe56Hwmmi2RouHGVUIOvq13csycoFHGj
	aC4rylZn/xGHvJsooWpbW7pgnKa7aqdXwGB96QWlbbHBaqX2a75Y7NsZ+fvBWswEgkJCm1u8NAw
	9WgJRV9linWUQkmulqmf/iGo65iCidOGwhH6POTrfCPUJJqfqyReij18KewB3CS/4b5W6KYByGu
	lzV0znPP2fFEB8D1ZMXQStghkKrvKQd51Ihz9/+o+a+dXliuZk8Tv1Pi5Bf4ZreiKauSrt7Ohzu
	YVLUwX3ytw4SGMxY6oS9SW57vL8o4XHC/C0DGmuGT+QC7XQKs1rTrWm08hKyapVKy+8oWtG6WZy
	bULTYhCJaIw+K5jG+RPatjWYU6nwxNGC6+o=
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr249046205e9.14.1796679358543;
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4265805e9.0.2026.12.07.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 22:35:56 +0100
Message-ID: <20261207213556.1093041-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-254925@kernel.org>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com> <20261207172344.3616028-5-mehmet.fide@gmail.com> <sashiko-outbox-254925@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_133600_596316_7B92ED55 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can this complete() fire after a transfer has already ended and wake the
> next DMA transfer prematurely, unmapping an active DMA buffer?

Yes, with a threaded IRQ preempted after the store. v4 completes only
when the I2CR value the ISR read has I2CR_DMAEN set.

> Does returning -ENXIO directly from the polling loop leave the NACK
> interrupt pending and unsynchronized with i2c_imx_stop()?

Every error return of the DMA paths reaches i2c_imx_stop() that way, the
-ETIMEDOUT one too; the missing IRQ synchronization is older than this
patch.

Mehmet

