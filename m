Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE39606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 20:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cV9Av2zb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/g+yyn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=; b=cV9Av2zbBed2uK5y7VXWXh2Oz7
	Jo5JVeSRw9cNjosc2latoqcnqmzXCpgK2aX6Nsh/CEif5Q8NhcclVQt3bEkbGZnI+9nu+2Hh1JLfd
	h3qHPOnjjhDbQCnWHb1Dc2wStVNnU2TPDhgRYgCXD9P5K1DByUKAPGC+Jaa8l72CNKsoXD+/QkLdq
	Z/vJdoT+BGM5JITcF7LsDakO8FOOnrcGj+c3LvzsApzXIafEvcjeT5dBDabGsUqHqkykk+UuWyz8V
	mdnopq5WOlWDTV2XaFhfooPl5Rk0P03t031YLhLbv4FuRic3a3sYy+8VbLAWptBk7jdoJNIxssKPe
	XM4/WiWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6S2-0000000BTCX-28SD;
	Tue, 22 Dec 2026 20:27:14 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6Rz-0000000BTBp-3l94
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 20:27:13 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so495904b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 12:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971230; x=1798576030; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=;
        b=T/g+yyn2j7pvDz4beifOxJI5XcQddHvzNVun4eCpv/HW5wap6KzyOPTO4siyYAtqcd
         cqUOAkxF10agZ0ZDrzIzZhHLOfGpfuuc1wT4l7rR9M1KAO26HtAp8++EuWQmosrx0Q55
         rteVUja4W0RpsvRTa0tKRdquVQEbOiNnvZ+obAOoELQCA+tbt7fkrtSsSquiqmre5TZ2
         +v9C+kPzZj+GmxOLIHMaesDLC7fb1aYTtnJ34oIxTPwwR84Vaah7g4t0N1/TTajrSv5j
         LKzSPhrTOhtXeCnyKaUai0eEIBsvicMjOCHIUcHot0qhPtWn/QcYte0c5ZpjxlsbGjWr
         oXWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971230; x=1798576030;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZu1a5QOVredXsYCg+janngWZaCbUI4cuf5qS+VxiK4=;
        b=EttqelXR0KLuyc8BfbrbLX2YYm0jTBfDWeTjXgmYRBugz3HUl86HSvU9sUgUDtbGSG
         ddhnKJybRtRaz9NCm7mhQJTPNDbNZUD0YgXfCOGD/k76qROwxdepQoRIsx18vG311Xob
         emNn26LfLtiSGKsRQkpjR+P+Ri6nKRLyLSdpNKvSIQ9HCshJEKXsI88o2Bxi5Rohmvdl
         YB6E21SB9XHclMvp/qFfkDMc6W/BdIF9PJN5z4mKNvgb7d6JPolsqB+jbUfTTLALg5Qd
         nCQ2w7DMhwWGCLRB5T2F7msxM0rZ0NW+Bg8lktRSS8GkXaNs7gMKwt4I/+GeYHt9xwJh
         SIWw==
X-Forwarded-Encrypted: i=1; AL+hErEqpA6awtX8xfnfJ2+Bcdj7mu6b93C7gZQ+a1YkbENp83aDuasAuqW4wzTdXaMfXzM595my2enBU/0XlDbdHOb0@lists.infradead.org
X-Gm-Message-State: AB4q+uHG/B74D/ZPv6vQB5t5rcYn2X+8Ec+ZcyMfZuFRtULUxuZI+pfA
	Y4WPI/QfX2AkLLH3ARSHmIk77UtdnqYJzPOsj1D8Ml3P+jH4spYMMlaMeg/qnw==
X-Gm-Gg: AZFdTZeQ+5pWIzqyU8rpdFRXZdqgGkAoE/LJx4x9l3G3BF+XAsg+CBHpVWkIB5kv3iX
	QcpZ4t70CsXpAoEO2F8Iz1ceJGvqj1Kne/Spcns1cZo8pCE7corPFxtKQ/dfWud2GTEOhExeVH5
	JUW55DFjUmJbwzpgvwck0j228pK5Ib0I36L8ICQADVYphtWP3wkYoNERTPl7U75V05acppDFBQS
	5RhLIqJj2vyF0hmzvPTxioYZpOS1bD/BXFKLBEB1f4i7vye+3jwY8K74t0JhTl81MZ05zNAGyL0
	JY818vBZqIBDyi9JVT8UEKoRa6NQRTxh6K3tbM/ZMoVxxmnmDzZqTb/5sgys6iw6G/q8WvA1mhX
	89BvKs/Qxnjimr4LdKW8dK9Hw10q8k6TBB8cJZpBXz4s3uHrC5TBoQZk/JFrqLLG94dsSrLaITn
	y9mbH3tNuNV0Azf2S9P/bb8fYHb6UA7eOdE2oX8oQOs+aE05VLslAHN5n2alVlsXK53cr0mhfw5
	fCeprP9EUC3edom3WCLfjP8tQ1lIbJ9xqL0VnYsfnm9eufKIu9myj/WXtnzlTGSE2mkxVSObEHz
	zFsFyg04QTscjHkO4gqshuSeF+AX8PhchmFmw3z7Z14TeEX61Z4Z
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id d2e1a72fcca58-8f274e08084mr2540503b3a.38.1797971230225;
        Tue, 22 Dec 2026 12:27:10 -0800 (PST)
Received: from operator.. ([45.118.105.89])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm9130769b3a.53.2026.12.22.12.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:27:09 -0800 (PST)
From: Ashutosh Yadav <yadavxashutosh@gmail.com>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] soc: ti: knav_dma: Replace strcpy with strscpy
Date: Wed, 23 Dec 2026 01:56:00 +0530
Message-ID: <20261222202601.87568-1-yadavxashutosh@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_122711_934717_153D5E01 
X-CRM114-Status: GOOD (  11.86  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

strcpy() is deprecated in the kernel.

Replace it with strscpy() to avoid potential buffer overflows.

Signed-off-by: Ashutosh Yadav <yadavxashutosh@gmail.com>
---
 drivers/soc/ti/knav_dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/soc/ti/knav_dma.c b/drivers/soc/ti/knav_dma.c
index 96df3982e47b..a731d588e626 100644
--- a/drivers/soc/ti/knav_dma.c
+++ b/drivers/soc/ti/knav_dma.c
@@ -663,7 +663,7 @@ static int dma_init(struct device_node *cloud, struct device_node *dma_node)
 	dma->max_rx_flow = max_rx_flow;
 	dma->max_tx_chan = min(max_tx_chan, max_tx_sched);
 	atomic_set(&dma->ref_count, 0);
-	strcpy(dma->name, node->name);
+	strscpy(dma->name, node->name);
 	spin_lock_init(&dma->lock);
 
 	for (i = 0; i < dma->max_tx_chan; i++) {
-- 
2.43.0


