Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C541606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 09:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPBSyA6/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFFZtD43
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=; b=MPBSyA6/emF11h9oVpWtrQjAeU
	X5WVMqnDsPvTN5uODKADI1N+QIWyAOXSHZoJcBUmkYBSwK6GIOZeRoKAd9XSsd100kJaZKWMn49ei
	YJyfzwIhtnlYM8paUYJF03WClWwKuD4VIC4qyK6q/h4XwFJKzG2L17DaB8riTsN9ziJP2YvejyY9x
	+TkeOIqNQwtTI1MCFryW+wgAjow6xVZbSo3BNuQt6ZgXeZoThHUKQxaLPU9+FkhO3LJ0ZzCIGRzSx
	teeAZ7MjIbTCgKgGygBYAdZb0uSxa7+K3DeeWK5GzFbL/CMnDZxWI4cKcBX/BokW+x+BSGfy9uWka
	CWwSgR7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvCF-00000002HBL-0Ceu;
	Sat, 02 Jan 2027 09:14:43 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvCB-00000002HAS-3NkH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 09:14:41 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5373125f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 01:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798881277; x=1799486077; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=;
        b=LFFZtD43NfxCqJRvOImXACPl2aP4c/2kgY1KGKmUo2RuFEJHbBCQvsX8ETX3p0YMf7
         AGO8YWB3SCibLR1PylV8Aeyu8b2Ngs167aRpqq9fUrf1spUuhgP86MhLdNEoFIonmj1U
         k7tbk6mfDXqUwHM/lVyT+zf/hFCFtaPV3qrPvww10fjOMW/lG+Xvf/+psvabQgp+Y1AF
         2TCgSNMNj1i8/zMMseCJz4C/TwwiN+iueiPpUPuDkYDLHMX+DLfM2lGRd8xk0IyGmw1v
         bvX6L2bIbcdlfpk4belApS1ZqcYGNUf6/OpdlCy9h80PbzYZeAQUxmrtn6tFMuZi+6FM
         6zhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798881277; x=1799486077;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4Rtz1d4iyN9OTbPZiSrmf0jB5C9Yu46jxRh2g+0FxPE=;
        b=Udpp1piIP8jmkd5VCeflf7arsiIz+++IWfn/GcyuKDIlbG198QpBTxXzU03d3oZBM1
         OUu88MAlVNvoN3GnOg2/M1L3ANnKWC4o0Syud0SOnBHnwlgwBvTeXuRfzr1GrXkPi8Bk
         4XDMedxLhKgfnvn5aUpY3HS0n8RRJCSHOBLfG+XQ7wvPhDAKKS6dMaxoQPbA9oslS707
         tuF7IWU4qXlL3YPii8r2K/NCv3/bEzYNL4td1Kn39IJiP84C9nLGGkUsm/lntanyg3JW
         WvQYxR6rncBoEWiDovyN+st7+k1YZhT0k49EkkmyZasRM4xFazh8gX/5ltnpRNnApGxM
         Ay1g==
X-Forwarded-Encrypted: i=1; AL+hErH2ffm8r6pQIBNok2tiVzrU6lbvbI1xIvdOw8LEKh1Rx3slWbq1JM2SQ42BF2ary5BZoFBMSYPqYgoeUDDvoKsM@lists.infradead.org
X-Gm-Message-State: AB4q+uFDWCsJuzgNPWwMlZExl8MiKT6b/YyxKHRkVPQpEleWjAPrT/r1
	2zuBC7mAchiEUUTMG8rfeqLDFsBNYHbTn7l49uZdLMKkNN8sOIo/gsZh
