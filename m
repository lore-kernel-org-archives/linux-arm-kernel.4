Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E55606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yquSNlUz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fxm6JVjE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=; b=yquSNlUz6DWI/SwyFVj9u85yKj
	tO+yIz7J6Ad22WMXMqA7LkI7dhA27ZlzrmrZaaam0B7CySc4C0h/xXRml5uGoGLrf8ffv5+WB5xCI
	1rOfZt++ELTTyJwPWKQDS7dwSb6zuLAT8mv4T7NVgqHpNezi5nw2TXeLCNt0bU2vj4YVe6A1kYQ81
	63wPmyo722eHEvnIg46+8bOSq+tuUQzxkc8wT+5amX05WPG/Uu6K67fKP0ReKZ796jjrgMx56Kh7z
	w+/IfFRgI8o9nVMyplMg1O2yulMB78fgcAn5PkTzRQqD5krU1+fJBimQ7aqH4DRppK8Uq/oRtK8vi
	8G2eQhXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyzt-00000004CyC-0ow8;
	Mon, 30 Nov 2026 10:52:37 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyzn-00000004CxZ-30kj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 10:52:32 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so97597025e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 02:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035949; x=1796640749; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=Fxm6JVjEtx2rBNX8tpDh4TVaZyq/RkAHdEPSw45rPonVhl1Sjzw4PcuYBqkaaUDfuF
         xE3pr3zg7mmG0A3ZX9WxV3BcIdNyBN5g8JNsXaWUNEOFbo72YRM1lzXI6gkzvgFHDv25
         W2NPZLDhMxcDmxLvr1R58+l4oRCL9isi5l1YqsgDwQgIXeDKA2EkwEFT8NwGRXZqzH1c
         sgFfRevdWx/w/siZVM7+Knh7x9dZICK5w90QqSZC3yWQ7GDrZMKm+XMym/cFZ5M//0oH
         kIlYHBxTdIWfjWzKfQkUtlCoAx5CR9vNAWBJqJ6n48tUMnbSrbo3CaD859iLgxb1Gpe6
         A8cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035949; x=1796640749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=Da1eZChIgPP8r4JZjwY9QZd3G5sp0USU7N5MciPkZ4RVKu2lz8szMpYImvloamSamm
         Jjw4qHXNrynKV+c9pYZ21wOYhPwVaoa5fpgMF0efr6cF0cxEWH3EANGUWhtTI+g0MbaC
         4DZz24G4abI5SJzfK6PMeOvhGRs+O3TW6QjmtSCHJ2PoXOhvo08/kVDvqW3P2KB8eDai
         J9BONpE5O4MrYVgilZ9EvRBSAHsmSiJeVvQ//M4BDlL9lzEMlHP//TKj2wf7OklV83yI
         rBkTdtsdNOxd36nawnhL4jrosqIBYHVRXbXcg7ew6C7wg/26BSnXnZ4l77vAulda7KuQ
         kGxQ==
X-Forwarded-Encrypted: i=1; AL+hErEGcFHDs6tEafkjp83o59I9ZOvc9P5JHzizFH19jtuzddzrwiGECsrrPTDxsHsxMaF6TCUEoRdKounqbd/yLZpX@lists.infradead.org
X-Gm-Message-State: APuU4Z8cWhaeZwLYEIAr3k+qVhEiSpkg+EfZEBd1EC/qZjBo3JUXanOs
	lMq5hg6a9pEUV8n1sOBOTsxFUytZeuAdGM8PXTgyAoMhwEuVKrlVVUbY
X-Gm-Gg: AZFdTZcjiy22ScSgmTA43b6wU9DfSp5JKOyqqyEN1uVrgjf61Uz0cmtWxWtFRak3/5W
	boyxv9cbk+C8xKiJDEnyWDISStYuJObaAD41G7u8vHZdSmAnxx0dqYd1VrxNAogoLnNfNFwKECd
	PnLYxb881o2fNUEHGJkQ5/EL3oV/ZxjnZFn+e+5d0vPQxXM6FUHNLtO0C2i6HQkZfrRIeXWpfRS
	Y+o8PfOLo9VnPr/J8Q3BO6XcMtssXtmuKnHpzfG2rUBUgDgjukV32xP5G4IfOymMa6bJ+o17K3B
	CQWRwGSWRjPh5vPLXu2tZRopsT59JPUy+22V1kEmkjehd0AE4Zv1FNhM0VoWLqDbWmIkVWXiT51
	fiJSWi5t+cIYgydUPNUitiwPmg2w2WeTlIFL+jUvbee2NL65g7gHAPGC9IuK6AcT7tE2e/McTcZ
	dflLjw7Dr7qKfyn18zuJ9FQDAcO6LFhpxK5LZaw0ID/RLnxKS4D64Z7se0KnU6WjdmgIk0N/cac
	9F5nI5zuc9EjXFTmL9Ltd2FiD7CMBAODjg2JDGAg194HulgeZIf26D9tviJIZTfXjfKTXquT+Iw
	29ZOcm6RoMqTHEdg0zvEWSSPdklUnLVcUhzju6La498eH9M=
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr100822885e9.2.1796035949395;
        Mon, 30 Nov 2026 02:52:29 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1270000735e9.13.2026.11.30.02.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:28 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Sven Peter <sven@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2] iommu/apple-dart: Properly check the error
Date: Mon, 30 Nov 2026 11:04:16 +0000
Message-ID: <20261130110418.3531-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_025231_770891_F3903B61 
X-CRM114-Status: GOOD (  12.97  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The apple_dart_device_group() function expects pci_device_group()
(or generic_device_group() for a non-PCI device) to return NULL on
failure. However, both of them return an error pointer instead of
NULL. The error pointer then is immediately dereferenced by the
iommu_group_get_iommudata() function.

Check for an error pointer instead of NULL and return the error.
Small related change: the kmemdup() error path relied on res
holding ERR_PTR(-ENOMEM), so set it there explicitly, as the
function does in other places.

Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is freed")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

v1 -> v2:
- Return -ENOMEM again when kmemdup() fails; v1 returned the group
  after dropping its reference.

 drivers/iommu/apple-dart.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..779be265acbe 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -981,9 +981,10 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 #endif
 		group = generic_device_group(dev);
 
-	res = ERR_PTR(-ENOMEM);
-	if (!group)
+	if (IS_ERR(group)) {
+		res = group;
 		goto out;
+	}
 
 	group_master_cfg = iommu_group_get_iommudata(group);
 	if (group_master_cfg) {
@@ -1001,6 +1002,7 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 					   GFP_KERNEL);
 		if (!group_master_cfg) {
 			iommu_group_put(group);
+			res = ERR_PTR(-ENOMEM);
 			goto out;
 		}
 

