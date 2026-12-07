Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961D0606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BHQPEEed;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug+6HPYF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=; b=BHQPEEedcGuTa+
	jnXrszdWnN1C8G162GcAq7cFDtoFSwCrgR41mr6Sn2lW1++TCFHY6VaZVe3Ab0GxtoGmtJ29wWp5I
	qWKOf+FPBwmG8xqAHIzrGHwr35qG99b8gBBa+giLDQ1gAdTZAN6bHePiJTV4RyApm2SjeN86A5bBr
	X6Prd4kwmEmurM/KRmXqrF5aRHFXm/QSIgvgKfMJojiTrjgr/39+xQbtREwefNVT30LHhbQwrPjjX
	JAotRBqq6y27sxP534kkdTUt1CiZvbzoKwpDwb+f/yRH3jg5jlVzOvqOB1MDuk0vHfodeMkfxa1UW
	X5dehrp8HJkKZ2EAxFew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRL-00000006feW-2bGQ;
	Mon, 07 Dec 2026 17:23:51 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacRJ-00000006fck-0uXc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:23:50 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4b467581b98so28457875e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664227; x=1797269027; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=Ug+6HPYF/YRDg9T0eqoPDN1F0qPS9vAT8CKNKegdSLJBu3ssypnH04BdqGLsEVyMhE
         AvW2aPHi0xLX13yL7cSfV+K/GggTRC0NIuKtW9mO+BEPpWO4JNLo6zMzu23rbB5hM6ki
         gqM+KOByr+SOYqR5l4yVLm863gla4MLWIvA7ARIHdQ6erqadz6jrx0nETzADleVELssp
         AHYaM4JWR3/qu2I+RBvJYqI7kImBsWCMVXxZq+t6UrHXHVVjMQheR3FQ6O0SQKAnVRwZ
         Qvg2IrbtQInztSN+0jn8tKfuCHRscdk2KKA9Jt838l9/K20FZxPAU+P7U65o3htS6+1l
         BU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664227; x=1797269027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nRRE5j8CL/SbQkBqML/Ja9zkAEC0Fs8sb/yIegoG+20=;
        b=LcIDzPgdDLnqJZumudND0yYhW1GHx3ubB8yUKQTpUHX0ZkIJnPTOVt+BwG2yp1S59c
         40zazb1xvsMV7jsw09AAkQ9P59PvLQAKBrtXqJRvX2kubHZLaAS6d9EDtFm5MOAH/MAL
         upx7JcodfhABbN7w7BW2HR5A9Zp2uvEuj4xg+bAaXR3jB2isNJt80aiRGiKzz9eFxgyi
         I4IfWev8LH905FlMJ/HcT/+yrTYHaxJwjDa1VzpcHB8Azuj/FGcBQAFmohejJic0LvXb
         jXCaaOw6N5FrY65aXMpQzHa/tnI7bxfH6HM9mpN24FGWbWwUVgKnarqxXJ6ZsyFpnBZh
         1bYw==
X-Forwarded-Encrypted: i=1; AL+hErGIWjnxd+AgqnZEsHC8wqo6zkf6qF1RrXVYFPhZOyhAKNT+o3OXJ73TKeSGlRzh5da/YMtHU8HQznAAqcDBBYFJ@lists.infradead.org
X-Gm-Message-State: APuU4Z++sUlI3wxXST4ZyeljeTCclanaLnajW/baKpFkVZTIXmU7dGbN
	inCa0HP37LqvGOOw3yoG4O5QZ32476vG+CaL54f/z4kZMhKt4ujVnupU
X-Gm-Gg: AZFdTZeCmP0c0CvYAuVeYKNBMW0jonK64bZOvjIqlfhWbgd6dTPWp9mXuJAWeZEs8SP
	Q1e68t85oa0P5ihTfearXO/hC2xKX3dEWmKNhirPq7Ek0yJZq58Y+JI+j4YAIM3OYwTsMZU8rCT
	/7sYKvsrZDrUqvZZ9VODzexgrAjMHb78pbimBgFatYfwcF3b3OBTGSJqUfeWZN7QRt1aGFY5lE0
	b8djSzauSpstTQ1ouytK15o0zevWaQ61eO5gZTpzrb7N6pWNwAEuzUL3czQ31m8y0P3XmbdMQDV
	Zm6vsOMEwbxaHb8GzatvkhddS4/3n7nPrQLbwpF1UKEOJchXDZaiYCPe/towRzkCj5c5bahQo8R
	yCj3rBKYg+zZpQPOCWu/5FyUaY5kRqMubYFOhW+GEn4ww7CPstwxqPrcR8/N1ZkpPwVWNf56+wl
	XUSKmDcFfi7HNqyMCIqt4uz1RVoIuZmR3sXAQVn6jNlrmraRY8r8DG/P47ZaNxWki7Qw0vk2X9D
	wFqBt8/GIlQCMy0LrQ5KkhU1RlKHuBeeqxeCFjLLVXOk05o0KJxaTlThEhXImB7+heQJAoBjyw5
	uqgRbOjKf/m+KgeGEQOQ/lbFm336vuSEc0s=
X-Received: by 2002:a05:600c:8b70:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bbeb6fcb33mr219084985e9.2.1796664227245;
        Mon, 07 Dec 2026 09:23:47 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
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
Subject: [PATCH v3 1/4] i2c: imx: do not carry the interrupt status over to the next transfer
Date: Mon,  7 Dec 2026 18:23:41 +0100
Message-ID: <20261207172344.3616028-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_092349_270888_D129138B 
X-CRM114-Status: GOOD (  12.83  )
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

In DMA mode the interrupt handler stores I2SR in i2c_imx->i2csr and only
i2c_imx_trx_complete() clears it. A DMA transfer that fails returns
without doing so, for example a DMA write whose address is not
acknowledged.

The stale status stays until the next DMA read. There
i2c_imx_prepare_read() calls i2c_imx_trx_complete(), which finds IIF set
and returns before the address byte has been sent, so the read returns
0xff for every byte without an error:

  i2ctransfer -a -y 0 w20@0x03 0x00-     # unused address, -ETIMEDOUT
  i2ctransfer -y 0 w1@0x54 0x00 r32      # 32 times 0xff
  i2ctransfer -y 0 w1@0x54 0x00 r32      # correct data

Clear the status when a transfer starts.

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


