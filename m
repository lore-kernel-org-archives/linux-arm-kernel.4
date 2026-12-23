Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36017606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lzVc4b7E;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=RX6p8aQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QotfuACzgDeO5CZ4D8N8uYGNGkK3ozRwYT5uGIPa4mU=; b=lzVc4b7EmOtfZ7/G9qCRW5p6e9
	SbHWvuMgnlb6x8p1G/sVDPaB0fgbl2gTGt0hdJ++hhy1irHpiHzNT+8+3EOUHiru0JNE1OKyyZmHa
	/Rbjd/Y6ASKZ2sZxZzo/aZqQOsQaS2wzqADONA2byWYR6DwGZ0CYH2sY/Mzd9gvKtKKKTK+rVZzYA
	mFrKj13A9R+tKLurjIWnP0HOT7yELxM2tlTT/dT5FpDQr8f75DJSG7Czht38Dj5XqMYt1Bh1wtu9Y
	xLzmYduayf/Rkvpq7APUqMuru58ea72nC6wkT0sh22kpZp2y3swWxq5UgReIB1kx7xOndBlZB1AlT
	xDngOjhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG4V-0000000Ccqr-1LIK;
	Wed, 23 Dec 2026 06:43:35 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG4R-0000000CcqN-0vP9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:43:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798008206; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=QotfuACzgDeO5CZ4D8N8uYGNGkK3ozRwYT5uGIPa4mU=;
	b=RX6p8aQfKef4JGXX/MtXVWBEMzwy29l7Dx+DxKVSPpZJ7ae4j6YYSmCdg4uGq0/nsb8aUV8SBW+bMwmCUrmO/zr8v+JWtFGlzfijDNUwQwrHs0JQ/s+mWuCJ9bpFInAVPGov2s/sUOlVMWyTtdh5RMqwxODtYSxQmgj1mk+hGPA=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=4;SR=0;TI=SMTPD_---0XIE.Ye-_1798008192;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIE.Ye-_1798008192 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:43:26 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: sudeep.holla@kernel.org
Cc: sebastianene@google.com,
	linux-arm-kernel@lists.infradead.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH] firmware: arm_ffa: Walk all UUIDs during v1.0 binding
Date: Wed, 23 Dec 2026 14:43:10 +0800
Message-ID: <20261223064310.814518-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224332_136937_C72C122E 
X-CRM114-Status: UNSURE (   9.70  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-27.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The v1.0 bus notifier probes only id_table->uuid for a device whose
UUID was not discovered from firmware. A driver with multiple
non-terminator UUIDs therefore cannot bind to a partition implementing
any entry after the first, and ffa_device_probe() rejects the still-NULL
UUID.

Iterate over the driver's complete ID table until a partition-ID match
populates the device UUID or the terminator is reached.

Fixes: 9dd15934f60d ("firmware: arm_ffa: Move the FF-A v1.0 NULL UUID workaround to bus notifier")
Qoder, an AI coding assistant, helped identify and validate the issue.
Direct production tests cover second-UUID binding and preservation of
an existing UUID. Real FF-A firmware was not tested.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/arm/ffa/driver.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index cae45ca2e800..f3158fe9d551 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1670,8 +1670,14 @@ ffa_bus_notifier(struct notifier_block *nb, unsigned long action, void *data)
 		 * device's UUID and there is no need to workaround by copying
 		 * the same from the driver table.
 		 */
-		if (uuid_is_null(&fdev->uuid))
-			ffa_device_match_uuid(fdev, &id_table->uuid);
+		if (uuid_is_null(&fdev->uuid)) {
+			while (!uuid_is_null(&id_table->uuid)) {
+				ffa_device_match_uuid(fdev, &id_table->uuid);
+				if (!uuid_is_null(&fdev->uuid))
+					break;
+				id_table++;
+			}
+		}
 
 		return NOTIFY_OK;
 	}

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3


