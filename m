Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F56606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DHuqFrac;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQnhRgBN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=; b=DHuqFracElFWN2
	rrK2BRkDtc8jVIF5Lu8FYTw6ANEBOzTgPmaYKHNt43IhHuBdXALJ3/zAbEeMiumYyXNJTKijgMrS/
	UqwaYYojFLOPkHySXyJG+iuFlz6VVEGrMJ565n3TdpS26KhWQDYIcdqmjq7i6ftTYcNuPNBv1ASr5
	ltD9VL1dvO+khe/XFgIm2xAWNcZshHkrDts7hYwTrB05X5QdS6trRbenzYKZgtrOJi/Ow2Fu+p7Gq
	/TEkE2CfBOAWCEQCCNcPkJTzCoBek2hDMw8f/D9lLCvQyYEq1xZoCGVhL1/Tkd2U6habyxsbmYVcS
	v8Ii3IISROXvcqNs5N+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG9-00000003S3V-2Z5t;
	Tue, 29 Dec 2026 06:00:33 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiQG2-00000003S22-2hkD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 06:00:27 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-86662cef137so3049674a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524025; x=1799128825; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=zQnhRgBNd1O7DuhGpaPBYXFmb/uwUFBldFMOvo5tC2ork+QphwYZz2TQt42V3wwKpN
         LMtpDNPiyAsYpMiy0+NurGBvyG9AIQdHVjlwM/9NbmMa3SGydMzV/19dkQOzPAEMATTE
         88mJ4E1WBiZaUeJswUqnMzRs+IYJ3ltR/LxlVej9Trfk2L9fpQm6BPAAcZqQ+SJRIiJp
         HB7fSMsZS/BX46x2rb98UCeW8ASzkxQqxv+Qcs/nOGN5g449axnVGoPyRG/D7oxHdzf0
         NIULqMOXc6GoE4UjaP+JBNCbKRvbatIJhzJA6/jLZEAz66GNKE4az4+KokOZCqmKWpcx
         fuiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524025; x=1799128825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=fvr5Soksk+i0PfYnHELVWlBTBlAJK2waSDeeJoT/Vobiwe5pLCU0iOcuSMx16LMvDf
         AeKC8ytOLNxttIT0omS/i0Dy4AkoyClBNYNK78nnfzyuhIkhpujVw9G97mx5kivU1z0e
         6ACcepqkLdcOUkx2ss/MjO+N7s7QYejGcn0MNZCkI0dHGlnI2adHDmL5dtCMwE1p1fzk
         PATKjsVmUUFPHHo+tJZlhZwfapoVWYLsqNEh+C52PSdG+3Y4Fg1qLp6LhR7Ab+b7TdLi
         Zp+WLFKQ1fVjEJ9Qchmb7mjYLtZh8/f2XEjKeeSkOY18/EkFLtMVxfiIT5H87LWZAlRt
         XCsQ==
X-Forwarded-Encrypted: i=1; AL+hErFvz66WbAJKUvQukeOXRbV0TL3Bjv+oZ8yelqxmBTcXpfQyklQjZxFDENyk9U3dSFEMyvHMn7icjhNgL8gIUjDf@lists.infradead.org
X-Gm-Message-State: AB4q+uFZaWLAE/mutTMAJFBH+mD45IxLfCa056mgCk/wGA9zVcGrPckU
	p+ZaeW20njav+SAUU8E+vH9iq2r0CxlhYKNxMZxYN25P3oEBxbPPOQGwQ/GETg==
X-Gm-Gg: AZFdTZfW+y2VAyxr3QdWtipvSReHcF3t9B00IgAde9CxtOkCPVacYITJ5iBaGkWYPL7
	WBevJ1+3SY6FBN1zd2CH83cZRWMthC7I0diHO69h2I0+4eAbEz6EkBkfMW5k9NFIe3Vwyn7ihC/
	g51Au6POWu7n1Xvi2scT3N5trp6A0LxMEKNQMLmifSbJYPkqvG6qO30X0Il0a11Tk/Zznxl4khx
	6O9WJk4KxCjDtp7ywP6e7/5aVre97/fc3um6J7KE4wEegQEH7DlqEEQyGcQ5lppkFMDL6ktRYoZ
	61jR8vyEf91SjQA4MgucJNT9TtfQ9hXroThNrJ+fHgaSgHIOqbix6d1Dzgc5y5pODoPnPSA5aY1
	eKsaRf64J47eHVMuyS7IBY3mpB7o+MZedvP3QoTKsFZ7Ow6f6lg/z/2BZzk6R1CyQDa1iIIs0Kv
	BMlThQpit4KhcPzGQKYET1XgPWagrngCVwPhbmhoy/YZA1cdDw/4+4ADdg3uM+SkdrTn3LDEB26
	5p9TvcO5gCQh2hqgATxopw9yu3aXvfl4gzz37OQjkQ+uj3vDAQHLlcNuU9DnVODVJuRQS9cogwH
	WwOCIohveoosKsw0dn1MheJseHzQODnU7iViUJd14HurA8M7SI4wYFSKz7prtPVaESLq53yJemA
	T16Fx/hloYFAQg4EFcDWBvxDLtcr4KsXCkN8JfLQvSsZ9XcO/DcoOG9LmiyJ3SGpiZO9oQD+cFt
	lh/xdytZHNG2q4
X-Received: by 2002:a05:6820:1c8b:b0:741:fc07:b729 with SMTP id 006d021491bc7-741fc07bab9mr12359355eaf.40.1798524025275;
        Mon, 28 Dec 2026 22:00:25 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] mfd: ntxec: Register the restart handler after the subdevices
Date: Tue, 29 Dec 2026 05:56:23 +0000
Message-ID: <20261229060013.3907266-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_220026_690222_67067932 
X-CRM114-Status: GOOD (  14.80  )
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

ntxec_probe() installs the power-off and restart handlers and then adds
the subdevices. When adding them fails, the probe returns an error with
the handlers still installed. They use the I2C client, and with a module
also its code, which may both be gone when the system restarts.

Add the subdevices first. Nothing can fail after the handlers then.

Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with a test-only kprobe that makes adding the cells fail, and a
second probe. Before, it finds the handlers of the first one:

  notifier callback ntxec_restart already registered
  ntxec 0-0043: Failed to register restart handler: -17

With the patch neither message appears.

 drivers/mfd/ntxec.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
index 4521f38ec256..32cc6c1cf26b 100644
--- a/drivers/mfd/ntxec.c
+++ b/drivers/mfd/ntxec.c
@@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
 	dev_info(ec->dev,
 		 "Netronix embedded controller version %04x detected.\n", version);
 
+	i2c_set_clientdata(client, ec);
+
+	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
+				   subdevs, n_subdevs, NULL, 0, NULL);
+	if (res) {
+		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
+		return res;
+	}
+
 	if (of_device_is_system_power_controller(ec->dev->of_node)) {
 		/*
 		 * Set the 'powerkeep' bit. This is necessary on some boards
@@ -230,14 +239,7 @@ static int ntxec_probe(struct i2c_client *client)
 				"Failed to register restart handler: %d\n", res);
 	}
 
-	i2c_set_clientdata(client, ec);
-
-	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
-				   subdevs, n_subdevs, NULL, 0, NULL);
-	if (res)
-		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
-
-	return res;
+	return 0;
 }
 
 static void ntxec_remove(struct i2c_client *client)
-- 
2.56.1


