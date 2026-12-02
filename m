Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71724606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3oJcCtUx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLORSQ6D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=; b=3oJcCtUxKA+BBEt8igB2A/lYS8
	yqNXv7SKidWxbXPOw0MWub/SRBn2h7+iOUEU0GwcF7W/nyCrb+FbbcIGTW0hANlUy8F/eT1l/R5uq
	Yv+CYTTV0uGdjSvD4sdjCbBQH9hwHByqBx4bBKxReBaCcXvd7gBSr7N1dd4nNZKU1X4Ie7R8th7UX
	/RWFPIN4m/jv+JI4Hy5EvcbkGGMdvS2ua9SwuZivgZF9Pqxhh7/L566spTkET91isjW7Tkmu4Qjq4
	JE3xqhvtHAQ4kP+sDAYCOpVupcez2YV5ThD4let+YU9A03nmrbtQTa0YAhT6ylknJ27bdrMF8t9Oq
	mBxwur0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnml-0000000CJZF-1jHl;
	Wed, 02 Dec 2026 17:06:27 +0000
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnmi-0000000CJXh-3n4E
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:06:26 +0000
Received: by mail-ed1-x533.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so20612657a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 09:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231175; x=1796835975; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=;
        b=CLORSQ6DPJsd+0UhW5BT6nVuq4Lfn9ANHwvwSFW9fBmbIBUpYCWMBZ2zcdL+GzfF76
         aXAYcvamcbj6DpLlaM9HO1omRr2LCTp4DGn8MM0hDY7mPsA2H0rH/Xc++ZW6cRUsrAmb
         32Dh3MRuF9ZOg5/V/jcwXTizx0VrXinYUQ5pSQ7wxsekX883Ra6swR+AR8Ix5w630U9K
         YCb/t50DOQCPdyra6OI5EOdzlnzGcbxRf2Ty6bBHzegxeARR9yV5rE8hEUNDVJi7N6Y2
         7xQYgm70lxGBSVV2e5iOgj+hzprjuDAwwZYexzfUk1sg7ZNNLPVzvdnZmsKY2h2THPcP
         EFWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231175; x=1796835975;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWffGETui37sRCD5qrvApu/kxGuh3WyPt+b8szKDLiw=;
        b=TiMTJK7jvY33M9s68LWyTWgOxca9HE1VKP6J1pBESYszVjmmEedoqyeAuffm3IGTln
         TdhqCkRP0Up9bXSGEu6pMFt6dyg4WH30/1CA53QyVOVSzrfm9Z/wJNsdqTq5gkwlddyY
         oAN9ymaCgylEwrXM2Z7TDAjwUbTnOYwo7qhe6Rbg9i/Y8XXyocSyPzr+iCQab3/kvrOE
         FrREBA+z19Gk56KZFvc5y1k8Z1BCZ1WxOrDISjh9NiGNZPj72sLXIxauipWlCOaD8uXN
         RH8CnurFnkgBlyzAAH2Z15oaQfnAjaD3D65GfOeRigABWxtcuti7fPAVBx/PucZEiZLB
         I/3w==
X-Forwarded-Encrypted: i=1; AL+hErGWulFv0lTrOj7K1CxJ3G3FgsFm3BQxEV2KoWIl28Mq1zmiM7LB0nOmh73qe1xMzWMjJIA7fUoSX0I/Ey0ofH4u@lists.infradead.org
X-Gm-Message-State: APuU4Z+5WUV2KIQkyAeYjBsdNqwgyuNR8SI7fp0nu1BUcz4DwjXOB4UI
	z9sUsKsoo5P4bPLD7sEtAiQZIoq4rq9B/bdUgjiAP7bPIL7t3X5fFdNX
