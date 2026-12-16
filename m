Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D733B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 11:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H+jcJBJK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3zp/Mvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=; b=H+jcJBJK42j9hL3Rphqcv8LCcV
	qO6X8U/MlnL/Yg2BoF0oIxhHjjADmAEoH2aYeWBKOR+P1VSflO2FUjbrda5mMH+LXC4carnA5u5gX
	8nyKSwrwCRBE+xotB6jFOK/Hh8Kxq81S73qua7Jtv8aO8q9K32mb6tPl5NwRa/dVomn1nAelKQM3u
	0u1ebsEk6+RV2KzNR+X1t8j88QfBM7KqYPAhXdDyQfoUM+p6xSPnUsCKsR3RxYDoh8Clw9E5GKkEZ
	ASJdIgRByqIEPcb4rZogAf9qaMR6W2L095VeB/DWWD2FAHC2Vd5D2MoweDcEZLca2WmNZy+gtu8tG
	EcNUEXwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkT-0000000DUKr-3I8p;
	Wed, 16 Dec 2026 11:00:41 +0000
Received: from mail-ej2-x0b.google.com ([2a00:1450:4864:34::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmkR-0000000DUK7-1LVz
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 11:00:40 +0000
Received: by mail-ej2-x0b.google.com with SMTP id a640c23a62f3a-c526a1ed0d2so83125066b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418837; x=1798023637; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=M3zp/MvhQXN4MqXhGnLoYqAtcFT0CusSvo56Q1gNDCb3TNMb7hiKxKaRDylTPXaCyC
         pkjwaYZId8wtW6sYU2bngvrMyXOBmBgokSUS9sq22KMtJLXGLU3Zyvrb23oglerBj+sz
         tsI7DjI8SSqlHWi6Lyw4Va/vPNURb8l1RxCiWbKLwMRtqjpuxzLUNMlkgXEo6+jCT3BP
         JFBzarZMHuU9AGzR1cJWmfwB93hXkZB7UiUXiZ3jl/i492ZgZnQRSQCbwD3uLtkDd1ZU
         LxvdBNMR1qBXdrdQGRFmwsMFMMymyX6vHn9aeiVAnebDT+LsEEop+fApH2ykQPsMLQwJ
         0Kpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418837; x=1798023637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iFIaPi08BCSJUUrEB4ZmGpbS9sG63Ee9NVnrzInt6Yg=;
        b=R+N3TD/JL9BYjFikW0sdZtAp1y/t7zBOPlgbMh+cdE9nLT+3Rv8Bel9EB3Or3jBoNA
         CXg2+bM3Abb1BQ8Q/6xff1bJYQxyg0F2Eg+WJ88nXsmJGgQDnllT7WFgE1gPcim+U86j
         Qu8WDH3e6jSWoTwlIDK++nFMxml6GiwS+xbjzSYoxX7NhyKjkczxV3BKMCeyF6oDYy1p
         HbcxOrRKuFLDv/16pdrsDc6KAhWnFFWDtgfFf6x+W5Xmsvoz/J8vQNBgVpYjXtuNfZmv
         Aet8GHF1ridcxQ+1LN7uOXVxkK49AB3mKiXlcQPg43bYD+poEYDa0fKp1Yfw3PF4iSAP
         qaYg==
X-Gm-Message-State: AB4q+uHR5eql3OxFBTkCCetboEkgjy/EFVB0RN85ZUy7WWT2y31pbgvI
	8ePuDFK6OZdkAt+N1Rv6Fp9b4Am4QIFo/HWGkCktcEMBA6iNl5PX781oRhXbItbs
X-Gm-Gg: AZFdTZfBe4w3Dy0nK0EtqfT7KAmLUc7xxgokMStq7/ElXZIY/4SCtSNQGVukEkipC3m
	JAsSU9cMnb26uY5wfNm13MJQVCKWdsp+BDU1bTbp7ob9BfnY+Xjspwvoq24G8yS1sCC9vNvWF3X
	0pJfHfy2wdREk5tS8xfMVhvVCnTajbHlP3KKUuImyyZfPLZvzmONRmNR3NkqPPeQJqzHOdtDmV8
	d7EEx4upXLha17ziP1jaMNpiIz+WDgazT7HbWJzz2xxSpZOH5Xt0USJwmP97sW7jMfKevn+a5MG
	bXyF6fEMQMJcCFY+AD/+1cI2489xj8a6T0nf+WoKByQv3hEFzdUqzzQ2An29NMNgy3JK3eiJmZZ
	hSTE7xSOT4HjM87/9qE2ATDV7wdkQUZO8/iXp0Hlpj0IqCboINo8/fFBYTopRIsliowjWPGh3ML
	zaU5LHd98XmkrQqIL7CBxQzlufDt7ZYZz2eR2yULiR/hmsvwJRt2q9oslVFcROz9s9TEBh2Kj2Q
	PNtqI8YX0NDbpTan0pRU9ck9Iu/ojwmvbyUpcuf0rwgP8w3hLlAzwKEFfw3FbCgoReNrweEtcl6
	dRKS/ilWktgPz2hYcU+N9Q/sYNk8mnF8I62C+A+C7Ko09LJ5Y9PEvLAAKXBjr8P4bhQfZXCa9aV
	D40lupszIO1h3MyAKTOCSIVZ4N0OKex0f41OYQkBcdoN0LI2eE5yerYxT/t5LQPH2pc2UHfFYit
	jC
X-Received: by 2002:a17:906:478d:b0:c55:a853:5d98 with SMTP id a640c23a62f3a-c567516dccfmr129834866b.10.1797418836359;
        Wed, 16 Dec 2026 03:00:36 -0800 (PST)
Received: from thi-server.fritz.box (dslb-092-076-092-047.092.076.pools.vodafone-ip.de. [92.76.92.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ec3sm69020966b.73.2026.12.16.03.00.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:00:35 -0800 (PST)
From: Thilo Zirnstein <thi.zirnstein@gmail.com>
To: michal.simek@amd.com,
	andi.shyti@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thilo Zirnstein <thi.zirnstein@gmail.com>
Subject: [RESEND PATCH v5 0/2] i2c: i2c-xiic: fix clearing of bnb irq and waiting/ clearing while atomic
Date: Wed, 16 Dec 2026 12:00:30 +0100
Message-ID: <20261216110032.351321-1-thi.zirnstein@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_030039_400978_B4A37F30 
X-CRM114-Status: GOOD (  10.08  )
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

Dear all,

Resend due to inactivity since Nov 24. 
Is it ready or is something missing ? 

This patch-series fixes the clearing routine for the bus not busy (bnb) irq
plus the waiting and clearing routines while in atomic context.

The bnb is used to indicate that the current transfer is done.
A high level view of the software flow for tx:

* init i2c controller
* prepare all registers ( fill fifo, enable irqs, ... )
* start i2c txfer
* clear and enable bnb
* wait for completion
* ( serve interrupts )
* ( bnb interrupt ): complete completion

The datasheet ( pg090-axi-iic, Interrupt-Status-Register ISR)
states that the bnb bit can only be cleared if
the bus busy bit in the status register is set.
So the iic controller must have recognized that their is some activity
on the bus. ( Start condition )

Currently the bnb bit is cleared without checking or waiting for this
condition. This can lead to spurious bnb interrupts.

Andi suggested to use an atomic-save function to wait for bnb.
This was applied for other waiting/ clearing functions, too.

Kind regards,

Thilo Zirnstein
---

RESEND v4
- Add Reviewed-by and Acked-by Tag

Changes in v5
- Fix timeout for polling bnb bit, set to 4us
- Link to RESEND v4: https://lore.kernel.org/all/20261118101147.3350796-1-thi.zirnstein@gmail.com/

RESEND v4
- Add Reviewed-by Tag

Changes in v4
- Fix timeout argument of polling in atomic context

Changes in v3
- Use atomic-save functions for waiting and clearing.
- Fix intendation
- Unintentional changes removed

Changes in v2:
- Unintentional changes removed.
---

Thilo Zirnstein (2):
  i2c: i2c-xiic: fix clearing of bnb irq
  i2c: i2c-xiic: fix waiting/clearing while atomic

 drivers/i2c/busses/i2c-xiic.c | 70 ++++++++++++++++++++++++++++-------
 1 file changed, 57 insertions(+), 13 deletions(-)

-- 
2.43.0


