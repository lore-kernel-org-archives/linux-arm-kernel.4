Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B41C8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 05:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=31PUxXET;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOnE+6kd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=; b=31PUxXETK5SQ0GDv0afyLfx+8q
	u+38EVmQzPJOZVY33aPjw6JZyw1VlkJxZUl5PghTM24f4tA0z4NzA/c4BOrqmQokd8kLS0KuHJIc1
	5Su3oLfWZm0YAAOBMJS4s+9/sfkrlrKDQZOlAyJEub1X6ENzqiavRhH5tlC0EIvHrrK+gD4T/FEZv
	p6qWdXutAxYL3SBQYVQI4JP4CIhTrkvAh8VPIY8XiPyiBannt01pxZRYxo8PP2wp8d1b2EFOaj8cQ
	YlUx4lsxYYdRmD5rKCGMVX9H5+RVIy89t3eekZmVYJbtwCX2vP9+mwsps0W1mfyMxgCuHCjDBHnHf
	SzgNBVZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8Jl-00000006tKq-2UH1;
	Thu, 31 Dec 2026 05:03:13 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj8Jj-00000006tKV-1uUl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 05:03:12 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3bbd771b6edso3165292a91.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 21:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798693390; x=1799298190; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=qOnE+6kdze1RrNCLG6SXA8EQn5jQQ44EqXuMiOto2Yb25IpfgKDHQgdXR7nZe/ztRf
         RK7S/7ghbMQjjSweBWz7NgxC9OBAaWsWfz1E0vVypPWocuZaLz4aclL19zGPUcOhBtIE
         CdfBJHp5GkYnD6rboXJYo6mIizNNIRfEn6Gjk7Er8eB4icEzcW5QuU+1hYRnRtzRHbBb
         1mNgF7Lf/6Ip2W3XpixFtzlQTA5DF5HI6pONOLEaPg4K747fp6g/LIf9CLmNLAkk7gGt
         Lxk2NU1fRgCyv9ndTQKt4oyeclbLyeQ3srO6SeO/rgBRMk7rKb/mm88vlf2bKWUiqoDm
         O2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693390; x=1799298190;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fc3l+wq6yvrnORgLic91O3S1gyQwYDrkoYldWfV9M10=;
        b=1BGGRXHca7M2dL9P0POITIbvay6c/ALkrEj2LiPD+6c0cY6NurS2CJ15W3NxMkIcqT
         GsdO3r8DUml40y4xwB8StkfljpFSNgSYHkrFN7qUKez+imdjqLTJ6XwpWYGW0sKxX2JR
         FKzDBtnF0J8zjxgm8Zzh9qdGGxHdYlUb9oseqTBo48cWDV1x4JZTmu7zSqkwZSVzM2Tl
         8lKmXFMBL5cQocBDftaijl3dMj+XcDijjrNcubyedCgMrvxQkQYXE9tPhHEHiVZLAzp1
         e2g7O6idtGEbnbWsAeeQ4P3VZ5qLY2DGm/6ImKXRS3nxfILzZv3gOitMiBoT9EpR61jw
         qKIQ==
X-Forwarded-Encrypted: i=1; AL+hErFFM6M50AkzgodxbciRzspukj1JKUqReeokHU4HsskuYV/RVQBlTM8hckf4BlD3yD/yuNxXuvMbIPkt744AOT0C@lists.infradead.org
X-Gm-Message-State: AB4q+uEackuI9xwBDas9Mw8ez2HeY6Pnk5fPbxqwdHQjyk2uonV9hHTN
	hr2yA9RchTFrW3oTNvnbrU8cnwA6E3QiApDkrLQooopp83cw5a2G6B6t44ma66hP
