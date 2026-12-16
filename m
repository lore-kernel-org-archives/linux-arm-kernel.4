Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F268606A686
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KgugD6yr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MJT/jPxu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=; b=KgugD6yr+mkA+X
	75iH9b9+GetkioNX5+noufVf+pgYMsIGqXIYXyITQ+jwNI2nuT73AGxHlIzlrG0zbClh00F2ykK0p
	L0NaXfJIYkOAHaZ6JUO3qKWnvclqyMjxDHvMT47CvVTo+DcWE9AYPnXhvO7uYox4Ru0DCKdhgV9XS
	+jY0HAHCrf5on3bv0H7SxhoEWB7ucziq4gryJmPpqkOXU6xArpUNrKl5C7S3M7VghBx4C0QCZdinb
	YpeFDJeRZE7iEUGGlCBPDn3hlIVDh1GOJGKBzKMtFbyYS/5+C6h7O6XHUBHcStmWZaxOeTTWNQ1fF
	hZphuV81WKr6V8SMZ7Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk7I-0000000CuFo-2iYc;
	Wed, 16 Dec 2026 08:12:04 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdk77-0000000Ctum-3WhQ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:11:55 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo75539f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408712; x=1798013512; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=MJT/jPxumjnwhFtMqZVZY/J4PF4Vhl9XXuzJTZ3QNF1B6TmRJOR700atpYuAm8kv8H
         rVKp9CIkhbr5vvvbLIC5GrzwNTrWKuS8XnvLvzXsPkL3X6nQA9EK9tQr3zzRmJm2RlRe
         s7mG5J+KxYYp/ItCiwBJf4m/f67YeS0ywV56rw9LvOPpsB75+k8j1PqaJLX65TFQdzlC
         pXyKPwEXjYBtWbyUi1ZCXTI8o6QBxiboeLSm7jd9bFBWnUQlYAz09eAWGqCK4RyPOORO
         1SldsxzHoXPWaFbNIqc5mRiJAMVzezQPi55vVlleCRIbyKnlEh4+Fu/c44fHKnZb5gP6
         MbNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408712; x=1798013512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=tjks38OD21/aYJ8W56WXBg/1c9p6nLOd0446oNfXb53v/cyXL0v2xS3TWHlbIfyPmh
         i/awr68HE5qkBMPEnopbSGKG/oL880NQ00Ngt0ALn2eyarar4DY/D8OtdW8+WftS/fLk
         4v1ud4aPwo1mPl/ONVZnUKsKxfWHGhk0YeCbSXhttI+I7L45McXfIqLkB5VNiN6GR+hX
         DcvmWslZNdadCFH4GW44Q5IhTmszgB8sEgaGzQXu/PWq7RhYMwc1uTltSeyoLzfqBuuc
         GH3kfEKDqZwxLDoA50qYo0qthZF3kQ5u/em/ACGtZO/1NVzfJ/UImEXUvUHz3yZ4zpmJ
         2Oig==
X-Forwarded-Encrypted: i=1; AL+hErGTYsfUYcDjlhrLJh4Am8DbZMiN7/CCiNnovm2EAJLYAnNn71kyTnxkOcgMtCSNyC/Fl2gV3Fmjfq1HfftE9Xck@lists.infradead.org
X-Gm-Message-State: AB4q+uFGh+ozETLramCBLpMqkPcc675C9UTSpNQrZ2rn0gAGSZIvZ612
	Ip7FboMAG1yBTsGhBqyRCrzOmbmg9bAIlyjbsUt0zUzBt4VrU5d19f0e
X-Gm-Gg: AZFdTZdSmlaWCXFzsuCV2QkUS/YksQEJf6dhzbXz5xf4NGSQPetuxghEeDeGoTXP4qz
	X7WaccyvVias6r//DvWQT0ha8p4WEOWhw2nYWokOaYCclW2VzX51lBLBJRtkzDlc1kn35fy56OU
	PRlY+AKjX0rHo2h4pvfPbRf4ZiWh3xPYh1PSixAWyXQkHL4KUwVhOJBmMeYkh+MP2qRIy+z6JBK
	8oxZfBtLJGSl6fiPDEFV/jqd3X4YdCDmCG60xUl+LBb5HKLdbu9hvrpopkO8zaNvnGl3fhdjl1M
	bScwzX6HyOfnSRdg/Xk8pZxUAq4r+JcEuCA5tap4b2wv8u9+SVLyqE6D3TeEeprloldX6gmqTR/
	4fpL7+WrMzjR1UeJc6xA9Ab21zCTNLd3J/9MNHkBo4nNA2Pf2OZ9LMG8yOSH/86d6O8Mff/QlJh
	cWNdUO4dDvBvLO/U1k8gPn1ytDJaXyu/cT7qmVsJvG6M/GkmCB305sx7C7y6Zpkd84Zh8Wf2Ib8
	pNI60/BFhqiU2VXix74Qx3EILftG5gMyzFZqj/WV6sm8GOKuQTmBOUQeoRo9zw8BUcO8jo545Ke
	DmMZ1YK421Imu+jbRRg5NjcCl8q8YWOWB8+cJGUCy4vV4W4OHxx9g/KObEMbHtand+BTyrIgJwh
	YrOxkPHr/JVFqPMmwV3lL
X-Received: by 2002:a05:6000:1869:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4ea7bfaaf75mr2483849f8f.6.1797408711813;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 09:11:38 +0100
Message-Id: <20261216081143.2332759-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_001153_921539_8AC91930 
X-CRM114-Status: GOOD (  12.90  )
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

From: Midgy BALON <midgy971@gmail.com>

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..9bc66dbdc 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  The reset also wipes the page-table base, so the attached
+	 * domain is dropped below to force re-attach.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5


