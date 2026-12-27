Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19BF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 15:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w8X/h3Um;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz4r0chR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=; b=w8X/h3UmnV20CKi5b9Ofqqo5Dt
	ZXy8Y43CbhDZ/7RsuR0bHVD5YzQ8RuO2GqV3FFOqbwB4IRC093esZPGmfQLaZpuaBnmTLIQTi+iGK
	OIMoMDxmH//VU5ujyAZ3V7xThZvKflDjxFymM1k7rXVWo97PYiZmOFEHv7CSCv3xN/Zgwj9JQhj0x
	gQSf9qPdNRoS0ANsmHiAHtDhms+ZKuG7rtaGq1+LJMTbppgEs3DTlHOx53Lf+34UvOjDrkaqXHUR/
	7gZgp0oukjnMMCCecWIRtA6nxeIHwjYlRk8yyYQ8DWnLCNo8qaIYLz1LbYw4C+Aco8YmfSXa9u6ru
	0IzMbsxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpl7-00000000qsv-0ss9;
	Sun, 27 Dec 2026 15:02:05 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhpl3-00000000qsQ-1njV
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 15:02:02 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f717c964faso37086075ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383720; x=1798988520; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=fz4r0chRXIVvIccnCemzBSdMTBoqxXh3cF6Iqh+t5VkkIBN25vgC0aylY8nlaPvJ7u
         7VO0s+8b0+hg9whksVs5eZ5U0HcECklWxKZrNZPWvu8+JjYMDw16dKg0gZHFD3LcnNEk
         z0Il4Eu0BPc+0Pzy3ngIhhSz2bR0EM8uJ8IqaSuidvfOlUhM/Ahtr0WxjVviv8givK+J
         0QA/6PrPJg+cAZ/k4lvAoU5PQjv9ai5r0/qHWMkS9fuFlsNzhq+CfAXwQgKi+DahLjtu
         lp1rAljYcLCSLNn/tdPBvU2BOUAD0obpOa+aDEKnbdMX8Vga3HzzCPddsytM29Fa/xPN
         CHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383720; x=1798988520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q1frwHHh36Oxzhhc1ocsCV9ct4RAAuGYUKWJPzg7PjI=;
        b=ZNSDxnw57MHiEZ2vI3BGv+z+oY/Q47yHZIPlJJgGiKDTjiSe8HEwDeDx9UAjB4/mbl
         lcpOPOLPzS1lNengXbQWT4dEL1z7HKjFpQZZ93z36pKbph8Lli2IYPN8a1U8ZbFFRcV5
         vFGxCJ0rbhR3w4e31lX5enRGam/Su6GkPZonUQscuZd6LF6jzmcW3T4YRf9wQkd8O15G
         Oz2AB0ybI+REi8Y+/RUYFoWm5tTqpd43yVYL7OcSjrvNasfiqibiFk06D9SOmiqd+2l/
         0RPX8z/YXC7o9pkLY5htrT9ms+p+Np37CKDtUpjP49HvWFjmNqLirccFrlh3/xcWTel+
         sY8Q==
X-Forwarded-Encrypted: i=1; AL+hErHJJQCcJzmz9TOh8NrOU9tMGogUVgYD9W0WmqsSnVewzpAQY1Bv/MgH4ah5LIQ7+Gs2kviHsP+7VYPGtjOYFry3@lists.infradead.org
X-Gm-Message-State: AB4q+uGbVB5CYkWSHsIXvCejc1svNt4ypfvwMigPYb5D55fh4zO+gLJ+
	m10rMBM3TGntQIpseiGnjqN5cpnY9uH9oaXjkJCZAmm5GvqjBh5pk7mo
X-Gm-Gg: AZFdTZelGrXGgqn4N0nAvtsCMqqiiNVZOVMhFj68cVnh9rPPS+IZaJO7wfgRAP2iQZC
	CdiKd4cg4dhbTBGP52zjIxIaU/MoCZVftzkV//1yJ/pXbsX67KjUagXAVY/0/N5tWp2FKFXh/EM
	TipCoAaF6YRuSQg/DlDaeLQG9XkgUdDSKANVmel1Yy47J/Ip3ejXqhm6j9C65kr8B72tEkQfj0h
	OuQf1LiSQNMYoq/q+TLSaRIgmUGtRzHkLXk12F9XSnnqzqvDoCN5+qzpmo5XabMzKxhKie3LuJK
	6P5biHUeTF+WT5BDG7+WjTJh22c8aCqT9xFMZe5xsHB/t0ftziwzXa9OEAImkNB4e2Kn1HVPfKb
	GWEcTnLscrq/kkkk+kbpEMeXDVjSR/2/AgMQegWwxQhqfiBuV96S72Qba8WEB6bTeITEYtsl9/c
	fIA1sAF3uV34Narc7wYrUN1i8jMkKno/PRyrNCtmb3Y1BxjqNWQhNZdFUGLw4gg81FdKDk6+Z6A
	UbJVppA2kU3u/1Mfq1tHEMw7lyZRmffBonqS2OHTNnYzwoLmsl3KMfM4PgklwUQKwBzXW0Co9pc
	azS3t/DQ0evAg6T62STxeu/IpSWA73Ez0OJhStVfd/+K4w==
X-Received: by 2002:a17:903:19e5:b0:2f7:273a:1420 with SMTP id d9443c01a7336-2f772382427mr158774975ad.51.1798383720112;
        Sun, 27 Dec 2026 07:02:00 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad179sm164838415ad.67.2026.12.27.07.01.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:01:59 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Shuai Xue <xueshuai@linux.alibaba.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Hongbo Yao <yaohongbo@linux.alibaba.com>,
	Neng Chen <nengchen@linux.alibaba.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: alibaba_uncore_drw: Fix shared IRQ use-after-free on error and remove
