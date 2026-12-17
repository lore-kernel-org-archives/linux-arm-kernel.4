Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D64606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EKVWbc1e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NCI4W3rA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZwuVJYi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=; b=EKVWbc1eGsrMog
	3Gs3ml48JerfJK6P9vSy49wLhlFqjj6efFCpkMZov7oYqoeqv1YFFxnZYIjR7dT89TU380FbaA9NB
	vBLtUoi/2N/paxJIO7Z+elIa2sUgx4lWbVtSL9rPkigrb/k4T4RkcyGgAs/9NDeI8eP6DANlFEQnx
	svaPhrhNH5/wc7BeKvRDFy0iUmujgXPq4NDctC7vMaUiHseEcqYJmHSUcDyXMIlFiBTHl622ellE8
	7oaYRXWfInq9KRg/eH5mLRh4xyrBKSV8FY6FoWpRSPAR6p9gMPg+9L7NJ5b1ra5SfvjRkYJPdH9ux
	27nsfco5uygPRA1YvXYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzD2-0000000FOeI-1waK;
	Thu, 17 Dec 2026 00:19:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBy-0000000FNaq-3lGn
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 17 Dec 2026 00:17:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=; b=NCI4W3rA0TUufBTMYPtubvPqcr
	zvo2Txr79yfyOivW3irzSa1rQa0eA8XTZQam0wvtZlJfVtddcTSYOd/F2H6tjrJFEsNZ1jH6UZJuu
	QWFq9OsA2C7qxwVKZ72XYFZBQ3qnG+SGj5RoNccR2iNDsPAJXT32RjnpJflPXP/Ttk88BJRsg4SyP
	pjXsW0OQ6rkKoO/H6YJjbDaWePm3+qjtvZyjDJGvMWTTlQ/0dI5cB1tG6gHemjAl5r0Zi9mvXBKJm
	hSRel8ZbQKV+dSZ1/rnNJMhFwShr0vF05q0qPFThKxspZtZvqtkH7g9LvcwBmVLyP1uSf2fintkNN
	t5HqyW0w==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzBv-000000078OY-0Iqs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:17:53 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4c84abcb549so96971f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466669; x=1798071469; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=vZwuVJYixw/otmrwo5HVh9C7w06n8O5RuVZJGb5W5BON6nxbVy1viJalE/GxkWQa0H
         cf2fAthDhF0j7JcaNjoBb7bvxqIt8ZMlqNwfQyYJx65q7TC3xZja1MKRzNuph+HHzedR
         0wwaQX6qjIKftKoqcZjALyJYNRHGZzVrKFCGfQEU3tuJmhfx+XA41Z0sTifZP3N0ouAA
         9XBwyjZou8y8KdbTAnQhxoX5bZ9dcLPFmXpsW+bKp2JGXVwi1J+zbg+fY8zsTHobWSRF
         LX3ciU1E4a4NxioAmn4H7xB8XwxFlpSwCSSGgCLlT4bVSvhLCmC31EAIh9BILstNtwbi
         J1zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466669; x=1798071469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pDrZS686AZYZkNYpqjeBNg5Rh88OUKu0c0jmnRoCA2g=;
        b=qd9bBhbLrNsIqUP1i5CZk20MHODZCdSr/RTIHvy1KIYj3FUdXYtcbO/MtD8NvxUPGM
         7wgMmJQstYi/jjY9XcJVLfVqDYoREg2LnBb52y0Ve8G0rkdMYRWIQuPGMZpLXciO6Cbk
         3Jk/X27ChPFufPlF30VVyIbk9gbSOb7jXzWoRjO06BSMIchOpACB04cd+Q3nfRjeKy+N
         8nFnZhwyL3POZoMor3ajLYQ07t5GGGcPHV37K3YOxa5wjLVo2noO1w/fwpiXFlaL0BXa
         qpwvT7YYXn6n6+OKRfdzFbUvuY2lfKOqj6fq/btCvh/uw3y5TU4up1Zl2jOZiQQtHqBt
         dmug==
