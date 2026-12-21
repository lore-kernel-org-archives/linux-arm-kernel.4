Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5127D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PmE/GU0L;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu9qCZg9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=; b=PmE/GU0L5Iehrk
	DU32zTJHCjo47DWSWqJ69snQEgHo3SI4/+g8LIsuIccjKz0jXweMfdkkL6cdG8qpbZCXn7NA3RYG3
	RSMe4Aj3Sq1ApPsM39mRFEe+c2mjSaBcJ58H+2unFyyp//ZOZqmOmuCqF5ue1+21//qvD9gHo9S2a
	8+z73CF4TAknkRfG9a9LcR2E/0It/tl+sQZ5gu2Mo2Cacry/1qvEuLfGStclwZm9cMLZhBJDDBybI
	OEOQqc7fEhQufQaNAk0is/KlA71dQm2cPDPnLWjLJWhiEvkxBctJZ2BDFIarAC4rtIJI5B+RCj3BM
	x6WAnfuUvCV3s9jFw4WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc1f-00000007tpd-1FYe;
	Mon, 21 Dec 2026 11:57:59 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc0v-00000007svz-0UFF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:15 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso8047855e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854231; x=1798459031; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=Nu9qCZg9oKaCSnpq0jufzGUqCL+DgNJbKnitDcz102LkHbvGHphT1YyEhRLooIG+X6
         3GzwP43mCQwKr26WAuvDIo2q1Px6Tnmq2hpg8IyOnElMLn8bWGCG+sazCyVaV0zEEE/L
         99WfHjdU+hPN1w3jyC8FL3yilH4b+WU4jnfstdRJwvVp6AdHipZWZjDA/Vh6T+uayNNK
         13fgX8U1xDXNBy2ccGqpLL+XTH2y0rdwOIuRfHGdqSgGI2wOccKptmDw0+9omA4xtXTS
         mRnDMbN4iIlRlrU4O2Ge/bcXbBwrom5j4ELoPBjG5eX7IErYMzpOXzmr/HR6+AjHp40T
         PZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854231; x=1798459031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=CCr+DMHVpEsCvzQmcabCLBFLorrqY7kM6fg64WcPbACt0Bhh3t/wfzavFnj+Ayo/T8
         U4pB1XFAZJT50xMg61qAi7deQzYuPZqcdShj7wc8x8lvxG09XNcsJDY+U/6JNc8V1ozd
         Unm0l2jBcJbiymq2KFDvNET1iua84VWxcKiQzsgsC/Xgsa9kjyNC+ry2gnGayBPNdYVl
         NsQHXhRwkR08mtvW5KqUdnCDEd1NoRJGIU1LGrkhzIPDOQ7A7qmZRGEXnj4wKus8jIj0
         rkDS0Tuh35mB022o/EhQwkFe7jfO1C86UTKX24izxkrk+EblTkG6vzge46v5T+IqCOhW
         Fclg==
X-Forwarded-Encrypted: i=1; AL+hErH39pPE0ncwjXJMgyGoIKYoRPJB4XppqQxUDKF5efeB18w1y9v5SZHXWdf2tXBkxdUdFDzL+MxEgQ0uC2BvvVPC@lists.infradead.org
X-Gm-Message-State: AB4q+uGVHeSr/YHUKAK8XGDE1Fhj7qoRSxbARx7+jEYzGGtsOOdguiRe
	WEuWdCLWFv5okVfJ2Tv2TWCvk7p2PQXy5FmbXWM3Sn2EBF+KBjSAacZ4
X-Gm-Gg: AZFdTZdSZamAr/xZaxP7V37ynWTuZG1gbRD9Y0I0kCQBtfTw+Rbv5Ar/krUa3v/XfTu
	3kCYm396vBuZtIUZEwh3dc7loLjfv7sUhtGAQFhRhIecNGedbCBsnKLh5t6jM+96zjoTI2f3DOT
	WK6NXApXgy3TVbicN7YlcM8AlgLdq8Rlhw4eyJ5udh0Cn41rxoVfO7nqtAi26NtSUgoOTCcy040
	bg4N/+LTjJ9HaqMI1Feky+IFMO4w0MKb/pbMyIWa9T/HCcxtI/lG8aqA69MVnL9uNrufN21UBSF
	5sHVnRBqWtdnOWvSGExYO2nEO3DWxWCBOrYZ6ZlyLtiMzZJ/vClRhF4cQbPymlDorwkoL1xYBTJ
	PMtXrxQbOnn70sBxnjILGF0th11qMR0HcBs0UDeDBjFwZpzw9fkCApdysgT+5PYHzDlsPSKfJrA
	XZnSSL+gG3vSr5BE+DKf9N1O7sL5Fv3JWD1y/cEL7v06RL86jsDtV/Rp+15U3gXPwcbY9Fpfxww
	DKOsuKJrjIpMZ1fRjHVQtvRWJu8mDHdtKt7KgkrPWVgMMOBIUPUTfgp+nFR/BaEJc5jy8RcRQ79
	yYkYSCGjmVeZ16Xs5JFqPX/s01j/q5Vs2v8WwU+zeYU5Gaj4x8fQk64kAj81Gx6m/V4MdOhAnA/
	rsL88e6E8JgcMWbO11qqkflwi0Ilv7dB2Mu5jDcZgeg==
X-Received: by 2002:a05:600c:8b81:b0:4bd:bed9:22bf with SMTP id 5b1f17b1804b1-4bdbed9247fmr61074375e9.16.1797854230657;
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:10 -0800 (PST)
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
Subject: [PATCH v11 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 12:57:01 +0100
Message-Id: <20261221115702.99742-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035713_230135_74E75AF7 
X-CRM114-Status: GOOD (  14.45  )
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before.  Note that if the
returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
rocket_job_push() can return it on a pending signal), the syscall
layer restarts the ioctl with unchanged parameters and the queued jobs
are replayed; fully avoiding that needs a two-phase submit (prepare
and lock the whole batch before pushing any job, as panthor does),
which is left as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 851166af4..3b66bd1a2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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


