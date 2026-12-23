Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6CB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 06:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r9wLtAAK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OZHV5ree
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=; b=r9wLtAAK/wlE/Xx1yevMMCnozx
	uK1uTuayXtSBjsC/T00m2ciL5P5en/B/YzKWhKj58ihOMWKIY3d2Zi01s1jZ3GpwbXRW6Bqz3ug6P
	gHKgxXpaO+L2nRtkrf9TQyqsRsonB5+P813SNZbJJCWtNmf8LZrIP4KG2isFhvUssubLHLC2P7OR9
	YNdcNy8EzCzs+z87yShuMbWR4o6RpM9PLEA8MLLICtW06w5gUqSVkMXjw1rpupFtA5u5xApEpL7OH
	E/nXeCN/oLLyL0HgjgF24lbNTlO/DkJf/e0JIbLvI0GBsd/Fu27GhQg0SjG5LqKKf2PL4gorJ1Zkb
	sM62lVog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfQ-0000000CYsO-1OS0;
	Wed, 23 Dec 2026 06:17:40 +0000
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFfJ-0000000CYq2-38c2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 06:17:39 +0000
Received: by mail-oa1-x30.google.com with SMTP id 586e51a60fabf-5178bed2d64so670270fac.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 22:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006652; x=1798611452; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=OZHV5ree059X/iZ/tocGiHZBqVlCdip71eO7fT7A+Su5EbwxTqDaKqVttOPumxrlSj
         hsVU1R+N09huG6U3D1XLC4JosQvUuRVIucxN5fHSgOoXsGiab8diRTHZLzdNo8dKuQ5m
         /46FxJCjUSMxwdyAmiNqWnP9IPE2TmpHhYFCExEuD9xn6/NdQxFV39jDwLSH8yKZ+OpC
         w5wFIRaUXfsqDSmFCb6s+p6VaXiHUXFFRuETm1ig80J0Df8KoRiDVmkNSJqQO9RMM+jZ
         +xoBMD2sLXqNM41HUcVjwL05p0tcst0NCSmsUI5Ao/MI9bGE+KkuGymh8NAdqMnGIn/C
         qrSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006652; x=1798611452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=GafrvqhE+Ukg7dUQcvPzg12BYKer0Au49GT59kCmf9oi0RuZEDJiq/lKnFmeALUexB
         xiZzzjOoeIexHZscME/GniSi5B00sIrvOG8VDPit72Moihv0qDl/QJ+B6lojEwesvr2t
         eJGIzORrd4rY2YRh6RtOuUXg9CVdSDttam7Dsi64ogM8tfpCBa01PrOK2q/QTLRkjZ7F
         lJ2uTt83pHjfEm6Yiw90EdUfWp6B3x8l6V7Rz/23IfAtgXNvEI0SV6aBdB0ZzKVXu+hu
         wGHlx3eks6YpAuijwNjo9XGJZxZNJ2mWuKnOjD5I/aMv9K3H7Zneyu/XkhmTWua5xEiV
         owxQ==
X-Forwarded-Encrypted: i=1; AL+hErGpmGCtfbTAoPqcn7X0uSJLwTCohnk3kXH5Q0EluUEFeMg4K2Evy1SyppyUki3bjOWYD/EwsrQ8Rheq9ENd6jTb@lists.infradead.org
X-Gm-Message-State: AB4q+uFRWW36UcMnapGCUgDRjKuN1YYXoOptCIlDprKjaH9ckJnnxeaM
	2tbKs7dTlLbCTpG3osPqI8Qr6A0/gfBhp4sXZSi7uIgk6MD5xU/C23Vh
X-Gm-Gg: AZFdTZesurwCYpZDT3/X8SECqrIxcwgI0eTiuOYsFBkGIjj1UExxndCM2Z/HzdWFDiK
	hUo1U9AJMMKgWusc4b4+XZ677rf3MFVv3BshXrWR7HdZySxHEFSemcYvQCHO7ErEir47BuJgIgX
	n++62PKSQvTdxTHFoljYtwCXwsR0ljPiJmZatrjXCFHYqPlH9tkQCVS2kkKDrCdn/PXnr9wCIji
	uYy50hMo0ugnBpye1UZaNQaM7+7P7z4MGRSUKJYj0S2IKolcs+W8Dp+EccaBPSwTxConGVmmZU/
	CL/2O10hYblXSBmhOihpJ47jdaBBA7zCGq4oujVruLliHOK0aAc9sG8yqhnG+dWrhEJHRm2MaMa
	E5CBNZXSLpZPOAzjWG3XttjHceJ3cITlNCI3vI0hfu1v0DA1wYvx5HOgInCsdr919aI/Dt66zoz
	kfH0XDgnIQGv2mAFjjMMTqikbejAOuzfVxSdDElNXbIs3S/U4+HyauIWVsGVPA016MUViR7MECz
	VWOrYA0Txn6wzN3rHCV2kYdIZV4Ut/ZfsL785y/693o0/HqJ0oHOPMaGrlJ92NSpzahaKg3U15Z
	ryZ/jGXb3JXgCkxXg+W5vPsp4H3o9boWx5FHHNs7Q6XmD9OxU2ezmdryLNOHd6w/7xTr251bBO3
	v/LGqQkvsA6yELBgHxCXSZiV4wzL/uc3Oppi4NBISe2IDKbHs9ZLZ0kYsjPfKQX4Rm56Iy8TNHS
	QS8+BWZKu8IOMK
X-Received: by 2002:a05:6870:3191:b0:513:801:5c5c with SMTP id 586e51a60fabf-51a781e2bbdmr3929208fac.31.1798006652483;
        Tue, 22 Dec 2026 22:17:32 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] pmdomain: imx: Unregister the power domain devices on errors
Date: Wed, 23 Dec 2026 06:15:33 +0000
Message-ID: <20261223061723.2810326-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_221733_789279_4264C123 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPC and GPCv2 drivers register one platform device for each power
domain, but never unregister them. When a later step of the probe fails,
the devices that were already added keep using the regmap that is gone.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only device tree nodes whose registers are plain RAM. A test-only
kprobe makes adding the second domain device fail. Before, on i.MX6Q the
next probe fails with "cannot create duplicate filename" (-17), and on
i.MX7D the first domain hits:

  BUG: KASAN: slab-use-after-free in regmap_update_bits_base

With the patches the next probe works in both cases. Nothing was tested
on real hardware.

Yuho Choi (2):
  pmdomain: imx: gpc: Unregister the domain devices on errors
  pmdomain: imx: gpcv2: Unregister the domain devices on errors

 drivers/pmdomain/imx/gpc.c   | 11 +++++++++++
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 2 files changed, 21 insertions(+)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


