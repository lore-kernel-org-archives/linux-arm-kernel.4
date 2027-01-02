Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B29606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jvjAhku5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3fT7E22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=; b=jvjAhku5YcirEY
	ZinkhEPZOGXxf7D+j+5CDuRl5S/nLgl4kRhYUdATqHStsvPRqfG0sPPF/aS8PeumV/AU/zrwRWR2G
	AZJBJ1Xxy4mrHMDOnLXtcyHlc6XXZcPuu8dyx+fzngm3CS2TiJKaCWvJFGOoAvlbqepJYPeG2OMxs
	Z8A8hOf+8oMUvpOqgyoFHT0QFwt/pebHkgixDPrRze7s33IuWKmcXQox9LyJccNMjaggmMakICTv8
	wiJ+KUkmfWID+pW7uHt6jyF0mWA5T9HWZlg8sZnNYWGlQDWVv+xXiHxM8G3jpwsyFGByO5fZqZd/c
	MTmonjzBu8QiwompyFnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BI-00000002dmU-0kY5;
	Sat, 02 Jan 2027 14:34:04 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BF-00000002dkG-2BfQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:34:03 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so15573035e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900439; x=1799505239; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=;
        b=n3fT7E22ksCiIRNI/V0NxZ8fFiDqtxAZ4U7KnrZXQBCohk8V/0y5N777dFejX0plho
         venSXJfU7pBDANgMVWDP3hZPSMbt+qHqFA6vggs7eBcZJgBYg4agM2PTxN0V300yDGNB
         Mpi/cqmWs5Eh356EngGkHfLbL7vTnMkWWnLogRdj7z8gakCv521HmDKmuyeU5FSCFVGy
         p+Ra+Xky4AhpO0hA7mPs2g41qpm7tCTiR04/1F/TLfOBvJMCODDbZtVdV45kovMeq1Qq
         HRqd1TEW5XjLIfUOgGW6AmODrzyvSdUmHLGVLh/YMGG3LpKxhWZofwD/mSoQ6LfKiC8d
         Aotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900439; x=1799505239;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6q0hs5mpkCw1OMCHuhn30StZPUPGDPw1oDooQR7yRs=;
        b=momD5l6+h9xUbu/qlui1Avi46MottcLP7y7uyWADYMpeJO0j0fkInuc9NNkJC17MVG
         ln4gFhwU6M0Wa5nim8R3EZXROx4VLzQ4R+IbCHaZnIsidTBsrnpwXW4bicS7y3ax6sYJ
         /iSoc4ZVwANl20d4k+YM1eVBTMXqiK/jMqAsM3G0SL2Iuem3duVrauSdGalDha/MvZjp
         v4L5YbYIdCXkBNSkRgxIl4OuQt6nKNyWHe5QLcut19/aNo+SxOGi0nEjzf+ahzJwN+lH
         WQZY2VxDJ3JMuq5UlVkKIe4futnHIIPUN++22nA1vtZeZqlT1m1encbEFz9leRBXRP1x
         ICHQ==
X-Forwarded-Encrypted: i=1; AL+hErH6axMjF2HzngHDtU0PkxxGkUERp7w3KHTBv7Ywelshy5byFXPF7Aa9vvyomjtwup/P7Qqt9gLVUD6RA4zFzJqb@lists.infradead.org
X-Gm-Message-State: AB4q+uFNAGOZj1Cu6jfQirBlPCHLCS46zpyAlHB609+sTGHWJjssHGzN
	CF2hQCsC7fTBkGPLPbtyC3ZBUxkY5fo4U9M9wkGKd2pkivCxnN+ydxJF
X-Gm-Gg: AZFdTZeNia+CPvIilau5rHUjqFy5lkjXmjNWlV96iV40eWwrxlUqUEJ+Oidg3qXyMTe
	l+/eA0k8O9TAb05I7PDih8wrdoiatT6vwN4uPRZ7fwlF9U5veL8TvuGmUG00YPpLPpx3xHtJtAP
	ks1NbBvnzNDIAKB8DU3T28J+R6ltX8TAlZCTKwQyfELIAoxDA0MvtusHaxvaSUqaM9r8zVAfXLc
	s/C6FltW3/lapNuc2mIIzHHK3aQ5FVfaGCZpEdL/gTx5hf9dvS0p8qbQFeks0WkuWCsFx80syv+
	Wc5VCVjravNT1UQYqpdD9i4WkiGyZlH8a4aJUv5XQyW9WTlkXUD2lwlUdhMYQUWQjqSQPOJJWy/
	tGp/TTdJYBmx73yi0/1ai6l5kfCW6EgB6gQbxYK2E8xVBws5cHaAcG00SpihHGTZLnBM9WZ+COG
	5cQYqMB/I8De2286jvhO8Ky8RgHOoFLgzXmf7f1IRQDWkuGw2vU554Bm9XoqoY0WfI6NqzTXjEH
	2y1qf9e9FnjXoqgRYk+DAjwiDd3sE8iJnBETcEreZYSO0GO5Ql0N8h1dDngBIv3upS29An0tJic
	jNrNI5TWiR9NvFmSCkcCV/JluGpxKi07Lnd5QyeT2gvJvMf/5A==
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr129750915e9.26.1798900439558;
        Sat, 02 Jan 2027 06:33:59 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:33:58 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:45 +0100
Subject: [PATCH v6 1/3] dt-bindings: vendor-prefixes: add Magicsee
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-magicsee-c400-plus-v6-1-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=859;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=Nym1vbb7cFzgfgqwTvm8CqMmej9Hi6w66EPti4Ja0y0=;
 b=96gqZRqeDKxGXWVHV3qiray2p5wUY+zmleiSHXg/8pk24ayAEgMLRau5crSuG2Wfy7A91ELNG
 mGiQWI6aFgoDpohajwBy+ph/ntYN6vwGIU60xLBgbn/HFCXCqvuv3KE
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_063401_594366_909B9A0A 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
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

Add vendor prefix for Magicsee Technology Co., Ltd., manufacturer of
the Magicsee C400 Plus TV box.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..d50862e7e9bf 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1035,6 +1035,8 @@ patternProperties:
     description: M5Stack
   "^macnica,.*":
     description: Macnica Americas
+  "^magicsee,.*":
+    description: Magicsee Technology Co., Ltd.
   "^mantix,.*":
     description: Mantix Display Technology Co.,Ltd.
   "^mapleboard,.*":

-- 
2.98.0