X-Forwarded-Encrypted: i=1; AL+hErF64sCHcHCdFnAHYWIhjVrXbJiCeK0oKOE6ahFom4E695y2ltW3KoDgNFjQM+WzYAdqpqWkSKnPWqag5ZqtgLme@lists.infradead.org
X-Gm-Message-State: AB4q+uGsTdBKZFFPkqxjnG81ipNlajVZwht9ZnEvn2Zo7XOcfmWohHKY
	tmWMujxoeZ/fmMcXjXNEodpzqlGDcCsjo+1JpOc6dLCgZ0dpQFYLvvop
X-Gm-Gg: AZFdTZcUKrIxmPx98nh7xhF3+WtjQQCu5YW9EyhXV9he5TMp0pyu0QRie1cmOUdL8n1
	wtFIwsjtKM+LBEQ+dhm6lXyIH/+uOnFWE+AwyUiq/QLxdir1wR8adSXRW8/p/L/aoKdH3zLkHuH
	1zgeJQtprQPdVT4NIXyt/Gaw5WXcPGG70P1AYG3DMaumQ/YFcGC1OxHY2xwLJLbXEkL04JXiZ3w
	6NO+8rREx3BdKkdQfNw1RORVCc8CPtzwMcnYHr+IPfITlXsYgnLWene74HzgIrR0VmysCSiznN0
	rzQLVyxwTE5ga63YqBzMArQIeUR4oe0mQWWHuqSwJBH8k+qMlFKXJVnKsNmrgTs5OqDCchE6RUD
	WAozHh+9amVieS9WF5z9X67US65fo+II7quLK3B4KV0nnV4w/SKWxmJhr9IptA6d7YyOhf3LlEx
	h235i2uHR8fntXCt1JR2I+x0v2YrahRlgYWFpv78cSnBTvp7w1v1cSjx8Kfo1iKLpn5GZYeVSeD
	ehaejLcZTExIUn67Y5xfwntTm0YMZe5l54JUiYXStCYhuTYboo2RUGVTXZk3cuKxvAAWgE6J7gM
	SxR4HjnkSzL86SE8ENLvNdQ87DLlf+g7TJxafhf43ICTH/wQyYnzcpgR5nKS4wKUbPU8ti6Zo5M
	X4icDf51xbyVUAJCGPVW1hhAOzuPw/DQqyF1FxQ8os8FUBxY=
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4ec1e7ff8acmr221501f8f.41.1797466669339;
        Wed, 16 Dec 2026 16:17:49 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:48 -0800 (PST)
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
Subject: [PATCH v8 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Thu, 17 Dec 2026 01:17:34 +0100
Message-Id: <20261217001735.3242899-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_001751_163493_9B9FF75A 
X-CRM114-Status: GOOD (  17.30  )
X-Spam-Score: 0.1 (/)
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

Jobs before it have been queued already, so the returned error must not
be -ERESTARTSYS: the syscall layer restarts the ioctl with unchanged
parameters in that case, which would replay the already-queued jobs on
the NPU and can corrupt in-place buffers.  rocket_job_push() ->
drm_gem_lock_reservations() can return -ERESTARTSYS on a pending
signal, so map it to -EAGAIN before returning.  -EINTR is left as-is:
it reaches userspace, which retries per the usual DRM UAPI contract.
(Fully avoiding the replay would need two-phase submit -- prepare and
lock the whole batch before pushing any job, as panthor does; noted
here as follow-up.)

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 570e536f8..5128efe9a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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
+	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
+	 * the ioctl with unchanged parameters, which would replay the jobs
+	 * already queued in this batch.  Report -EAGAIN instead so the error
+	 * reaches userspace.  -EINTR is left as-is: it is the standard
+	 * "retry me" contract and is not auto-restarted by the kernel.
+	 */
+	if (ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


