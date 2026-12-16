Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2C0606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5Do1riLD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0+j4aG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=; b=5Do1riLD/PJKN6
	sCmb1kvgqT6Tj2Y/hzl+Q9aKA0+A+GNIO2cZjoUGBmbrS4MEUVRi5hypVJJUsrY/QBWaaoF+CQDVb
	IE4sdQEgfvIV2XsflE+mSXvz/CwD95J5vvj0zjoBHMOTbCiSygz4p1MwEMJ4rW+PrA7HusZR8+z/4
	KpNiLbo5Cez7GbqqbyHflpaaqZUsfXP8XUMmC/NgMmxT4ZTXpwgeLS0r3WNJtU6/69DWemr3Tp0zN
	NGa2Q7YWgxnDqgu09t4Y2vYhcK68VfNAIdQt2+mmd6PgMlOaMlHW7q9MJrQt2I/CJxRLS/8hLBw1e
	C40obXTRhSL55wBDDZgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldY-0000000DCGc-01BV;
	Wed, 16 Dec 2026 09:49:28 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldS-0000000DCDv-3hfe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:49:25 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8b2382bf051so951277b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414562; x=1798019362; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=O0+j4aG2MvgjgSJqenopzefXNFO2mI7okiL1lNjdeR2IIN1sVumuRTXlPaBKfxiqCD
         94mwJIZ6e1Siia86IZA4sZnEPGAgzh92/8w7LSyxsOL0c+zgtdMGnq7l1j3yM/sQ+Yeu
         RngQz4B2EZsH4f8ml5oaAHV2yrENS4kXWoaghaIspBkZ8ITghsJ1jnkSfNHU7J+C+t++
         XtjiLqE8cC9pGnS6ClzJhYIEQXw431r3/gC1Bsi6JkKXYin82T+aLRKmW8qJAl4+NndD
         QfORucbS7RcXhnF7kLDv3aYccPM+pJzxV7a8/sSnpArwJvoSvcu65L8RCm6LZBsA7vSC
         MSNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414562; x=1798019362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=M4CjZcqBv/FB1BQ/TdMyFGTBe5z2DhXiNk3OHSvmajBfjCd81f/DduILnQ359ukLxy
         RDvN5K/hicUBe6uN56VBf4Dxhaflo7AI1XydmJ4jeiChjmyqlvSY+RZenCjwC6SabAxM
         Ny4T7RtxOUJqFm6W7iurHWtRxb6QGzO+Z7bZdGMU8y3mPmWyMAGFctkbFMWW9sxXGwDr
         e7yCAsj5SyBxd6QeACm20PfpInjjmpTCoUn2rI0ddEFhOeLZluVFLynLLewxFaU7jZMR
         +Hf1FMQRjL/at+G6iKtDEK5aqehRXRHdjRiNL5B+1YFYw8/x7AKkpinbvG8pZkzPZ4HG
         3Ntg==
X-Forwarded-Encrypted: i=1; AL+hErHSmZACZDhDt5ii73P6CDkRZpYp43SvTtpm5PM7jlPSf0w7OkbRJW+5yGAYXfalsfJUBT9TbN1e26lO5R2qCybL@lists.infradead.org
X-Gm-Message-State: AB4q+uGNfUdP2ufACtg6Ox1+Xdo3ONj5yhom10FUawbVUubkpFHBLas2
	vLAfKXp6vdx6mO1nQgrAXgAN9GAr1ok0DnohQePe4qLwMxWS51ECSl9S
X-Gm-Gg: AZFdTZdcT5mBSYQiDGPD0+1ym+f8P9IAknWEWCAlw3xTv4+099avuV0tS5ZDAmqzVxb
	3DJ+TvKqvakM9lnaO5f5STzxQDf40x/rrEtfFRQsTuNbCqSBtNgqFuLqDTgW/u6orp752MF9MJv
	8EXkOIsdBQkxSp0efd2KzWgMOUGDD8xF9P0aIvFbclXUFtp2gGKSjt6KeTI+620zXXruz+LOmQu
	d7BZUyCSsMEO7whOCP7ZtWTTL0Yl5ZfNiw38BVmbFebar9hEudUZRCc485W/rkSHAeYEqY2NWFP
	Im65wXJMX1YB+H2n1earRT04hzeMTHAURlN8WHzt9mOTvcZRhVbAAM15rSzLr5AXTI19pcpcjFZ
	rZkOiWwj9S7bRbkOoJEGzT+IqrHsU2NIEzQtpWnvrZLZyaWDz+hDOpfgWvqx/SMw52EqGnVWVq+
	cn2HdIHiw6Gz7VeLIpiGrdtKtXT6WDP+KP7LnY+9TXT1u67G4RHXjKyrvu6z/+DmM2NKgZK9njj
	4bfCIAvD5HolB07KLVwj6hdcoY/4W69RjfmkJrXeGjdYXJN+BBlKrHgn4yN5y4lxasfLn1tFxoo
	VxqGeDlFM6eo7jey3nUxzmZcWq839Per5hPk6PV64Mj5R8pskTvJNH7+WxTJZtOG7s6pX9UzWEf
	7bvy3FKs=
X-Received: by 2002:a05:6a00:4289:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f0a20af255mr1557770b3a.14.1797414561952;
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm4525768b3a.12.2026.12.16.01.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:49:07 +0800
Message-ID: <20261216094907.149179-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014923_008422_55BF7236 
X-CRM114-Status: UNSURE (   6.42  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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

Hi Martin,

As promised, v3 drops .use_raw_spinlock: with the NULL primary handler
all regmap accesses run in the threaded handler, so the generic
sleeping regmap lock is safe.

  https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

Thanks for catching the wording.

Best regards,
ShanShanZhang

