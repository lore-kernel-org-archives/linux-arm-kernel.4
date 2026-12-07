Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC377606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wYDI3aWi;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYHphLeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=; b=wYDI3aWiOljCq0jbT9iXSUZGHe
	4j++gKICAJWveS/bhkNmB+XB74ta5YG+SDGVSV4eZtlA2JdXuYZIfhNQcztw83Aq5goj7Ns7g3oJI
	jAaaeOFbzlhnLGC+6bu9Q2jLKEKlkjoy/HKpxngoVNFnRXB7iLrhGpBFRgPvwRSY+4pi3KGgb4Emp
	xJkE6eC/HWeA3vKzfsR5pk604vljQa1I6X6tMMto8yVdbnXV7UUt80AMVZlNdvNkjLk1aX5sqLDnm
	zPIBT+5r3sepwEInW9hynLqLyvaB0d5NQGsAOLunHi0lV5ALjyRlLgoURH9uaQfAwgNbB0uoqxF5S
	VSNMXyPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaftg-00000007K6T-1vf5;
	Mon, 07 Dec 2026 21:05:20 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafsz-00000007JwS-3kMH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:04:45 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso76375a91.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 13:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677471; x=1797282271; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=;
        b=XYHphLebA8Uwv8vFmZYh1kcmqg7Ayi/ItUNrELhAbWy5cKYFw1PBh7fpFZ21G19jNs
         IH4k7RRb59+G8PJi4avbQLjdTdA4keFQT6Pk8siaDpxh5lNWoR7NEckh/0bGvOqK6W9n
         movhZfmZic52XxYql5gkA+blkOP6BNK/PZ+1GWTB5vEUwFrbPEkP5C+dLMJ3NRhRfW8u
         0+57g7wvsiG534S1W+iDKEoe0OuQ2sQFiN89O8rWvp0lJ4nA+IgVQThzYH9jDY2ZUaoA
         xmtJmCikC19MFyYtKG0IgyDdvtfKic4NujLSJaqMFKPG2oJAw4jmHFwXnK8p9QBMJ7i2
         G6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677471; x=1797282271;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiV1LiTkl9AViCGuqyF+ed5s7uP/xO+stgtAW4+cCMY=;
        b=eRrITBCbQXZjwiSHd5ZerMca0so1kiwioo8f9ORtwHppENQYj7xpI7x1VYnVnlPZ+b
         ccxZuSCqkjZVyY3WQ6RJfGVvNKUdMVWO0OSe4k4IgdWQODZr6AibSJeSiq3GK/s5RCuw
         /X0U/Sb7l+ot7xt19iX76aiE1GmHZ3CaSzKRqPtYGJ3LX7G+4O1vH/AHXgsbb5bKh6K9
         QyLQBNYV27J5dHpLT1t4agji2TbSAXX0BawJqK3NmFTF6rnYGTVm+nhDKH9/jHRmxpjY
         W3q7kibgBD2MIfJjhCjkAUgBampEpCd7Y9RWo8VjJaR73LwiyLI6uoUz8U7v9uaDTmRi
         bY5g==
X-Forwarded-Encrypted: i=1; AL+hErFGJm6rbnZfpwpPelY9H0pzC54avO/RGgHZcP6k0o7XS5DCLWkj/D0rNU7vmJu5jVR4Tq0O6rI8dB6NL0H3Gh6Z@lists.infradead.org
X-Gm-Message-State: AB4q+uG2roTwIsYC4WBUAdziqpEubfrbg7Wxgm4R6iI+hul7kOAg37wX
	KgtRBpT6XafZt84XbzxIhrzqodG9Gp3aXMOZAV5pdXt7I9GSiD7oashT
