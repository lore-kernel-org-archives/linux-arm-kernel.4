Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28127606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OIwqleWV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huaJ2EjB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=; b=OIwqleWV95ekx/
	Mx2cV+3AiuLRUupQZ9M9g5qH9NLyydK/X+nF+FDYl2Nlnh6+hs8LmLmidh5EEu0PNd0HkkoXhwKdb
	31K7ot3xr8Y0ORFer6fRKKlAMfDAxvvD8QD3EWOJLdcfWBXHqBNxk2n1w5+K+Ob2RQo6ssVgxmG+x
	vDJNw/3vw5PEQzRsVr2XNGz1Mofs1CHIOx2drYoC5SHNe18HDTG4TN8R8isznEA7EB14ltzY5ks+B
	tSmDfPkSB/pGLKmd2xGC8J4s6hqOS0cgOa4VY2iR6M7A1cIPFnWzFz7wYWJpo5I6pgG8+gBkB2JLx
	19yROswSte6EL6//e3mA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4RT-00000006ia0-2bCt;
	Thu, 31 Dec 2026 00:54:55 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qr-00000006i7Y-2ErM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:18 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-592fe9ed19bso2064152b6e.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678457; x=1799283257; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=huaJ2EjB54KQSOkJQNA8DRWVwJr52BbF4yiCBTZo7KOH/rYEOeV3WV5eLGObXeXfqJ
         +Nm/4KBj70hch5RL3NHDg5XQ8gLxNo643UdI3CNgnL643Q/GdehHkNBTl1ZW4rEjBinw
         LCusnDPawHUpxl+KEQ0YEWeZi/Vrfd+/dmk9oq2cCUFOR3/biwHM4nuhq5fm3ibsJfXn
         Uui5jMraslw7h95mSUtBr2gCNFxVLf3QHMi44g4vDf2lE4iePTyRwlbI/ggCMz0AMjru
         EEHQbtR5ty0o026p0dykYMqqK6UXLrj6d/r3uLyabwuPjReGjwtPKEObZsQMgansq/ER
         1F5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678457; x=1799283257;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxUxdRPF0zidBACpq1hs8OIPfhXSVKWGvTa/78U8Vzo=;
        b=BKGs9e8hkEDkPfrBZ1bVCBC8WmbRxZYPiPu312izryzDCPrmDa9v9qxT+96rhkp13D
         N+tnH815yrGYO7m6sGP7OcIHi76zTL272qm05ZbNNblTb/m3oF51Iir0wD6MpqvJUcHa
         zEVNaqPTzytQYNDSXw/ncWtPa8tcuSpHNgNGxeIWKVR8kbb6shEmWvMAO4JDo9MMkMAZ
         lcQKz7Dg/KSTHDi7+hUHgbSWN27B6l2fqgoMJrTCbyp4YJosKBkBMz5AL1u/ZDkT82qu
         62vgxWreN3VQ/35lvBPyU3U5MwAch+fgStNNVKmRrlWAYao+QTttsJ1Wje0qg0FRbanq
         cyyQ==
X-Forwarded-Encrypted: i=1; AL+hErH73Df+3mwDe6+Os2fRDX8LgOrjXVKIGa4Q6pvQbD5iFuksNv8dtbP53y7pka5SAKUBR4fMfnGmp2YwCuxao5hW@lists.infradead.org
X-Gm-Message-State: AB4q+uHyereTwgzWdLy/GlUAyFkdSrngK/d85/AsBYnLprRUJWnV4Ud2
	/QEmNgrfWZr4c/6TVna909FwVJr8ErVSeD0Ng9tqvCGUl6qdkBm+G88X
