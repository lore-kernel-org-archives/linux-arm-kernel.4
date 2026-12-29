Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63962606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=347RuFuI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=je09VIxy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=; b=347RuFuIRPTQta
	Kw0ph3qfE323E2bW4T39/f0NJ70bdKXzRErfN4mbTFXF4aZ+tZUMjDmHefrVf5sPVyiNzgm8xgl7Q
	eNiJ1kwXq8M5tsFV+Nnp3lxPOuZjFq6E5P2/GbbJ726KNrXeHbQmduVl0Ko+jiTZlUw/Ypbs6TmMl
	8zgEdaqaOa2yI6+FMAjrzPOKLwHlWcmD0TAj4nud92RY98fkKO5nsm1M5PbmA1b8xr6z61EoMwXb6
	t966uxKmW0+BxissKoA17xgOP+Ga9gWhnd10ClfYG6IOBuOYYTE/UjwOPcuZV74sKYzeIwNPWpfKn
	6O0QsCtOvVbGHl4oa0kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG9-00000003S39-1Cql;
	Tue, 29 Dec 2026 06:00:33 +0000
Received: from mail-oo1-xc33.google.com ([2607:f8b0:4864:20::c33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQFy-00000003S12-36TS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:00:23 +0000
Received: by mail-oo1-xc33.google.com with SMTP id 006d021491bc7-71e022635e7so2982935eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524021; x=1799128821; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=je09VIxyBsJr6VsXIsVJOkIrIHxWe1s91Vy4+q7ahFLD2q6/og8Eq4hY1hWtlZPAk4
         PU3hxTZzz6r2nvw/89h6Ghw9c6B9k9O0TWGByP8ZoE5l1dLC5b2fJRolWgG13zrfom+0
         mlpVYbOeqp0Vu+HK0vln8uOXgkUULTUWa16YTRp3mnU0MMptu0GA6nv3unjgVAODQ5d7
         65P+i57pDOJx4ClQRJgT9JsWuymLJibXWb/9AQtlV7RhBvfyAj3LynE/AfDCccgo+Jg9
         BO/bzPUaY1OI1RqpJqyxknnaA8mDp+e97ZTRsb41DGCH8XbsjT0hQIL3lpuiM7bwN3XQ
         tNUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524021; x=1799128821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=Vf+I8imhU7pw+1IhPrs9pAEkuHqDiHVXVm9VgHM3YaoeMrKx6ma6MoDpzNqg4ENDLM
         aecwGJkOzIdLeBKJwYeigmBijRXNgKJkYuAASIh89DZ2XaXEC+SFx1zxTHxiSEMvMp3M
         dpAyCrQ1KaMIX9gyEdhzY5ArgM1PVo2RH3vmwYbSUzF5QsxpbUC8000s0KaK3uoM2IYS
         FFjczUT1TzeRijjoLs2js2PVKLuHhP5aofY+FTBpDSU9U91xSxEeiYU2O/b70oEwd6M7
         UYIhtFtk/TvZRKek7RoazdPnlcXZKFL/90aBBz9awb8Xd3S1gve1q5fnw0HmusR0Edk5
         J+qg==
X-Forwarded-Encrypted: i=1; AL+hErHD+AIChX4eHNGgQ2XmfWKAM1ncJd48VWczIAqRBf+0vRFh1nZXcT8o2GIyjSxfz1fPN1F6en7xJqQBfDsR/MvD@lists.infradead.org
X-Gm-Message-State: AB4q+uFha+91RbVGIEXGxwIg9HI7YUWn1mhZhuMKpA+L+uqjZOnt7NCH
	xIWEbbnrrevjNSuwOuj8e/IejXQ7fbKTAsyfNHafVuTNHd8gL0zEWTuc
X-Gm-Gg: AZFdTZeziVmuK56n9v/XzJo+ZTeUAGX3JPpGsisw+b+yFKepYlxoebCbBKX4LkIsz0Y
	gA69k6C3mPa0lnJc34CuGcHhv3QsrC06Hh1cqX/aqaQwtjZS26HsM6ILxMwoKyN3d3MmjqCqllc
	j53Q2VvrFaWlm8jcluTwfEAZjbDg9ofSjnDWj67EsCmYZEccgIwf2V9GLEvDbzbG2adn2ukxX2h
	nlHJsezqwUaLeM2rKmjXcJgga9LYEu9jIP1Eq5FMpblt+5nXsS46Dxx4nafVwDYa1NXs7HQ5r0J
	Ep0hqe7ysZoZ+hVzEfxkmX82leBqB32zJeL3UkXnLg0pxhFMMxk8aSwDLnmK6HVn/1axC0w9HbO
	rNX20hVHL9SS6AGerwpaXBo7EWasrubiTTkE8RgKl0QR9wfrVGzvKulD7Gz5CCiSrWgqAtq4Dyg
	acgDfcSG6SvXCDgASqIO9p3T6K+6v4Z0cFBfZ7LTLcNaLTGiY9LQeystIWhIC0QUaw9LNliHuio
	4X2sDYa/28WbFIif10OG2SKge7FDBjFQx7abjBsYVPRrDALW9aKvzwShKn8mcsq2aImqLuFxBv4
	zXyUrYAzI9EGZ4laQv99okgN2vJiYbd7cTUUmrn7RmVSGUB5WN8eh5yMogCqdwzHZxz6IqdjOn7
	iBEICichwSqS0u/qlh/O3qQGTJ2JmFVZFWlZfc5PUmx+wv6KYuxkhJ2cj/ne7HL4tsMIdhLoT+R
	dGhz9/aZ9SioqB
X-Received: by 2002:a05:6820:a289:20b0:71a:f794:49ab with SMTP id 006d021491bc7-73ac7115187mr12537399eaf.61.1798524021623;
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] mfd: tc3589x: Free the interrupt on probe failure and remove
Date: Tue, 29 Dec 2026 05:56:21 +0000
Message-ID: <20261229060013.3907266-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220022_802849_D9A9A808 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The conversion to devm_*() dropped the free_irq() calls but kept the
unmanaged request_threaded_irq(). When adding the child devices fails,
and on every unbind, the handler therefore stays installed while its
struct tc3589x is freed.

Request the interrupt with devm_request_threaded_irq(). It prints an
error itself, so drop the message.

Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested: after an unbind, /proc/interrupts still lists the interrupt
before, and no longer does with the patch.

 drivers/mfd/tc3589x.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
index ca506c157bde..ae9e72f4f455 100644
--- a/drivers/mfd/tc3589x.c
+++ b/drivers/mfd/tc3589x.c
@@ -409,13 +409,12 @@ static int tc3589x_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
-	ret = request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
-				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
-				   "tc3589x", tc3589x);
-	if (ret) {
-		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
+	ret = devm_request_threaded_irq(&i2c->dev, tc3589x->i2c->irq, NULL,
+					tc3589x_irq,
+					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					"tc3589x", tc3589x);
+	if (ret)
 		return ret;
-	}
 
 	ret = tc3589x_device_init(tc3589x);
 	if (ret) {
-- 
2.56.1