X-Gm-Gg: AZFdTZfRraNRcIrEVrcVvYIX3wWZv95w8esgsYGJpNA74e2TpZLtie5tPSlosV0BR9k
	ZE8OwdLkR/dAdhsPMjFlef3jNDLzSVXbwZQAFhZi72qM+fIGfgW8H1MC3pBfXryY/3VBRwBHIdd
	zVo1KQXtQoFgdN5zJ3SQvKw7Ktm44IwoffGwLeO/AkXQtwWGb/GL6bnZkPslFE9AIYdBdytgPHP
	jzUgivCzKpwmo4dVauSfzcrLuwimxXV96pOHYdSGCoPadn8PH4rvrpUzcX/45/h8PpBCERI3UVD
	NN9NQp3iOx1tCKplll7mdv+4/5cFGJKrNoJ5xdiQAeWjZ5Yvknni8JIrRInG7K+C+eeuG4tz6XD
	LQD9qe5kjjS88weAkSkejrGqeexpFAperYhBxbjstrbaIeEZTRbCHkALptShmSdUhvr1JqPzAE1
	H4yguT99P3PQTqbOYkz1A3YLAk/VCaOCmSjjY0dXggwzC17kUYv+NfwK5+7MIDkgi3JiyFoux03
	cw0sGMP6RxvmJsTiqLk0ynvzC0dR90KPgT2jQWbDeMMqB2pb4C9meVUuHN4K+wm6XtS1H4VgGAg
	+bnX4FtSpe+3NhaDKO/YqISPjgOwnai7LOePS3m3UtHkQXXz7ssn5wm7Q8COSoPMbyYMeFejnCB
	Ozp0NDB3A5e1Cx8eTER9NcLw=
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6ba37e87eefmr22449471a12.37.1796231174888;
        Wed, 02 Dec 2026 09:06:14 -0800 (PST)
Received: from WET-9YN9DY3.hms.se ([195.243.140.190])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm16442169a12.21.2026.12.02.09.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:06:14 -0800 (PST)
From: Savvas Etairidis <setairidis@gmail.com>
To: netdev@vger.kernel.org
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	saet@hms.se,
	Andre Pribil <andpr@hms.se>,
	Bela Scholtes <besc@hms.se>,
	Michail Georgios Etairidis <miet@hms.se>
Subject: [PATCH net] net: stmmac: hold the MDIO bus lock during the MAC soft reset
Date: Wed,  2 Dec 2026 18:04:39 +0100
Message-ID: <20261202170439.2911343-1-setairidis@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_090624_959234_A3EE01F8 
X-CRM114-Status: GOOD (  13.11  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Savvas Etairidis <saet@hms.se>

The MAC soft reset in stmmac_init_dma_engine() stops the MDIO master.
If an MDIO transaction is in flight at that moment, it is cut off in
the middle of a frame. On a Realtek switch managed over MDIO (SMI),
this was seen to store a value in the wrong register (0x00bb written to
0x08a2) or leave the switch not answering.

Take the MDIO bus lock around the reset with stmmac_mdio_lock(), as
dwmac-dwc-qos-eth already does for its pad calibration, so that no
transaction can be running while the reset happens. Every MDIO
transaction holds this lock for the whole frame.

On two boards, forced MAC resets triggered the corruption within 250
resets without the lock. With the lock, 36000 forced resets caused
none.

stmmac_init_dma_engine() is only called from __stmmac_open() and
stmmac_resume(), neither of which holds the bus lock.

This patch was developed with the help of an AI coding assistant
(Claude Code). It wrote the change and the changelog. I reviewed
both and tested the fix on 6.6.162 hardware (36000 forced MAC resets
with the lock, none failing).

Fixes: 47dd7a540b8a ("net: add support for STMicroelectronics Ethernet controllers.")
Signed-off-by: Savvas Etairidis <saet@hms.se>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4638f6..1011e08f20c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3331,7 +3331,10 @@ static int stmmac_init_dma_engine(struct stmmac_priv *priv)
 	if (ret)
 		return ret;
 
+	/* The soft reset stops the MDIO master, so keep the bus idle. */
+	stmmac_mdio_lock(priv);
 	ret = stmmac_reset(priv);
+	stmmac_mdio_unlock(priv);
 	if (ret) {
 		netdev_err(priv->dev, "Failed to reset the dma\n");
 		return ret;
-- 
2.56.1


