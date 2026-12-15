Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A7D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FL/OqOPv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0tFjRLQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=; b=FL/OqOPvDnJ+Gi
	T39lXYWV/pvYnRO8qH8tsFk9XUHgqANEjknyh1nzcb/MubPZl0/pVR76001pj6Nk2yvWoW8IjxgFH
	zZusa93L829kP7UpDbddLdUS+S/qAxtrIZ0PbnSZGD8NoOCMka2izLnGiw2hVX3e+4RrowMfk7iSV
	RIeKQ2wj1dTY4YTKeZEA8Pvv4uAA0P63ht39FirVdvwC4pZBIIVd/GjlT6eP2AsXUgfeUoAxn9+V4
	X4EBQJCMF18NJ+20qJCxStiZrSKepSdaNEq/4wxFFD+LZJinuuGKtyOkI0MHtsJeCiHPKk5sMW28C
	V9MxQ1svPm5DFOmXHYuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0t-0000000ADH3-20XA;
	Tue, 15 Dec 2026 10:44:07 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQ0Z-0000000ACaS-0NG1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:43:51 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso5514905e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331425; x=1797936225; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=C0tFjRLQRNq0aoQx8GGHqlQB2/YzUij7cVfutVEd1S5DKIdhnJ4mS1OPQxoOkVgO6X
         T7MGyLZifpYYXTQbXC6LMc/UVy5a/crsLEY5VGGbO2ZsDGrbt2kxrdwhhMJgmr56B25d
         H5ZZzHL42/Jvpte+teOFhbmmHTxpQRpdu9T+0hb6WNYG4nrfyFsoYItd9ttF8ipxBJiH
         G34SC+LXqdY+1F9lNyfaAUj+U5CFx4XkLMI3Er2YcNjVYvbZMiT/DQwBMSSknRI/o7qt
         WU9xu5AZ+3P+X/Zvp4X7m1j2B/Frp1eXpTm3DWOSEezP12Tn8bxxlO/AHARvyHMfvSO6
         +cTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331425; x=1797936225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
        b=vad/H8szfZQ/QB6HCCLilJoQeZQJC5lP0E5EznSiBF7LYDAZ6plPElv817XTd3O1E+
         L4dXRuhGgAUa6jM1hr+uL8+UupSE+LITIfBUayMe6eP0/UiyIFVr59qkWUoJo4tc6De9
         oqlqujzFOjRj37No+M5mr8VD7g9cAJ7SrxvpxjLeIOMqJ3KcdFQ/+L7VTFZxsFOJG2GB
         7ZFmHsdreD3NKV93AmjtC4JluKpkSuBy1C62xXI4a4Vw0ClaVlxeeiFBLBgrAMrEN8tF
         S9DaQm50txe1xRKXK7VdRFt9+N7Ark1ePxLs5D3lTExGZGywrLBltWWiwyyeiq4H72DB
         H6nQ==
X-Forwarded-Encrypted: i=1; AL+hErG9wViardL0AVSjqv1tgZhK1kYl5iTfxmXkAaCzJe17ehFQQZdl0IW2Nsr5CFBVHnHpLuRWhD5E2JRM0N1aRm5L@lists.infradead.org
X-Gm-Message-State: APuU4Z8mCCvkUQ9VqCYKJ1czsXOYarGdY4SHeF9I5Uvh1u6kVYciwuTI
	Jbz+iCXUmEtptO5Mk9UvX2JwzEOddFPYqhXKYHkFs4ZDjbupGRl1v+3C
X-Gm-Gg: AZFdTZc1fiEyueCI4P6bKACwQKXf9oxpgdvKQtv1o3+yx0uWYUldt9WZhVmcPKBQ8J/
	IvXRzU3zEv0ZtjOBXRV5bOn7+ckujeAZzkpFFL7RaF09mkuLEKpZkul3vzVkkTCPzoZfPGk5eNO
	VVZuy5phVaq7GHlYqSTgp0LAQ4uzQWoHXlfxtXFXHlZluZBk0TVg6YOJM4JKE/epOw+3JTvoHjY
	+W19hz2qHJo2L47yQSwJs8ux4CZ3X0P2AU/QGg1B++EqEjQsEB4w+tRae43xHUj8AnfPjw/CRnm
	iW1KXbk8w9DEMRay3eACDz36XoGYVT7LpKrxNpY+k2aEOziKmWT6GZJuHvRsehptcQiwku3JH++
	HrlkKAJYGvJ/173LBHklNM0LJWSNgSKNAILkSltk71mTc+c6/dfCSTGr4hkgLLBxq2vFKiTVRQ+
	D9AVlkM3kG3pANL7wVAsy0tj3Fd4t6ET0PVMOXYJFVHr8mC9Vd/tYFYao5lNzLmWf7IUHKTZT24
	Rd0uBIK0kg9aHQa5iVuxO4mfwccwUlXrQ6m5GH28xfonVjyR+qy2JwElYF/lbuMcsijonP+pSup
	6haFOFvPBauC8svKPuUz3+sgvWga7gmf5/mNQ5oR+OoLmkRoMePmfOI9Pc/cm5NguockKlV84H8
	6
X-Received: by 2002:a05:600c:8b63:b0:4bd:8449:7900 with SMTP id 5b1f17b1804b1-4bd8c4fbe29mr28732495e9.35.1797331425053;
        Tue, 15 Dec 2026 02:43:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:44 -0800 (PST)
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
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 15/15] accel: rocket: Return the error when a job of a submit fails
Date: Tue, 15 Dec 2026 11:43:32 +0100
Message-Id: <20261215104332.1959585-16-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_024347_171777_5761DC0A 
X-CRM114-Status: GOOD (  13.54  )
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8c4d04880..40121f29e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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


