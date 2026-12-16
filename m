Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B653606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Pltwa7s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I3WBptzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=; b=1Pltwa7sM0BkItldb3ouk+Xk+L
	YgVX24M5SSWVsRJ0N2NHSDPIXhhqsZTbWXdM86GdASstbq20QbZH2NdxwHQhzKct18w+2LBEHYpcq
	lttBePDYOZ4G0VDlh81GppimNuI1LjWKVS8zz+4G+wSxdmFN9tlBd2XQrlMCdpDiYMW9sLDjDhrS5
	mMLQFoLDKh13xlytKqzctD9b6a4MFK6moSFWm8p/xtWHYVPXjFRoehtF695c5j9nBCbMqtBO9L/j9
	XfLEpMMDINp8L/4OCAdzSnajvmDvAU9wtsMpZRI7eDvcIAHp44CJJH7eypJ94aDvnSytRFpYxDaM9
	TTjJUf/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlis-0000000DEfz-2X55;
	Wed, 16 Dec 2026 09:54:58 +0000
Received: from mail-wr1-f43.google.com ([209.85.221.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlhq-0000000DDUm-1rGp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:53:59 +0000
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1384211f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=I3WBptzGOQHraSTilFDrF5wKvtDBnADS0+QzMQ7lFdi9CIoqkOKPTX9iyaf5MZCiMy
         hWJkLFAtZWi815Oj2sG1MXedQ/AVjALBxLyIKvAJPR/iZrufn84+6xc5m+L3vsdILnYx
         T78mUWWyj+s3qZRQsr3bocBcMcQSzD57GPh/KzicAOwOHYn40MeVgMDf+Icr2tE4Uibc
         ybIb8Jo0MUhYZBikSbfb2Yqc0Q+0EGq1OxIOC6btrgBTVtT2n/qHZL99nBDbXOZWuiAA
         KJzkMa02kLbROrWa2g6HrA9XuY5dP4d4iKqsj1HkQycKBG70CmsMh4zgYD/Z0eZlu+MX
         W2qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=twwLyHt3HFilACZL+lrO/JDku36He5k3JmQECq/rCW2xyn4/gMVfNoKkK/7a7R3YNG
         jCcNe+jqSZyw7eier9tOcnQ6r11v7Nqcz8WGFIjKmEh8GKeiC9QKeZLJ33j4j/x8RC44
         FvAkB8ja74lB7h67cZajAQAtfJiLtVNTv7W539e9hg6xhx0QDlwlSxogiI6BjcPb7weO
         2EYfnic7ZsCMoC0F19Ljqj8zPhzh7fpuwhPcfPLVF3BZjvHzcCKowy4nNadKAZSIWVV3
         EfUEvTHIhtBjFU+/EQeDeyLpC6YkvsPwAZIX7nRlHz/kYwla0ydgCqG+lFbRjJRryxMb
         3wjA==
X-Forwarded-Encrypted: i=1; AL+hErGyvWn4+aBumk1XdKb+92znv4NNVDLc0hgeeQXHAs2wbkJ06lCk43wsdefEQxbNK755MW5YvZ1VHqJDhwxRpWDf@lists.infradead.org
X-Gm-Message-State: AB4q+uHfP/Z/F5Nxg65tuPrNCK9iXVn+eqs8PwsIXLN+Fdup9EZoo90X
	FWG5gT3KtNPsJeeyUdEF4nO2Fag6Jc0VC5OmfbtpO8YBn2sAcDgxkIsX
X-Gm-Gg: AZFdTZceTeUmH/4yYKSqib5SQSOHhuM2S1ZKLHeQRiQfATjmos+YuX5eQxJwoEQfgSJ
	yFrgWxo4wpKgZgURtSvrakIxfXUjCag4R2kvkp6Q7v3VegNHdadakOnAqzmgDuLs4OM/HdVj6nS
	sExbR8mL6K0fkd6rRg+BIOorQloKTnzOC4m9dN6IwLYWRsv4RdkZxzbzPQSMn6szmffvx8PnNxl
	sGFabxCO5ymEMn9UkLW/SlJM0sh/EjlNTxYP50D2KD+d83GSgGy+AFdxEw7vuUdi/GtQpDXu5tV
	VkOr+MVGKTBp/tVn4RtxWzlWf8B2YHtUEf7b9WZMWYPU2gP6AVHe2ezdc0Tq8S2BujVNMZAdM+A
	rjiwnvHyTF4nsj+M2OuSvapB39Zjbv99bmk+uueO1nN5NJzJObnDFx3yaDsOcaxUSufokNhCo0Q
	Y9XE3dJIOqmaeS7efF2I8B03spZl1F61WG4o75Vb/dmkcfLOTwALJeo/Tqa0vqpVX/AO5Q4Csvz
	qDrxx+NBbLy4zelntV5wCJKGvQhRWlZWvqTAEzYZMrdHCMFRyFE1GfuN8+LH5vnJFwpAsBOneR9
	EhIialJDtqj+GrpgKXbG9HVMBC19xs/ucRiqOCdw4SiUb679scKv1FhbE7Jldrwc8lmpPIGWgP2
	hf1sNb65hGu1IkDvf4ec/84CsO6xaEU7fkhasq14CeA==
X-Received: by 2002:a05:600c:698d:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd92d26193mr35602865e9.23.1797414832064;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 10:53:42 +0100
Message-Id: <20261216095343.2504526-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_015356_195489_2A561EBF 
X-CRM114-Status: GOOD (  15.31  )
X-Spam-Score: -1.8 (-)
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before, so the returned
error must not be one that makes the DRM core restart the ioctl: per
Documentation/gpu/drm-uapi.rst, userspace restarts ioctls returning
-EINTR/-ERESTARTSYS with unchanged parameters, which would replay the
already-queued jobs on the NPU and can corrupt in-place buffers.
rocket_job_push() -> drm_gem_lock_reservations() can return
-EINTR/-ERESTARTSYS on a pending signal, so map those to -EAGAIN
before returning.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d37a235e6..a594d50d4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
+	 * ioctls returning those with unchanged parameters, which would
+	 * replay the jobs already queued in this batch; report -EAGAIN
+	 * instead so userspace does not restart the ioctl.
+	 */
+	if (ret == -EINTR || ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