X-Gm-Gg: AZFdTZcY/l5hRjaZMGzQb2qwPJJdkXaijIOBE1GE2l8SQK3UI//XTz+OxV7k3u/mRk3
	4w6PiZ+9u9HmvA00rbxg/UJc8UQo7yDVNt7E/gA3ah+pMnyYOcj3f/ZbZz6U+0E33aZXCjmNRrM
	tvNZBhQBKgRdA5RX23z5+7Gfw1whr9AwnQm2POMSmw6FbqpHFQ37D0paPb1Yb1bgeXg3RHDjEoD
	cx3aqYx992uFaxuWrwoLonMI7js09rTPJeUL68k/tBpBi/mtlp6AxA8uGB+c4FkV91Evrn7PvdF
	Ie/kin96Y4i4PWvldwrxddqoYcBCVgcME5u0qs8UChyFikquj1tTc8QO/lroIPtzytjSnp89MRb
	Y4gf04xnu/2FZONPDm6Bobes7PNIbcm6X4yvRrte3qQ/AMPkV68o6LaVBDhU2PzNx5w5K0iTJb1
	zkc2OpHkXsOpE8/LucXox+f7zUoosVqCkNmh12X8yNRvaubA5yCVjF1jUi17bAyS0JW+PpsU0nY
	Eu9qSgoLo6aL8qDbKSPyZWzU0b9dulqqcocpF3coVmzeeFIlFSHjosgYvhwttoKxU4H8/K18TaZ
	epxUBKFfP1DQOZGjhYdGNInam/2DPRpWnm+sbdxIlkr8CiTkqmqPnikh8/SvKvhcsiwJrB0bGMq
	Y/Lox0DbmzMSrIoL6OrTzOpyEhaDJwSzU1UIR6eqaOFNdb5KxCjr8Hw+9kTecXm/4Xahbn29Eyf
	NPeg==
X-Received: by 2002:a17:90b:1c86:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b5e06a2337mr7786506a91.29.1796677470947;
        Mon, 07 Dec 2026 13:04:30 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm111111a91.1.2026.12.07.13.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:04:30 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rosen Penev <rosenp@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 0/3] ARM: dts: BCM5301X: CPU port cleanups and gmac0/gmac2 enablement
Date: Mon,  7 Dec 2026 13:04:09 -0800
Message-ID: <20261207210426.70691-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130438_292472_9328C022 
X-CRM114-Status: GOOD (  11.67  )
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

These are fixups on top of the BCM5301X switch/GMAC series in
devicetree/next, following Rafał's review of v3:

  https://lore.kernel.org/linux-devicetree/35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com/

Patch 1 drops the meaningless label = "cpu" from DSA CPU ports, both
the ones added by the series and older ones.

Patch 2 enables gmac2 and port 8 on the Archer C9 v1 alongside the
existing port 5/gmac0 link, with an nvram node for the gmac2 and WAN
MAC addresses.

Patch 3 keeps port 5/gmac0 enabled on the boards that were converted to
port 8/gmac2, since port 5 will be needed for traffic the flow
accelerator cannot offload. gmac0 and gmac2 are enabled in bcm-ns.dtsi,
and the NVRAM base MAC address is moved back to gmac0, where it belongs.

Based on stblinux devicetree/next.

