Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC939606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqEvfvHF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bL5giUM+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=; b=HqEvfvHF/L+c70
	6/UGrHwxzE76mCinrmXN0Skdwfzi5+fnAxAvvdAr8SiBD/X6udmqT6QzPTZ/CjUZOlXXZTYT2wFmY
	E+Vb0Kt+WPN470t5JtDShMyEoQMZBvMD/r4UoJeDCsyYtwum7g1aiScLGg+ZncBtzqSMM7aZB2bIr
	YTjcMi93it9rLQvMuQO+tZ9oyxbm8M9qiHJ67TtOzDbHRg/pf37duTDha84lFnFmjyOGFpb2ogTTZ
	o9knm0ktH8o74b4Nqzp4wdECrJW4+ajGZa3SMRyqubIe85fFmQ5PHJUlMR91eJC2GP1La79lBGYRW
	/fhsy8rOF3GYTY+jb+Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmLf-0000000FXB3-39Dp;
	Thu, 24 Dec 2026 17:11:27 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmLW-0000000FX9k-2oAr
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:11:20 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ee4098b973so1837627f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132277; x=1798737077; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=bL5giUM+ZG7JOO1zxLcv2czWIqytsXjRdKemKj1erZuuVIzSYrJBSeNkWWEMHDeB4+
         A0y8eoSHmbk1d8vXU/EegnGfuX/6XU0ePbW7qNkvtemRU1/UNpI+3ot42BLeP+Kw2gYy
         gPXupmmdRo2tqqqrHbPGuPALx/z3q30akQTxbItUGifOU7NwW0AeUnEKKjwZaW/soSVF
         eCvEVNP0CL2/I8YRs0idI1y2xbNEUDg6IpvaNM6EvJup8L/WN9R5d5RUWMvnRi4Jwenn
         O7EreFcRmNLHuo/Eh0QuqD24gtfthyVD5SE/xTvWkmq/3b79jbmc2PNcWX1yyoGiwvrX
         IbDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132277; x=1798737077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=lcWXvrIlO+VFiwRYWwPYtglKiONmkE7jAN8/VNMoVgYRyAMAXojRYhqLVW5JHFrXuZ
         V9Wg+MA1em6IXTBYxBknA9tHAvlDkTJHOYMg0eLnhvEsKoHdLe6MxQBhERTdOlq2CUn7
         FQpF8pvsg+vjkaZJLIFjHJsVrngjBsO2fobnvtyFsa6+ERKGRz+AIE6R82pP1wPCDwta
         lOkFT88UI80kOW7LXXTItTbvwpSQFyR/C3Pa1IEnf89PU85CzRNb0Rb38Ifde22+Jren
         9tyghoUEPr7YaCT0pW8KkbOwrWCZopvPDgXFjSWbfAd9nyAES3mMeNI/dGQBfUt6F/YY
         3JJw==
X-Forwarded-Encrypted: i=1; AL+hErF8/f+bz1TdRNSOjyI2LU+SjpZK9WDMU34wB1f2jo+vk6Id52cB2GzWKL4/Ogq31B6tG0IrtjMCs3qxM16ecXyN@lists.infradead.org
X-Gm-Message-State: AB4q+uE9ooeN+ung05LNctzg0zyyHssVFRt4ji60+Fegj4aenyrYS2D8
	F3iLddTDkyglzWJW+vfw87uYdHqgMn/DIlMo9p9epEmosp9anooZibPB
X-Gm-Gg: AZFdTZfpevL81Eq3/BxIVM1bKAHmFGqxdCTY6fn+sEUchiYECEV3OC5GLzqB6TGFnd2
	kB1juTy+dnUZsBYmTpKG2t2p8Z/UKgQKzgSxSRCYq4fNww6eYimTap4Tnz6V0HzUNWufGVyUKt3
	QmwsffZMMnd4avoYPmGwvaQhRAuG6P9dVyWJOP4NNGEfMNlhV9DTI1kocN976gyCqNuIBuKAShL
	DuyyTeH1SsK2PaQZPMsoaoFP7G0cUkXqA59ROZ5xhSo1yR/L3VzAMGf8RgDL7O6Lb/tX78o3tRn
	GYw321K9aZGiguHZz6S1qu1jBUI1OtndcziJA3tKe4B4KTSGKI2AeeytszcqUbO+RUlcTKEzz/l
	Ny1fiIS6y3hJOXouakoNTZgt9HyucQZO0ujt8wbD+6HQi09F2AbRUlIwjei7u9G4WK9qYvrHHyi
	hiT34nfrwZ46EVz+EtKO2A2XgB9T7wpE3vuCcC/o6LmgGrvG3UcaEK1H/j8glbbvrV5BugOCqWE
	lbtmp2Ab4GBI6kTOkgc+1IgZycfw1tslIZU3+w8WrjuiKRe9cAbO1t6vwe6Bo6tHoiyXZm2axZ/
	2IEzUSiVuL+9au6Pv2Na6ybO4gvsnuZp+WGU7y47wJYccY9XEdRnQHHOP5d9BphuDIlgADgiLpO
	toQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr141415055e9.3.1798132276662;
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 18:11:13 +0100
Message-ID: <20261224171113.426680-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287488@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-3-mehmet.fide@gmail.com> <sashiko-outbox-287488@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_091118_949293_985C8981 
X-CRM114-Status: UNSURE (   6.28  )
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

> Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
> to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

Yes. v7 keeps the NACK in the state (IMX_I2C_STATE_FAILED) and
i2c_imx_dma_wait() tests that.

Mehmet

