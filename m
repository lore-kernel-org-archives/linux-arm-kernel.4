Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8506B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+YqZanW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtomZKg/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=; b=y+YqZanWgJeeRA
	PAfzcpuloxTBFI0ThNaLCIZLwvMUPOfRUM8IDHKfoHzqNglBKJRV9isRmZL6tCEsxvD0yh0MZgU4T
	5izjBCPeBPfeD/Msv2551zXVjd7hDgSDTD2/vItzztDp2qfUJt26bbT2IIRhwn79s0qKgO6K8m4XM
	HFGjp3HbEm0DJ1gjmiWytP4ozx0x0hWfkA0AIFOWZd28mjz6J/6TMmbH0WeZACM4f4eOk+7y58HA7
	BfAXOctSEh6bqrNwQlHGPAREj+ZUpO+T9Es1mruseTbSFc7svw4T7vCdChBgLZzliKP7eBBhczu0n
	OYO/Cszf73s0ltGHBW+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWp-00000007aOR-3zbd;
	Mon, 21 Dec 2026 09:17:59 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUh-00000007Yfh-1v4a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:01 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1531396f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=WtomZKg/fpP8gkaGG6j0hs5lfx+ACaEPBSnRvTouj0OCpDpkmZadPoaeqT/Vd4cTJX
         kp+wAVcfnTdonmHtyEVcY4SBBM7mADxBRwluuLe69I65aMVN2cVlsoVltss2nhtEjJw+
         dezFPxGADoxwHxOg1wQCrcUThQNXPdPqgayQFJuRwR6IrvFq1g+zztac7JDANEWmf5Q6
         p5efRUEukhQ+QmuMHrkw3a+w6D62/AN1KRzh01NrFmPIWAovxxl3FGsOm05tmrv0yaCP
         q7wFBn+guPlHAm4wWexWZ0NNB+kYIDJIPXui3RlUybJgZ6xIcrR0GQOUGpBVpKT5avHg
         e37g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844545; x=1798449345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=qgjlWdky78pi1vtYT8yURIxrFnHuSGr+07vQqUkJ53KW47n8ZwhrZ/yi71YgWKNpW0
         JDm7P2uo4g+wgdTikOGix0JcoCpMr3lYUpyt4pX4lwk6Dmc5ebXxg3uJppkIv9r4Ml5F
         rGDGuBxM1nUuQbgH91TnpfPH4cdiSO/qzACgER5F3ELlQni6l0oh7Jbjtq9Q4g/DdUx/
         MZLPk/rpNbWepiz2Fp4G6DBClX47+8kvSIHfFcEMQJAc0C9XbshGQnq/LOkDPWWqXjF0
         bKmTrMzMazkAMBPjImbBOHVXMxNxGKYDJKMc/0P6dp5LO/feEckb/c0nvbu113zzZRkM
         mfWg==
X-Forwarded-Encrypted: i=1; AL+hErH+p31zqlzSuRlQcT7G86RMYskx3OAPVFUW5y2gxWU3TFFBtWG6ad/emAkFkrO3Dut6+i14qi563/p24B/e1dD5@lists.infradead.org
X-Gm-Message-State: AB4q+uHBw5gyNDTL66RGgK1yDxI3rUmxKyUaSmhDMRX/zcBI/BFrpzY5
	In9C8b6XvrzwQay9uVeOdFjOEzpgZr5fFvzyp/s+V3nKOw5UTCdzqzBT
X-Gm-Gg: AZFdTZchSFUN4uCod/kPrmrgV+22vNf+oXa5hqekF4iHkhVrVNQ4xvL5fjIpFskUOSe
	mNkisAGFjqRH4w/Xvar68mIO+wxfHzpMGqS4OfJvY1QShnPqec2uaaITEdD/Q5Nnqs8p/ZH9t61
	b9xnbHVqcZPFsqaRxPf3PG4Aa2E2sw2wCMPiPVtWWRks2ekVYMvGiokYhryEzQ//MOACkvf388j
	eUot3qoG6bHpKJ8/NLg3KJkgZGppEtToyc1NS8p9X2j7xmbFwaewBuw6mjkCOnWkr04v4UaURFO
	Xu4oIcdvVyqgL/UsflMsSgv5AyWpf4rlufjxtWYXA/385PTAbmFON6iuDqRztKAlNMlxjQsXKcq
	2Macm+d/Kl24/ObAHpjUl1RjjMWCZYM6JS234zDwtnAFk7ytId/SR3O651b9T2ExMJq/7k42j2w
	TEc2dP7Xu/1VJRw7nCzkPo6ccO6tIZSDLFqMCXS/fEGROHIUJTjiCSuGt+MxtFay5z8qb9BrIDN
	Y34IFBWvotH97yDWbtLaQQRm5BBaWg1EkZR+igyaC0YgpZsabaP0znY4Qa84FjRQASLFWHrU0f2
	p/0WxLeBH17j4nR429IdYzQGr5xUTWm7ai5bI3QywTCgWhMQZGkYhL3MOp6IWB/ukTfxWxgg2P+
	kC7vJZ1bIRdnRoSZXbCup
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4eef7b76ee7mr8300175f8f.55.1797844545339;
        Mon, 21 Dec 2026 01:15:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:44 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 08/09] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 10:15:37 +0100
Message-Id: <20261221091538.17135-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011547_994225_164331F4 
X-CRM114-Status: GOOD (  14.45  )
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


