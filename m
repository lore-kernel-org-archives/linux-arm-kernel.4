Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23952606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 10:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0BNUNV2;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=gwFA2C35;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dZy9v36v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=; b=I0BNUNV2YZyuIT
	z1Cw3J+XcukMvBcHpicpbdbWbkQAhvD1XMWRXjvqNQ3L1SLoLkVgUJCx2YVKDs+HVnw2TdCjGuFJD
	sequc1BI49bVK5BcGnWgfp3EnPKTX+bkvs+jJXvHfzL8PaYRwkTIcrq3IqW/RI5YUeb5ZeTjukiy4
	/aL6vj4VIwVr8oFwqkcEmP0w+hPwOpehL7ptdUHPFjS1B0Wijl++r+UJXboptkVAv3uULsNDrzyEA
	XJ75+pLKU/7WGlVSLfVC63OAketyxhhVl07sFaS9VPRHpMgYIFrbPNfFJqvCIZwkAskbhknaKXDrs
	0liXHZ20JjmxepuMsHMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwTp-00000002PCs-3iif;
	Sat, 02 Jan 2027 10:36:57 +0000
Received: from fout-a4-smtp.messagingengine.com ([103.168.172.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjwTn-00000002PBq-0bZa
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 10:36:56 +0000
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id D75EFEC02CE
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 05:36:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 02 Jan 2027 05:36:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798886213; x=
	1798972613; bh=/Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=; b=g
	wFA2C35ays1wD87WCwbt7PM2cVEqRfQl4h7vLEu1P01aWhBQiP0VydQhFdtyuJev
	vX/W67t1pYHIBu6Cm+FtivhQYIxDnsHwyLU9detUEpFM0oqFeM2TRzhU26QKbUjN
	QEtx71SX34yzMiJYkX277HESCEZwnACz0S/Bl/9f/Lr60YPJ98M7nlr4Izk6MnJK
	3Hubtt2CSd9wB7sScweWhbXeQ1COmmNx9TzA/UjdbiZL4w+JTOfTHjrTkqNtbDL9
	2V/YD5H2AnW+rLKANimPbGMCorayuz4HUpTjdEJ+9SzZhPSieNOH3GW78YY9HK7i
	xEXVcKeoDPDGu8Hp3bqKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798886213; x=1798972613; bh=/
	Hfw6xruKVcvBFECZMqtc/e4Xg2P1RfvkX7fkiX1n4A=; b=dZy9v36vtt9SENLIZ
	TBHldyR2g73/k0asTdZOHHOlKRebRPiRyu0NwbGrOmdGJdH7jL/23ER7l1X38Jho
	sMQgpSOrSwRda+gEyV+/3FdeqtjClDUCHMJ+SpadsKwwSfWOu+6+V6dpRTJl3azR
	wh02pm30FLR425kq58lD+fwtzAPfq4zoCgeuLGgjarUhrv3X4DTEys7bAlUhL7ZE
	HoTfDQKEjGxkjsKAAYsFUoEnCHT/IZxLYAK89mcT6toxXv6zEuv0nfJv0fA/BPeU
	G5+BW7Kq8E3mvwrL1k4xTHCx4nXUdBlgHr5iRFoLw4GiByaW36c+KRsIKM5sv6/1
	FQ9Sg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886213; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:rO/nySR92OT78T4ACRJLTvC8wLs67xNR7fb1mIuAQUlAb7L
	+qNvCO5WWq0FnKliTU6uY45g9YUHfQX7PmJZjJ7TfdEkOKncUgjCs2fovLRWQe6W
	4mRYqftU60DODaaBghFWNIMhv0hl6J27rPLLXAJTVDqop7SRQKs5XsuabcidnjSs
	pkRyp4FMgtWKrcfBcFASPvDzei211r/XyrwRnS7kM7y6Dv25LegwxyP2Rw53rAwo
	JtnXSVkrOPAGjDbJcdiyHYt8WaUvEdAOF35vHB/QzwPOFK0xTiC5OBXXwn+D/Zpc
	2YcdNUucWe1Zgm6/7rkiplE7HWj7tVlP+L/Sr1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2QSKjjZd+VrYFOjOpI64M5cIqLOCDfudsPaHbmjZelc=:fHxH4GrGME0nVbANTfpJKORm4ALxvZ2FH102Y5OsCIE=;
X-ME-Sender: <xms:RdM4a4afWoCZliWsC9-c8RqlBjcZq9YxY8CHotPOcq45coE-nEeTCA>
    <xme:RdM4awy5MOm6kyucqcrbzajlb5sDt8AnYiWS5YZELX2_O_QGXe_rQ6qXR57ZCPshn
    ivw1LOSzuM0izJ8DhSpl0TRpM9Q1B4No_T4gU-ryRKv1xgFywJCAbc>
X-ME-Received: <xmr:RdM4a8eigdEMKLDAMCtyIq1rFzDy0Pwc3g6F1NDmBybwZYP-qRBjykpDlv7p5wlJplXr7LkKTvw_eLvVnvZOUw>
X-ME-Proxy-Cause: dmFkZTF9u2lbhuo5CwsYlMtkjK9t5VsRRKDR0XrhhaO/COcsOCKNXcoqazzxSrXIj8xwDr
    wuoiic2C/mxHAsgEemspP2WevueFnMsaYOwXoH46w2xq7WdztsrnGONohscYIFJliRCuG3
    XBoDJtwoKrpzBYt7FGGduv6tNqOdUbOP+jF2eYkZ3+dk2NeikdigSxg7w/nAOR5w7/9XVq
    HrLWwWl22jghMx6gOIc3PUIzN9Ri4caXEk76jGXgt1EsnV7a9Db57K+YtqHLw+7XVCEcsz
    6egfbNU8aJ3H4ugO7Og86bTKVnJoZ5Y4x3Zt3gx7Iaz1Y5m4m3kWKrd4phcXQU9arqphUp
    LRq8Ebu1Vh/sSnewa9Be7sly6iw1kFL4E2Cq/5Hcyxp5x7nszzXgMEOWjtTBIUDP99gqA2
    vZAdm16lgZp+DdeeksSJ2mpV4VkMj3ZVFZ9NkAQhUqw1/+i6H7MjdRcrAav9oy2CSyQe4/
    sEHbmIfYAEoF5jilgYkb7kzy2zrjOqGgMXxYkp9weP3xgqdv9ig0VX4l9m5m6+UB0p0jdw
    QiXWm/bVMSEu8h7WhBomaJdHj3xh2uD4vi4F9eG+/Ta3ATOQqarFvqKQgCMoY8ZYyYLbsW
    GPSGH3/6gE7wEyiSzbgyorZWH8Zn+J/xTkO+AFBYKHTzpJVtRZL0poAA5QAw
X-ME-Proxy: <xmx:RdM4a97aX9eZ7N_ajxoAv5fVSYw-C5fjG2uCRMJc7QzQnzkT6vSn_g>
    <xmx:RdM4a5IqlH1d36UMo_y7AqUU8eZnS6OSV8-SwQKDXZzS_Q3_HOzXWg>
    <xmx:RdM4a9yPO2hBFDDyFphmrxi_mOZnuqyEWHMFamvvvFSb2zcvCSNZww>
    <xmx:RdM4a5K7UEL8ybABPQiyc2BKqPs11PixCrB6X2bZ-HKqautyg8jOCQ>
    <xmx:RdM4axZA1XhZaQ88D_GOP2TSteufddz0W8ZvOZTCxatXJ_Zq_ry46wNf>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:52 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Subject: [PATCH v2 1/2] Bluetooth: hci_bcm4377: fix completion ordering issue
Date: Sat,  2 Jan 2027 11:36:42 +0100
Message-ID: <20270102103644.350119-2-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102103644.350119-1-anisse@astier.eu>
References: <20270102103644.350119-1-anisse@astier.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_023655_254247_E00E24EF 
X-CRM114-Status: GOOD (  14.26  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update fields before waking any potential thread that will read them,
and could (very unlikely) read a stale value.

This ordering issue was found through review of the surrounding code; I
did not trigger it in practice.

Looking a bit more at the history of the code, it evolved before
submission, and initially the cached values were only for the interrupt
handler, so ordering had no impact. Then they were also used elsewhere
in the code to prevent costly MMIO reads, and that introduced a
potential race.

Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")
Signed-off-by: Anisse Astier <anisse@astier.eu>
Reviewed-by: Sven Peter <sven@kernel.org>
---
Changes since v1:
 - picked up reviewed-by

 drivers/bluetooth/hci_bcm4377.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bluetooth/hci_bcm4377.c b/drivers/bluetooth/hci_bcm4377.c
index ab5a593ec0ad..6a7d117cf23e 100644
--- a/drivers/bluetooth/hci_bcm4377.c
+++ b/drivers/bluetooth/hci_bcm4377.c
@@ -849,9 +849,9 @@ static irqreturn_t bcm4377_irq(int irq, void *data)
 			"bootstage = %d -> %d, rti state = %d -> %d\n",
 			bcm4377->bootstage, bootstage, bcm4377->rti_status,
 			rti_status);
-		complete(&bcm4377->event);
 		bcm4377->bootstage = bootstage;
 		bcm4377->rti_status = rti_status;
+		complete(&bcm4377->event);
 	}
 
 	if (rti_status > 2)
-- 
2.98.0


