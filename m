Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB693606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Er3IrnQB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7+hyTc4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=; b=Er3IrnQB/tzHioZTHoorwCXMOD
	vFieluqYr9MVW+EnzEMwq8t99qTvUY4CyNsLnhWO/zErHXh9g1MIDJFjmLR+WvhriT7gubGvs7GwN
	LHYff3nInqVwWTb8nPSDo7nh6ZTvJSo7pwwMKGU21+weus863hE5M74ty3uJlG01bD6TioUKot0j3
	DhnOe5xJh+o0Y9FdG38fBJ+XCIyivoJM1Sk0d3NGqF9j7oaHwl4/T1w4NwtO6pf3LSKqPI5Neau3L
	2dNSKEEtnCrhytYmgBteeSzYjPqp9nYhDF50xVsIa9hBDpy160o/Pomgau3OgjSTOqccALeZid4eu
	fRfR6ydg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwh-0000000D4H3-2ubZ;
	Wed, 16 Dec 2026 09:05:11 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwe-0000000D4Fs-47zF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:10 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1873291a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411907; x=1798016707; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=n7+hyTc4TLLcPz5p2hqNHFqM74tB6Tqv2xoFFmB32nCU+BjYRqtzB+y7L8eor7aGpt
         JDVvLM4n4sPuruho98SV+GiSdSj6V/XyPFCTxtqEmOniyYYnhzQNYYs8yYPXixmWdm8Q
         UsP1g49xh9d/IY541VUiyUTRpOgByWW2dkUBHvtAsZ2qYflfApEu0J69eGJRIAXOnoRm
         863cq3iq1FcQ/zkkh1zrLE/2SrFL30nC0fXl9ifWQ43otE2qbZjCIDOdM0uGEf3uSh6y
         BqxfsT+BYhNd5LDr8HiKP+c5PU+7emly05s83DktZLi8nUagpLD9SAMfNl50BGJZtkPE
         sZOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411907; x=1798016707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x1AwWGOF4gULa2GM+y9oR/h72xr+rYn0AyVXoT7eBuo=;
        b=d39d6Ve8SZVsG0v1KZHCPgDKnjKAABxQ/3PKIX8uHTisuUIk/0WNg/qvxBZa0xcPeJ
         QlhUjzTUWdEVF7LHUGUYGCpoLua3QJtBGtUrAjc3FzR+Bduga7QMcfpBUFRJfU3X2gc7
         H86NDMMeLcCsKOe6+fDYE1cIrQuAv7RR9fGOqo9y/zk4sCQ3fURNNlbm8hcNAT/HYzSu
         YXBDw/9T98l+sPHO1+KGhzWo09PPpa4DI7tPX/p/D+JPDA6LrCbW1G1pU7icBOJnTkft
         Itd3EIl6NOJRSy2zb8NYjSo6lD6prBBgi8KfsL6zZrTOCIwRXFAhBhwpFHrzFw0QV9Pf
         VxpQ==
X-Forwarded-Encrypted: i=1; AL+hErFu+Q7AcDzxQ/s4C2u/ppSF9l3scFFh3wDRNvdEt/4lDgRgrp5cDrgjc/eupFH9Dk6vnWTsiEV0z7BTuNEHGbhu@lists.infradead.org
X-Gm-Message-State: AB4q+uFvAfMir1SBFz6rYqyqL9sJN2WDZ+UDF/HzDT+PapaRP6yyh3G8
	cGqvwtBvHDIWdyKkkbyHNPX5Kvg5xb78n+sYgLp4neRRsk4hJbLYdy8X
X-Gm-Gg: AZFdTZfv79SwMU20+D69TtdgoXfH69rBhfkNzLeUWF+Rfi0ifG3vEQZbz5XAuM0atO7
	NAKftmOoNylaSumBYEswnat/TWt1dYWkFAl/qM2P49xB+SEpwVFTTvmzjpukqAsihT9tCaNBvLF
	QeWLJhQEms/i17GY27f56bQqAPrUzK+ooDZwrMFpXqr/3H795OGVaz5bRvKeSCsBJh4xiz0ZLRU
	POYQNARce4a4ayCjUrN871YOBXI1dkUVRU6Note6Nzy85Ot3nXjToL5kt+oZ6mrgk6cbEHZ8mGR
	v7F3S3UPtK7IPAdsrnX46vaDtUNw4CDMlViNC4cL2/NDxL5TqbwJHV84vt66ZXs9uI0c0HGAP+/
	xadfmdZESQ6vti/NL+XyfVWPnSGfsAn5/Q7P8Qt5F2nFKD6crbmo5yaVNg1G+CiO7QAZtMadO8D
	QdhJFNtogxbK/ROqRVVbxhN0Gfy7BBH08Q8Qj77Jwx085LVh55iUR1JQNxTml5GUxj633yrFO9q
	Jwn2HmvQm8y2OxNoFTqV6UzOVw7Lbs7hWy8UUlvitENrpVXUw2pJ6zceL5SpxQskzL7fw1zWkgh
	UOvyqTMc9bv4I3q1xpKsOeMvyzsFWh20QLDyu3XoYnGx8Xl08Wpg1zGZKw7zAlw6QWF6YJdDE80
	=
X-Received: by 2002:a05:6402:4416:b0:6b7:1d67:eeec with SMTP id 4fb4d7f45d1cf-6c9615e164bmr1018131a12.14.1797411906283;
        Wed, 16 Dec 2026 01:05:06 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/4] spi: msc313-qspi: Fixes for the FSP and the window
Date: Wed, 16 Dec 2026 10:04:59 +0100
Message-ID: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010509_059436_D83C2909 
X-CRM114-Status: GOOD (  13.76  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patches 1 to 3 fix three problems I found in the MStar/SigmaStar SPI
flash controller driver after it was applied. They were in my local
tree, but not in the version that went in. Patch 4 drops an include that
the driver does not need, as Uwe suggested.

Patch 1 resets the FSP when a command times out, so that it cannot end
later and make the next command return before it has run. Patch 2
reads back the window setup before reading the window. Patch 3 makes
supports_op() refuse dual and quad reads that the window cannot do, so
that the core picks a single line read op at probe instead of failing
reads later.

I tested patches 1 to 3 on a Purple Pi R1 (SSD202D) with a Foresee
FS35ND02G SPI NAND. With the full 16 MiB window, the driver reads the
NAND as before, and UBI attaches. With a 1 KiB window in the DT, reads
fail with -EOPNOTSUPP before patch 3, and give the same data as the
full window after it. With a test hook that reports a timeout right
after the trigger, the done flag is set when the next command starts
before patch 1, and clear after it. I could not reproduce the problem
of patch 2. Patch 4 is build-tested only.

Angelo Compagnucci (4):
  spi: msc313-qspi: Stop the FSP command on timeout
  spi: msc313-qspi: Read back the window setup before using the window
  spi: msc313-qspi: Refuse dual and quad reads the window cannot do
  spi: msc313-qspi: Drop the include of mod_devicetable.h

 drivers/spi/spi-msc313-qspi.c | 54 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 13 deletions(-)


base-commit: ee56c7448f7b745bfb97eedd199f10e0db95154a
-- 
2.53.0