Rosen Penev (3):
  ARM: dts: BCM5301X: drop label = "cpu" from CPU ports
  ARM: dts: BCM5301X: Archer C9 v1: enable gmac2 alongside gmac0
  ARM: dts: BCM5301X: enable gmac0 alongside gmac2

 arch/arm/boot/dts/broadcom/bcm-ns.dtsi        |  4 ---
 .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 13 ++++-----
 .../dts/broadcom/bcm4708-asus-rt-ac68u.dts    | 13 ++++-----
 .../broadcom/bcm4708-buffalo-wxr-1750dhp.dts  |  8 ------
 .../bcm4708-buffalo-wzr-1166dhp-common.dtsi   |  7 -----
 .../broadcom/bcm4708-buffalo-wzr-1750dhp.dts  |  7 -----
 .../broadcom/bcm4708-linksys-ea6300-v1.dts    | 13 ++++-----
 .../broadcom/bcm4708-linksys-ea6500-v2.dts    | 13 ++++-----
 .../dts/broadcom/bcm4708-luxul-xap-1510.dts   | 10 -------
 .../dts/broadcom/bcm4708-luxul-xwc-1000.dts   | 10 -------
 .../dts/broadcom/bcm4708-netgear-r6250.dts    | 17 ++++-------
 .../dts/broadcom/bcm4708-netgear-r6300-v2.dts | 13 ++++-----
 .../dts/broadcom/bcm4708-smartrg-sr400ac.dts  | 13 ++++-----
 .../dts/broadcom/bcm47081-asus-rt-n18u.dts    | 13 ++++-----
 .../broadcom/bcm47081-buffalo-wzr-600dhp2.dts |  7 -----
 .../broadcom/bcm47081-buffalo-wzr-900dhp.dts  |  7 -----
 .../dts/broadcom/bcm47081-luxul-xap-1410.dts  | 10 -------
 .../dts/broadcom/bcm47081-luxul-xwr-1200.dts  | 17 ++++-------
 .../broadcom/bcm47081-tplink-archer-c5-v2.dts |  7 -----
 .../dts/broadcom/bcm4709-asus-rt-ac3200.dts   |  4 ---
 .../dts/broadcom/bcm4709-asus-rt-ac87u.dts    | 11 ++++----
 .../broadcom/bcm4709-buffalo-wxr-1900dhp.dts  |  7 -----
 .../dts/broadcom/bcm4709-linksys-ea9200.dts   | 15 ++++------
 .../dts/broadcom/bcm4709-netgear-r7000.dts    | 13 ++++-----
 .../dts/broadcom/bcm4709-netgear-r8000.dts    | 11 ++------
 .../broadcom/bcm4709-tplink-archer-c9-v1.dts  | 28 +++++++++++++------
 .../dts/broadcom/bcm47094-asus-rt-ac3100.dts  |  4 ---
 .../dts/broadcom/bcm47094-asus-rt-ac3100.dtsi |  9 ------
 .../dts/broadcom/bcm47094-asus-rt-ac5300.dts  |  4 ---
 .../dts/broadcom/bcm47094-asus-rt-ac88u.dts   |  3 --
 .../dts/broadcom/bcm47094-dlink-dir-885l.dts  | 15 ++++------
 .../dts/broadcom/bcm47094-dlink-dir-890l.dts  | 14 ++++------
 .../broadcom/bcm47094-linksys-panamera.dts    | 14 ++--------
 .../dts/broadcom/bcm47094-luxul-abr-4500.dts  | 18 ++++--------
 .../dts/broadcom/bcm47094-luxul-xap-1610.dts  | 10 -------
 .../dts/broadcom/bcm47094-luxul-xbr-4500.dts  | 18 ++++--------
 .../dts/broadcom/bcm47094-luxul-xwc-2000.dts  | 10 -------
 .../dts/broadcom/bcm47094-luxul-xwr-3100.dts  | 17 ++++-------
 .../broadcom/bcm47094-luxul-xwr-3150-v1.dts   | 17 ++++-------
 .../dts/broadcom/bcm47094-netgear-r8500.dts   | 11 ++++----
 .../boot/dts/broadcom/bcm47094-phicomm-k3.dts | 13 ++++-----
 .../dts/broadcom/bcm53015-meraki-mr26.dts     | 10 -------
 .../broadcom/bcm53016-dlink-dwl-8610ap.dts    |  6 ----
 .../dts/broadcom/bcm53016-meraki-mr32.dts     | 10 -------
 arch/arm/boot/dts/broadcom/bcm94708.dts       |  8 ------
 arch/arm/boot/dts/broadcom/bcm94709.dts       |  8 ------
 arch/arm/boot/dts/broadcom/bcm953012er.dts    |  5 ----
 arch/arm/boot/dts/broadcom/bcm953012hr.dts    |  8 ------
 arch/arm/boot/dts/broadcom/bcm953012k.dts     |  8 ------
 49 files changed, 141 insertions(+), 390 deletions(-)


base-commit: 161e31c21a5173b9e43e89a1d08e5f8cea9f633b
-- 
2.56.1


