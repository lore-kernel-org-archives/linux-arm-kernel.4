Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636DD606A68F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYv/RxXY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMgL5nWO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=; b=KYv/RxXYMhL4G/
	Jp1eJb/o1ilksxqWpwFhuG4b0AFrP175gvDIXxsEFyAaSxrP68EVplXvKze/suJB8OhYxNOHjszfF
	O4TlVqV3PmaikIEt+QcHTjFPhsKpyL29zgOfEmoqfvoYfSVEpYGKEHD0M0DcJQRGECEP42GJT+SxW
	iHb1QCnjmeVc1s6im6xPK51+dR+WACha0Ij0fsD4Ol9GDqcDyJEyLL2iLEFUZ6GFgA080H5jWxcOk
	dZr3PZZ3UG1i8eafPOdMRhe8tzNZzExUsdSuQvw20Dgua1pe57Zxi6j5kPy3CR/wcwA6q8HSYA8mA
	6/UuwkdO3FnBC8EOHFyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0f-0000000ACiU-1qXP;
	Tue, 15 Dec 2026 10:43:53 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Q-0000000ACR0-1U5I
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:42 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so478848f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=kMgL5nWOHREfG58oSa/8j2IokGd+x+QA2WjhB5U4P20YpOcCAdSQ07s7YJXTswKwkF
         3Uoeja1DJHPczjSgZ4IPmQzXBq3yigmEzYyTR7MsV4tNdHdct5BN/2U3pb9H820JRaSq
         jHBAzZ3Sx/0RkXqcjG8ima+fcihT6rp+Rpt4QjHV5QGbBQfQMxxFd/46pcypxHY2zz6B
         ZI7iq90D3tvhUK9HbK3/AOa/dYYCgMvqNMd0qg9ZZopHDup1ZMerbDyaAtWvxWmx+6SE
         mjvXtsakziFFmvgdvZ84RHLD7po3drVhoxG2sq7eTUpGrUBweAQcbCHPYQux+0Crl41z
         YipA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=0uSmzyw5lWoBIcQUTH0WmQ2M0dKbbSZW41XKWJTfWfT8Mcy+qTKMTPd/gwJWNDwnNO
         zxTxJ1Fu+9f7X+RAdv5OjqL90vu/0fti32Na27S5nQOxRy3BVxo5t0rZ2PytppKE6RiS
         aQe5YuRq+jEz3cmgtaMX1XyF//WI1rYFcn2U/tPN/HNN+ELUA+vaJ8l/6NuqUQDefX03
         7PeEHw/McpVllEbE+ihmTe2iSjsVAquC4os/KNirNrj57oZH7zB6bVXGgLYdSmT4v0uP
         3KbeikXLP07gx1cKj9Q0pn45kP4BGGQ6sejddGgZRLi66IO0LirvafcFqaeV/+1vjsQK
         CkQg==
X-Forwarded-Encrypted: i=1; AL+hErFmsGVjdw/C7jSuHBy7ERw/3om3QGU+HJ+mXWYVDVwWG6D5t6+IES3pelsF4I+FB9cPdvN7M8uuheivZUHCTpJN@lists.infradead.org
X-Gm-Message-State: AB4q+uH7fMpemNORYiWdlAxIfp4uUsNSRGj1IOYZutnbTWRBWJwokIr8
	KxNIdp4HxGk7JHfpCV23oHSUk/e78+jL7YKlxzjhqxD9Ar2lZHaS9c6J
X-Gm-Gg: AZFdTZcxHliBYan4GoqymZaTssqU9xkfS2jD03GhDg1HAbQAvvKQY67kdSjg4xiNYRJ
	9XtfWXsdq3W0AnPvNC+Mru6gEx7ELgoYef/tVOWfYo0IuzVzvM6HD6w9zmYIe4ml8kRWAbfSXCx
	5IWqlTeJIgXO7e9NADL1ARyv8rhZYVaUpD66ud5Fe+1YiF0gQ6qISbfMjrxgspN0A+Ew6JT5UOq
	fom+eKJjALtlLy6pHts4Ufwoa3yAtSg7JXBRoOaB5+CMO8e25MEpgqQ/Frb+f/5OD57hKMi7Lrw
	frZu0IY4zc490dIbKEmrThMa8lzVM9y+8wT3kGOleLMk7WX0yQXIMZ/bkDhUp+RBjQ31vqzuxbO
	WMjFN4irVg82dqgAWvRrGXYO7oF0O6iJAS0sxhPcWMw6/wtU0cOPywy29I90vk8Ot6bv6qdTpDg
	NBZaI95nGaVB39IDLGXHDXBZG0ejDEs8AwE8R+jOfm504AkXatdqf2AF4tmZiE44Wgz1lND8eDf
	7Gx6ZLXDLlAcMCNv57RYLcq0wuNG3ILlu40x18m+kWT1UdUCxz509EiX9SmhlvIvhEIPQbX5AUd
	jiYqjjtBhZAzDv7dPEl5DiYMqqHEwmqUyD7l12yfkrN6dsxCYxO+EigEOES/fDNc6UgwwL9C7e0
	=
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id ffacd0b85a97d-4e55a2126a5mr11816284f8f.40.1797331416364;
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Date: Tue, 15 Dec 2026 11:43:21 +0100
Message-Id: <20261215104332.1959585-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024338_502199_003FF083 
X-CRM114-Status: GOOD (  13.26  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 the IOMMU on timeout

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

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..10ed89725 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
+	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
+	 * stall request that never drains and times out (warning in the IOMMU
+	 * core). Asserting the core reset first quiesces the master so the
+	 * detach completes cleanly.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5


