Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76AB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 08:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gveG4h1P;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TzqyYDMS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=; b=gveG4h1P4yLfW5LqWXUEn3Mzgr
	/zW+jzO/apdbtiGGJg+DIIrh+vlNs3o5KQyKdGB37216WierBq7gigFEe8GofDWW3ywm6mWcV+IXG
	qdIZ0fJFbzrr5pfaJ5t+ho3H/JGlgN7yHe0Y8oQYlb47C5uPutZu57j7RCOZcwSdq5L+9xKM4vWSY
	cirPA1AF428yjOD/JeFawgpnzPuU/t6CaGCCrzxcB5qryUESXo7GROg/CzpKUreSYCJ2FYMhhZmmP
	yqzuUXm3FL+V9lbId5nDDk+rrIzMeM0PSf5F/OejBDam3PzdB7TlYN4mBYqETSkUIiGd9TsRSwzSh
	9oqL+6eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCWw-00000005sLE-2HXX;
	Sun, 20 Dec 2026 08:44:34 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCWt-00000005sKL-1FWy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 08:44:32 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso1929562f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 00:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756269; x=1798361069; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=TzqyYDMSiNPcazz5lQFhDzQ2K9mPiAmPWv9NbsysvshwxSxbaLIi+F8xOqm5Z/H2jS
         JzydlhWiZGoLb2FnoQFOX/0N18Ynw/uXaPeIgqZ5ffj1ITnnBtCQ/ttul6bAhTKNOwGe
         FDWt26meYrbRyGa0KZnRjL43pIXPjhaPQoY7O0CUhTOoGkm5+pTyFOxpxSXiqj3s0lsK
         tfD2VaOCaYgZ5Ko6Mo0CkWP9tl9UOKspyi7KplUOebmSTiGLEQyMfZKeKJxR8omW6rHf
         rPLU5ZGUPYVV0cMs6gHaEbBh+DTFRQwpmiYihDqfj72IFz4MxMgbmIk8Yf0yToHH1ypm
         kIlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756269; x=1798361069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ8zicxcHUP/y5mj47DQVJmDBMGT2ja4fqzcEt0uTFE=;
        b=SLyxZMcQwSVlVJfll3dAKmi3cUFU407z7Vt3aYYjOFLungybHXdGFbq3gs725HPbAs
         yHqoKOJp9hvWTCH2hsgVl4HYIopQ6klqf6oG3vKT/TYbtFm2WAx4nbtQyeQJDMIF0IoY
         GAZSioPD4wK1epMEsagyy3Zud8xwgD1+cg3CjDfiwWdGW9VQ3SQ2vHP8Egh4K1twmhBh
         6Af8YZZd2tQlnM6ChHmZ4w+ZMwPkCSWaZr6ugFwldkoecoSLbvS2wbTkmxMTOaPtqtwJ
         ch+1akKVs9xgk2aNogx8llJfnywndnSBAY2Sq5YFW9658ygvK4TGZiLwz5dd34wF5/ct
         IKjA==
X-Forwarded-Encrypted: i=1; AL+hErEMcRrAH4eygxSIKvlrUWa73cgrZTyzZcMrj6zhKijv7H8XzdpwJkvdL1sHBcixhSAnFNjuThnXZBoUO8xNhOiO@lists.infradead.org
X-Gm-Message-State: AB4q+uETvsbBvQwdFRBBdahnfqQMp5ZmUYR4akJESP8KyQbnVw7Js3p1
	jtab7IxHW5h+XYwkqSPv4yDhwZJ8f03rSjE8rLFMTfgp7QK/kWKTdVbP
X-Gm-Gg: AZFdTZcUHihtOtUEt1TLjy3hPDQgK66fRgNZM5Yrg7WhVIKhAD5Cvf7Th2jfXzaLg4+
	d30lOR3M5T9+s/2RjKY4joWXjEm/QEFAc8t2lp0qKgoyGb4DUKawNU5hEN+0CpPZOG961vvGrd0
	j0/romz+mvbyQff/t+J8SzGcRGMUbgewhTvbZ8uxWKEGDPlmOfmcd2eZ61E/aSNfN8SCUPHiovd
	Issy0Dbg1i8sCKKSmLuwtW0G/AefZuuoMmXnyD5ZSo7YxhR0WiFT5vb7QGJXT5YauqIgxIa5kf4
	zKbVvZq9m+Bi8wkPrtQKTKoMf0zNEJW4qWuq9p8RHWCzW35N42WD5KZu3tmuTp70JgMpBgDpA0f
	keqR9yZY55n7UznPC5eSAuMI5uvbjddE9beELcaCGZ9hHowYSPmOjOg+TZwv/NM38p3mzV2BInu
	4bVtzA2GFbBLDkrU+jjq/uuDciZGFzRn5n9RHQ9q9thz8x/thX80hoWXeSuzFdPJYEf1jahrny0
	YL++xDwB48FnyN5F3hisamPJ8eTXaBKyosoK33y7/PUfJFGBYt5Y7znJRLR4ffYDEoeBEjWnzNv
	qwjc9sI0mz78HHk0Rr8CJjELJ/CBNsBmWLpKSVAFGRKqfF4DDVlN0fANmKQCFTz7TqDZNnKF
X-Received: by 2002:a05:6000:4a0a:b0:4ed:ae18:d4c3 with SMTP id ffacd0b85a97d-4eee4625afemr6436921f8f.43.1797756268674;
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v2 0/2] can: sun4i_can: add system suspend and resume
Date: Sun, 20 Dec 2026 09:44:24 +0100
Message-ID: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_004431_427452_31FBD8C6 
X-CRM114-Status: UNSURE (   8.42  )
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

The sun4i_can driver has no PM callbacks. This series adds system
suspend and resume.

Patch 1 exports can_flush_echo_skb(). The driver uses it to drop the
frame still waiting in its TX buffer, and to count it.

Patch 2 adds the callbacks.

Changes v1 -> v2:
- new patch 1: export can_flush_echo_skb() [Marc Kleine-Budde]
- patch 2: fix the races found by the Sashiko review
- patch 2: keep the bus-off state across a suspend

Angelo Compagnucci (2):
  can: dev: export can_flush_echo_skb()
  can: sun4i_can: add system suspend and resume

 drivers/net/can/dev/skb.c   |  1 +
 drivers/net/can/sun4i_can.c | 73 +++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

-- 
2.53.0


