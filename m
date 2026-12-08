Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CD1606A681
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nd1jTGDg;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NWDGRumg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=; b=nd1jTGDgQSqa69
	tBh6Cqzg1chw9cpV0s+jeuH1FByk8V0YDwNSZk5rgtqHtV/gsRrN9KTIce0gWStbT6yedrw1PvyZ4
	Hys+lrosD6Jqm4+mB+70+gIDeJjVVJNeBhKnmkhjMu+Itv+DEub6kFCt1rPSESNVs0GCAYRdnSH3e
	FTc9not+ZmxSzL4gLEFWNV+U8I/qLCfkLRxbnu0UbkQWhNQIJMV9yWtHyw652MXbI1NeEcCyhffRQ
	AZl1KNK8DnBPaSUomWwuDfglxhpa18nVOtzhA/lWsuTzwwuB9nQsSQBmJoxfTe/aN/nDvJJXbS2Bf
	xIpPmxlz+aetWGqSJ8uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrH-00000009xmZ-18UG;
	Tue, 08 Dec 2026 18:24:11 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrE-00000009xl4-3Sun
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:10 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso60895b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754248; x=1797359048; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=NWDGRumgr7HVmCBsSnbzw6Kd2q2GVtA2Uk9wzmUklQjC6oHWXp0jk69L+G2vhipH8V
         dQ0wDw1IB5/ObGoOPwHEzZnnO11ElhlX2fEN4TV2cEssSPbFyjNGjPFbYvA8sJcJxbsM
         Wgx5i8rwZsCGAjmcxWGiVRkaDzVSzGbCfRJu+L/cR12gGMrVdougAxaw9iSjf3c/5162
         /qKb9NMrD78C5DgYa5aSEh/Fep3oHxPpc89ZS3HktFX4rZ9ljL8jUt4lNWrOKcpDPDqt
         ulGINiQAee1u1H6xiY4ND7K+PFWoHJOVwWN+uM/E1TFBNEUhDFbo40R6fOXoRHZD1DiZ
         os4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754248; x=1797359048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UDzPnuBP56YZAJ+21Db3u2vX1H/bdJzol6I5SNys8pI=;
        b=s9SMr5lcFT26eCsaSzAendRdjdkYCH0i66cg32FWqpbJYE2eRM7C8xwTvi3HMItGRJ
         czin2WRkeu3+5OSAYoUWEjKB2YcusuFHqsLtfrAqqESQ/ZLyURptQDUvtaMezl4xSocY
         cUxeOAL+GORE59Hh+v7D+7Wzt/Tdqrb2K5KEgBM4VwH+rbpWapqPuq0/Eal37JnfZso3
         ++jPRKUPX13kYPI0nkl2swW5fAdshdBP25J4ozACYbyZbemT0Y3HyVhDU+QI+fy5RIjJ
         Y5UHLRSW/jYSYcDX4vEnEGC/y5MUWFFIvPRE0LVT+HcYk/Ero3pG4PyodBYPmzv3qjt5
         necw==
X-Forwarded-Encrypted: i=1; AL+hErGHQlt0redeT9lCUGBGOcyxCMJm7lnwzlg9LcH3kTRJMJOyryjRIZuzoaz1FNUHdR2RkD+fKf9K790McTOl8c9E@lists.infradead.org
X-Gm-Message-State: APuU4Z+Eb7hAHrg0TciN/W7Tkx+bZaTUJO7lX505j+gfQVdnX7j5i344
	AKp6Q9YV9pwIU23lYbMPyCPxZUxi8evRxKFmkmflrsZayBNvnAzVr9BfULD9WLgRROE=
X-Gm-Gg: AZFdTZeigUlhDp95aDyISkgGQp3J6C74zn9WP6wFbnSRKVrF9ZovQ/1LprhzdxGq2qg
	9UzgIfM/ofAwh33YTDuyCNgF6qva2j63a7F2M5diAVXZ5L6HUDv0MscRWNLGne16kmj8R/OaUFN
	N7+vlmcyCZLErthXYfWwMK9ZprEifXkPZy9WUQZ7+xiEu+kjc9u8sPBLyUo3OEZRNGPrMzD8oLr
	w5V0nUtKvf7sVaPVMwzwS+6feZ1Eq0alGPtOOoDYzbUUggGKfxnJBjq7/N5z7BfJvqnkE2v9SYT
	/OIHKLvd3mjCztY49Y39s8yQnagaUqxZtjRCt9tD03c6Ig+LNHw46BBnZSXzG8lYmuoYWxMZyek
	4LmwHVQcdVCBFBK4zNsWF4x/wDOPeiZOH7AInNat2uexvVFFoHIDulTgvKBCgWLntGzY+l9rJg0
	VjUZtLuSHpq5zo5L+bI3X2MbxJLtgpUO1JG1lSMDvTzom8eCkRkwzKUO2sC3aOa/M0AGEBRhAyW
	KZ5Sh3KyllK/F3TTRYV6AUg4ib2Mn+Fr8sZcUNrrXwS6Nw4Mwo4RtMI8+1PKiNn6sCd0q9wTodO
	9UpWJydYILdybDZVJb+aRobpeYI9yHnwG4vcjmBw8k01UhDPuXLRSUvXTxYwuOyd7x8P803oo8q
	U7EPT1JZlWAsaCQ==
X-Received: by 2002:a05:6a00:8d0:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e4ff5e0759mr418243b3a.33.1796754248080;
        Tue, 08 Dec 2026 10:24:08 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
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
Subject: [PATCH 2/5] ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
Date: Tue,  8 Dec 2026 18:24:01 +0000
Message-ID: <f6512e14e94a72eabdac31ae5399d06f8eeb2416.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102409_225804_351B4D8C 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a client driver's add_device() callback fails in kcs_bmc_add_device(),
kcs_bmc remains linked on kcs_bmc_devices and any previously registered
client drivers keep references to it. The calling platform driver then
fails probe() and devres frees the backing kcs_bmc structure, leaving
dangling list entries and client references.

Unwind previously registered client drivers in reverse order, unlink
kcs_bmc->entry, and stop iterating on the first add_device() failure.

Fixes: 7cafff991e32 ("ipmi: kcs_bmc: Decouple the IPMI chardev from the core")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/char/ipmi/kcs_bmc.c b/drivers/char/ipmi/kcs_bmc.c
index c821b1979..93c0086d5 100644
--- a/drivers/char/ipmi/kcs_bmc.c
+++ b/drivers/char/ipmi/kcs_bmc.c
@@ -123,7 +123,11 @@ int kcs_bmc_add_device(struct kcs_bmc_device *kcs_bmc)
 
 		dev_err(kcs_bmc->dev, "Failed to add chardev for KCS channel %d: %d",
 			kcs_bmc->channel, rc);
+		list_for_each_entry_continue_reverse(drv, &kcs_bmc_drivers, entry)
+			drv->ops->remove_device(kcs_bmc);
+		list_del(&kcs_bmc->entry);
 		error = rc;
+		break;
 	}
 	mutex_unlock(&kcs_bmc_lock);
 
-- 
2.56.1.987.g2ec0ab4260-goog


