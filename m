Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE00606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1sRlKGah;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgnUJRyx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=; b=1sRlKGahXdwbAja0LH642JgDT0
	ISXf1TzHn/lFGr9VOqeHLaeOmrTt63Y3CQv6us+pNZzb7TMgf4LNzFdG9r5lr8XyaEagPEf+Xonez
	7zDvsDZOBfQiZsylOJMCnyWZKUbMpJ/U19hOBHRq90kGTmiP8ucPXfHNz0mNIVUp09G64nCsBoRGf
	CBaiK37lDd2r0egRN4yDirSTKV0+bsn8fdSFpI/sbLfT4+siqKID+QBvfrwlmXOqtxb0B+XdD+Rpb
	NgRdCeedQEFmGHgNKODuT3xp3r739C54N3DB0ce0irKYSDiy9mQSb1QEo8ECnmgsD0gOCNsPmP5HC
	B7BF+hHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkr4-0000000FMh9-1pZg;
	Thu, 24 Dec 2026 15:35:46 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkqy-0000000FMeL-3KnW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:35:44 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1721413f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126539; x=1798731339; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=FgnUJRyxOpxTHUX6dY2rm8msWW1AyXL0zZTj34rCERrlJ/yW8Dz5KDntH2wu+Nr2v/
         yShamsGwYLGrVGMkcuxUpTKjlLa13TFktax6Y1Gwj3vw4EFq/LXVdgJfrB4+tc0KC0Gj
         oa0oqai5XaWajl6aL6eB+W9rz94I1BdJ98oXIWxTFIDyD0m+rXcF/PZo3361FrpItnmy
         ITTwtJFJfdmaN7/NSwRqr0E6kj8YanYXBX128achlrzOnF5XmbJ1NOeDyxw/uSuK1uHg
         T69PpjF6q4fbBXYN94Z93bUGcPL+0AvwZfGQCHXyTcnG9x/B+5PtxHTUO8cRQOPIU0WM
         1Diw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126539; x=1798731339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=0P4+1kURVgEp4PgG4PNqUXhIHzdGlt9ICja+m+mZgZllV54n+Sn+RvfYjyH/lWn6HS
         DkyWOC/kcjzb0etrxCtFoVRr0mhKOGMrpIwak+ho3MRlmJfm7PVok1aymi67ADUGetRy
         KwvDz045jMt90OSG/mPCfkgmrukMaSqry1eLl+zYDFHIbx5uql8AoJcyMPBqJl90YltX
         6QFLzxI7sX/R0l49odgtiwxS4nimI918dhkE10K5NXQdcyesFckQaK3kqdoZHzYK/wuE
         v9dtLx5vTsFK/p5A8C4tP1cMcElpdZCvDeDz1Jc5KJ3NatbuAYcgwh+hbCPVzt1y3nNI
         UFUw==
X-Forwarded-Encrypted: i=1; AL+hErF2FP8ssqeE6zpT3MVAevXxUS7uyejy57IbltZ6hh4GZCDa6Ni3PcfqVAignCQr/99U7cA3V9uAvJ5FFdWgMs/J@lists.infradead.org
X-Gm-Message-State: AB4q+uEF+8ZT9HkV+ciizuwns/2ooLrpHLHdi4aWI5PDSLpAme3B+T+l
	Z9nojFDYPi213DolpmE4bgdmSRRgfEElJLInGX68utOWqCSl/DOMx+Y9
X-Gm-Gg: AZFdTZcx5OfByKBdeFRPk2hGNajEaE0KG35Lc6zaLc0umANCKj8gMu2nWO64umdsfHu
	fFpDV5JJVqajtCdgdI9zNSGVa9Xh5GdQqfZ+DINH3dOIgiuKaMKDQO0Ay6HVwXZE9VQkEQj73cn
	JkW61clk9/3KCjWxVxrYSI+WHuwsv/tDn0O7KLHGKRb1f/IUfM1Cz3pteqw8ATQSt/wopablKES
	LU16pvjEqtz5bacgoYCbrDCdGJUJlvLMdLwDq5Z6Gi/g5XYSbvZoe5L6Kp/8MynP4g8XLGACIS1
	rUltcNQgImsP6h6qtZYg3IgCqbsxU7RZCDnBjAP5TM791d/SW4HKM3mUQTwoYe1LmLakXZZ/R48
	iwmP8s3yi670sk+MqwCfmKrMJifettHyGZAKdLz7vU1UWXHbyrcqu4thJ94drwh93ciLKvf+a8Y
	t2EhCd1tE4vuNsnvCzgcv+h21XjBhb6U2FRuNbTd75xDOeEpzgWEkdsTI1HvCjLjiXvbIfu27wa
	gvtrOXJJYJTARCwSg2tisFKhFu5hrHPGM6h8JjGhKqaO+m0ez+MZOU0te3dmyvfe/YI1HXE0xZo
	pm7Nt/vGP3Ea5avSEEpllp63X/YjPfZ8ZeF6w8ddkt0u9CZht785AGMlFgU6aCBaxzWg/w55M9c
	K8Q==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr16111342f8f.26.1798126538821;
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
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
Subject: [PATCH v6 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:35:35 +0100
Message-ID: <20261224153537.321345-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073541_777842_BF0A08AE 
X-CRM114-Status: UNSURE (   8.74  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 77 +++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 19 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0


