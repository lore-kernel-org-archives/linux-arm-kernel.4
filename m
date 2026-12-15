Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49393606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L6DR05Cl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=; b=L6DR05Cl2dgvvti0ojcavkdqGE
	k/X2x3RWW6JnGYGH0w/p8cmAZeSKr7aIvJ/UwoX5Fm8HOUp9a7o5Aj4uvLb9iMeY6csfFCbAa2+gA
	x87MgV8rB2HIgzdpy8gTUy+hcanSR5jBB515Fbln7bDhH0Ev74r+zyPpBoL8IP8dflHZHksePHMlM
	VQ8LMhJFfvmtqQW1Xr3zJD+oftK8jm+JtnMRH7hxHqUCex3XukktuzFaijKqnys46HqCcJXGblUHH
	yGjKiSUn9oLuFDHgvPSWi+yzVMmu7x01fNvJTka/kVfNvV00IjP+V164qqMyN57qZ4Ok7d8Lu8hpS
	Z/0QUagQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtN-0000000AAzK-0flP;
	Tue, 15 Dec 2026 10:36:21 +0000
Received: from mail-wr1-f51.google.com ([209.85.221.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPtJ-0000000AAvg-0Uqw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:36:19 +0000
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso642067f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 02:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330975; x=1797935775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=;
        b=drPfpCecTCzZndf2sDpBWPue/QJblz88cKZSCKNCZfKNKyrOx0yTko4LWhOUQXaF57
         zJkpemDR0cbOSEzDKRzm2YVcJvVW64FbDJe2NNAP829GRjELs8PkSMcz+SBc4M48Dvqy
         ppecGQGSuU7feOg1xt6mSLX2faj5gE6ctwXf6sMfW3jiQedrx29fE0yKcBlIsaRwY6HC
         MH8UIjNohLxt0CFjvPZkvb8CT7XdsKzRCUpZ1y+ui/5KO3ntGjB4sYf2xWXJC8D0YXdX
         RBsIEjhHFAQxGzFFoHweSCqJKuLJYOWbrRUIu2y+Klx2UeKhFfZzwgD+WqK5mP8VGsI5
         44yA==
X-Forwarded-Encrypted: i=1; AL+hErEw1J+D+rvVRdVrRFSuoq0YTRjRVnX7m+us/b4CNY4s8QyW3iFDo4DzfmEfSHD46CjH4+DYeiBdUI6jpx9XHOyM@lists.infradead.org
X-Gm-Message-State: AB4q+uFT2/jnNIUu1XrVdETEE3CFKok9HaFIo1Vy9Rc1ZLiZRqoTEYSq
	mTwyQJDXg/JgkZkrhz/8W3hGmvrTR4cVP3o/iFJCna0yu0FhD3vZNIGG
X-Gm-Gg: AZFdTZdtx7++1R1UE/Q8i7vA2j8Xf2TBxAL6JTjEMvigFTNUZL3KnrtT46qA2oX0gPa
	P5XoPFVr/5VxsbiWjxQ4O6GIW1RWSAeBHK92aJDU19N1QnI3X1T4S18m5e9ThOp46dgDg14r7Ly
	myCxQM/6uvjjxa2YK7zRH+gL56f8bGuuHYzBw4tmE1CAkINXKIUvN5E55q+vrF4bjk5D6ZyQs5/
	2Gf12V/KYdgewvz33D93RjYJK6QchksmgMXD1PTfPRL0cs1Y/VIqimRvGVE58r+xm7gcUxyGSDM
	m9xkHXMlI7DrZNpcewfeZq7y941DfDoS9DUidqAUqkduyQnX7zH2UN5ou4FbSOFFBAObwzlvdhC
	tCyjJRqnxa5VQFC3+5ryTnMBTCSUFz1Ooc1ZInNRBAhCjaBbApppVGW89mOXt/fVq+KXx0n1OyT
	eAO++n076hdZ4Pdjo+lPTTvmleuZKv53OpV6PRgWWsSGan7Gsreyfyb5IONA/uUFfUxO3ScdPeV
	lRfO133G+MdVnTw+CvBQ9+4j2U1bWOz6PbqzT/xWnLOkIDtInOQ8ynRqpDoF6+Q0Mmxw+FPS9km
	XuHUiB0dZa6rlCeFbzRJt9GyGzU0+Bo9wkVLkgAJ8hinVtTwSl6+9tNFjald7BIyLXlhqZhhJgY
	+DdifNbA/PbD00Zv8588etJ8v
X-Received: by 2002:a5d:6f11:0:b0:4e4:634a:d33e with SMTP id ffacd0b85a97d-4e90bad0f1fmr3476226f8f.19.1797330974612;
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:08 +0000
Message-ID: <20261215103611.49320-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_023617_173650_26A0C11B 
X-CRM114-Status: UNSURE (   9.52  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

These patches were also part of the T7 display RFC [1]. They do not
depend on the display patches, so they are sent alone. Since the RFC,
the &mali node of the VIM4 is in alphabetical order.

Tested on a Khadas VIM4 on next-20261211, with the display RFC on top
and the PWM clock fix [2], as the GPU supply is a PWM regulator. A
Plasma desktop runs on Panfrost: no GPU fault over six display
manager restarts, and devfreq switches between 250 and 800 MHz.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


