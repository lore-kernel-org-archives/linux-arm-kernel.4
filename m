Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE85606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xWAiGiwa;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OP7p08Kz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=; b=xWAiGiwaDm+HC4yc5FC8iOOVkI
	EEoX1HV/mR0zVOCONo1lVQrgRo1IsuTOeGl5uvw2Z+jav9bjz+2ZC1rZBYNVK7TPmVDmxKz+H02zd
	KaQ+xENEBY6KUGeFjK+G+Mg0W78qk6NhdQ3WQj8gDyAqqsxkyHd3VW7VJmckax235ZwAOhXJE0Jd0
	T/w7KaG5lPloiC6P54OLjIK4qEQB4w+hXHd5uR96I4WQm5LRN3nm1S5StlJ4SD1C8myAKhZP7rBRU
	ujKYG8zM9e+Bg37MmNkhnNii+LVRbvhxa+fGuEgIykrFgEKt4ZnrB2eq1puL2VTVpYmYghlcmxSOX
	6ykswTmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Yj-0000000DuVY-0jc0;
	Thu, 03 Dec 2026 08:52:57 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Yg-0000000DuUN-1WVd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:52:56 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so6746128a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 00:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287973; x=1796892773; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=OP7p08Kzkha8/+DGampzYcI/HhwoPS+a9MF3+HKc6FmB+U9GQ6O4ZEDsQotvxlcCCq
         ZYZujv/cX0tj5SujfdCjFAAECBmgI3hn03l4Fj/0BAUsT94XL92vokupWVzclzLGWRcQ
         IRqsowGmeE5un3LhSd2jVa4HXjYO/24Pk2HbZopJjcacf0y2eiuqjQBzEk3LAxMxeC2P
         9wFNfQPH7CPs9It/74h835Z2KoWwHeoIpZkQFBO5Dyc+OfREu+eXoKMTZjlhJTP7YoqV
         NTi2JjZOuO1y7ShFiC9jRnK18V7ZQ9tmEW5TP0eYjYf+LzbFOaBrqUGyHVT7gCIOXdmT
         A5sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287973; x=1796892773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=aExvRu7PA8loFCu23ZwRlYCb0VoW38rSYRiueQQQvNk8UMA7klkl2+nVvf2UvD2+rL
         M93meMGXFlDJ1R9SIGWJDJzA/BMOE4tvAN33YCgd9ZyfNoGvLjJym6gy41nH2uMejPF/
         BySszae2BaBkq+RFO0A6CcfIcagYJPqTFDgwyf4rNTtapddiU9DCcRw89QfMc/8FizA/
         rJBRbvJrxc/C/LC0G49HLlmcRGWnaH5MGSHLNG3Vwqrtb13Q5JDKgeaKNmL1n+Nf6xsJ
         P5nXgUjksiafdQqoaebFNQXIGEa8p2KXlWO2H36nl9QWMGbnjGYpmBExVpjwyXVGdL1t
         RzPA==
X-Forwarded-Encrypted: i=1; AL+hErGlz5b/d7LjpcUvnVnzdIyR07ZRRZfynFjxjpMlpb2JXcDSKF66/iRwW1Ba/NRPxSn7ZYkM9mfoCGdAe8PLaSPJ@lists.infradead.org
X-Gm-Message-State: APuU4Z/QRyaQN5Km7u3uEMCvprub9wQBH+LfLhBPnZIbHuYwr/T36Sq1
	ieM4DoHCzDYAr1cQe8g+FGm1TKIZOFQ+M4djyC0MM2A1AwnLZH5AbDU7
