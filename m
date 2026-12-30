Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C332C606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 05:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0uZSXbUf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=de+JexOp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=; b=0uZSXbUfJ6iunA
	G/DGmNuht3nlWtV6B0xaMK+K6WY5NzjckvhWKZYLNF7evGkEqvZ/oT74hb4k4UhMbzYD+Uj3n+46k
	d4sZWz1q7LkRBLeXP78ULc1SkvnnELzCQoMIqm/kfPwsSB0tr5nJlE2pAkZl0mdFgkEY5fuOq6naT
	H0bN3TMxDbCHAKaL3hd7HvxoCcGCmsBARO7U+fBgze70uZLh8Lwcjx+MADHnxkqHXSXKdwVmqw9Oz
	mkbwTg+vUPyNJ1fVsh1d+cwpFd2Pljk7G93U0+S3dbkrs24n8XhPiy465EHuAw7dzwYq9DQQ1HsYW
	FQwqoyzXqUyAxNjeLV7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9X-000000054E4-14e7;
	Wed, 30 Dec 2026 05:23:11 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xim9P-000000054C5-3faC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 05:23:05 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-8686f509cc1so749125a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 21:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608183; x=1799212983; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=de+JexOp518MJWYbI4lEaBky8bBnYv8k7Hzv8zN/2HFV0NyaOG0PUYnDiATbP7E2IG
         17e0ZcJzxDoxbZWqOHdtY4juuz6AI3T+5mQk10yokj4M/CcoopYE3+w3EddqQeGj695F
         Or886C0RVusqm2NhaNlbpUSG0Ze6Y8N3l0vfNu7v6wRaDHix3U+HrI4t5HFh1deGXOkq
         xV9wD8ac1IkyhCu/UIZeD5MEWZLIhEhkVvTWJJ8JjZvPVJwlcNpx/RLKK4NvTQUFcfOU
         srIULvSvr/LQPPkYPJBbNCU9GIqsZGBhpJMux63lyKlZSE98eURpJTKdb7LymjMHhkpZ
         fIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608183; x=1799212983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=k3YrjeX24p6Jy6aOOrUO43AGQH1vUFLmHBTj0YQXy3mPop+uS36BYoYd2hBVpUL+Ub
         HCVMw+set96RaDFvxraUYMwJZZ2MEQvzJtIvjBqS/FirBWJFk+F8qK5cJ2dtCzWXahAI
         h3mQc/sqPz9riLBffLs5rzFopqQpvH6AoKCNZvABHtuf35/NBzdWAwRyIb6Zo0eekSs7
         /AtINLMfz3YMeeSY5clmD2seM0ef8PKcd44lSwG67lxc/8vbO3L0VJSBTXiK4WKJo12O
         XASwCC1JHSIApErX57ZTwaCNexBE6TyBS6VFJNCxe6392FuvpL1ObRzSUZn3FUSQljkX
         0lIg==
X-Forwarded-Encrypted: i=1; AL+hErH1nx0YI81HvRM5eiRV294aJxB++pmlZRPTBrU6lp6yNkjHhew7fS3mBWQ9WZwBGFdAXH3nVSmlGudmGIgfzOTz@lists.infradead.org
X-Gm-Message-State: AB4q+uHmP+1hPKG8jffWzqr/1WYFNrZTymSL2mPDuY9lI+a9QeDAO3O6
	1BYQClx6sBU0Y/lvMU3s8uoeb9mYRhIsiIwMxoIhIhSDbz1BkTsjjFsf
X-Gm-Gg: AZFdTZffweqKnHySVur3szxtJk6iBjTL3RkZRbJkOxHM+oN+hTOPA7iwo5DipySV67I
	XQzj1Q+FQiNpIbvu7enHdbRjbObbF+GnkZOW++VmFl2/NLLWoEay+mL6d1gJ2KGVMLF+GqZ8tr+
	JPevhVCidaMDxPeKBmb00tgrit0MDNSBp6iu5mwE+JKPyFTg7gUTE9Kr9dkjXd6UR0Ur4LRb/3O
	o4wRrAaoNdb8ka7u6RS6tehvtru63QC9+0DtXBT0Y2g0FnhHNUqpG+jgdNYce3uY3rA2fG991l3
	ve/5BF4uA7Bg7fiCUMbMRx95BDgZZbh+B9EANduXWY/Kbhls/BSu1buTEXE8p2uEoKHAkG53CZP
	k0jJl/mTwGIlYnUd9ZHaw9S58ynSQPq/9RhKBiMqS4mpWsDeNyFfWc2YBIPdq8R868BdApekfPV
	38Z6obhL8eZWzuLd+sgEHgxTAbQ/7TL8WHGewsxwM1fo+IJyabHJ0OWxCiHKCDWZ9ag+Dw7Uc7Z
	Y3POdlZQQkZJYJ/RA8cvcYebiIffisl2wdYTtY+/oZ9bkNjEclJO5/2UP1i9sBe/XDA0HpiT6VK
	lId2MtTabnGFFV054NCOYCBQ9mx0bMH6EydS8uRHnhV0jhUkRl5GwiXv71EhlJz5eW3+tnPTNMj
	KszlSD5tRzLVBGACLlUXbBXns1f9OJY5N+Sz+TnACz4CgXfTLSQkVAtHouKfddE8aN72nvVMkfJ
	4AxB30xlcizQJu
X-Received: by 2002:a05:6830:2642:b0:865:f391:4f3b with SMTP id 46e09a7af769-86683ff3a14mr23655081a34.5.1798608182769;
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] media: am437x-vpfe: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:46 +0000
Message-ID: <20261230052254.667640-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_212303_936585_45780931 
X-CRM114-Status: GOOD (  12.28  )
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

When a step after pm_runtime_enable() fails, vpfe_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on these paths.

Fixes: 417d2e507edc ("[media] media: platform: add VPFE capture driver support for AM437X")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/platform/ti/am437x/am437x-vpfe.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/ti/am437x/am437x-vpfe.c b/drivers/media/platform/ti/am437x/am437x-vpfe.c
index 83450f1588b7..bded694af0f1 100644
--- a/drivers/media/platform/ti/am437x/am437x-vpfe.c
+++ b/drivers/media/platform/ti/am437x/am437x-vpfe.c
@@ -2440,7 +2440,7 @@ static int vpfe_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0) {
 		vpfe_err(vpfe, "Unable to resume device.\n");
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe_ccdc_config_defaults(ccdc);
@@ -2451,7 +2451,7 @@ static int vpfe_probe(struct platform_device *pdev)
 				     ARRAY_SIZE(vpfe->cfg->asd));
 	if (!vpfe->sd) {
 		ret = -ENOMEM;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe->notifier.ops = &vpfe_async_ops;
@@ -2459,11 +2459,13 @@ static int vpfe_probe(struct platform_device *pdev)
 	if (ret) {
 		vpfe_err(vpfe, "Error registering async notifier\n");
 		ret = -EINVAL;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	return 0;
 
+probe_out_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 probe_out_cleanup:
 	v4l2_async_nf_cleanup(&vpfe->notifier);
 	v4l2_device_unregister(&vpfe->v4l2_dev);
-- 
2.56.1


