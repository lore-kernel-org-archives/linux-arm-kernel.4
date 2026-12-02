Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B21A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzzOkTRL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=OC8mjGZ2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VS8F/cNX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=; b=WzzOkTRLYX2cWQhou1yLgn744Q
	ed4KfZrMFcD1Nj//pat7Zc/lvd18uEMuV0tRRLt5vvvP5cD7Q3gLQrACAZY701mzxy8vHsvyl0/2/
	VFtbw9EBaOUhkZQy1aZr/c4h1FtZAYsyPpTQNoohitttDkYDt/Vk8tZhNKOkMvAYLQBO/AKSb7GTC
	bVd/vtIkqKOYBZrEaVyNvM1/+QBq1at3XEZyfn11rcc6vnGPJdmbvP/rz7RUqAgs4lZjXCL94fAr9
	aGux2HTAMMakk5qMR5aq6TC2x6nql8aWuKDoGPz64oSyv8mqJzlLUKi544OR8I6uBqReIRok2WhYc
	l5CROl0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYjN-00000009pzE-1lhw;
	Wed, 02 Dec 2026 01:01:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYj9-00000009pxN-15PO
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 01:01:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=; b=OC8mjGZ2xeElK6ju05QPpKBjlH
	SolL7BWbcGcK0T7spdf0vvHU+w39DyLdCEn5qZ+FVVF/PBx+nWJ+9hElFeDrInwzSQtFXKGZuS0Vf
	yOXNp5i5gP5SpxfPXVtd97gYItu6gPC80s9A6m4OB9epCYezaNcc1IE98Jhq1jDq5uIxOlgzgavFl
	Myzj7ymvJziOe8OESbg0ceOP187dfXZ4kigW7TH+AqlA1jT+aYaJzotzHfklEIPbBtNbmfW2n7MKX
	Qw5X3PmRrXwSKzn1GUQo9lPADu+91ngPaZHph6VNcZIcs+AC94OxVTYVzPdQsa43VkYzaYnrSQkgN
	WBawq7EQ==;
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYj5-0000000BfAT-0lC5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:01:41 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-386cf1041cdso12910644eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 17:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796173296; x=1796778096; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=VS8F/cNX4CKNHyFNQwm2CeaB2vh6RUusb/aoO2gSmKz4fJzFpjgWfZY3IA9MtIdeOA
         mUOxfy/Cs87ad5PNKM6qW73BaiXdyE15fSxP3gURD14GSw7YWKrRQxmU+1iiAK0Z7RU2
         O5vsdom0DM4XdMOd3fsR7XLUdNKKSmvhhBiyPf4Mh6RfLNMgTRwaDDWx7ZJI4PvVLxlT
         tymC07ejfGgh6jwMG2VXrzIs9nJk7FpOJ/SKUtGGgHR8w2aI/YXM6Eu3U4OaSHn1ejdK
         NXPV0XWRjGJHkDclpUIgLp2jCCPUWSV7D1UiHzqO7ZZPNySOfWs++ExBEtJhWS//qy+H
         I+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796173296; x=1796778096;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cegj9lxYixC07LpbfJmc9TCNOlYfDOofs64XUuqLeEk=;
        b=Y1s3FavIwAP2dN7By8Z46Z65uIK3F/PECsIM04MWjIQYG3HLU0dqkrZHNFkJ2Y4yra
         xS5VPnFZl9FLSOwcsMeuJyYJcovXhg3OkLD21hFIT2yLG8FDF39xKryqx1Y9MZcJzqSS
         mwQY0tx5G+iUdeIOdLx2q5CsBAqfBvSWovDN0dXqAJhYcHOHn1PuDpW3mf5XCcMImwAg
         csQXyzT4Yt/bfffWK4CD1ax53vFxdeZII9lKfbK9/yQLvzXzFpqq6pC4RuumyJulFf36
         V3F8G/eI3oaLvhp6fi9xSOp5Up2YReND8TfgOvlwMmvgYOr0ERBl7+Tc62OGeZ7wwyGc
         s3DQ==
X-Forwarded-Encrypted: i=1; AL+hErFmI8BKsYn5vxPQwdVwXOh6acSrwpg7H9HbnfK374QXMVJHT7wHITAtAbBXT7yMXueuxc2ooMvJ5jLTlASAihmY@lists.infradead.org
X-Gm-Message-State: APuU4Z8cBjjE2iFD+wbsQL78FyKMmeix0IBQmN16e6Yrpp0P56VfRISJ
	Q+c+R5JUQzefHevtmSGPtmYUyx8PMQloqmPGIxtTzSJxkCh5NlWD524R
X-Gm-Gg: AZFdTZc5sFv+qkhRWXZ0rDp0O7GIoT/OJoOX5Y6u4pl7RDEDjlW4i4q1vfbLWYMasc1
	J1+zm67F9Xp5eNN3s4Ah9jt2/zaUB7nHEysyLmpDpH6I/MFE9GTnqs0D00b+tULTfA9MmpFn50B
	IBMJ9736tv4mUacSbvL1ktmqCyZ/rhPoaoWOz4+ckN40Weaut+lRC5bpOSbsqV/NecYbjZ8zvb9
	OsYkyyoaPqtYYI3EJ0jvP/D7ie5cP0ZWJP2JEebfjo72lBZS+VC6BqEyLbSPt+32qItWk5l1kGj
	wDYwYyPrdOeDWwNIfhBj8hyb2MBQaRclvtsy0tTBOlkOh8k9VWjfRwu8OlNQQWtHEoTp1nGiESt
	0rXheb7mh+JMzqf12hexWpC2PrCC0HSMplwG9XBP9hk+Y5KK95E+HhuGTdq7g2BIyTCioxq48fo
	WM8qZocaxb2kBiv9DYXRt+rIsXiZR8OUcMo9uuHY91JB7hfdQM4a6dSRzbDkxD3IGnM86pSZkLB
	kiZ8cC8itDCUp8v0P7eOQrz9PFK3henT8wrwWJnh2aUbMtZdCUKfvK2+lRFjJdDeVKrqFsca3XM
	GtQHLzFCIEKsOk8lSXRvjfsDfWvWLPdDXhwR1pSvjSrTSGhPaj3F/A==
X-Received: by 2002:a05:7300:da13:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-386d0f061famr20486054eec.6.1796173295874;
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm138917113eec.10.2026.12.01.17.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:01:35 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76 0/3] wifi: mt76: bound the TXS walk by the head buffer in three drivers
Date: Wed,  2 Dec 2026 09:01:27 +0800
Message-Id: <20261202010130.442099-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010139_535591_CA8DE7B1 
X-CRM114-Status: GOOD (  11.27  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is the same fix as the mt7921 and mt7925 patches at [1] and [2],
for mt7603, mt7915 and mt7996.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on the mt76 tree.

I used an LLM to help write the harnesses and these patches.

[1] https://lore.kernel.org/linux-wireless/20261129193131.3367661-17-nbd@nbd.name/
[2] https://lore.kernel.org/linux-wireless/20261129193131.3367661-18-nbd@nbd.name/

Maoyi Xie (3):
  wifi: mt76: mt7603: fix out-of-bounds read in mt7603_mac_add_txs
  wifi: mt76: mt7915: fix out-of-bounds read in mt7915_mac_add_txs
  wifi: mt76: mt7996: fix out-of-bounds read in mt7996_mac_add_txs

 drivers/net/wireless/mediatek/mt76/mt7603/dma.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7915/mac.c | 2 +-
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

-- 
2.34.1