X-Gm-Gg: AZFdTZf9jQi2w+v4d+NsUd97kIF67+SoMI/W1fvLIwdLdp7K7mObBY5Nr0gXAR1kSOE
	mCmrIDwJ5bB4OmzxckDHDeZWU46ziObUelvZ/KcPuuVqxUwtUFVty3Dv/9KAWig+dzgrc95HyZ7
	NHBYe8HYUWIJpyADmHpqAbh9Kw5lVWs53wHgwRLW3P/iJjgiW1zhI6BarJTxDf7k+Kt3e8E7pLD
	jnF0LXWBb56MDL5qiPaoP0FjdNzfcKwIEOgNJN1mYEvZ5D0FVvfCf0Gcn+RyMnhoa7mAyem7KqI
	Qi78QTtAY1ORSUIk8VlIKPuUpQeCnQMoMl+9uQ9ZxTqKqlpcuBPujes+ryuJzdLArx1CIDq32GC
	77JRKsFj5t0Fpx1X2DoXfS7aDoIsUww15k81FA0wni7YRyOrB0UgNyFp/UjXtZ8EAUYqnIxNSEB
	gVKwUWXecMut+sLw9eP2BCkVbY/bfy/Te/wXbfDQWk8r9CT8wdwhZ7FVWaD9A+sLToHX8h3QRj8
	s5IJveitfLO48+QjdTtnwsZZMeD3pvetP2N52sNPQD/6IqoyeAHQgV0RR7pHGNeadZNS+UnNj1E
	F52tJ+s4bZCLpgsO4ag0C+ayQoUKepTbst9lsynFH1FoXkTIzO7ZkNzCBz0PxIp7bLsdgiGjZWm
	5NjOQR0+Qyt2IjvIuDgVFynao5tMcpH9K2NyeuLjUWYGxk8YIDj6GbYUP3MxmcL3rRnfJ/2OJls
	Z5jvf8PMoyCBq9HuGenE5+j6835UShwhI+ZVjqb6b3LBnD
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr43746180a91.13.1796287973306;
        Thu, 03 Dec 2026 00:52:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm21046783a91.4.2026.12.03.00.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:52 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rc: st_rc: stop IRQ and unregister rc_dev before disabling clock
Date: Thu,  3 Dec 2026 16:52:47 +0800
Message-Id: <20261203085247.2392209-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_005254_427832_7C06E018 
X-CRM114-Status: GOOD (  16.35  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In the original driver from commit 80f93c7b0f45 ("[media] media: st-rc:
Add ST remote control driver"), st_rc_remove() disables rc_dev->sys_clock
before calling rc_unregister_device() and leaves the devm-managed
interrupt handler active until devres teardown runs after remove()
returns.  If userspace still has the RC device open on unbind,
rc_unregister_device() invokes st_rc_close(), which writes IRB_RX_EN and
IRB_RX_INT_EN after sys_clock has already been gated.

Commit dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq
callbacks") later split rc_unregister_device() and rc_free_device() so
drivers could stop their IRQ or URB callbacks before freeing rc_dev, but
only added rc_free_device() at the end of st_rc_remove() without stopping
rc_dev->irq first.  Because st_rc_rx_interrupt() polls the RX FIFO for up
to 10 ms while pushing events to rc_dev->rdev, it can race with both
clock disable and rc_free_device().

Unregister the RC device while sys_clock is still enabled, free and
synchronize rc_dev->irq with devm_free_irq(), disable sys_clock, and then
call rc_free_device(), matching the probe error path.

Fixes: 80f93c7b0f45 ("[media] media: st-rc: Add ST remote control driver")
Fixes: dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on media-committers fixes
and next.

I don't have STi hardware, so I tested this in QEMU (x86_64, KASAN +
PROVE_LOCKING) with the in-tree st_rc.ko bound to a platform device using
reserved MMIO, a CCF clk_hw clock, and a virtual IRQ.  Unbinding with
/dev/lirc0 open and st_rc_rx_interrupt() active on another vCPU reproduces
sys_clock turning off while IRB_RX_EN is still set on the unmodified driver;
with this patch applied, concurrent unbind, system suspend/resume (wakeup
enabled and disabled), and rebind all complete with 0 KASAN or lockdep
warnings.  Also build-tested on x86_64 and arm64 with W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the teardown order, write the
QEMU test module, and draft the commit message.  I reviewed the driver code,
test logs, and final patch myself.

 drivers/media/rc/st_rc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/rc/st_rc.c b/drivers/media/rc/st_rc.c
index 211e06e744130..9274d28f23bcb 100644
--- a/drivers/media/rc/st_rc.c
+++ b/drivers/media/rc/st_rc.c
@@ -201,8 +201,9 @@ static void st_rc_remove(struct platform_device *pdev)
 
 	dev_pm_clear_wake_irq(&pdev->dev);
 	device_init_wakeup(&pdev->dev, false);
-	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_unregister_device(rc_dev->rdev);
+	devm_free_irq(&pdev->dev, rc_dev->irq, rc_dev);
+	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_free_device(rc_dev->rdev);
 }
 
-- 
2.34.1


