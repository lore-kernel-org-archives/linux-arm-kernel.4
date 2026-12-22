Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3168B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hv2cG44a;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MMj4GnIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=; b=hv2cG44aDddFEK
	k1idUI8xEDfvTq1WATd2dSHXKtqfkE3xpL0Rw4JJwUCdtgm3nzveXEIbrAECH23soie9dFrShSlkL
	YC+7UaWXYh/yvouMWNAZ6QfhCVGLNJLbHGdoIwC6bI5QvZ0Rfa461tmd2EVRJ2tJ89Kujvj4maplM
	eDp/hzI2xDn/VYvy5Bu6Zxd1z5Lk6wL9UdPtJLEZZsNf5otlY7f1ZRlpAzeROa7hwZMZDkeWOEoSa
	+eSrdKRxGMPg4r+diXufgEvexm87EKFsGkVunAHmHimxA95k6H/Zw3zzHMP9z8E49fm9mMvux/65t
	v5EjJ0l1+oTpYA6OmM5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Au-0000000An30-1zq2;
	Tue, 22 Dec 2026 13:45:08 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AU-0000000AmZm-2CRw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:45 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so6288215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947081; x=1798551881; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=MMj4GnImH+AahSDjUwd74wxmmOWcjqK9YjEMng8mFbOyl1HHXl4eksrAD+6FHro4z+
         HW034wofgDubOu3h05EMsTlf90BLfoGd5ayskScR1pBJR0NEfEv8nDxfeaqCq6DabBxP
         CGTEd89ZYbG6ECAWByBzbreGYByS6HlV85SkMhaTvJ05/9Swmh+1jmGN7l83s8gs7bbe
         NbTwP31DESCmyzakW+zw3iOGoe16KdsaoGK1zVqkDRuOfSvX/q+ehh3F4s8jZxBhUXyu
         cLuWc/aTVUPK7P9oiBL0+oQAvP87duNAbCHbQJn0GPYYJocl0kwH3LcP25GbyN5iNB2I
         yWvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947081; x=1798551881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
        b=GsTAk4KROBNbSzYbVzyTtRRyd4bLQGokekeXml3VPE5yvLWTDAm4YiXfeMXlWhD6vZ
         DKXnMH7hVnC03YJt8EiUuDHbu5HFfOe2QvqWexh0jVp6BwAZsib4gSmRthe2yZl7+KDZ
         2WEYCsAVrZKDCUrdnzThG1IbetXsjFQBVgR6K2fNYMwpMrG36NV19x6CyFPZ0IoxhsJ4
         gOXscuAKd48khyCZJTJXcOxxrwIPq6LVqdYBJdgvY0kJN0la5FJ0hAdRks9mLoGmAwDx
         HJq8ENMK+rbjifOCtF5AXs2C+qmlM6TUrw9Uodr/vKP5qYswmGgt7AOtJLktZq7ec5ZC
         M/xw==
X-Forwarded-Encrypted: i=1; AL+hErELKT6hGvAGuiMbjitOX5bQTZWAMdN/6xnRdQm7q/mIM9UNh0SwhXVG0cHXdB+Jt9XhTtFX79SxXxKYwXnrXUTJ@lists.infradead.org
X-Gm-Message-State: AB4q+uG8NGqyZU74GqhbCYKWO9dMjlThKJFl5qHJExX6U7USJ14QoJl1
	w1rVCyoKA1U8lbuY0uPkph7+pJdzcvZoo5KaKd2Z/Q5cC02gw346MHVY
X-Gm-Gg: AZFdTZdUAbJ1rINFSjm2l5rQl+vj9hRfBDF7AC7pz0ugZDWG8YTx9Hx7QVc4LgWlFO1
	/Zfqa71ppWEY5K3sNTvdrDLlbiIESWQ70G2RR5WrFlbT+6salEwLToo1VRiLTHfEj8VWIq7bsEk
	+39L/H5grRN/SlrtHJ+NsNvWB8MBVxf6u2mOJ710v6JdybCIBHPZOahDkRvFhzXer1b7VIoBv02
	50XflTqU9lbOVQJfVUl+IhJXo6ooELZkK3qGnYzVwbn5Kz5PcS8cXpwlsj83ctLAFlbprLjDkEv
	l/KufQX4WB9XB3SHErUzDBPepwfe8k4WwF7CKfD7mykUaWoHnnMuNFuenqBAbtILbBY/pt+Bh28
	JDdNvf3om3fVR3HpvZb1uP5rCCYMJvdMafXkpvyJdter4HbyNJy9sZRYmbBMpokuOBALuOZ6Srf
	zghMC5OpVYqJPaFTv/f64ptt2Zj1lhZQlPc0CLTrkelk81QVbJFwJm6D8NoalNmhsSQyeaE36tC
	PPQ1PKTNH3RLq3YDQ8AV/Q2zie3NG9vB0zzQLWVgK5EzR4VgFyyDM+H1BNYAIaMJupAynxVNd05
	R5Qk3vXkML6IWa7JFLuAWFk57cHXOF5ykx80DjDycKhjwYQ0D9J4MmplDmUXlc2RVZhdBYEYnEp
	BEcwPYi8Y/XLsVJNBs87S
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr38896415e9.26.1797947080841;
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:40 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 07/08] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 22 Dec 2026 14:44:32 +0100
Message-Id: <20261222134433.120031-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054442_585079_6251FD86 
X-CRM114-Status: GOOD (  14.42  )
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5


