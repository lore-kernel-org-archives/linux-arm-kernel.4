Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74497606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wLgZ1lEu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9sRRGZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=; b=wLgZ1lEuGuZb0B
	OsBjf1GMDYNqTfvQbzztYnfLa9+hUXld1CP5QLLZStwGu117+DK2FrUdZLLtrea+nJWBd421Hew44
	cfla/7VQPHctPm1D93+Lbn+LzBjY8Z9eiL9o1QsW0sKwq5qdwPnFtt3rBMbmqARIpBe1QCb2zIzsr
	Tm5vU40+gQUXcNvWsNsERKq1yfzQBhSOJr/2KZpZ3ntD6SinoieCaZCh3gV9D5N6F5YnMJxwT3ED4
	3LsvhWxnQ3yEl2kmYKJJX3RIXuWxel/WAiglHzrLqsc7a+zZSKtmiaL2oC/CGLjDZLdtBQ6qWBQCV
	kVu1YiBpVQyXkvse/NVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4V-00000003Grd-0zXu;
	Tue, 29 Dec 2026 01:32:15 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4M-00000003GnQ-3CPQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:11 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bb73499772so3711594a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507926; x=1799112726; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=B9sRRGZFGwvYgvFbV6qnPGOAOkTTv3fd8iPhf1pzsbeKXYkak/hBhWtQ2Ob9rYZolZ
         3jhmRva+zaRzlS3C0cElEMXzuwSeCCX/9QXi1m2t6tW9nhOJKVZ5hO2bWtR80enzV3vs
         +QwF5JTvy0kpSyncAkl/l8dkGOobBV/+J2lqeKQR8jeowk6iFW+ZPfI/7aHiEjfGsfF+
         IXvcjcxsuFhuCvCq+uJYPOfzxPvnlxxozxhBNZ83D/aES5w4Bu5PenUOPahZ3aJWQvyo
         84CcjSk+6cCRyDoTehNYhn7/KQeIlMVc6C8vDeojS/nbXuzHGnyVnzgn5dil5leYQsbh
         229A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507926; x=1799112726;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p0IQtVJJvTCicEWvxWH/aUV2yf8HpSbR0OmoODEkvE4=;
        b=xP30Qsh9N5pQy8h2E0SHEeY2PflHywKNlGlonMKrHJ767d1mTISyQCH0XEVFrj6Cg3
         5plQJFTKQIwQtK23/2dcQprAI31ycoCvqhpIJBkOWkP+4dcETEmnyEz0RgG7CrqrwUON
         zbIGUQ9jVKPCM5eXCsSllgsp6Q38THvqQrdgA09JiNBwte07nh+EUuI2jIvHZ9I6PgEM
         IgwA45/UcsaFbO9dWp2RsozgfxAwNHEtU5V6u6UrZIF/XvaTUFS2VNIxWcBg/1Q5NUhu
         VBDmW7zcloKL78JD6VMFXoRoB4DNbyCjd/U1Jkxatfr6xzI2NOC2KZ3INvSH/XI97fNf
         CTPA==
X-Forwarded-Encrypted: i=1; AL+hErFv794lZfN2qYlgosw5Mq3eOMrb1pwzX+2ck26fk4ZOOq9p/8bQkaLyS3GZAp8Ho2MjxYDcI9Qp/ssMbfIeFbss@lists.infradead.org
X-Gm-Message-State: AB4q+uFpAUVGRxlQ2LByMa00ZdBphxdLjrbbJSTETNpcqjLsTd2BmteG
	NAzFgcHBXm6qDL4DWyFUpcrbb2kI8pmUf7zGOgy2Vm+2DLO/mnc381EsHSziUqm2HH0=
X-Gm-Gg: AZFdTZdymMMiL9WnrMLW1SS9VNR/Bpo/DtYCazMdLvuKcxvtTnua3oYQumZsxxWqyEm
	XC4ZF3kpQYlqvTiYqA5EwbF6hr45PQQjkq2uQ660/AJDK3O/p5Eht+/o/r5NetX+jPIfDUCLHwF
	5IkW1r5p6+8psO6kYVzYtfJIZyeSRwBwf8Ue35bMvIgwRN2MllbDwZJBajoC2uJVwgJCr/+c4T5
	KpXAQ4Ujr1xFuTueH+WW4pKnggyBUnwcefIX0zwA8FOOSamt5CuOcmpQCmPGSQpxrkg73O9Dzzn
	BFyb6W2YKDo1wErQuEPJqpiunIvNTv04lgp7zdnBNM6cusbd/acuMjwKRZXocb8Wr/x/mdlPvoF
	1udPvQYuBk0f3hOKK7f+pP2+nMX9UBuHQoTok/uNfZi0dJdWZGaHixNnnUxvZICNFQKVrHJRShP
	rcX7vgL3cC0TWbyIlCCxJecWWfhQAz0o+vI7JMSw80+ADmAmljNkxvsDggb4WCWcZWFtYDjRreb
	e9otMMm5ZAuZlsImsFnyFMwuimUGZMLmYvR6lm9hNB+dgAVW/VRvcBjKhiillY0zcv09N6Q7s6R
	vIDHpkjC1rpJKrped0gDBLhvrkC7kclvTpXx7Ag8Gwid2oK9RDKrltFerouHG3/jiEBxCuVyDY2
	CMwuZdttjwoOUJgaG7Z3e7YDi9H0mFI5dQG1f6os0
X-Received: by 2002:a17:90a:a115:b0:3b9:b6a7:5e93 with SMTP id 98e67ed59e1d1-3bbbb8e34a0mr12578371a91.59.1798507926091;
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm24930622a91.0.2026.12.28.17.32.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:05 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:41 -0800
Subject: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1384; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=EwhX6AbSkwP8Gzx/R/qQG6xo7pFLTwgCd1u34xm3enU=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2v8h7op3/7PrUi7PPTskklZo7vGPcFv6iJnlAQ0
 Lk2cWJORykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEwkVpiRYdO2ZVZ9e5a6ZS+M
 YN/226B+s5yIOQ+nv8zC79wvuOv/xTAy/Llk1/G5iSEvKLQm7BLb6l86viL/Op+K+cvccTx2xkm
 dEwA=
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173206_840173_B89B1139 
X-CRM114-Status: GOOD (  11.34  )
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

Commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote heap into
remoteproc IOMMU domain") maps remote heap into remoteproc iommu domain.
When the domain is IOMMU_DOMAIN_IDENTITY, iommu_map is unnecessary and
fails with -EINVAL. Skip iommu_map/iommu_unmap instead.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/misc/fastrpc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecfa..f2d450e03c7e6 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2694,6 +2694,11 @@ static int fastrpc_remote_heap_map(struct device *rdev,
 		return -ENODEV;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return 0;
+	}
+
 	ret = iommu_map(domain, addr, addr, size, IOMMU_READ | IOMMU_WRITE, GFP_KERNEL);
 	if (ret)
 		dev_err(rdev, "failed to map remote heap phys=0x%llx size=0x%llx err=%d\n",
@@ -2731,6 +2736,11 @@ static void fastrpc_remote_heap_unmap(struct rpmsg_device *rpdev,
 		return;
 	}
 
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		put_device(&rproc_pdev->dev);
+		return;
+	}
+
 	unmapped = iommu_unmap(domain, addr, size);
 	if (unmapped != size)
 		dev_warn(&rpdev->dev, "partial/failed heap unmap: requested=0x%llx unmapped=0x%zx\n",

-- 
2.98.0.rc2.307.g244b56dba8-goog


