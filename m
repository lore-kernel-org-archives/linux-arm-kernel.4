Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6BC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VL90HH6M;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAM1992V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=; b=VL90HH6MXQ2zRn
	hKowbFNXQrm3up4iGoaNpW5s6qfrDO/vLGc4L6pOpvt0Ci46QDa54JOkxZ7Pq5yC2x5BgZHBcW20g
	dab1DPWsj6YGAOF9YqkRAltJspB9ZlA98EutPGhc8Cpy9X1DyHg3/5UVCLMPZMqFre+z034lkNiUa
	RvLFNF8jIIS8vjrO1wsBY20FqocL5ZAi0V9cCpoeL1OZtSs+PXc/b29V19NEPzo4ooRj0sBvtgTtR
	R8JUt+5+lL+qgHfgQEo/b0opsO03RVAK6Gr0/NTEvTSn7qkPc2TKe+Jxor1HUmv8K/4YdhjQa33Rh
	obRCJKRE7PLOpVU96CLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkM1-0000000FK46-1wIQ;
	Thu, 24 Dec 2026 15:03:41 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkLw-0000000FK2e-2jrJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:03:40 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso1834713a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124616; x=1798729416; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=;
        b=kAM1992V2xnGwSJmO9p4PYUlVUxibmj9Q9JSUDuwt/7oTdJdJDbKXoN6AVGQatiSMF
         mvcRSqDJq9WMOB81h6+dSle0qv+j2SM1qZsjCUSE/KC/QOnw/P7FDraWOIFHE6ldQAv3
         MLsJg7x/tF4VWZrYUYO0vtQTv+OU742OO/K3ry8+xcpYJP61nr49M2iEenazm530PT9r
         eunMtWrJ8wPIIGolXXGgYXijKDrfaf7oHPlFQnpqkhZK67xDKwDKg0qaAd89KQzmTH4O
         JYUZKKsCySsWq9eQx9zsriYL7Vr47Fwr/VbR8eIqSsiXvYZ1hE+7gnR+DXiyNo7vLA+x
         uJ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124616; x=1798729416;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RxuiL2I6tlI5QGOuTeffhhcPM1QSNVJ+sHBAuQnBhXI=;
        b=TRPivgwn/rc+siX7AKn5/kY2sfm+A0EbwAx1XAmMa+E/VISokhXr4aHpOfIJIVQfmy
         zkirU8HT+9ferlDmBgPQCZ2hmPpAR8RStcaufkVG4Bp9VJia83u/Zwuk7m1HDpAka1YE
         ZNuoAn2hmZ00+nOBdXWB1n7AZo9zVBMEAAHTlpIzhIgixNb+UNwWDcoLsTZiaef8C1Ue
         YMfT9mKThQi08/Ajq9nSTCzHA4rE3VAwwNCTNUM6B/d5GsVK8EUMu0/ygBFpgfyVBIoX
         ofwj9ejAkAJKxkOCF/LW71Hg7PIQB8KVO7d7sBrqTWJ6uLKZmAWqpbRAn4WL1Jjm4hiG
         WN2A==
X-Forwarded-Encrypted: i=1; AL+hErHmr8PuK9p0yvqQLXTHan9HrHayxcQaH8ERYnoPKtLmot88gVRfJExTXM7dW+wP0G7ZlYpprHrfCmPGZ+cenGe/@lists.infradead.org
X-Gm-Message-State: AB4q+uGUEMPuGDGowqT7ttSShzISH7z1REea73rIPtSqO/71lw4hpFj6
	XuuOSSzC4R9E9o7ky1LblHsq1YdQsLjNp4cuS9+CBxW+qNQv+EClVXGWWL0rEMF4
X-Gm-Gg: AZFdTZd52fu1sIH/hgDhctrhA30bXGAAtcetvWCdNJX23NdIDnAJTPM2knQGyQMlDF8
	n0j/v9e1QvUOn7QoN1GHkrFreSlBuIDmN5OqQJs7hM86AZHQyGjxOGsuM6/8vVF+9+S6S5I8ieZ
	2tym+4VL0yoo3XIRAWfMJONGbJttYghwlep3IGU9uvNQUOe+XwKAiJO3fauWCBs+3HEX5hDB4Il
	zd/Il1/vVXTeS+Nnv4s+bfIJqXlacBMgsa7w4xWZqsoCIkikIRwEqg2A2J+eLZnwg5CUWiioCsv
	62wBobK3mZN+T6s/+ieUyV66kqc+LQXyrF1l+7Ux2+KvdiJeUwkpVUZlBy7H8J9UYNhvNFX+DXl
	grBYDrwEFvPRkegLGVvxGLX1aZIC5DIIE2r+VVrZ3i+PrJlaLsq5UnmiXAijrWX7a38LbYKPpy9
	URJNCuRWGc5gLVA7s63/L5Dzt1kCcULx9lKJGl7mSP7ud0/yWkr9Oh1kD3/FZHKGrT9AGgKYQ01
	S16wB3FWkyRrqw/u3bWgTs1oSJ5vox4T0p8DnbnEIvjlZHRxhdb+MKnNgX0pVYWiCNuXLWU/aY3
	ctxU+5MV2g2Nb+XlzasMdR3oa+7DdUQLWlYymhH/Wj0kCfX22TBYGKI4z8ssVQe8+ayppgcX3QJ
	YYgsyCDGxOqwVw09UZqH6Fc0oqP/wu400Zlp620/BA0e9mccHzg==
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr8005200a91.3.1798124615653;
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm28245816a91.1.2026.12.24.07.03.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:03:35 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 2/3] platform/raspberrypi: vc-sm-cma: Fix kthread_create() error check
Date: Thu, 24 Dec 2026 20:32:59 +0530
Message-ID: <15a937ddc0b0b7b6876d2a30af067899bfd4d911.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798124500.git.sinha.aryan03@gmail.com>
References: <cover.1798124500.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070336_692854_D2C2EB6F 
X-CRM114-Status: GOOD (  13.19  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kthread_create() returns an error pointer on failure, & never NULL. The
current check misses the failure and the error pointer is then passed to the
set_user_nice() and wake_up_process().

Hence, Use IS_ERR() instead.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
index 77a9b81de..25564bdd4 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm_cma_vchi.c
@@ -349,7 +349,7 @@ struct sm_instance *vc_sm_cma_vchi_init(struct vchiq_instance *vchiq_instance,
 	/* Create the thread which takes care of all io to/from videocore. */
 	instance->io_thread = kthread_create(&vc_sm_cma_vchi_videocore_io,
 					     (void *)instance, "vc-sm-cma-io");
-	if (!instance->io_thread) {
+	if (IS_ERR(instance->io_thread)) {
 		dev_err(vchiq_instance->state->dev,
 			"%s: failed to create SMIO thread", __func__);
 
-- 
2.46.0


