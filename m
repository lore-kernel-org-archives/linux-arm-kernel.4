Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F25606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 21:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WIVhuHum;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6I59i/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=; b=WIVhuHumyG7hd2YgoY+4/rWldA
	7jAeEkuSw/3K1ymaloxuA0KU4vyAEtiFAek6ArhHp8f30+3Tp+EAGpWW66ANp/d9mXwy3vYTifM8S
	NJftcCPeJJHr2nvj+ZtP72cExoblI7h3maJhzKuHoAyCZCVJkRAh1tCe5kgCDJvFqajZMblpkOJP+
	07nELtSkdTkLwtsAFRP+T0B1ks+SjAVCUL0S6hJYWYBv5iwcVMeNn9oVLxCyGBgJK6p56XTysCUR9
	dPST+mVG/QY7nYoAx92ooOGONNAoYVBJUeLe0KjXRZOaSxp4xyjaRnEBSNJsIDLFI9GPv1SO+Bs3s
	p+TkRM8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2b-0000000BdvR-0V23;
	Tue, 15 Dec 2026 21:26:33 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xda2V-0000000Bdt6-1hPP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 21:26:29 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-3869865a304so2807292eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 13:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797369986; x=1797974786; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=H6I59i/4bEgkcMU6uyuYs9tWd59vIEg5t3qNbxxZmHddalWNLW0TWzzzx7tc+ZMGBk
         Crv9xdPYtoRXkKsVv0KAF5/FiiUQtqnjYmkNZvLVlM8xqaxGFsL03pf2oa5+IzrIv0E7
         w2ZDI6D9/SgK6X1IxDX/iEmsUmh/8M6jL6Zrg1Af3Y1fc7ZDDst+KV/3vU624bAYnGnJ
         dNL1DHH+yBNRG6AGcFqqWbdcgifaBnv4LLGK/87ICuHa0FOl+dcbw7spGbptREDom4vI
         ShSbTNkPO1okQOpUueLMbaApo3+l9oVDUiZcP1uskNVPDu3Pr3RQVITgao0VMF8LgztY
         oYow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369986; x=1797974786;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Mo5djaOkxa1bnW99B1xKFqbOXPW3O8oC31PSKSfnvc=;
        b=eDmx8rL4Ne+DNNlWCdbNSFMpmQIGfD6NgTmD97jd+cLU7MFMoEAppCBzPMrDLjfnNm
         QbRkWXzOYqEM/vA2EgkJXEg61M9EItZRBolUUDFsckRs2AzOj/D8t0KJT3rQ+l4FUVbP
         O7uAcD0O8fqnsRm+SyYMVVvvCgOUsSvugj8M7Hf6ZZJZikt9EHqRkuaSQN8J692qLoIg
         VGVtN+/oJJ1MNoZnfK/vF2hm5XxI7eLDSzK1ZHPldKF7/iELHnuFOk5iOLgfI3QGPdsa
         1fQYZGNksI5sq9i/NkxdRQM8fWUCWavVlPCnziOtWogBx4M5n7Tar5txeUjWEzj3RDsl
         qSbg==
X-Forwarded-Encrypted: i=1; AL+hErHpGiG4bRIhBPPpYsHcnNyYKXd3ZJicHwdYcwL8cHrJ6DlJcbX/av0qo66Wi7T3e51J9H86ggJURKjW6N318pGj@lists.infradead.org
X-Gm-Message-State: AB4q+uEkG0745RmJaBO8dEIZp6YYmlPNWhufN6oMMEfoGSN2VVhTT4x5
	J4MglBMia1cdSC9ULDZcGxSV8S1xd3cPneNw36hP//AnSQAqtu/2rBwmCeAWt8u23C2BhZCTFxi
	B1vN+uxEnt6BMpQ==
X-Received: from dybhj29.prod.google.com ([2002:a05:7301:281d:b0:386:b61f:b88e])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2201:20b0:376:6530:248f with SMTP id 5a478bee46e88-38a546462d5mr566065eec.24.1797369986086;
 Tue, 15 Dec 2026 13:26:26 -0800 (PST)
Date: Tue, 15 Dec 2026 21:16:38 +0000
In-Reply-To: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797369397.series_1_spi_aspeed.cover.elbadrym@google.com>
Message-ID: <1797369397.series_1_spi_aspeed.01.elbadrym@google.com>
Subject: [PATCH 1/2] spi: aspeed: Iterate HCLK dividers from fastest to
 slowest during calibration
From: Mo Elbadry <elbadrym@google.com>
To: Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
	Mark Brown <broonie@kernel.org>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	linux-spi@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_132627_449042_F2C4DAFA 
X-CRM114-Status: GOOD (  14.65  )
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
X-Spam-Status: No, score=-25.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

aspeed_spi_do_calibration() currently sweeps HCLK dividers from slowest
(HCLK/5) to fastest (HCLK/hdiv_max) and runs data->calibrate() on every
divider below max_freq without stopping once a valid timing point is
found. Because each divider overwrites best_freq on success, the
calibration work performed on slower dividers is discarded whenever a
faster divider succeeds.

In addition, on AST2400/AST2500 (aspeed_spi_calibrate()), a subsequent
failing faster divider leaves its last failed sweep value in the timing
register after a slower divider already succeeded. On AST2600/AST2700
platforms where aspeed_spi_ast2600_calibrate() performs a full 2D
HCLK/DI delay sweep, calibrating every slower divider performs 2x-4x as
many calibration sweeps (1-3 redundant divider sweeps) during controller
probe and delays kernel boot unnecessarily.

Iterate from data->hdiv_max up to 5 (highest to lowest frequency) and
stop as soon as the highest valid SPI clock passes calibration. If a
faster divider fails calibration, the loop continues cleanly to the next
slower divider, preserving fallback behavior.

Signed-off-by: Mo Elbadry <elbadrym@google.com>
---
Notes (not for commit message):
- Cross-compiled (W=1 KCFLAGS="-Werror") for ARM64 & ARM32 (PM=y/n) and
  boot-tested backports on emulated AST2600/AST2700 QEMU targets; not yet
  tested on physical 50-100 MHz AST2600/AST2700 silicon (Step 8).
- Analysis and initial drafting assisted by an AI coding tool; reviewed
  and verified by the submitter (Documentation/process/generated-content.rst).

 drivers/spi/spi-aspeed-smc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index e9fd9f3b55..8c7bdf24e3 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -1408,8 +1408,8 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 			     golden_buf, 0x100);
 #endif
 
-	/* Now we iterate the HCLK dividers until we find our breaking point */
-	for (i = 5; i > data->hdiv_max - 1; i--) {
+	/* Iterate from fastest to slowest HCLK divider and stop at first pass */
+	for (i = data->hdiv_max; i <= 5; i++) {
 		u32 tv, freq;
 
 		freq = ahb_freq / i;
@@ -1420,11 +1420,12 @@ static int aspeed_spi_do_calibration(struct aspeed_spi_chip *chip)
 		tv = chip->ctl_val[ASPEED_SPI_READ] | ASPEED_SPI_HCLK_DIV(i);
 		writel(tv, chip->ctl);
 		dev_dbg(aspi->dev, "Trying HCLK/%d [%08x] ...", i, tv);
+		exec_calib = true;
 		rc = data->calibrate(chip, i, golden_buf, test_buf);
-		if (rc == 0)
+		if (rc == 0) {
 			best_freq = freq;
-
-		exec_calib = true;
+			break;
+		}
 	}
 
 end_calib:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


