Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD74606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJU87hrq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBkRtT76
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=; b=mJU87hrq8OAHPk
	LnB4suNP84dMBGgKYk/qI09oO3opm5rj6lCO+0CUtds5FREcQYO2DeBMZcfzsa/Vj2tUkB5YVxdrY
	pkvz/eKTGnxulvxoQHqly/Uut0De7bk7kMTDOo9N+KLEKi5mbGM2o62em75BiZuMqnrVvFni/ue+/
	SRAo6RSEG0Fd/srnwDyaFxXn27T5Wv2P1MRGUVyP0USb2vnpkgeKV3QsXCph38ctGMtX1TIJdUjk/
	haPsJyIg5dKgLVDsd7L97kNi71snfvvUzc2RWoPz2kMwIgJHAmzNin2fROjTBblTTVs2XKPEWrAxZ
	gpRc4DWDAmprgr5LEkXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4k-0000000Fjm9-01IH;
	Thu, 10 Dec 2026 15:28:54 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4Y-0000000FjaN-3JxG
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:50 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f1d18fbb98so17362555ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916522; x=1797521322; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=xBkRtT76e6AKPYHGAe854r9iQ6ULrteyipEd/b2ZRTf3PHis6T5bmOfCgcDAtunoDm
         1BCYFuyC/iWyMfv7C9zYJAQojnnaFV22hBL5nTbDBtR/EY2cYzg2GyQxBHFbSY0JhkfG
         TOLh2VM3PIBzHIdsDUHYct9DVbHwlYHbsXTyjmfZNBgE66xp33f8n1yc+1p4OmBRYGC1
         wEcuVpa0x55kL8SJqcSceQlW6LnT+/P3lrR2HpEOT/ul3A7gkxjSSGeXDd3XO87Rq2id
         1VljyoRUFSSD3d5kMZ4PbYQZVmZ6cCFPzZr97iOrnIm4v01b1gKIavVSk6M+TxCExqnS
         ahZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916522; x=1797521322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=nEIbv+8Ia/mJGjprD9S7c15nIFlN2PuICZ6YMM9x/F8Ge2pvKGyMSCILbdrrhv4y5Z
         ywqi7V1M2QGkQrPcpNKdBYfGsP9BRR1suQo4GXPpP83UkoWEvl/vqHRY283SFUnqOGRa
         eQyXueZIksZQOB2PkTzzLQ5drfu0S926BwMvVyX9WUItWSG/XgDPpByaTM3xdYwCnGYD
         KbULvI3oOJ3x2ykx6xhpXSEUY/lTFNagrA5fkAxMkEn4uvIHdP3edJ+M4xZQQvAXT8ju
         e95y4jDGKZ/ZnQGSryfFfcQRmmb3Xxog4N/9TVZ0QcIJtRVInan2w+Nr259N0vg2tOQ5
         TQYw==
X-Forwarded-Encrypted: i=1; AL+hErFmMKv/oRt/DoNVjiuyJpDEUBncjfLBzrjeOAxmk5pbGn8nPqsQ1ZT4gjvp/rELVykwleF5Mt6icvZ9Y2NMlMIW@lists.infradead.org
X-Gm-Message-State: AB4q+uHShjeue+3jfP7ZGg6AeieUjeC8AIZIV9zEVpayl2xYTAaXUbx0
	bFHab1dHoVkv+i3uSPJlNbhohRbyiVBXwtZ1F/ll6jzpG1kbFb87A8GM
X-Gm-Gg: AZFdTZfi6yuTJ2q4sA9wDSwMilU+2g8VmRe11eUcu3MqOExKGcYNlGjUuTqZUgPpbdL
	RMbtr2qJyAEWe/AhPE5w/mTK5ztYX7FyqA10jiPEC3TE48XHJZ1VC1Lq0fDneC+mQyAO2//cC9U
	LC9h8Gyp7VSP7bMTCobrUNeAAbRMCJjJS7ukpdpm8xilBQlG5FzYzAy33oOmN60JpSVBsF6mZFa
	Vt1VEubhapIFcJdZJNkDBmcQC2jSUC+oTCbcuKXSM6gE2Pjn4b+ek07jPKZ1ZaCB4FZq/vzRIIj
	cbnxlmtSf755VriwCQqykob1zj6iVyZ3yOVx2neyAG5bY3WNEKptBmcbxR/auGijy2pEdbsCVIn
	s1J4TTjyDdcMlAF/gTDVb1oBj5aZJo/wKdjWzyFobhzVAN72EHlwtjQHIP5ciPLEk0Hqv//Qr/S
	5FAmLODF1p04Cyg1RNuIxTgfHvubFnP6ZtzHTQZsmzHt2yhWGE2bj4DwE+gKzIphYxEYi12VY4b
	AjqsBYvQXkacs1XibEdjFfr1GOdv1iPeoBg5XrT5SxVv9N+OKvJ7qmN+J2x/7RX2rdd3/uIYozV
	xa6qReqLzU0F+gKEZVUEug8=
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr61959985ad.28.1796916521641;
        Thu, 10 Dec 2026 07:28:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:40 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Thu, 10 Dec 2026 23:27:31 +0800
Message-ID: <20261210152731.95070-10-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072842_861515_7E93BA9F 
X-CRM114-Status: UNSURE (   9.44  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..50d7d9c04ed53 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3