X-Gm-Gg: AZFdTZfuaysIVsZEAealoeVM10BRg9jYkNXUf48sTmqhFa6KMPXUWeScJiAu1yBTWWs
	RTorp/9ncU0ZVJewN4F/Twd4GFIqvDSYOkab1bWtMOpTF57NGXxjsOK3NpMkvEIarderxSMU5nu
	EA631bGxdIbA7GntK7eF0XAw3Am+jlL1gCRwTC/0+cENKbUpEp2C9L3jhRMg2i/8FvHl4QFaPOC
	LrRGnM1TK36q3D08/36WFjfInAuboJNgtsDWTvBiMeEx8K9aZY7VgpOeXJPRJ8ErpmA2JfS8Y+l
	o+OWHpBVO1VcTOcjHWNm2otehQLZZAoteEl4Gw6+VecAT0yctV8DDDmXGZgotw3ns5UBWrWwoFv
	9v67XttGhOW0QMEpoCkdvAHKzvEe8Nf8kC4fsuy7GqK8OjubQhQfkPOh5iSBL/+XhY66YTu7zpU
	FYKl5lu9LbvrfWOH8Hd51eET0RtfUDnCPALZYbizdGDuTG7+8NSzhL8Oi6L3c4RTCY4KZf+f8DC
	1BVWyAH+dKFX+Jy7WtSwYUJzwUekyLtimqIHNZzwr5KLFY98BXQ1n+dY9iItWGtwqtKXeLIHZxa
	ZYZ4wSafwoT689Bnazi/+zGt/icexDyr8yVUnqNq+xRNkvPPrl9VJds=
X-Received: by 2002:a17:90b:2812:b0:3b9:7d35:41fc with SMTP id 98e67ed59e1d1-3bbbb4a1e23mr21305084a91.48.1798693390020;
        Wed, 30 Dec 2026 21:03:10 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm25007164a91.1.2026.12.30.21.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:03:09 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] i2c: imx: Clear the slave under slave_lock when it is unregistered
Date: Thu, 31 Dec 2026 13:03:04 +0800
Message-Id: <20261231050304.744859-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_210311_520974_C61663C4 
X-CRM114-Status: GOOD (  13.39  )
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

i2c_imx_unreg_slave() cancels slave_timer and clears i2c_imx->slave
without slave_lock, yet its counterpart, i2c_imx_reg_slave() holds
the lock while changing the fields. The interrupt handler checks 
the pointer under that lock, but this does not help if the pointer
changes without it:

  CPU0 i2c_imx_isr()                CPU1 i2c_imx_unreg_slave()
  scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
  if (i2c_imx->slave)
                                    hrtimer_cancel(&i2c_imx->slave_timer)
                                    i2c_imx->slave = NULL
    i2c_imx_slave_handle()
      i2c_slave_event(i2c_imx->slave, ..)
        -> NULL pointer dereference
      hrtimer_restart(&i2c_imx->slave_timer)
        -> no i2c_imx->slave present

Clear the pointer under the lock and cancel the timer after that, because
from then on nothing can start it. Let the existing timer recheck the
pointer under the lock as well.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: f7414cd6923f ("i2c: imx: support slave mode for imx I2C driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/i2c/busses/i2c-imx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -895,6 +895,9 @@ static enum hrtimer_restart i2c_imx_slave_timeout(struct hrtimer *t)
 
 	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
+	if (!i2c_imx->slave)
+		return HRTIMER_NORESTART;
+
 	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
 	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	i2c_imx_slave_handle(i2c_imx, status, ctl);
@@ -960,8 +963,10 @@ static int i2c_imx_unreg_slave(struct i2c_client *client)
 
 	i2c_imx_reset_regs(i2c_imx);
 
+	/* Without a slave, the interrupt handler does not start the timer */
+	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+		i2c_imx->slave = NULL;
 	hrtimer_cancel(&i2c_imx->slave_timer);
-	i2c_imx->slave = NULL;
 
 	/* Suspend */
 	ret = pm_runtime_put_sync(i2c_imx->adapter.dev.parent);
--
2.46.0

