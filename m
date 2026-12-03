Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D92606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PS6GYXCe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmskgHX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=; b=PS6GYXCezf0tAgB6FfK+uzxakz
	lRjBF15Uttt//X6DBy7JEC0Re6CeLpeusPu+mC27+9lLbbWn1npYpUT45rqJEtIACVQZrCYDICLBD
	QKEt3f2cB8yJFLLPr8QuyCq7dtEoP/PhGfrCFJ6/6P3xDb1WGgbxL2xenC4jcM9/thg00wJwMYELo
	YobN8Mkh0J7lQY+qlJJH36wD9t566vslv1/BmVTanyELemKnh1svJFXpP6hbIp3ZlR5K9Q4HuXotA
	KHt/gBSBzF/ZAw4mEkryke+RBG4IDuVXggt6HVNZueV+gYjyxvh/NPmbbRvHjS9lNPGSrt21Xwir0
	GHTzW0mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0P5-0000000DfZ8-3S8v;
	Thu, 03 Dec 2026 06:34:51 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0P2-0000000DfXq-1gw8
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:34:50 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6720688b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 22:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279687; x=1796884487; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=GmskgHX1xE+Z7qwCRDftzL1WlbET7y+hTxXHnThuOj/JrPv9E8uYk66QUEt6is2QRo
         nl1dR5FtwXmBadr4swsxKDT3PICI33UAleG51lsYVkcScqP/3z3VcRh97U08Wlecy0Dc
         1OWtY1mk1ofLfJKNralSPnp6kfpP/6rZgEGE/D4n899AjAv801N/41N8jD3Ho4tGiJ4a
         rzefrtLPs43am0uGXyJobNRuevudXDXwN45sLOtN/kxsrhwnKgQviWFKiyFPuPkbKonU
         tsFHzvJUk5HYKR18OvBYu/ju501Ao3oAg3hKSRYBfRdiEOzuxa/P4UILiPZuSMW15Dwj
         8/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279687; x=1796884487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsgeXp33niyUmVI7oeRZGP698yyUj8WtFTRds5Uh0RQ=;
        b=UWTFACMWuuHjuebdRAK4TetPAaoFkHDXu4b6utQiuA2+eq4/mnnfOTzHF49qWfi7Hx
         R8c7ztmLR1UREJEhaEtLHRkfwb7/L8RQ2kxu8dXS59qAv6FqzFo4GosHwjFQPwsKHfqq
         qpvlL/2vKfkNNkz9AJbSxROAhqvbF+isd8QtupFWlLXNPabbM7wdaBVMH0pwwrqBTVT4
         lHnlN32ymPEj4x3mpldNtujAFWFwhvFOc/7R0PSZsTikgTlSuDBM3K7kmIAf4V7Lren0
         Q1Wxp/FmL2qJ+rfFo5c13j1evUIBYLV1PTm00UcDq7HQHAjr4SMkbwPlfYU2AbYuQSCB
         4XBg==
X-Forwarded-Encrypted: i=1; AL+hErE3SKyMVzvSuQu1KhSkA1Qcv85DL9uZuAGG6y7mna/Amn8HdpJLxweHvuu8RxweQfnMWyzqSsv+qva3MghCV5MZ@lists.infradead.org
X-Gm-Message-State: APuU4Z8Rolr0gmiYISo7ZinC6lb26lcx++gfY/fpJUQeTWP09txzsNmA
	oWkS8rq1jv9+vk+6nmYKHcT7F8YsnABM/8/r+iJ48pI4NNubgt/6byLy
X-Gm-Gg: AZFdTZcDct0HSMlgyQvg4JmhpzpSK9uT8EmAjk1K0dCoVEBt95voPnTYEvtB5ykhAeN
	EXnqTCIgqMPtTHb5boCxV8221g8w4PP+x/ftzgcHpDssTA6KWybNu6ynqYTzKx6TKdRo1qyQvMN
	aqNncqgLv03RQWi/Blc3wjUHQcCzENku0wgHNqcEVfgtRLlQj62R+8HZS7kMBN2b53wJ3EkqPiU
	O0snvFXGWE9UAQDk45sPiqsNjrh/jHXPm+ppXjEP1i91tUVdmt8vUh2y41Kb9jW5xdbk5175KHV
	9Xul+mlFkAeKmi1oHwsQHwn1KMt8yBSg94Eool0XvgJkHl/3AuZUHmKzv8uRuKAj2aaIbZVnzge
	C3LnZ4XQsU3FNGStgacmk6Ni/mOUY9cH8zH8j6MbKixApdtEcyZPRr9OpqJzdwDwDyjTvhNYPEH
	FIZBqiXR0dKN0qDSXzeg0wJI8yH2FvfeHkAp5+SZd2A7/boqdEVwG/ahOyAgzjIsTwYzGmg18oC
	/KcgQQiLSwBfzsHbOAyubpdjntJKtNiErdvYiFM5jR0VkHKznF0mX2/ltCEmSXUKQPbS7/67J6F
	uql+/erJ8KXFAFlO0+0v0hLV1C1SJwUNEXi9nKyYqrtq95KovNo4jx4P++QDkR5VhksT4JQ7RQl
	tXBMSkhYDHzpeUmPPr5qTDIkT6lCqd5BiJ3GbS3R8nYnk9w==
X-Received: by 2002:a05:6a20:c791:b0:3fa:162b:d209 with SMTP id adf61e73a8af0-4014ae820a3mr47831830637.15.1796279686729;
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm22767820b3a.54.2026.12.02.22.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:34:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	linux-sound@vger.kernel.org,
	Kees Cook <kees+treewide@kernel.org>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: bcm2835-i2s: Fix clock handling
Date: Thu,  3 Dec 2026 13:34:32 +0700
Message-ID: <20261203063435.13517-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_223448_445917_4B9DE9ED 
X-CRM114-Status: UNSURE (   7.55  )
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series removes redundant clock operations from the trigger path 
and fixes error handling when enabling the clock.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: bcm2835-i2s: Remove redundant clock start/stop in trigger path
  ASoC: bcm2835-i2s: Check clock enable return value

 sound/soc/bcm/bcm2835-i2s.c | 41 ++++++++++++++++++++-----------------
 1 file changed, 22 insertions(+), 19 deletions(-)

-- 
2.43.0