X-Gm-Gg: AZFdTZc+CDUwf/KJf83e55PJqMBholXFMK3wVGPc3Uv40O3Bb/wFFb5IpzPy/UId0hh
	Ios2Zb8dLn2pCXkg1nCV8vKaFUs3Oy3EXJMCBlfB6Dg+p5Ybobpd24eDsaqoWUapa/y6/IOUFUu
	jBH6+tvog4umEcB8OQxRgoD/n0hrwxLBJHRE2pMk2eOQGwDoV65oeyPikuiE4O2gWIwGAkHgREL
	ZM5McpZwdTDhDwSQPDekt6T/UfxbLog3lps0SIG5sKz6og5tMG49Q5/N94rIbZiHzPWDcjaErht
	A0ItuSLtd6aghdHVclu8CRm5Ni3FIwU7r3qBV/t42qf2zPqa8pHxnszXe49uqiL79XVYtESpn3j
	rdqm8cfi+MjcR+DvcI7oRzEUFkzJAmqjShdgeF0b7CO6NA2lN/xRUPKmivTZdPA+aGwBr5rdxfK
	RJdSuBtJlgkNA2XXOovMlEzwKEcrHhKz/rQSO9JkDC2765cZ+Gk/M3RtHpGL6yDF8l5TKKl0MUB
	XMnOL/w5yP4s0YfMtgCf1b9d0HlA8Cae8xsDhm210fgWcNOW4txOGICg+dnX1InANGsgTj7bHLn
	5ylDS66W2TXN68sFwvmQNyXxVVsATfdKl5uHli/TwRJn1LH0uqTsihQL0Am7MOW+gKAp2CatSSw
	ynXsdAquYZlTLakE+LGon+L1Z2rQYNCfhQ3tn780tyauvTjBqp8L1cLDu66e7/h02wbSseIn8Xz
	6E4CbbppyqsUl6
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr511943265e9.29.1798881277417;
        Sat, 02 Jan 2027 01:14:37 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (94.105.123.252.dyn.edpnet.net. [94.105.123.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm1095713715e9.0.2027.01.02.01.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:14:37 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sat, 02 Jan 2027 10:13:39 +0100
Subject: [PATCH] rtc: (rtc-raspberrypi) Use designated initializer for
 platform_device_id array
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-rtc_raspberrypi-v1-1-e3daf836c257@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99tAE0GSbEWk+JjR+bFhIsUi7
 l3oWcC5UNmUKzJdMP5q1c+OTL4hzNu4r+x0QSaEV+h8CNHZMb9trGVis19RF71MLSdJ0goaQjE
 WPf9jP9z3A7BSqBZhAAAA
X-Change-ID: 20261228-rtc_raspberrypi-81fb3e9f9f3f
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-rtc@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=897;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=sN3jPO/VXREHFkVzIYFgaNzZ/+LMVhkQwdUCO4bz/b0=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrOL/8Icdl2//UnR6XPDfJnEILYLtqU16XpTeP3
 zj9EL1Kpf+JAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCazi//AAKCRB4zXhFDAXI
 Z+d5EACBKHbSR7XDfL/HJ4U55/iW1YRR+fvQ7sIf66MU6qQ6HmIJgRDznHRk34YbzmuFK6AKatA
 3LlaDlsXNHDXnev8ALJV1W4AEhgwiZ/m5r0gUSUsfaombD+dsU4h7q2REf7nSIVC+6YYwdHxFax
 iG9Ef9RL2G3IlrWWhnQ7mMlYfUIbf2LZFMkQPRSrizDKMb7PAwh1lmA1euKFmPCkOc140miZx+Q
 83Ejz/pQQcokmzLsFahTREE3hq4ygDQ5JX6akRYKlmyKXTGPvRaQZZt3vkO1WOVkB/kD+paTsY8
 pbHPCnvtLItN5rhGVLVx8b8yxxZwWlJiFtfvPZVEpI4KTkPMdashSOIQ0jYPh36+QsDX55VObFV
 upc348zd/W48uGSq2N8HKMh+Me5qst65wRKHc5sHx7FTYGEUV5vLj5n2d+L2JdeIdD7bpkfvAM/
 /GZNW+nI8N8iQBWXJbbVEP3/MaGJQhhEsroSMRaPWnowh70kC9o2urGanlxHHvzJ+aLAiV58gPI
 XfqhvlhAWuF/o3zz19em0OcbfGlnVTVVlVlKGRTGNiE1nbhwWBceW3Pzlw3zSYNIpDJEbniV0iC
 HbT/rv6fUnTSDzCIXi8VGcNjQ5JxWUjayVaucIykqwrXsaZYJ5Li/BTAMQ9BcQoQJtGuWmQPO3P
 BCR8wD6A2jtWvLw==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_011439_869607_1BC13525 
X-CRM114-Status: GOOD (  13.51  )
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

Named initializers are easier to read and more robust to changes of the
struct definition.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/rtc/rtc-raspberrypi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/rtc/rtc-raspberrypi.c b/drivers/rtc/rtc-raspberrypi.c
index cfeec1956feb..1f303af9fd55 100644
--- a/drivers/rtc/rtc-raspberrypi.c
+++ b/drivers/rtc/rtc-raspberrypi.c
@@ -257,7 +257,7 @@ static int rpi_rtc_probe(struct platform_device *pdev)
 }
 
 static const struct platform_device_id raspberrypi_rtc_id[] = {
-	{ "raspberrypi-rtc" },
+	{ .name = "raspberrypi-rtc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, raspberrypi_rtc_id);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-rtc_raspberrypi-81fb3e9f9f3f

Best regards,
-- 
Sander Speetjens <sander.speetjens@gmail.com>


