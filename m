Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A218F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o+1zAZGi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ta111hy2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=; b=o+1zAZGiwe0zJcW2MeAmP2k7hJ
	8rw6oTKkUNnT2XJMcgns8uYu6RHSEmv//yhmxT/IefsRV2Yci56mywwTtrH/Lq3MLA7ItlNVmZzb7
	u4m5zoHNzzr5bYRUpt0ep01rAWjMuJsbB4Oc/01PvjrUsWmkJJ52Lj18BUuXT3Tfqsy1LdOnhHS16
	+XJD8mGSUHQCIY3GTAmHluVYIixy0tc51JgTMJ7gJh4Qaow2eZTJfV8EPFRIM4AThaT60g6CzUNqs
	EppWk2uXYPnTtH4FNZDYxlGeZcKdduiFBVEP512n4iu8z8jY02hWHiegp+lmfPcX/sotkJpsP3ref
	G/QbwIxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghA4-0000000F016-2SGZ;
	Thu, 24 Dec 2026 11:39:08 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xghA2-0000000F00a-0Fxt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:39:07 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8f29820c39fso123754b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798112345; x=1798717145; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=Ta111hy24vgJQ4bkWTV9Ixc3rhVeGM4y4Qw+a7KVi28K8vd9WiRWhAVURMpz6qLE9W
         9DGaomYWSp5RpClpZCqYLUGWO8KFejU93NY0ac/N0aNTNrx8CIe3OId6x1vXuHl98tHY
         pVjqAJFXtJlyZSZdr9J5YkyzD3sc0e/IP373xOqVuz9OC2bUuvLZGCK9NT5aSpgFy63W
         0oQTyzELJv1UcjRqKLPxBFp4Rwb8O3F6tZ31I861/L/toj1qAVc8f5+nWgQOkBwJBKzO
         kVYKpmBAXY/VT0Y4tK63r1iQ9E3tluB4H+YnIJ8H2fr7YlAbc5Ver8Glm11bxcgZzI1t
         qycA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112345; x=1798717145;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFtve3th1bLdMzWhMualJPSTAJatOMlkGFx34iEDwOc=;
        b=a3JA2Jof3OSS16WwF7wCP/2ucnW3VOILZsMeHMPG5+M4sxJXhPPGZzJ7YaAD0EgMD+
         kTdGz9ronc4nKjnvwrh8MrdLh7QrUjqWTL5YReb5mDvSutQ1yI7aMOTe9EdmVn9Ztniv
         KMo37QSw547+b1vwWEBm64DR5GN2XwjQwIEVQNwIRIVpCqD043xMdLhaGU1zoEwl5KfX
         fEu013bVru5DIZGUJMW24hmXZl/Z7UiIQy1A77yS55Q4qik0jNQXap7MjwjMcWHGvcEl
         //a83U5ewAbOH0PnxsO5c7F4CiFJ0xKwBrhsajOM82JhoHnSTGl4F5sT5Wn/5GrhtQBN
         nluA==
X-Forwarded-Encrypted: i=1; AL+hErFc29vJb28Pvu2fvWi7TBrOJgb7ib2uVmYuCZ2+LVbBNuRM7YfYWYTTn7YCbmAl8bMfRXQ3H7xqWnkwdro5TiLL@lists.infradead.org
X-Gm-Message-State: AB4q+uG7ADd/PdIFGD76hGvZHpldVbgCKjLRMMjoMzzCDH18Xy0HiWj7
	RxLrzMWx+EF8TkOAUNsarivyGSZuWEa8LrxnZah+6p1i9W27Nx3gAGet
