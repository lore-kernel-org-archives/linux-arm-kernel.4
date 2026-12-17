Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40EC606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SogmqheU;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mTGG9EC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:Mime-Version:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=; b=SogmqheUoF2g9Ni6deVsiQJ+2P
	WM5Fcv8XHyGMQvbnMi5i3JerVC9/0yH8Ef6Aid38j8psOF8ko9zzOshxCpxpV5qg1Ui5lCE8XO1Uq
	O3THJLO3ypv1Z8Twcjmws721Z3KbKqcFYHqGTW315+a0AmdFG4jsZziE+Nf2gE75s65jCJzcQU9UD
	P2nQLYybtPt24g6zYWB5rk84X0A6XTz8m+6KSImn0CW1xOyn6BWT2xk+eCh9l5dieWgNxKYk9zBID
	oau2scWPi8Szzm/bQXl5R3uE+f+xP/Eb57FZwNXEG6WbwKO3gHXKxe64rAQdgkmzwh+2sV2CQGHnA
	JeJuPbcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0G-000000002t6-23Ob;
	Thu, 17 Dec 2026 18:14:56 +0000
Received: from mail-dl1-x1246.google.com ([2607:f8b0:4864:20::1246])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0E-000000002sU-2GxT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:14:55 +0000
Received: by mail-dl1-x1246.google.com with SMTP id a92af1059eb24-1b5d6036854so2650053c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531293; x=1798136093; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=mTGG9EC0fvOY7QJkenvulF+RpjpeLQynrGwWmnmYZKAWeRCwY9n4YjpGXwcH+OpOhl
         Ehb6sh1bXFu8brbQl/alZ2inNTp2Kf8HZ79X0xDLGNaDaeD4P1t5Ihc0fk23EJuEGPQB
         B+OmhmRK3wQIA5+ujBxPdlbL5Do6ZgStVbWI3QGJC3m4l6Aen6GhPOWUHtpC84z7VXwo
         mrme6Ywo4GasjgOE3tb0DSq8nXT8WLN1E2p450rHDkqtTMAf9wDA3UmLh+BcsLG0jIRK
         MTeeKdsv/Iu1iB0hFxwvrB6ckunj8qnX0OZ218LNmSPl5jbiGl1aCEqJjJv5pH4RVSMU
         jInA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531293; x=1798136093;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTQ7gztaTwoSNok6J9sU/WYVv/xG7xewx6Yizzy3LTA=;
        b=uFZb68g1SGL1NCdrlK3BWVo5DYEF9e0OOOpqFCmj/Fh29TWn8g64UdvQAOWkQ3Rsci
         Td6u3yP5o7FJYkUeR8QXrl5Gy9Ux0UKMJP5Dj85JVMkgCHo9rogLFnvb1T2cBSNgQvla
         jGL8wUkPMT23WtQDJJZoRotpAFOaDMYWMdPh3t/eSIPJz6fNbA9TZJzsk2h+UOhIt4sI
         /xDxEgAvk2bZiIyEF2U8topFq3q6pGhSzu2ugZARDcG02YG90A8x1MWy0LqgZa2ioPQ0
         nhPegWBymffAmIrjKf3omisRiRdFXBWO5Kgs603bYUk/QDj82odBGj+rg1sT4rukt+0H
         6prQ==
X-Forwarded-Encrypted: i=1; AL+hErEerTKYnxCCJMzUJKi9cRof4INYEuzirBc6Q4fuqv0tKEoiylBAwx+cDX1rSsnydLXdO/5iw7WK/utyoooWJ524@lists.infradead.org
X-Gm-Message-State: AB4q+uFOVvut1BA8wDG3uV5hxUgW2L+OZyllEBs/90GtmMSNRZedv92P
	mCzjPSxrY2g/I8vhcT3yh74CGuN4qovXHivOb0aiWmVWGCLjEYwtffBPlfeV+yquMxPFKPrY1U1
	EXaZ7d3OmbnZB5A==
X-Received: from dlea1-n2.prod.google.com ([2002:a05:701b:4201:20b0:1b9:56c:17f9])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr2410931c88.12.1797531292874;
 Thu, 17 Dec 2026 10:14:52 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:51 GMT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Message-ID: <1797531291.series_1_spi_aspeed.v2.00.elbadrym@google.com>
Subject: [PATCH v2 0/2] spi: aspeed: Speed up SPI calibration and avoid wiping
 slower timing
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, 
	"=?UTF-8?Q?C=C3=A9dric_Le_Goater?=" <clg@kaod.org>, Mark Brown <broonie@kernel.org>, 
	Cooper Huang <cooper_huang@aspeedtech.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_101454_580084_4A4453A2 
X-CRM114-Status: UNSURE (   7.82  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series updates spi-aspeed-smc calibration to:
1. Iterate HCLK dividers from fastest to slowest and stop on the first
   passing divider, avoiding redundant sweeps and fixing a bug where a
   failing faster divider clears the timing field already calibrated for
   a slower divider.
2. Use a single 16 KiB read pass per grid point during the
   AST2600/AST2700 2D timing sweep instead of 10 consecutive reads.

Changes in v2:
- Patch 1: Updated commit message per Cooper Huang's review to accurately
  describe clearing of the slower divider's timing field across
  AST2400-AST2700, added Fixes: eeaec1ea05c0, and added Reviewed-by /
  Tested-by tags.
- Patch 2: Added Cooper Huang's AST2600/AST2700 EVB calibration timing
  and grid comparison results, dropped the verify-and-retry loop per his
  suggestion to keep the change minimal, and added Reviewed-by /
  Tested-by tags.

Disclosure: An AI coding assistant (Gemini) assisted with drafting and
compile verification; all code and commit messages were reviewed by the
author.

Mo Elbadry (2):
  spi: aspeed: Iterate HCLK dividers from fastest to slowest during
    calibration
  spi: aspeed: Avoid 10x repeated reads per grid point during AST2600 2D
    sweep

 drivers/spi/spi-aspeed-smc.c | 30 +++++++++++++++++++-----------
 1 file changed, 19 insertions(+), 11 deletions(-)


base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.98.0.rc2.307.g244b56dba8-goog

