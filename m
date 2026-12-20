Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50066606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 23:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fAKfmdPp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wa9cWbOX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=; b=fAKfmdPp7n6x0U
	zAaSagKrXqaohtGzwnRJjKd2HJnxCPpTa8TDrsuysibGuNaO4tjxzD+M2PHj8QM58wNDuwmY0PYCM
	8dbuB+l9lYxGwg4NCDD0dXSphSyz4tc2WFYexeU0ODwFYReRo8fAZ/PHsx6xN3FuVFsRwrnftpDig
	nsGxqrL3MMy4C7wyDyrplRyn+F1zV9gLaifyiZmFOs3zLCXfG0NQIfVBfg9P9s4v9FZWB53GvTntk
	m4Qfa+M7mqDqVIPsAMiY/nVGEIqYsTv89Tcv+R3vqQBRYamAKVXkUe+XGYzfQvoeYPWb7k+NSuo7w
	FULWSUih5PKcDGMfLjig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ7w-00000006tgi-46LI;
	Sun, 20 Dec 2026 23:15:40 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfQ5i-00000006sVM-0fV3
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 23:13:23 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so5385f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 15:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=Wa9cWbOX/7XWaTXnQjEfbumgJ0J+ABWmZSXFvk60dq2vxZW2UwbjuJC7yg9mtaxEFB
         Cu2eRASsi7ICAXfKHn1YZbuh7sw6aTrxSJcn2fhMp4sIamyM4ybA7pSCQnBC9RG+c19w
         k4jwhvPV74+0auPqEjfQORpghN91QivxA2yH8deTAMa4TBGnGB0sEInG5RDwOwCYMbkk
         FtMALcH+5Ak6/f6UGzVwcEPZxh76dx0BJijlj47smiOuad9mi5mjoXD00pqkRDL5v2YV
         eiTUL2qEjJRxWfYemTqP2UzmNLgqLL32ygvsg4rUc/AcHVK0qCPd38useuZiaabz68Qu
         UbXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808400; x=1798413200;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
        b=UoZVOZtFO3HupDFBVmKdRyxuZasx5O6vB+y20oIRXnYNSvwb/74B8RkVF662TteEKq
         MQQj+flITov/Z2PqR3MkOFAVn5DgMMtDMTsJz9JVxKqkYS9r9hYQ8Mcz24MxvICsXGNz
         arb4QxnE/u83tjrlTXk2k9EFOmYy6qfQi1wE9U2YmdowKwULz2saa6BbE5UoUe+YmpRn
         fy2bcL4/zmj4wq/tE+KkNpCn0iCweW1ASZsYFvDkkYa6gK3w+GQssUDE1IB3v/i2GOG0
         oxZYP0TLClG44GAcMlZ25rWuUGcxWUxjkUUeF6vJO/pDLWkNclR9VghuAGx7/tWAyzYL
         a+sw==
X-Forwarded-Encrypted: i=1; AL+hErGcFY+L+r3TQl4vYWSY23iq6qnYw/FeZpcgctPCFf9SDnuNMIkAFloQcvmdf512Ed6DdycSA/3ahjzVaPcnbutP@lists.infradead.org
X-Gm-Message-State: AB4q+uELnDieDg5Yg8vzzOvjPeJ/nay8MxzE2R1ZTMaeuXm+C4g2BBZa
	77jQUof+IjnwXdoBHcv5NIihVCGwmrz4IDBJeGmbX6d+6Ito0AiCwY3I
X-Gm-Gg: AZFdTZeZbK8/9iYJ4rMthJq97Aom3GOTM/Vgb4qGHrS9MWgetqX2CTmcAVXDFYLoTJP
	rXEw/run7dCBOUbUTBGrtjCr1y90YRrC1SBMmWpigQcpzSBNbygYi8wcXoEx+EsUWx/52lcxcow
	T7/cbGX43HJ5qAaxGF4p+fIP3Af1xdOutjLyBIgTa/IOujLEJ89jQLifx3WUHKLaD7tin1UC8Vx
	sDR4S/Om9B+w/CsvUTO3qU4YZYLhIiLiLtb4HDiXS/qpPPYClzQ3KGvJYCcFQQ73sz3YMvHPFKP
	IeKh9kCCQ/SO+a+x+YdgoDKHrk/KS30MixKrg/w+NYvxpR+VGqFF/tTZUpVZOzQ/2MfDZFSsGU+
	F1HZ+q81Hfz057Xi6pB85uqoHY5/TCM9icumvGx4+h0K4k2ckVmw8a0YMcbfhpnM8a57v8DRcgV
	R8SqcHJ0BrWfVADBcN4kPXDN8AN50cSyd2a4Vrjuq99Dk/UW0+MgPk0HYqhyALmAIyOb9xEN2bZ
	A9e7LFmPeXYBrPJbDD3IISxDVUqyl+XNXMJD4fhf7F0ANu0sDQEcCrX6/yoW4sXt2vrp1Qi36e/
	CSJz8Kr5Iwmjbe4ULC+QMd4MNypzC4us4PvEbvHvaJ2II99yZnbjTNSoulBAorGFRMU9T0B81x/
	3pd1XsnzlY62sxxWXGZRQLRY9
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr1824001f8f.11.1797808400467;
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:20 -0800 (PST)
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
Subject: [PATCH v9 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Mon, 21 Dec 2026 00:13:07 +0100
Message-Id: <20261220231308.40951-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_151322_301360_F49D4AFE 
X-CRM114-Status: GOOD (  14.29  )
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


