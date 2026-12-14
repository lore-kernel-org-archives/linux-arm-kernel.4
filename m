Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C041606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rYbcDXAz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYw9Tcux
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=; b=rYbcDXAzld8AZP2OFAMrysxeHC
	E3Otrg6ch5ymbYus5kAOQgCOR0WlIbVi5r3uyjHa4i4nvJ2S9XjHFQA91GIoD20KpjqfIuY1zyYJu
	xj+qtclp3M3pK+9Cw5RG0kxvOk0N9tDuqo4i6ssts6xMYVvMEn9YD1EAlqGLm/thKm+LPgRfivuAb
	IkwXDyQHjRqIVoKIoO4tyuQ2Xh7k+bD4XDvaQTlAjoQvUhA3s17NPISiFNg1jIE7ryo6dstePmSRx
	xpMY1UWdU9me9HL4Z6l6nr04scRiegy+7DtqjfVPh6piOkrWjnqfdbEDUK8yJ9R0x7Ix1dMQfwJEs
	oH+mpM6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hk-00000007Zzt-03XU;
	Mon, 14 Dec 2026 13:03:00 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5hh-00000007ZzY-3Evc
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:02:59 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f03eeda984so18187425ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253377; x=1797858177; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=kYw9TcuxU63RaaAQW16t0vXAJ+UBkb9Dqrdt0gF0+G9Nt1DvKq1feLO4UHaJX5QEKD
         Rm+6V0GJbugH+4fV8W+h6AzPR2tMKRhy4VNOPX/Xw1MUOwl4XzTYloT8/wXul5uVAr/K
         KEROSwL7JBQsGirj76agtfEpwrjV+/mTSmOeGMdWAsUn8q0iEmTmtekmUDg+cHevumJS
         izmAVTiK2Nner7MRlJdvtZPCtOVNjhiRmwqci2llxYynYTUzZJwLXGvPeUqQ1KtUsSVU
         XWdwRxFFg7YAEhytIDhvORJ+D2iwmxu+eIijOVZyiqK3oS7319r+/6mYFM26gPalMVny
         n7rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253377; x=1797858177;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7M02CweA3gzVtXX9zxgH3iiXfqfPFHvFU3RYxRUibW8=;
        b=U06fpXdCklPztRSb/Vm+EN+Bgw04gHxHmxJq4fJPrHyvAdRgXa9IFobAfDwgLlIO+e
         ms60G2KPJBIyfXTGDlcJDcE7XeG7pkYoT4CJetNE4KmxKDuH1dMT7WFexuHhCtwXPiso
         /Yig9mQHD2G7i2XKrDgxIOM85LY6uIWIidD7QCfR4wZibTm/9rRipARldshSe+61kvYw
         LZN4jS6vlNDcenknC05momq1Hj9cbKuVic/BFPOR9IgkTLJJpoOX+RQAtYF8cSUhWSmg
         /jn6xpHSeayd79KQsJ/ozqsI8t3kMLVDoXX/G7wRmNie4NrkyyYpV2ddl+5eBjCKSSUI
         8msQ==
X-Forwarded-Encrypted: i=1; AL+hErFur+nBiVJ0gSBfe3VJEHTZ56WZakk9Zf6NpVFGqfSg+OzA2YzVJq5rfo0zsN7pTVvn4t8/guUIyFNAoxJuDwtK@lists.infradead.org
X-Gm-Message-State: AB4q+uG0W2lYCj7glLF1Y9JBY0ZChlU3f74loZwpHkcfpnRQIlBPO07r
	AujGPckxaNCbO/Q1UBZL7TZIZayGDhn/JVTMAy4yEIDa44mhUfpockeb+1ApcgKt
X-Gm-Gg: AZFdTZd1sJIApj03sue+3xZkGks/+G32787LDgKGHEoa6N0JvAvhFeleftsPfFsQRZD
	TyFaCzeE8765ASsmz+30t5QMruw+0k3p8GsH/EW+GM3LaDeNu2XkBAWX5mVcOFE47ZhMNADoXdS
	Rkqj5laCTLBCSSELnDzdMYb2rPbloFC5gU3ZF/FVaW4F0GFI65nu/w7BiXniwH1IycihukBWWGn
	UsCmbeVZv5ei7raOSxOgOFRSi9VhdW+KujYI0yXudpZEw2eSeqRff+rJRegsdTav0kSWJMcW66w
	Fuoq8k6pvZrsZWxjezzxWdbqPk2HgpVi/1bL/ZhqsBCDS0U5L5ImIwtQQMi9ojpNN6LnpMfRo9e
	/H3FLZFmbl18QDjNxJXQDez+QALRsET8q647YCwIhaxuRn40aeo/lnvX36IUrmWZeDI97P4kFZY
	CQwJT6/4YyJRoUW441VBqrqLZDv7NTRSp7P1u98ZBVjQOz4azTMeKxTIpe+gO2HwM6tUN09cwtR
	IppooA4tFnGBRoT5ya6e/RxS9SegP0U1oodHWhxl2wENQBYAAORyKSdkBDo5mo35Dw/uMbFSSK8
	OZjGbY6AQnXMOVxAZbsDuRlPCbI=
X-Received: by 2002:a17:903:3da6:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f4a92da396mr38187265ad.38.1797253376479;
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:56 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Subject: [PATCH 0/6] scsi: ufs: exynos: Fix ExynosAutoV9 link setup and
 clock gating
Date: Mon, 14 Dec 2026 22:02:45 +0900
Message-Id: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPXoH2sC/yXMMQ6DMAxA0asgz7XkBIREr1J1CGDAHZIqThAIc
 XdCO77h/wOUo7DCszog8ioqwReYRwXD4vzMKGMxWLKtsaZB3nYf1OUU1g7zpLgETUi1Y6oNNZY
 6KO038iTb7/t6/625//CQ7hmc5wUqobJ5eQAAAA==
X-Change-ID: 20261214-exynosautov9-ufs-host-03ae03104209
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_050257_827218_10685C57 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On ExynosAutoV9, five local DME writes fail during boot. The first
link startup also skips PCS programming because the driver has yet
to read the lane counts. At shutdown, accessing HCI_CLKSTOP_CTRL
after the core clock stops can hang the system.

Program the UniPro clock period over APB and skip the unsupported
RX sync mask sequence. Read the lane counts before PCS setup and
use the standard RX selectors. Gate and ungate the internal HCI
clocks while the core clock is running.

Track PHY initialization and power references separately in the
Exynos host driver. Serialize reference changes during suspend and
link recovery, and protect the PCS override across all lanes.

---
Chanho Park (6):
      scsi: ufs: exynos: Program the Auto v9 UniPro clock period via APB
      scsi: ufs: exynos: Read lane counts before Auto v9 PCS setup
      scsi: ufs: exynos: Skip RX sync mask programming on Auto v9
      scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
      scsi: ufs: exynos: Track the PHY references held by each host
      scsi: ufs: exynos: Fix Auto v9 PCS lane programming

 drivers/ufs/host/ufs-exynos.c | 285 ++++++++++++++++++++++++++++++------------
 drivers/ufs/host/ufs-exynos.h |   8 ++
 2 files changed, 212 insertions(+), 81 deletions(-)
---
base-commit: 4ff20abe28d65a0c52f0b280008fcfb93c3ee2b2
change-id: 20261214-exynosautov9-ufs-host-03ae03104209

Best regards,
--  
Chanho Park <parkch98@gmail.com>


