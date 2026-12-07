Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5386F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ek2QA7Wi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=rLAV/Fea;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HRzxIZBj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=; b=Ek2QA7Wi/Oz9f8ZOoSNCvxPYJn
	w89cn7A0X0opYvU7X3E4GsEacFRZTMLC2pBKGkPWy3LjCZJH8whrd1FEUUXhmDPCdJyRUYEl757By
	Ej2lytDxARVoiSfBg9KDQ6GjnDb0q+00dF7HgTmog5CXTYWqZ4R7RneJr/lb6SQP0S10ioVmhSItC
	k88ydDkrIp+0f9NAvoS1UZiSu7NR9om0SySghVOfkKzMuUBFM4u4wQ3jY8G72atseM2a6qRM7eBTQ
	ru+a4G23Bg3mehIqIJVDee1nj1GN7ZH5g7lEHzUjxo3I3757UureWnESkOjBZy10ZfofqpQ3DMv2t
	eqIeTa2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5Y-00000007BRR-1EPp;
	Mon, 07 Dec 2026 20:13:32 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5T-00000007BPI-2H1f
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 07 Dec 2026 20:13:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=; b=rLAV/FeacVq462KFwgoncxUaOp
	kgYv8ZXIEwCxAh9a4UP1ZuLeUApxWdYlVFEtzPvQLFrpqgc+cZPLBflft7KnhSVJ58paLWTBEWQmP
	vZuXOAQcYsesoTuNUmb0nodaUgmw+8vZeitCFdxq0DgStsSkBw1ynFnolXxA69MG4bY+XKYeSEtOc
	yEUrF1fo/4zVMNFQ5psmA4drGusJlvcMrnsjM7127k8mfgpWrOEHs5+LcoJobtkwYNS/ouM1aMwXq
	kcZFyN/0ZMtynNLr/C1+PsviD4cHJOABINkqRddO/BbivuulsgATlREqM6IDzzZ4ba7s/slxHcPPt
	aFOTcY9A==;
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf5Q-00000009rYK-2aaF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:13:26 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f0426a65e0so21927295ad.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 12:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674402; x=1797279202; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=HRzxIZBjrzKogBDceqewpDUOkIRQTrlfbOtf1f7m0bndMu3ua/18rXVcocGoz+HZUP
         f57KupR95QNGpUhAXndRBwNoFdqGp0pwbNVmHl8qeU6F8bBMNYUhVaJEKgD+HnLiyi7D
         k1YOh4ieoXVXKpOV9BZWlM+29eUTJbXjwtDO7xBKWNd7jRzAPO4RsGPxCtKK2zv0adid
         VUEkspCVwu6tOmqY9KFQQFWInbI4vyhJRstYqFQDUt5oeGGxXHtIcYdvyFSifmutuo4A
         VikNdfRoppWq63jpaZssc48ba024u2+Fhm7yIKITk5R5fyHdYqMBT9DiUI4cHzhO4ABt
         +Fkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674402; x=1797279202;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=HaPqzRjkapD8oNOJ2+V46tzuRote36wcz1N9gJWMJxYiFBH9toB/DOK9jF0lqZ2HpS
         pCcc0IngDS4q4DLX0Za2gjPruRBH/Vw4Uolu7ozF/aR6/XM1N+6ldXaJ/pyAKkWhmSQq
         jRqxRs60JzWpV640u5y9AbGGf9Tr+wWFifJcfqOJqg2XCy5Lco+kLDI5NflcF3bjaOgr
         8q/O8eHfRFDV/VSnTSMkoC2GQzplsu/ZITyl0aqHyZxvDYtM3PNqQP9AYSXU3AV3USQu
         MpaGa042QQtfQ47ykSKvHpaGxOJGVAASon2Ww3MPrYm8PxHQQ9xSurnA8zQbdCF8++Bd
         muaA==
X-Forwarded-Encrypted: i=1; AL+hErE2M+xvw/+UakKSOQ3bfIGpz9be3fZds82kSeXTSp9+8ACaHKD06ncsfr31k+vtGvR/oGzaH0ehLnfjBP46bpKG@lists.infradead.org
X-Gm-Message-State: AB4q+uEr3LzWiE59De6+8WDVw6V2Xj/AuypEBc5bzp5WL1rvF5pGI0dJ
	kzDaKZ54A/Xd8eI36l9ED1t1ytVenHPxa3f1GhfY8pAhF4PYnx9VLRR7nMV3iVi80/s=
X-Gm-Gg: AZFdTZdd1TATAEf4eH5S0ctB8Oa40ubfYzu1q5QTm0uBQlO2ztGllZY1sVi6Gj9AMct
	z4SYEuW/l46TgK4GxCWouKDQ8Yv3QfTzBuOqbT2AaBt0u3vafL4wdq/7QaVrBNpIBO7/HDMjft1
	AlMabpKuLohS5QJKmjSA/eREpw5N9YJyb5xkLVnLgg8uqCI8LYt5hX8ClU5rR4d2jRwiGZRBvIe
	6Ex4dYGaVO7X7QUQncFI6qYn77jv11wtOb+rKEAQF/W9IgmicXHpbJC16QBXPL8gPjS8Vf34bJC
	z9gdg7LtHXKVYzc6QVM+Ih17FgVHPb83aHg5Gziz36Rs4Ipf7EpG79BLuHXOOYVt3BxeaCdopPl
	kp97D7TNVXSKd1huylCnMySYQfmaPNNdT+eyYLfII9JrGHm4dwww7WqZ4jvr+h/is8MIHX/zdq/
	LdR5MbFU0VysH3Bu/pNxE1JmtWFwTxR7t0iNlOMAZ0ijygp4YCABPrH6dKZhaUrQm1jyRLbkA46
	F8Y/GQbMch9pqg96VAjnYxY0ZCGGV1VPjmf+sJsD1jE2XCbYoq6fbLx5n5Ttxlw50iM21tLiviI
	+LAX5tyF/71N7sS6R/xfyFMAcw==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr101115355ad.62.1796674401153;
        Mon, 07 Dec 2026 12:13:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b791c609sm55525465ad.34.2026.12.07.12.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] soc: drivers: OMAP updates for v7.5
Date: Mon, 07 Dec 2026 12:13:20 -0800
Message-ID: <7hzeugn927.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_201324_672283_834A7AF2 
X-CRM114-Status: UNSURE (   5.66  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/drivers-signed

for you to fetch changes up to 7cceecc97fb4a16eb0a39483ef33aa09f21ab788:

  bus: ti-sysc: unregister notifier on driver register failure (2026-12-02 16:31:23 -0800)

----------------------------------------------------------------
soc: drivers: OMAP updates for v7.5
- bus: ti-sysc: AM3/OMAP3 fixes
- bus: ti-sysc: lifetime fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      bus: ti-sysc: fix I2C quirk for OMAP3 variants

Can Peng (1):
      bus: ti-sysc: unregister notifier on driver register failure

Markus Schneider-Pargmann (TI) (1):
      bus: ti-sysc: Don't reserve the system timers on AM33xx

Zhu Jun (1):
      bus: ti-sysc: Put the OCP node after checking compatibility

 drivers/bus/ti-sysc.c | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)