Date: Sun, 27 Dec 2026 22:01:51 +0700
Message-Id: <20261227150151.783506-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_070201_474614_1BA2B34A 
X-CRM114-Status: GOOD (  16.39  )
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

__ali_drw_pmu_init_irq() allocates a reference-counted struct
ali_drw_pmu_irq shared across PMU instances, but registers the shared
interrupt with devm_request_irq() tied to the first platform device and
never calls free_irq() before kfree(irq):

- If irq_set_affinity_hint() or cpuhp_state_add_instance_nocalls() fails,
  the error path jumps to out_free and frees irq while the shared IRQ
  handler is still registered (and leaves the affinity hint set on cpuhp
  failure).
- On device removal, ali_drw_pmu_uninit_irq() calls kfree(irq) before
  devres releases the IRQ, leaving ali_drw_pmu_isr() with a dangling
  dev_id pointer. If multiple PMUs share the same IRQ, unbinding the
  first device also frees the IRQ while remaining PMUs still rely on it,
  and list_del_rcu() is not followed by synchronize_rcu() before the
  PMU is torn down.
- irq->irq_num is assigned after cpuhp_state_add_instance_nocalls(),
  exposing a zero irq_num if ali_drw_pmu_offline_cpu() runs concurrently,
  and ali_drw_pmu_uninit_irq() clears the affinity hint before removing
  the cpuhp instance.

Switch to explicit request_irq()/free_irq() tied to irq->refcount using
the static driver name, initialize irq->irq_num before requesting the
IRQ, unwind the affinity hint and IRQ on init error paths, remove the
cpuhp instance before clearing the affinity hint and freeing the IRQ on
teardown, and call synchronize_rcu() after list_del_rcu() when other
PMUs still hold a reference.

Fixes: cf7b61073e45 ("drivers/perf: add DDR Sub-System Driveway PMU driver for Yitian 710 SoC")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/perf/alibaba_uncore_drw_pmu.c | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/alibaba_uncore_drw_pmu.c b/drivers/perf/alibaba_uncore_drw_pmu.c
index fc934bccf4a6..0a41646c928e 100644
--- a/drivers/perf/alibaba_uncore_drw_pmu.c
+++ b/drivers/perf/alibaba_uncore_drw_pmu.c
@@ -419,8 +419,7 @@ static irqreturn_t ali_drw_pmu_isr(int irq_num, void *data)
 	return ret;
 }
 
-static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
-						      *pdev, int irq_num)
+static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(int irq_num)
 {
 	int ret;
 	struct ali_drw_pmu_irq *irq;
@@ -439,6 +438,7 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 
 	/* Pick one CPU to be the preferred one to use */
 	irq->cpu = smp_processor_id();
+	irq->irq_num = irq_num;
 	refcount_set(&irq->refcount, 1);
 
 	/*
@@ -447,25 +447,28 @@ static struct ali_drw_pmu_irq *__ali_drw_pmu_init_irq(struct platform_device
 	 * successfully, add IRQF_SHARED flag. Howerer, PMU interrupt should not
 	 * share with other component.
 	 */
-	ret = devm_request_irq(&pdev->dev, irq_num, ali_drw_pmu_isr,
-			       IRQF_SHARED, dev_name(&pdev->dev), irq);
+	ret = request_irq(irq_num, ali_drw_pmu_isr, IRQF_SHARED,
+			  ALI_DRW_DRVNAME, irq);
 	if (ret < 0)
 		goto out_free;
 
 	ret = irq_set_affinity_hint(irq_num, cpumask_of(irq->cpu));
 	if (ret)
-		goto out_free;
+		goto out_free_irq;
 
 	ret = cpuhp_state_add_instance_nocalls(ali_drw_cpuhp_state_num,
 					     &irq->node);
 	if (ret)
-		goto out_free;
+		goto out_clear_affinity;
 
-	irq->irq_num = irq_num;
 	list_add(&irq->irqs_node, &ali_drw_pmu_irqs);
 
 	return irq;
 
+out_clear_affinity:
+	WARN_ON(irq_set_affinity_hint(irq_num, NULL));
+out_free_irq:
+	free_irq(irq_num, irq);
 out_free:
 	kfree(irq);
 	return ERR_PTR(ret);
@@ -483,7 +486,7 @@ static int ali_drw_pmu_init_irq(struct ali_drw_pmu *drw_pmu,
 		return irq_num;
 
 	mutex_lock(&ali_drw_pmu_irqs_lock);
-	irq = __ali_drw_pmu_init_irq(pdev, irq_num);
+	irq = __ali_drw_pmu_init_irq(irq_num);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
 	if (IS_ERR(irq))
@@ -507,15 +510,17 @@ static void ali_drw_pmu_uninit_irq(struct ali_drw_pmu *drw_pmu)
 
 	if (!refcount_dec_and_test(&irq->refcount)) {
 		mutex_unlock(&ali_drw_pmu_irqs_lock);
+		synchronize_rcu();
 		return;
 	}
 
 	list_del(&irq->irqs_node);
 	mutex_unlock(&ali_drw_pmu_irqs_lock);
 
-	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
 	cpuhp_state_remove_instance_nocalls(ali_drw_cpuhp_state_num,
 					    &irq->node);
+	WARN_ON(irq_set_affinity_hint(irq->irq_num, NULL));
+	free_irq(irq->irq_num, irq);
 	kfree(irq);
 }
 
-- 
2.25.1


