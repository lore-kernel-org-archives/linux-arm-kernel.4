Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1499E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BrHEdrVs;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=J1EZsm7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=; b=BrHEdrVsDVBWSL
	yqvlVeKzL9MxU1LKNGDgdeTTOMyf5RcNFGBV2KRZ2COSPKHBeM6nYXih1CW3ELwDFSs7l+z3HiaVw
	Yz91BF68+HAHJzRIIwBjrwMypwsd47Wln3BzDsuxzmWBZawFQ9ay0GNSoLZTCE0mq/MmSZJY9Wu/k
	nIeVb8x1F/6p0k8uwF5feABJqftrR3HVSl6BEup8Ef/7fiGJuFWJBOK+wdKLQSHCEzefqvp0+PVH7
	+FBjjFs//WPa+bIyYTldJB8/9JQFAdDZ2c9C+TgfRwHVjKERAWgzMXHh8KhU/XkhILEiSD5dx6pe4
	kWHhOIHoXAF/ovmu+g9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzk-00000003ohK-3hbq;
	Sun, 13 Dec 2026 01:03:20 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXzZ-00000003ocP-1CR8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 01:03:10 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f01f296937so18387365ad.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 17:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123788; x=1797728588; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=J1EZsm7y8S76pIT7k46ORQnfXCPqDhCkVPYXoz+w+EXnzUyz/aWfVdpz1WsDEraTGM
         mNEO+8IJuJiGRHXQwA9TPaTGYwZzlxTmcH6B/VmgEtdaDx5uPkyDPLtDl28u/+kBqcNl
         XEgc4xz8AONqak9NhU6sDXbI+bI9n5XvFNz+2MnF34uYeWwEvuhUoF8PUEqYl2H1sXmu
         TiqY8hOe50uB3oJgaInu8Yu/xx5S9c4lCTPXcbreNA0YR1FdkOhmmPKyYm5rG6KUl1k6
         gG/TFQK0JqR2bYCNNYmd4TFuyjOcw3roY/dayiRinuPbqhE9/OQ07VLbL/kEGNgzbiTZ
         CxnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123788; x=1797728588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4YUdK5DuusDbH9hCMUDSA2g2QBwbYbYW6py4s66WwA=;
        b=aXAywjuJpyaheUKc2s5TvBjrPpq2YYK8MMHxkttuT4zJu7Bo8J2BOEBvKt81luiPx2
         t3DuD/enqZdaxacgB3/P6JlLOItnwbVCJUcuQZVpE4JTG1r4ovG3RNn13Exk3LRFhC9y
         1HxZKPOjmRc9J7s6bgS1nBUILuLbSNvO9Qr54xWINumZxbyP6LaIAUy6lQSNRQw0JOlo
         JVurXNjITswt5i2XVGd/HAV2Ugfr6wBidY6WVTQNqUwKy3BG8fi+cHQcYRtHFWYgMz7n
         VQ4k6wjUOdk3j9aNBQ2BWQp4AA9t0C1PDfsNkVrD2A451aocoJz49EJudmeszghRoTjV
         6T+g==
X-Forwarded-Encrypted: i=1; AL+hErEnPF9mm1aMQCrlAuUtGwwN0+vj5jLydjiMvZNFvdadn/+yFbHnJchvscXsQXfvxPfm95fW/AodLQkOmeA3HPgP@lists.infradead.org
X-Gm-Message-State: AB4q+uG2/b0K/0wkZ2uJPEvtDQLD1lpnc/1I7mleRz4xJrRJp/bYr74d
	/nDOM7oHBKyT1RQYiHbD0hlF0DzPL5aXUgeMYFhbdN63e2slqdKP99Jfx9THCPeHOwU=
X-Gm-Gg: AZFdTZfamR7aimpC6O4t4e6BmupCbOj+DftKS9KaZAaaozohY4/Uu3fPzrl66+SVnEa
	hhpw3gxsozf7TjD/n5XHn/lo4JIyGdKDKrlfqtJ91PW5PHbGaei9HIfQ0dtVaI2RNxmgrSbS/lc
	pN8KYW+TU4uElIPIL2XCLVKwgKC90GsEt6Ly1a31hB0TCWoMHR8YTizgIbVmascg6k2mmxbc+Th
	iwutpzMb1XNulTcXWF6SaaNE37DWYSfeJ7i3v3V3ZVCuKB53m8S69XurKPeU25leX/iniY1suzP
	8sWRpUEflA+rPw3a7CjJAmcBxO3LpAPPVz76K8itfMDpv7yp+tMVNGKnq6IotBZrB1/oMxYUxzH
	OyXIXeRwdSlTbq1DNMTU6nOHcg6akWdRLpW+EiFAtCiil/y7+h+u8nH0SZPHuhNBDDXgLNk6mCT
	5DaFiYQg2gk9QaYjxsTFdm74bufEi9Nplo0mC5WUuwMSSGhobnOqNMtK+XyC3SMUYckwsp272W/
	17OkKMhiMAmjXhvXkjGz+rnpVGlTaETxO8kMvkQVrT5bOY359RS+QelkPxWpw5Ta4p69JdZaxAF
	zj3EXsZ6JGcvxAcIoJgT9HuKtFKOYKKx4ps8eFbhX9Hotd18Sn/mudHyZRtjz6SkBoA2L4wpBG6
	3v2GP0/tfAoGshA==
X-Received: by 2002:a17:903:1b06:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f49f597afdmr23294385ad.61.1797123788381;
        Sat, 12 Dec 2026 17:03:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH v2 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Sun, 13 Dec 2026 01:03:01 +0000
Message-ID: <1ce0281fd3dd370421d0d463749bec0c1f0393e4.1796936388.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796936388.git.william@wkennington.com>
References: <cover.1796936388.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_170309_338472_1C4941B1 
X-CRM114-Status: GOOD (  12.45  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.
While here, terminate the error message with a newline.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..3e62e5e63 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -111,23 +111,28 @@ EXPORT_SYMBOL(kcs_bmc_init_device);
 int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 {
 	struct kcs_bmc_driver *drv;
-	int error = 0;
 	int rc;
 
 	mutex_lock(&kcs_bmc_lock);
 	list_add(&kcs_bmc->entry, &kcs_bmc_devices);
 	list_for_each_entry(drv, &kcs_bmc_drivers, entry) {
 		rc = drv->ops->add_device(kcs_bmc);
-		if (!rc)
-			continue;
-
-		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
-			kcs_bmc->channel, rc);
-		error = rc;
+		if (rc)
+			goto err_remove;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-	return error;
+	return 0;
+
+err_remove:
+	dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d\n",
+		kcs_bmc->channel, rc);
+	list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+		drv->ops->remove_device(kcs_bmc);
+	list_del(&kcs_bmc->entry);
+	mutex_unlock(&kcs_bmc_lock);
+
+	return rc;
 }
 EXPORT_SYMBOL(kcs_bmc_add_device);
 
-- 
2.56.1.987.g2ec0ab4260-goog


