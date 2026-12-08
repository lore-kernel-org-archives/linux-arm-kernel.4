Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88289606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zL7aiWGu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=loLes2fc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=; b=zL7aiWGusG8Btj
	xFK/vebmQRh5WuvMafuA865NBfsRniQcyCf1AV6H5BIyjGALFAVjG8cY8dp3lTLlKWHKZieaiGkTF
	T2XTdOwe/EYbAKBebyQFFyHqbDPasbRxjohA2PR1ELwAOSFlSmGFmUlC67tw4Xs8BPxgY/N6lkPOp
	sdItYBq2mc0vrHPzPmqsSmXU33uXvR9O2icfRjZVG1j99TSQXKnqNpza4R8w7K0LZGBTVBt1ddNAM
	8AdGLSq9eeleHGGRO0hNIb+ayV9KFrhIKnkvd6/+DaBlLb4DGFvQ3L/ouZ24dO3IY1J4EMP6VmXbL
	Yvl53+X9dySgrKECYPEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeR-00000009w1X-1ycB;
	Tue, 08 Dec 2026 18:10:55 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeG-00000009vv8-48Yu
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:10:53 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so55685e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753441; x=1797358241; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=loLes2fcKXOnXfWHtldsdtmNijuMSqvJ7t4V+tYxi33ZXDZ979wgexpj5xkHdEBq4+
         heC5N/Lw2Y8slY349F7llXQM42KGVxFVU1ONAZO/wddHRLHfSP2QUA5WY4Tnd8kWhZmp
         QVHjT3mE0wPkXZ9iWNNtF+Fseo3xspM6X5oU1NQQ14qjYD7eDHpdNoWabhaPfX1R7So/
         6Ypve1HgWuKwkUhE2uuAI+OG0uvw6Lg+ae32loYWHox+J8btVfhAWm9NEN7uHTpkGfJL
         cBs9AVhvB8oomhPqFWEiErAN8liogV4BeGK/yq0zJ5GKJqkIn5fPip7+AaKdDAD7Jpm/
         BB4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753441; x=1797358241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqpmE3SlAO2bE0PwlVcZTuVB7jyIT4j/vHqCuf7TB98=;
        b=vSSk4N4/v655+QQ3XRZIK7WrZ0yCMzok9QuYRIyadbMo/16OjBziFpJ74tdmr79g34
         VuQGKgJA3HU1rSKdQ/YQd+A2vCQ/uO6TM0Kf1uiP/tYTIT8UMWB98N1sNPZDJ6JJlhoj
         cjKZPZjJguzbxw4SWVLwh4ThVeaBJQRqf/rHev0E3JORBdvf+s1H9ZGcC9vHL8Q1Ty7q
         8b/syTyPesW028c+9eL5JbPbBe9FLtD85o1kgJCInVdVbDB87Z0k0OqsruWCWavfYdc3
         TG3ucGJGhoXeZpzvgWJR3PFT7XC6aADfFjmL96hl94npgnxp5iyfLhM2GyU4CJxUp7H5
         2hvw==
X-Forwarded-Encrypted: i=1; AL+hErGFdeIM8jJ1/EOAPXW67ZoVzPgKwRKhClEDQQQl/B1FQXMgLjHDqWk3Obf37ShOdp9NsE0d8EfziK9mw1l38NMh@lists.infradead.org
X-Gm-Message-State: APuU4Z/3Fy1ABxEgV6Sp4flcYy3TjHg5jf77EmM0zh9SQ4Qf2mFrcR4m
	x3DXgyuMQarAe+NyqWQi4/v2v9koOHWdUszcHoYqToe1fqaRXyiFwTU1
X-Gm-Gg: AZFdTZfEuIHHDlYOucJJmpGcmgNzoHiGQT1hjZjhHGjK70LpmbC0WxhMdTVPsB5tI7X
	UOq/YmUiOqE6exKT16x3pGqwJQ/gBov0KrDu/6JZ+vQFfuZcQjF4RmadK0QdaZa2CDI5v+Noi+B
	poQnU+cIIhEfuzzq+SqpovBgidZpk6q0PPpxXqNVADjUnb0M8VyIf/cTyMOBDhFGdBRcNL3Y7TR
	o2zfJWSzlzYmSc+2nNdihcKiOHiRoG+uLz/W9Kd61w9fhYuhFkvpkvsUKNsnBv9HXIP06kFUTZ2
	xPN9mxy5n8vxypH4T7aqkmn1ulUeOVbgAQrMqxcxIt0fi1GDODFJzL5XmCWLHUOS0As3KOm9Puu
	by2CEi5024qpLVZOwTw5aqGdU1Jbh4iiSFqwQisjp0S4dbDJFFpsfb0VfHxNiWxhRyghXpRLS0E
	h5C9F2NU5YPEYFvMg3k+Bh+i8VUnPxBY85+lui6yeZfltsqRFMRt+xODohtGiWK7gWvynUSNMR9
	rVBzAMnSoruQIwBbsw0OPDdTFcz9SLYgzHc0dDdvApnd0z9+UuE9uLw5Kxf42mPUnipLIviwRP0
	jWRVMyXjEAItNVYelB15CTb4ZMtfr0ejlrw=
X-Received: by 2002:a05:600c:620f:b0:4bb:e25c:e9f6 with SMTP id 5b1f17b1804b1-4bc0ed34186mr3024115e9.30.1796753440675;
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:40 -0800 (PST)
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
Subject: [PATCH v4 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Tue,  8 Dec 2026 19:10:33 +0100
Message-ID: <20261208181036.1795541-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101046_630718_F96A9803 
X-CRM114-Status: GOOD (  12.35  )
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A failed DMA transfer, such as a DMA write whose address is not
acknowledged, leaves its status in i2c_imx->i2csr. The next DMA read
then finds IIF set, returns before the address byte is sent and reads
0xff for every byte without an error. Clear the status when a transfer
starts.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..f20727ffb5ce 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -1657,6 +1657,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	if (result)
 		return result;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
-- 
2.56.0


