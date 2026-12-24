Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D25606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/cpuQWu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Poz1Dmj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=; b=U/cpuQWuYHwkwU
	U+2vUCU8Zof2YL+ZE0FUlHBeHWh8eq7ckQzHAAp99Q0E/YHO5iN9Jt+KwF6UphYl+Du2a6t19sPcK
	6sbmK/KMJyi0wFF/9zwblRxyyyZD43mGxgz2Gxcqo1QCZUUMJ4x6KhlQEMUOJQm+UH4WQQzyvZtAD
	24H3bNkuHp1YAjPqJa2pU8hSes5WSmu2vW2pxlFr4ioZ3UFPdCaoDyUWQpj4T/x8Nv1vnxPzD4CP0
	T1xHpBCspJLGXMF0/dzdmagC78xIWIoJJ2x11MP8qC6ExD78WYIQyVBYrZvekPPc6bhKlABeN4zul
	+9FTWQDkJaYXboVyEVqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkLO-0000000FJu1-0tsO;
	Thu, 24 Dec 2026 15:03:02 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkLL-0000000FJsr-2YcU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:03:00 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1761206a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124579; x=1798729379; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=;
        b=Poz1Dmj4I7cAOmAD/+2p632RGp7Djrs3BPp4jvMSiW5Koeqkp4clVrJPq2048ePYcc
         bogsRYIN6lbNKoa5UAB5XkAIELyhMKdoBaYYEsABG45dRV4CD0Kuh9+LfjHXSk4dltXN
         vehP1xzJlf0MsezrxEj3i26TAxvOG/gqM9SU57J6b7RdCryuXL+GYxb3KN1ryrPvTsLd
         rWiqpTeaPp9m3LFF0Pa/BsHKzNfZZtNmTu76vkzbHID29UX3v1EakH4bvHSH/e7bnOp4
         vG+6rsRWQ8VdJfYJePnNuybFRPrEaI5r45gkd9Nqtp+tIgg8u73b6QBPnV3L3BsG49lN
         /mSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124579; x=1798729379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gsq7Wk/LElvrXDShWclkHihW/Go7zoRj9yNxNbFBqts=;
        b=C3w4tcj7FFcGxYNhxWlK0YBeFYWQ/AJonbp1T2Q1bWBV4dk2oLcLTZT0OhaSX+hh1o
         /9YdHoNw591ht4mml9bbdgT/FbDz/UBJfQUXHvTu+F5CnL3GknLNyuJi1Awnq24VYgpN
         bEz9cUhbi536Jy/PLaFGsmkyUAqnZw57xxkGMecfTrCD2fOfeEbcMcIO6Wvpio4tMqs4
         sv0KkoR7CJ/dIOIoKO2xLT0vI3FjsaZxs5/Z/aRZ0CTED9VtU95NvFAp0fgdy4kG5ZID
         OGdsbzev2O6xOB1551ol/MmRsOciyu3CXG9vgKjitnjQY3573EXHs3/v9YD67DvWzAwj
         u1kQ==
X-Forwarded-Encrypted: i=1; AL+hErEnTx3eeHM+HozjI74JtFjhMsigoKCiebOQeET1iaI80PwogC+NLORyiaeA/hSjyrtmjetLPpJHLhaq8n5/Dlpn@lists.infradead.org
X-Gm-Message-State: AB4q+uECVhprQ+cawxvfIuDst8E2CgAxcBAtb7+shH8WIofGBRHH0aby
	MTlNXlZHO1ivBUzD7UJ5cLOiZYQY5Q+beGd86oip4E0EgC6cbF3VhK4z
X-Gm-Gg: AZFdTZcxLEPY9mHicgMXUOG8fjmCOPswuEJPkcPIxjdiWD9by6q10cJM7pOuN/CXqhc
	4qA4XdnZZ0K+5XKO4U9uA577bKdO3aUhR5bCJl4ZuoJx7ddrbdWeBUuKH9mGpzwgJxewtms7UF/
	rJGZkiIp7/nfeMk5qdS9X5cBR4TfGRA4zzRpsgVGWVkkH/XzPCK4DsWPlSMYdapelR90hM5onOu
	cJRN6FbErSLGai+k3W27er4n/D9WBBjVMI/pglYezmusOdHNlePW6O4yomr0LEJikcZbn7/Tjl+
	oyhDIycFt5lx4fm7yWvGb7ww/3hCCMwPmrIdlLdP261tZQmP37hWAyvRs0knjFm+47deid/tbO3
	+t8107yJPonyCEudfyAMZjFrbQm4gPSk+BQE+v3S3XReqb6435BPzqAts74OLqiGR7ln1PzddYP
	CvyBwO8LsYbxgv6EeAZFCrHhM4+ck5khRYVR5wMo1d+g7VJVLkSLZwuK/VfdR5UkoerFI96ElMe
	gjcFhzChcXXVjeUsONWjCgFbrczrHMIj5S2+b5bCPk/7UAEqlUBA8QAkrW2v6TDvGAIoF+QoESp
	i+jRWQ5GvrtMLiVlivv1voq5LYb8HMBKcoGi/gn2jLtr3Ik35g79cv9SziobzTx8SRrkOdeLBMm
	XsvaDwfBiKwjJKda2KNNA6XvlEuNDFvajWuSE8tlzhLI0H4ZO9nOUqzQLlhIqk4zf7Q5i/Pc=
X-Received: by 2002:a05:6a21:32a8:b0:42e:7dd0:12c8 with SMTP id adf61e73a8af0-430dace74cemr9553004637.3.1798124578474;
        Thu, 24 Dec 2026 07:02:58 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm14073950a12.8.2026.12.24.07.02.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 07:02:58 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH 1/3] platform/raspberrypi: vc-sm-cma: Fix cleanup of failed dmabuf imports
Date: Thu, 24 Dec 2026 20:32:21 +0530
Message-ID: <a5f7db7fc257d88fee7f1f596bf5ea3dd02c4ceb.1798124500.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798124500.git.sinha.aryan03@gmail.com>
References: <cover.1798124500.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_070259_642567_BA1BB895 
X-CRM114-Status: GOOD (  11.64  )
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

When dma_buf_attach() or dma_buf_map_sgt_unlocked() fails, attach or sgt
is left, holding the error pointer. The error path only checks them for the
NULL, so it goes on to detach or unmap the error pointer & crashes.

Hence, We Set them back to NULL before jumping to the error path.

Fixes: b67867ec7ed5 ("platform/raspberrypi: Add VideoCore shared memory support")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
index 7ba6e1f2a..d9535b88f 100644
--- a/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
+++ b/drivers/platform/raspberrypi/vc-sm-cma/vc_sm.c
@@ -431,12 +431,14 @@ vc_sm_cma_import_dmabuf_internal(struct dma_buf *dma_buf,
 	attach = dma_buf_attach(dma_buf, &sm_state->device->dev);
 	if (IS_ERR(attach)) {
 		ret = PTR_ERR(attach);
+		attach = NULL;
 		goto error;
 	}
 
 	sgt = dma_buf_map_sgt_unlocked(attach, DMA_BIDIRECTIONAL);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
+		sgt = NULL;
 		goto error;
 	}
 
-- 
2.46.0