X-Gm-Gg: AZFdTZdDGVUrnKPcTJtrbmYcw1Vd8U5c0f5sagPe4wbhA9/5A0FWRCjh35DI+vHDQnK
	II81ttiJM3QR/Q92GDcIozFefegv+DQrSEWwP0US/6WXF3sDFwDWTaB9xhbIg4djNgoXyunTHkv
	HoW2lnLyKRZWACX2BIZD36lzRvvk0eWmD0aft3k8lha5ffRQ6KwSI4XaXBMJuluv6FB18tPR8wv
	ikJbGmuEzea78wCzqNEGhc1GwWpTIF8yPhxLUokur7ad93YKIFEaDOcIpMR09tjZ0lf8vF5f20s
	ZjMWoxaNhbXtuKS2DCE3seNLglUXaZUJ7imMMJKqXDi1mb5tZv+DNPdYCaKjalJig4+bMYlTemp
	XYFrS9ch7GE+znHKBLOLg1sZUTEgLaHYkRwRKRFKVfrnDogbCmTCWRNsMnJk7xq9kPcw7K5/EIn
	TS87clOVBJ8n4UKS28fFOZVatCedZuohrUkc1T7hgKKFrHi7j/CJpCAuxPk6pMME7gSFksTupmi
	N3QF5ZsZtnPM5uvCvWi0WOO8dzpQzhfnKC7xOa7jQBrjUAmAE4c8vKyS8Bh+4/XRPgnPGq5C8UX
	cWPNnOL8J9oRIhrE2EmrlRGhg5JUN4mwMzyErFbUT5sXHv3GFwvcSpDfBHSK+yqlaaZfYXomyvY
	0RMhonsqenlWMuYPpcOAZOHDUi8s5ePKEx0uGuA4+RmThzfkQclwApickV7iH/3ed46GHoCFdV6
	1uOaJL04+CwWfg79auO1KOPF6WW5XnM8Q+PPw3M4O64zhe3r1Gu9ozMgliROx461eGJTug5eGn8
	Po=
X-Received: by 2002:a05:6809:34f:20b0:58d:17c6:59c4 with SMTP id 5614622812f47-58d17c65cc5mr10703317b6e.12.1798678456829;
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:39 -0700
Subject: [PATCH v7 12/25] i2c: cadence: Check atomic transfer support
 before enabling the clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-12-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Manikanta Guntupalli <manikanta.guntupalli@amd.com>, 
 Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>, 
 linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_165417_569174_9C5F74C3 
X-CRM114-Status: GOOD (  11.68  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On version 1.0 controllers, each rejected atomic transfer leaves an
extra enable on the controller clock. The atomic transfer path calls
cdns_i2c_runtime_resume() before checking the broken HOLD bit quirk
and returns without calling cdns_i2c_runtime_suspend().

Check the quirk before resuming the controller so the unsupported
path leaves the clock enable count unchanged.

Fixes: 7cfe1a45de8d ("i2c: cadence: Add atomic transfer support for controller version 1.4")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Manikanta Guntupalli <manikanta.guntupalli@amd.com>
Cc: Michal Simek <michal.simek@amd.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Wolfram Sang <wsa@kernel.org>
Cc: Shubhrajyoti Datta <shubhrajyoti.datta@xilinx.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-i2c@vger.kernel.org
---
 drivers/i2c/busses/i2c-cadence.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 336e25ad2fed..eb690aa16d17 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -1146,16 +1146,16 @@ static int cdns_i2c_master_xfer_atomic(struct i2c_adapter *adap, struct i2c_msg
 	int ret;
 	struct cdns_i2c *id = adap->algo_data;
 
-	ret = cdns_i2c_runtime_resume(id->dev);
-	if (ret)
-		return ret;
-
 	if (id->quirks & CDNS_I2C_BROKEN_HOLD_BIT) {
 		dev_warn(id->adap.dev.parent,
 			 "Atomic xfer not supported for version 1.0\n");
 		return 0;
 	}
 
+	ret = cdns_i2c_runtime_resume(id->dev);
+	if (ret)
+		return ret;
+
 	id->atomic = true;
 	ret = cdns_i2c_master_common_xfer(adap, msgs, num);
 	if (!ret)

-- 
2.53.0


