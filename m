Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC773606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 12:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jpt20oAa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLnL50gy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=; b=jpt20oAa5pIQETVc4FK4VuYdWZ
	iy1tQWX6c6BaTuVJxSmN7yPLEyp3RQ0qKl7dZQxEttlpF4s+CiqIlNNwPLU8hvtgKY4nPJP3Is+t2
	dvD6aJTitW4bSvF+tCBhk0kV5AfV1xgsW5S0tlzb2d+3jcVC9QYTVo5rBKyy1ryJsVkw15E/Y8XMx
	q4d6O5M24jMXNgInTJNE1ioy9R+XTfh3yzd7+hH5rErSACCjzXrPTKP1IHSqGSHcHMTS+ZFRjnxlU
	/ZktUr8Au4k/CW/zLdk5KkE6IsULfHjVr43Nj405FxXREFu6VJ0QCQ65pyUlllWTnb7xPiFFo+Z8U
	XOp2TuDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnRY-00000000eku-15yT;
	Sun, 27 Dec 2026 12:33:44 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhnRW-00000000ekO-06VW
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 12:33:43 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4141985f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 04:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374819; x=1798979619; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=BLnL50gyqhY6vuMXanOhiTogUJererbuHaR9QHvQZPal0AUuLBkWp5OGI94acTKfd4
         38QzIjttxPkoaPBcvG4s3a3jNG2EuC4Oq/3l9eXk84nB/n/JtR7Kz6xaih1Mbnrh8qMJ
         S7qkd3irh0wLag7BTZvxct8HfzUGhlYRW/EAFtgwBdlmQeARGySZylbCcjvqocluNBeW
         TURD1lvC4BZU+vAc8Ep+IHEP3y7v9oSWupsqpq6p8GOIA1D58ImpQUKFCyHKh3EVfGYM
         JMcW+P9f8dYr9wT0F/ohcLjLmqrRdWPyIShXfd2pY41ElZ+WAec/l3HfeGEDBKhQ6q68
         njUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374819; x=1798979619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=s/4aY1LrjSOVND4Fo+XFIP5o2sozBE7wUV3oiR3hctaQWbo4pkOwL3vozur5793+xD
         SVhwE9diSkVXwCJHoQMKvf1SeMJ8uENPkfP7e47w9WhwIl2pusW3llqwEGA2/A4OaGz1
         EEg7tShD0wKdN7pW++JF0Pk/Sv89ulZyaSl7aQfLCANEf+MFUl2LQBwM3PfS7Hy5IUh8
         9Ug4y5dpHKN0eIP1hcUvRUELtR504xE+CIXxDpp9R0526b+7vzaOpnl4wCxA2uAKyWTf
         8g+GGkdeTlZ4wEkk1AdBik5IpiY0PpxyM7gqrTQukjjEHcA06Fj/dE9+/fTeXdkw3XiD
         cftA==
X-Forwarded-Encrypted: i=1; AL+hErF0ThjkE7Gr56icRmTBvrK4Gerlkzgdf2QEkz3hUYCcePJcFp4mZ4gffu7mfHlxUAsLII3bT8UNzGrhlptF+am3@lists.infradead.org
X-Gm-Message-State: AB4q+uE97iq6ZUwXthq2ho5EIZGDVa7Z8YXrhlOewKBMIrrv1WFTmH6Z
	sFT1OAkvq/e2nj1B48o0weUhj0mJVFidpj2HitgGegvYLtvr12h8pvI1KH2RceOjSao=
X-Gm-Gg: AZFdTZdD+LibGG5RYl+0IS0+OVw2mLLnjuHrlj9h3hM1MM3VuSp32y9ZnBacEQt72CG
	CAhDFBVS/tTxn8oyh0zAmIokeBL1eC7d4PL3R+blhsMX1JwQsNQv/UaOdjSV7vEs/vinGXlLyLg
	aJ/oNCd7bXRR3BBl/NeeAMDXnOgkvNJjZhcXrV4te+pNtlB8GPnWyL1bb2erQ76DYzWWtX1Cw59
	5gYKdzFPPqT7OA9abzNwEoRSkmmpL7emMl1DYr6cJzQXK0XPDN+Aw2U2QlLgF0zHuEArl9ZXOgc
	OlKb7beKdQ45bnDreR80ljtmDwpFZYyxZ5BcYiGaVpB5KKOQsWJ96Y/La2hvaMB1jOKjflJWvgL
	nrEG8DxryPEIBx+Iv0G3PfVhkYBqt5U4s9m3YG144wyjRIFGZ2rCDndXPMsRhDQ9A4sh/yH6x/6
	FsB5p+tqz4lvJ54VxPddO1gIhsNXagFPabZt+TwHS/UMNisznKbPGGCGNxlHIT00oIHdLqIj/53
	QFmI/Jnz+NX5E7LHeZkkTanvW7nBxdVREVdHBDKLr11cQxCenrS9eptgV/GRXqJMpqzg2Z/Lg4Z
	5r2DoOfvi2D8KRhglFSMcRaOxKiWyACeGxv3Wwf+u9TXvDdd4Wuc7FTNUX4XziPb96UZrOoEEKd
	hhWqkjo6Raq2iFc8M
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr26028336f8f.11.1798374819139;
        Sun, 27 Dec 2026 04:33:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.80.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36183308f8f.33.2026.12.27.04.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:33:38 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Date: Sun, 27 Dec 2026 12:33:17 +0000
Message-ID: <20261227123318.615-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_043342_078686_DCBAF903 
X-CRM114-Status: GOOD (  15.54  )
X-Spam-Score: 1.5 (+)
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

The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
The controller has already switched to the new rate at that point, and
the download of its firmware stalls.

Raise the limit to 4 Mbaud. The UART is clocked at 200 MHz on this SoC,
for which the driver already computes an exact divisor (UBRDIV 2,
UFRACVAL 2). The value is only an upper limit, ports that use lower
rates are not affected.

The limit was found and this patch and its text were prepared with the help
of an AI coding assistant (Claude). The test below was done on the phone.

Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
---
Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
v7.4 has the same code here. Not tested on other SoCs.

A 4 Mbaud limit was proposed in 2012 and not applied:
https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html

 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f..285e2b9 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 	 * Ask the core to calculate the divisor for us.
 	 */
 
-	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
+	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
 	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
 	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
 		quot = port->custom_divisor;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

