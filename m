Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FBE606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EegGhHSP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ai4Z6DFg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=; b=EegGhHSP+3Iwwq
	y5IgU0a/aOTO8eSKv2oAa3/Sy4/p2/tnBw2fhmSTJn/bpkqd+zbgYvBrSrLtr12A1n4CPoSf9RAfE
	q+QG5eYKwzmk5HCKmD+e2ALPwDHvubqCa4G/PjLRTPMtwSVTG5oeOdSgy7L5SUIPC8JcBqx5QkBMB
	sroGtLTcWMGGlmgAyztsLgXPSDNV2l+j9CBGGFD0zfn0MhZGBNu14DQBYJtcpHblwWaeI3IF02Hdh
	4sQvzmLXUxyR+xmawBP6MUPrYx6qLeepZF1f6kE1hxclPoTltZi1ngXF3vz1ymmLcwpa2oYVVbEFH
	cXoZxoZUU75i14yRZ3LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwh-0000000D4H7-3FBX;
	Wed, 16 Dec 2026 09:05:11 +0000
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkwf-0000000D4Fv-3XEh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:05:11 +0000
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso1174569e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411908; x=1798016708; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=ai4Z6DFg5M6KZMAZDB6H6cGJSRWFgwh/lGRjKuVPYQ2I9CCFWNaOb9PUsnc+IcUk1b
         HB11YutFHGRkIZAVeSET79kNJHmRjJmuwIS6auBZ70ftEvUiAixESoGJe35DgNRzLykB
         HYjo+FgrpRl7K+uOgTOfDaJ95fe559TOVGcLRjT315fORWs6jVdLnJMXLxH1t3jOEJlj
         pIBlPdYSNRWl1pgnHV5h9YmrKxmkDexstOUK4KxG7nTL5pLNL4Hy2Jqxz6GY8pAgvIN1
         vrCEckT2nRrb4TmLPznTdslGllfSL6L08grB3tbwSIVf5sipsjtohRM0ZN+s+shJ05/i
         DG9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411908; x=1798016708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oOZaCyOXlEfMD7mFlz8J5vqRBduFVqg1O71RFwwjFHQ=;
        b=gi+ERNUSKDjN+iqJdxcUX254AvqTwW0UiT75aAhu4jwUXKKeycWENtzrtPucWGNtHe
         4E1B4fL2x1wyQiATaflDFe7SCXHwDpZEfuOCjKwizrS+dKnQJYOnieUcdkSPYxTbHU/K
         dpx2m40QADaOhJguX7Hm3dQn1RY6D4gshah514CbMx6xUOD3JyMtoe0Qe3rci1lErRG4
         tK91a2v4p5NPjoEdzIflYQibXN7RK63atJEAyZ6jRxGxHEqT55jgRMNIQ3wBrxFfAM5h
         92389neIUKGj+Qro+y7F17VHcb0uc52f5rTYJui4/haxF4X0OqiG4PHtD30bE/t8dn7C
         BA2w==
X-Forwarded-Encrypted: i=1; AL+hErEbHdn9rCK97iDYDbGxE+ZaLwi9iXuTRa01KDntuGxGGP/jrl1w+gSIob2mBXM5oP7eFGqJa/iCNBq84S1wbjDN@lists.infradead.org
X-Gm-Message-State: AB4q+uHmkO6Fplctc3LbOlPfOqX30O3pT+7CvNlti8W3KEcfUgmSzFG7
	OZtoyxTBxMlSjp+8snp8O5nFKgUxo8Oqcm8qURRzIilfX2FZukJ+KFTb
X-Gm-Gg: AZFdTZcBvoqK9zh9HUU57divLgZHwK4VPDuER03EgUgmbRl5ZnAeDJa+0z3BzZByJix
	xMfhTw4EYuhMgFeIjDr9BOJd/h0Okiyv++mthSlbD8iD9BfgAWHVpja9PgszyW6aTbQOP50QcRS
	b5UCRG0zQlakM5+dPSPfNWIipWS3XXWts60nfnvm+g2Gr+reX/VTBYukxhDpPKFkn1zBtlxT0PB
	8RYeZeDU1D0YfkDzcdnvV4evwDjUSTYV5HrD4TWpnQooie+mG50UpQ4LoW+IFxNsANprhtv3p25
	TSNVAzs923WrwCkgQxih0QOXEno9PAkqsZvy+KWuVH3G57VxCHsmbqXP080a/wGBeM/nxr48Y1+
	PKMt2Pj58tao79K0Z7j3D2u6liGyLfex/ueqteedkeDo2oaHrqS9VdkFwWiRHOR4mc1nBL+oVJp
	CTPpayKbAaJONONwLPrxP1NvEVuW1be03FjrPVUB90t4SMZs88Fuqz2hc8UeSsB+beOYKTFy1Nl
	NshNcjcze/ugGtN66mB5h5m1XxF+qhMOLFak21vWKtnQeOXwterTCCLMk10pNmoRnm4oZgg1XXb
	0r0gt9+vMJMMnQ7fm6TBuIJoHYkv6M+g3cntIOc1ytYknLqCyQeIdZuIX5eP3sc3zbfSKVau7uE
	=
X-Received: by 2002:a05:6512:220c:b0:5c3:b83e:c55f with SMTP id 2adb3069b0e04-5c54dd34912mr447331e87.35.1797411907561;
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:07 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/4] spi: msc313-qspi: Stop the FSP command on timeout
Date: Wed, 16 Dec 2026 10:05:00 +0100
Message-ID: <20261216090503.1033030-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_010509_904300_6820B05C 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When an FSP command times out, the driver clears the done flag and
returns, but the command keeps running. If it ends later, it sets the
done flag again, and the poll of the next command returns at once: the
driver then reads the read buffer before that command has run.

Reset the FSP on timeout, so that the command cannot end later, and
clear the done flag before each command too.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 57f9297e2b9c6..eec3a90b471d9 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -147,14 +147,21 @@ static int msc313_qspi_fsp_exec(struct msc313_qspi *qspi,
 	msc313_qspi_fsp_set_wbuf(qspi, buf, wlen);
 	writew(wlen, qspi->base + FSP_WSIZE);
 	writew(rlen, qspi->base + FSP_RSIZE);
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 	writew(FSP_TRIGGER_GO, qspi->base + FSP_TRIGGER);
 
 	ret = readw_poll_timeout(qspi->base + FSP_DONE, val,
 				 val & FSP_DONE_FLAG, 0,
 				 MSC313_QSPI_TIMEOUT_US);
-	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
-	if (ret)
+	if (ret) {
+		/* Stop the command, so that it cannot end later */
+		writew(FSP_CTRL_EN, qspi->base + FSP_CTRL);
+		writew(FSP_CTRL_EN | FSP_CTRL_NRESET, qspi->base + FSP_CTRL);
+		writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 		return ret;
+	}
+
+	writew(FSP_CLEAR_DONE, qspi->base + FSP_CLEAR);
 
 	if (rlen)
 		msc313_qspi_fsp_get_rbuf(qspi, op->data.buf.in, rlen);
-- 
2.53.0


