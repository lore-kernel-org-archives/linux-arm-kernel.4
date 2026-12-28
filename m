Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5EA606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bqxmgsr0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYeB+oLL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=; b=Bqxmgsr0LFI3Gz
	KQd0A+pJ5XpdXIwYhmkSv337aiEF/4YLjvX0gBQXsOsScRaw/xBlyA+8tCVht18CLYJxMWEzJOcNA
	QGfscIKUBcyoM6/wxqcb8lhy6xi5H9b0ggZ4w6NWh1IB9FTzCkrM2/3/UIVc1sZVqEhsRhtIdMHWJ
	SkRg/MHeaLR/3bAHbbzSfSzDjUo586JJJrw3cjr0qBT6GDLqI/SsL97Jq1DVvow9tE4R+ZFtXi4VL
	dG58re2DeoMmoUlVnISesONc2ZWGcd6SvFRf+2Nz6NExBZ6TmyRIWFfgsZMOuJuTjxpnM56EC7XIt
	nhPZj31Odg2ilKSscQSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6R-00000002tNl-04OG;
	Mon, 28 Dec 2026 21:17:59 +0000
Received: from mail-wm2-x02.google.com ([2a00:1450:4864:31::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiI6N-00000002tNO-15RU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 21:17:56 +0000
Received: by mail-wm2-x02.google.com with SMTP id 5b1f17b1804b1-4bdc6afb2fbso1288965e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 13:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492673; x=1799097473; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=NYeB+oLLaq03nSk5rH6o5lUML1mwEAuBT9mhXJkYpv16fecZmvo8aROZbphD8Xirw7
         6f36ZldwNcAz/iakmqzLmi2SLMTN8k7Ygr8f/jvzfx1CUH77al9wB2n0CJw+I57wws2+
         BEtC5rQSz9JIPO6L5HAfI+rkNaaXYzN27/HC3V7L4sS9IlQomFW4/RqftOJbKcFUwmA9
         2MHq3G3j5bQqfOiRp8nPp+93dPk3ON2naMZR/5tUB2VLCSLZ/5X6VBHodIU5mq0Mk95m
         ubYRSO24P3CUZBHdNud+iUuLuXDfl29Sjm66EFWJcyaDSBSKhqqf7DTDIWMbASdKRh3B
         gNxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492673; x=1799097473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSobQiiQe09ZULOrQgGsvTpHDd4jLn41bFIfacapUX0=;
        b=AU7XuoMjOmPvm+FjtLJjFij04cQlIXX47FHb0eWorVLc+sjv7iEF13HLwNq4C68JAV
         JON407E4HKJoVDLzdJxnE6MjnNWG1KAqBvPZljXpbapg+3bMujd8xJOxLsC4+6k0XFcN
         TQHLc/nTMc8TG2Jls64F3ejNmiQP8cG6yrs0+i1nJAYa0782XTagEwJ2Lc3u423oZ4Y1
         RSM9RvVX5PEx8OWCYNwMYV38uoEgYN6p4/m/sPS8CASsfD9YONtPINIDLLWEtLrpUd7P
         z6ZVSH1JRvuc/qsP0zbFXZ3/otuEXplKBO9ORoI5uplw8aigzpDoHweCOv1ZjUzNivN8
         Bwwg==
X-Forwarded-Encrypted: i=1; AL+hErGuTUsPJHWHByRW4sjwd6GTGzCK3A5u+jML7wCODzo5V+568DcZmznD8/MrscPlznFf3c+lIWrz5UeaWjpIU7l2@lists.infradead.org
X-Gm-Message-State: AB4q+uHbLO3hAEzLYpQrbFZACcHo/Ual7VYgqxtW+KVb9guZxvv4XmnU
	JDiVu+pTdm+NRK3Usyvp+srjLnLuM5X38vf9J6tXJ9wIft8TeGMJc1cQ
X-Gm-Gg: AZFdTZfdgZKXaXa6B6v10Rj4RnwJU32cBtcVUQrxg1X63vUspdBv3j2aYqTheO/ojOO
	bVc0vIqgamW09N5BMndw69nvENkhXIf0cG+12Zh0Qod609/GdoxOrshNSL0PkmkLB+zwry3BzwR
	4pS+OCaSxGpIJxUennnIm114E5kV2S2fnSeectT3JWT4DiZ8Uxlwp9vJedmuFV5uqCMBieshNpH
	O1ahv+C6rlJxRh1AlJhPtbpHw6kx4iyjwIdo/TEnjr996To9YgL3yMfZy5WpCIeowZ7ibo7RVU2
	TWu5ljooa1vfMInFxu+kxkGt1os5hq7ZGwTa1aj70TnvvT3UslGn4bHtIZPMn8t03+1IRsB76Tw
	Tzyr8LPOVHj/d2ueiAE/m9T584EEqNkSb6uRvA7azremwfsR8fufmT+N0pcKXz57kcfO/yiDJyQ
	mEuXIer+7UUdqMTx9Rl5chFAUmP2zpYIo2gjLWmRgQ+8CD59JCCrD7eGlAHL3cw/3vH5GGXkJJT
	cLp2CSI+LZR3bscwzJE1ueaasDIDkbA41HnV1sb7OYm0KVqg4RruGt6jqyPRJEtrG1x3zA4yUA2
	Z4VM+WDzC2T9NSSUzinMXt47kWoQDUZp7HzEqAwoTjNiUU43QkjnhvO75fNk9HAmNNyBI6H0IpK
	1Uw1u5qSdBZpDwa/EO02oyrdU1GuE//Fe
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id 5b1f17b1804b1-4bdcf88fadamr343682755e9.4.1798492673050;
        Mon, 28 Dec 2026 13:17:53 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc8598d1fsm354198345e9.4.2026.12.28.13.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:17:52 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: jbrunet@baylibre.com,
	alastair@d-silva.org,
	andrew@lunn.ch
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	andre.przywara@arm.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 5/5] net: stmmac: sun55i: Add support for Allwinner A733 GMAC210
Date: Mon, 28 Dec 2026 23:17:50 +0200
Message-ID: <20261228211750.467466-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126064345.2569445-1-alastair@d-silva.org>
References: <20261126064345.2569445-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_131755_334235_68CA09E8 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I tried v3 on an Orange Pi 4 Pro too, and I get a different result for the
clock. Here SYSCON_ETCS_INT_GMII is fine at 1 Gbps.

Unmodified v3 with the A733 properties (tx-internal-delay-ps = 2160,
rx-internal-delay-ps = 1800, the vendor's 12 and 10 steps):

  TCP to the board     946 Mbit/s
  TCP from the board   938 Mbit/s
  ping -f -s 1400      20000 sent, 0 lost

It's the same with the YT8531's CLKOUT turned off, so nothing comes in on that
pin, and also after five down/ups and one s2idle.

Alastair, I also tried your setup, with ERXIE set, no MAC delays, no RX delay in
the PHY and 1950 ps TX delay in the PHY, but on the internal clock. That gives
945 / 940 Mbit/s and 0 lost of 20000 as well. So I don't think
allwinner,rgmii-clk-ext is needed for this board. What did the stall look like
for you, and what delays did you have then?

The stall I do know from this board is the other way round. The PHY driver turns
CLKOUT off unless motorcomm,clk-out-frequency-hz is set, and with EXT_GMII the
DMA reset then times out.

ERXIE works well here. Without it, and with 1.9 ns from the PHY and nothing from
the MAC, I lose every packet, like Jerome on the Cubie.

It also makes a nice ruler for the delay steps. I stepped the RX delay through
all 32 values with ERXIE off and on. The 4 ns move the working window by about
20 steps, so one step is roughly 200 ps. That fits the 180 ps in this series and
not 100 ps.

For v3:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander

