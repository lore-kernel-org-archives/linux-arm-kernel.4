Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B285606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 18:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aBoEpYvb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7gAkXJn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=; b=aBoEpYvb3AQIa973KyyRi/YyRB
	aHx+tK1qp/9sLdK90Sql2s1aMaQliVPB/3wyg1/ebW3L7mNDLpxg7dioTvG/XdDA9pG2OEO92oWer
	/WXOKRfSCMJwWl+yo2EUiPizb9HdAlQQNSe1MclhGLXIfykooKFZPIhCsFca/qpnZlK2qAWwOCXDY
	iPyUEfLVEqE1P/5PI2yQv0mv5jEws72+nsshxah2CNyRUFxmW+hapLGepLKtZf/XMnNur1dK2HOEf
	VOKDolTou1XwobVjqcNpAw9n2Kysod6S+NW9aqmOZg03yFWjK8j0004kWpDhe6i4v7Abz8+E/UjGd
	23xN7+4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmw-0000000Fckq-0GeN;
	Thu, 24 Dec 2026 18:43:42 +0000
Received: from mail-oo2-x07.google.com ([2607:f8b0:4864:31::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmt-0000000FcjX-0BGT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:40 +0000
Received: by mail-oo2-x07.google.com with SMTP id 46e09a7af769-866685b832eso407744a34.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137818; x=1798742618; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=H7gAkXJnFHULXEnCymsDJMMpYuK6UhMvB2nk+f1ty3P39d+aaSylfPOSvgJgjEAvvA
         g+SxJGD3lt97j0+ctTmjqs5S4C6xj+ZfUHPgqmCjHPtsdvP15Z1f747IHKQCbTi9W2FP
         G4HqwdlDDmME+Z4Aopm0rTjIw/H8rCudV75tlP+c1moJDUp9uY0q7QhWv0gQuwDG9IIV
         d4Qi03iupr8NXlPeHo6mlWwFVg6TFYeXJBS40iaMNd+g3XK2nUJEzAAMAoJZj+pwy0LB
         Et11T35hqhUGU6Xx+Q4rG/OgFbgf8MO2uIk24Rq8qRJHDI/xaLeTx66CRr0SKJ7RfKl6
         zvIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137818; x=1798742618;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=c+rEAXChvsy3hZ60T21wZZw6uFWdviwbiW5rE1Vz7j1yMR1gEQHlevR5y0ZJ+ZPrGb
         NNAsJPB//pgznVdpm/ST+t4+tGjMc4cbQwWRqB4vooxVuscoqnZ1H7qUXXu7MgL5bLfM
         XE3nDvUvB8mpUZqB72mRRyfxW/tzE2JeaFor3BhfgpLE8DdwVTc3QUqTqzb2wD6OxUQe
         hOnuQerYkukpEVK1TtUp9ooHCGfqyaqgPo9twpMy25BOjIwzvdqJEEEe8ViBoaysAdgV
         fBh3/gF5uEqItRBNT2zmobGiVtc2hSQjS8eFp8LoOYgXqGBTg2nocy2D7aH8hJGimnvi
         AOQw==
X-Forwarded-Encrypted: i=1; AL+hErHtR8+ZY0LFCJp2Ik1CT8ssmobxKeM5JceDef22BnQyQO4Rnri5UbRaYeyMyxojfVWB5vEjIEFV3IR4omkR8Ud/@lists.infradead.org
X-Gm-Message-State: AB4q+uH8eKa7OF5e956R5WBiLLxdkDQLzMnJ3cE540aVG+PXLwmF7/pU
	UZCPnyy9F0/osOTXKqUViaRNpFmZeswJacsiSmZCuoKY22PnMjUbpD9D
X-Gm-Gg: AZFdTZd8IFod2hd+miZPEN/Ko4tu56rXwNGYJdhtWgdwXY2y5XLUIZ+/HpHhELP5jbR
	Hz+GeZQVGIhkK75uOqnfWrj45TOaJq5IHv91cahKhc19IHyaQDJcvl4FNylq1Ht+blQkAumt4WJ
	5PrvEPDC9TLv48dB00IvIaHueWgm46AQgd4h1obDtSyiqK04Qh/TXLaTIyal7Z2PJ01ZPiYXIE1
	v7X4wyIuBQjnBhHlBwkDgW/xyZ9Z/RO5fxGOA1nPch8ZY+cfJZWCq44nUlmC2KuqyFFperUNIz1
	FJBpfiquknW/QpoVclXADxA/nKRofBwPIauxDYSS5sNPCzD8yIXip4rW3NE35p2qM1Mjx8Hx0Xu
	matDk5WjsL9j8iY+zgwFHaKRtMXPWB3MX5Ll2WETvKNE0IBXSB0I3YoHvTf42ZC0q+3cjeScgZH
	WgxgwjMfXfUniQVkZb8eFo3jTEeakhC5A2WBbpMxmv9nIQr2fRwGPG2+KiiCDCjISCh9RsL/neg
	rEfTZM9hHHWw8WmBFa18II21WfeZFBl+SG/evHQ8s47Rnl1OOsCjLreHvSfIfNfJTndMJ38LthE
	GoyMQG+c88HOXqqH/jjsyha9Xfda0NrR+bm0JcW+jzzb1svthgygQfiliyupByujI9ylbsgB6wo
	KVA==
X-Received: by 2002:a05:6830:680b:b0:866:746f:ea8e with SMTP id 46e09a7af769-86683fe0727mr5429039a34.5.1798137817865;
        Thu, 24 Dec 2026 10:43:37 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:36 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Thu, 24 Dec 2026 12:43:32 -0600
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNSw6CMBAA0Ks0s2YMrchv5T0Mi0JHmARa0gGiI
 dzdiCdw+zZvB6HIJFCrHSJtLBw81MokCrrB+p6QHdQKTGpyrXWFsY0roQw0uuBxnWWJZCf2PU5
 LkaM4DiirzOQdttZcXWFsUZYZJArmSE9+ndujSRQMLEuI7zPf9Fd/j9HlX8+mMcW0yinXWXrTt
 rr3k+Xx0oUJmuM4PqvRsbnmAAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1995;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=yt44eqIz0gYepypJlnr0ennsosFIGZuVGP8zxIP99Xo=;
 b=V9JMJyrFowMuOPW6+WgxeIZWoZRilA7Xw1jmgf3xv9hiB91ZTLafiXIYd715tC0BLGoUfYuAR
 jrOZh8K/IJSCyFAyVfYls2J9gvC//VVpvHGXjtveN9u9k9gLwZvqGb6
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104339_141933_55066131 
X-CRM114-Status: GOOD (  10.17  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Patch 2: unpark the TX worker with the others, before taking the chip
  back (Lorenzo).
- Patch 3: clear MT76_STATE_SUSPEND only where the suspend can fail, and
  check it only with the mutex held (Lorenzo). Set pm.suspended on
  mt7663s, as taking the mutex would otherwise wake the chip up.
- Add Lorenzo's Reviewed-by to patches 1 and 4.
- Rebase onto the current mt76 tree.
- Link to v1: https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com

---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c     |  6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 20 ++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c |  6 ++++--
 drivers/net/wireless/mediatek/mt76/mt7921/init.c     |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c            |  2 ++
 5 files changed, 27 insertions(+), 9 deletions(-)
---
base-commit: b0ffe3371ff338fd83774abd412bf7fa66740f37
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>


