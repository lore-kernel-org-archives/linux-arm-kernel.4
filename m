Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE19D606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DNotJn87;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uM1/sis4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=; b=DNotJn87dT3sag
	Lq+Ky0VKu/wRNSG94XE+Sn1zlkKrLO016kMu0WrJctdoKdogMABN434eTX/995Wz2Q5GgnwWzxaGm
	Hps5POPFpsu5UH1olH4LZkdgEbGw6sYhGib3TsSYNH2I/IreV/Fjz1+hJ54d0X6Ve3YycR4ELu+JE
	ls/jF5wc3gOspKK9RjhT2o3WMb1OJrmaXKtlVszhgkI8lzX05o2cFZFrF7i33qeWCI8+E8KNJf//z
	Zlb7fvZf6Th2foEClHUoLM3qpSNnuyZfK5Ts26O1V8RkWWEBfX4MFtade9jgjOhA65mKqdihKhOjF
	BR75RaiteVxvzoONvH5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG9-00000003S3K-1jrv;
	Tue, 29 Dec 2026 06:00:33 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG0-00000003S1P-2QVW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:00:25 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-7576cea030fso516197eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524023; x=1799128823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=uM1/sis4mWwcId/ScJvw2wZstFqUd1/jD9QYEQIGjIsViJYdabzX8yzw9lFRKAM429
         7yv06fdmp5W7cluJLXBF3cttM2MfNSD0xXSgrf9mhjnQHgnRlKILlbdXO2eb6zpyhzEW
         c45HWGIGRlIKxn1ETmj7r3qcqjMZcEFsOH2H3ZRWJrzzzxdy/EldK3g7qGsnGlyPkkcY
         b2kmUwplhzc2ICwAZAfR5Bbr+He1BaVmanHc7EJSdiPasZV8fewq0TrvNiyxWLb2r18Z
         Wuz6sxxAk/Z477vgSe0IngkkS/Y4ZnkjhlMkCPPDpYzWEFS2RC86f1ERrIWs7dxd9XXe
         J6FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524023; x=1799128823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=sKICaOSGc85uAYZz125y+FoQ+7MdW69WmpNIwctOkxxtJIxP4JMGUElYWfhqjrjnTu
         WDMFHv/faiIi6pciDw46Ul21JsR00ZuFdAs9YsOcHzvhKW0NRUKzDjAhU4gAjj6pvgyS
         4/0Z93lQ/6uOisiyDmZd6OdJXxWDg7WiVyObDZsWcR+eliQGSpjfVIg/tvssSx5yLnqG
         ZnJjihkmRaXCFcJTXJYwMm7mNWra2gCIq1tH55Njw5LbqeN4TIhLpWJEY+kVDuQdQexN
         a+hNJYze9E8k9BtOn8j4RFH9nFTmBWHBkdvY9pzsbFjY1zlZnqC4mt0WyhaatOtrrv53
         v3qQ==
X-Forwarded-Encrypted: i=1; AL+hErHM9MkPy7tPDPQHAP6MfJE5VKwwc4C4Ki8/HyEoxdEd/4nNUEH0X3bYtzsfEIAoTh+nQmdxn0hVPJ9pp3148RJC@lists.infradead.org
X-Gm-Message-State: AB4q+uHYgbxrdckKdpIP4edM6fohCbuaRwt/taY7mjrx7PcPTQLl1edL
	4RsuCWxOQ7HF4IU30NrDX58uU1Uin4ihObu3hcMl8tE6+fZiz4poiraKKlsIQg==
X-Gm-Gg: AZFdTZfK3Uzaov/ZVCI7g/BsS3LkqEvYbFXH5ZxS9a0BAwvH12jdAk4fJeZ3/KjUzsq
	emc6sOMgRO+Xivg5XVYF3HYAqn7xOm92FTUMbi0srSz6Dx7LztqDwQaRCjBWeKwR/NWO1zNAqpZ
	IOKdpJUAcfhxn6qFm6CYOUl8pM4kkHkFnaleaLJcQfnrgZWMJc8VU3qpULCdP/G72IFQKSjlTAH
	Luk/y2IP92SQypj4AK8kzQQox56zWLcgslc7RGj38WPHj9/8k8UmKLgyXDc7Sxie3d57m5UPuQD
	kKwKHXkY8NiieCf5Y1Jk5nzp0ElYKeUHQ/5AtCCRGAgGrnkXSNeTf/KJS3C4g9jCCE2divrZZiv
	9qA76v6eK4oHqV7y122+1RNExQbUon1RGJFUmKbiS+BVyqo7kb7BNOVNVwKARLoSjWPOfip4mC6
	FLervStDRXCO4a46f/z4KMRCGrNy9DD+TVk1ioVcqrR+03/V0o48FONdORP86P+kd3abym2Yjmv
	BWniirIz/1Gz+UPPLOA/KtwPBmO4SK36X8awxfIAJJVb/DD6S1ve0IABoHS1xzvczrs9bi2KCj5
	758DE1jt/2jFZp7lUoBIoSQ/ZDj7AfQtMvV97KOCvZunLoPCGoy6UvgJQ1+xgwbnf9IN5XhvX3y
	ky7R3/ws3cKBfI+p6Z2hM3MbR9hvthBzU8g8U5j7amIP1IPxL1YZnvCygsazjDcR5XA5aRpb3KZ
	qGTyc8LfEq1JGzGcJlvp80waM/U0fSgQOksw==
X-Received: by 2002:a05:6820:60a:b0:71a:f390:ae61 with SMTP id 006d021491bc7-73ac807b35bmr14619094eaf.86.1798524023373;
        Mon, 28 Dec 2026 22:00:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] mfd: db8500-prcmu: Free the interrupt when the probe fails
Date: Tue, 29 Dec 2026 05:56:22 +0000
Message-ID: <20261229060013.3907266-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220024_622303_04F388C3 
X-CRM114-Status: GOOD (  13.76  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PRCMU registers are mapped with devm_ioremap(), but the interrupt is
requested without devm. When adding a child device fails, for example
because the DT has no AB850x node, the registers are unmapped and the
handler that reads them stays installed.

Request the interrupt with devm_request_threaded_irq(), so that it is
freed before the registers are unmapped. It prints an error itself, so
drop the message.

Fixes: 05ec260edeca ("mfd: db8500-prcmu: update resource passing")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only (W=1, no new warnings). The driver only runs on a
db8500 SoC, which QEMU does not have.

 drivers/mfd/db8500-prcmu.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/db8500-prcmu.c b/drivers/mfd/db8500-prcmu.c
index 6672c55f2ebc..793da390ace0 100644
--- a/drivers/mfd/db8500-prcmu.c
+++ b/drivers/mfd/db8500-prcmu.c
@@ -3032,12 +3032,11 @@ static int db8500_prcmu_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
-	err = request_threaded_irq(irq, prcmu_irq_handler,
-	        prcmu_irq_thread_fn, IRQF_NO_SUSPEND, "prcmu", NULL);
-	if (err < 0) {
-		pr_err("prcmu: Failed to allocate IRQ_DB8500_PRCMU1.\n");
+	err = devm_request_threaded_irq(&pdev->dev, irq, prcmu_irq_handler,
+					prcmu_irq_thread_fn, IRQF_NO_SUSPEND,
+					"prcmu", NULL);
+	if (err < 0)
 		return err;
-	}
 
 	db8500_irq_init(np);
 
-- 
2.56.1