X-Gm-Gg: AZFdTZf95HTLSSM+9AW4xUJpWcQB1bx4Wd7wERtuZOpiHRIEQxjk7yw2mxc5dcIJUjb
	+ZClSO4XlAVfdzOXHfl30Vxvgfxet1Pz2cH55oidgxYtawyRODgU9bjd5jEaRkB+MjqbHHaONGZ
	a5i4Z3s9LCbSLEe1dF7Uo0tHBrzjYYEiMnBAstsTk4YJVunpSXM5wjEYkgRaBLQRjhb3ZE+O+yY
	4YhFv8GscUkquY7s2y2uW5PSSobSopL+RdfdenGpJBkrEWtrugR25Tno9zEN4QbL+L9SYaw/Po/
	YQbUXLWTJOrV+BuxwDzj3nNpKou73JXE4a/rMGpQS7ZUomCt84Kh2eTmPgcqn8uIuq0nQS9C9Zb
	VTnPTc61Zx+O7HcIakHNShF08u3cQ1aKk2g1ocVcnebJFhfiGfZvYV8iZ2vrCbcyww+veCrNGXv
	ZX9GyAyC/uY+wdMLS8aHzTWKkLalhDojKBProhqlsVHH3s3g/XSYzOHDT+dZxPTFPVR2aUtzKY4
	yqjt9az/r8UiG5zasBgFsBgzUZ3eRLSFBEGZqkSh2H0v8apOQp8CCGNgGGNVFdzG+EcPiynLGxl
	d9Xt46xpJjptDhnH4evVo337bDBO22hL6kgpMXbVjWwCKWNcmNQvGNYyQwBuyQ==
X-Received: by 2002:a05:6a00:4396:b0:8e0:3da7:811c with SMTP id d2e1a72fcca58-8f274c64e8fmr7366444b3a.11.1798112345127;
        Thu, 24 Dec 2026 03:39:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm13015994b3a.30.2026.12.24.03.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:39:04 -0800 (PST)
Subject: [PATCH] i2c: stm32f4: stop the transfer on timeout
From: Alex Guo <alexguo1023@gmail.com>
To: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>, Andi Shyti <andi.shyti@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-i2c@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 11:39:00 +0000
Message-ID: <179811234022.3894394.12417291015487664109@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_033906_102651_EA9E50A2 
X-CRM114-Status: GOOD (  15.38  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

When wait_for_completion_timeout() in stm32f4_i2c_xfer_msg() expires,
the driver only returns -ETIMEDOUT. The event and error interrupts
enabled for the message stay enabled and no STOP condition is generated,
so the controller is left in the middle of the transfer.

This happens when a slave stretches SCL longer than the adapter timeout
or otherwise stops responding; the I2C v1 block has no hardware timeout
of its own. The next transfer then fails in stm32f4_i2c_wait_free_bus()
while the bus stays busy, and a late event interrupt can still act on
the message of the transfer that already returned, reading into or
writing from its buffer.

On timeout, disable the interrupts and request a STOP, as the interrupt
handler does when it terminates a transfer
(stm32f4_i2c_terminate_xfer()).

Fixes: 62817fc8d282 ("i2c: stm32f4: add driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc i2c: ocores: generate stop condition after timeout in polling mode
      (timeout path returned without generating STOP)
    - rk3x driver, drivers/i2c/busses/i2c-rk3x.c:1109-1119: on timeout it
      clears the interrupt enable register and forces a STOP; same handling
      as this patch.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-stm32f4.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-stm32f4.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-stm32f4.c b/drivers/i2c/busses/i2c-stm32f4.c
index 48c95e09e86e..5a9bdecf97b9 100644
--- a/drivers/i2c/busses/i2c-stm32f4.c
+++ b/drivers/i2c/busses/i2c-stm32f4.c
@@ -706,8 +706,12 @@ static int stm32f4_i2c_xfer_msg(struct stm32f4_i2c_dev *i2c_dev,
 						i2c_dev->adap.timeout);
 	ret = f4_msg->result;
 
-	if (!time_left)
+	if (!time_left) {
+		/* Stop the interrupt-driven transfer and release the bus */
+		stm32f4_i2c_disable_irq(i2c_dev);
+		stm32f4_i2c_set_bits(reg, STM32F4_I2C_CR1_STOP);
 		ret = -ETIMEDOUT;
+	}
 
 	return ret;
 }
-- 
2.43.0


