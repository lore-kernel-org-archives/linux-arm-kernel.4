Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D47606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 03:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+DPUpXD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvAzYQqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=; b=0+DPUpXDiffaLw
	/4HDQs497d6W1zXcVjKo3KQhBJqOoZT0hkVjjciPvLQV3CIiuH08gslYEwJDJ8xbxg8oDFOJO3OFc
	JY0NgZs5V+49I91OlcuRIjgWNWTdbZZzqL7XC8koNj5n3JkvS4oogqdDBvWWJm4A3xUjQxaujiAgp
	MAaVn00mLiXmd2aCEUXDV/SY+W5lI88L1osXiRUt+lFM70lCMlLFGmDq2kUTWgx8fKltf8CFeVxmu
	Ct2l7b1slm6NeaBwurO7DgqeocWwHFWzjcCfYfkEQZ+ny7lfp5S2j9td6WA6z4dQ9//dYxw59IFzi
	wv3ZDmTV3CAO5WkHTEKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPhN-00000004Yiv-3zA7;
	Mon, 07 Dec 2026 03:47:35 +0000
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaPhL-00000004YiS-0tte
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 03:47:32 +0000
Received: by mail-pl1-x636.google.com with SMTP id d9443c01a7336-2f07a960666so28428225ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796615250; x=1797220050; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=EvAzYQqilTo7+BdLst3VoCRixeczff91MHR1b/DtR49wrCrZi5ns4zr9QQVKFuV6xl
         rDVfltOZi3LkVwdaruslb7A/Q+mYP5D2sRsjTzATZ5o9GYKafGIXWMXDh9UEH+qBvYJG
         Bwb/kLAr/nTbQ62QjeBS4WweXHU0bJFoeqblL+dxqsJnIhwQwg430vxKH0I5Gsa4fa43
         SnSXhZ2ckaZwCM+ApiNcn7qsAAlatS5HvfdJUdDfS7ramYep5GA00NDuQhWfYt6RoDLM
         K1jDC31L/HE6LeZ0eJqm9MJVn8Z8eG2Uqfg1pl/34aVngwjrL9sjF/RdFBiLGSH+/Ka0
         y5JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796615250; x=1797220050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/piGsG4YsjQ5WzEVjO/xNYtKwpXb+ddjDa7vbR6yxsU=;
        b=rCTcy6BM4FkYWFdFV8N1jDndVHqPj+vSWzclJzE1EiOadQMsEA90yehUNvA91jMnOf
         XEE05ruDxs1L7YHlBN/iUD6wm/tSGY//UtV00MFkj9/7ScN0qAIfD0c0Dj7dBTqpqPSD
         IncmuGinVNb+kyz5OsQvNCqRFY6mPMLoc96oosEG6WQkpA6n1N5/77ypkplcIso0Uq9O
         N1E2Km2XiMbExrgMAQbdqNLPL9UCn7PWOt4iyW/A+fc09jCJAiwm9S+jC8/JE3J0d/xf
         3DCRa+gGJNhllTYypJkQBnuKdjJCTz1o/2dK9UbL51zhcYgTYyUVkAlHmmnAR/Yrak9X
         Wv4A==
X-Forwarded-Encrypted: i=1; AL+hErEOJ3EXDZeMTK7e7kRpSuXQJquIbAQBx/0olbaSLph8FI8BiPspXBmPkMASKFFRodJOU94nWwp7F4anmau8NV6W@lists.infradead.org
X-Gm-Message-State: AB4q+uHdlE8Jt1MSK6StDV59EmoNGJ0/7HAX9LT+Mcj6ZtnO98sBbnB3
	evfQw1/DVQypCVGaCE/Jxk7fiv08AB4l3jPyQFfrM9kDxe8MEdCGtWv0
X-Gm-Gg: AZFdTZfhvpTz5vPrU3iO3rTeuszJ2S/+9SmTTovBF72VSNKGuno5bINX3PZzvoFDKAV
	8b37uDs+RQBz1R/kOuWSjM6l5/vSeAhw1LMYuXjcUUV9+JppxhIz4pm9ms1jKEkYDfSfScCKAnc
	V1/V/8mf6ueG7BaZ9zmvCqe33ExkAG/Zfp75aA7sQ6OweD6IsSinmXKrlOKwdk5We0fvLViAgGI
	f2f4+QWoZ12DuACA5HG8DOs1/CKdTEsEmoae+4k1ocebKTkjVeCQIjwEkCbuL0/Z6ylR/RYVAlF
	06mSdzyAe0QAnVKd9qYV8WhPS2Gua+9pWdjfrh8ZKt+4L8/qPizjuGY20biE5fcZ5Fl6q3KQ+2l
	npQGwgjVo/Bbds1/GSCX3p0AOdTAA2rK2kgkO6/im89RWEebfcCwIxHuaXbKRU6vMKNGdJIqR+A
	C/QdtszWGe4I2/JskjBC30MS6e0tn/o34XwoU5lC1jN2EmyXEy9tW1zdYOoG95xikmrdDcRGekw
	8LFkdEbJR/Ah4TMI0OVBnAMIJJ+SDlNBlBXEfFWh3URnNQ428P85PKppdD5W5oyaHhtVJNdqDqn
	c48+7nlv+U044QzDgKCmVuQ=
X-Received: by 2002:a17:903:2f87:b0:2ef:d82a:e148 with SMTP id d9443c01a7336-2f1ba1aa4e5mr92177865ad.41.1796615250055;
        Sun, 06 Dec 2026 19:47:30 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm41950515ad.30.2026.12.06.19.47.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 19:47:29 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: soc@kernel.org,
	Olof Johansson <olof@lixom.net>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1 support
Date: Mon,  7 Dec 2026 11:47:24 +0800
Message-ID: <20261207034724.50646-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207023019.29732-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com> <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com> <20261204155938.29156-1-idleassetsd@gmail.com> <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com> <20261207023019.29732-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_194731_255301_846B4FD9 
X-CRM114-Status: UNSURE (   6.69  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Arnd,

Following up after Ms. Zhang spoke with her management in Phytium's
Embedded Software Department today:

They confirmed that Phytium's embedded team focuses strictly on LTS
kernel releases for industrial stability, and will not be participating
in or officially endorsing mainline upstreaming for PE2204.

To keep expectations clear: this series is an independent community
effort maintained by me personally, based solely on publicly available
information, board testing, and Phytium's publicly released GPLv2
sources (with original copyright notices preserved). I will continue
driving and maintaining mainline PE2204 support independently.

Best regards,
Harry Bit

