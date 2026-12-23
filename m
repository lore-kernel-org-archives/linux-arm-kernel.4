Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73545606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=woDRIn6/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=pwR2tuQD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU6sSl5u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=; b=woDRIn6/SS1ouPPxAzjNHNa6S+
	dDi1e3ezlega6UhIgJixmUSjsaxFbCUA0Fl3H30NpjihPg9DHo0snCMFXFKCFDuVuiCBORzngffdt
	2ACSndBbZi8N2m9IubK0k6bdVYM4OIsn/ob0gF+e1CTVND1PH5abEvq/3rgjHiBrhXbcvrOVOtCfw
	e7Fw4p5i9xBuktATmaooJE78xxBkCumKfwoPPHVFTJnar316ygPU6wvdhQQsQitBXMQTidgBWrWVT
	ChKT19DAt90iZ020A/XkKLNelJeZ+w27hYKqDCR1tz6DmTIZIfYPrMyUOo8jg80BqHiWsKHuOH7Dm
	yaL9nImg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLov-0000000DNEB-0tzq;
	Wed, 23 Dec 2026 12:51:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLol-0000000DNAN-3tfB
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 12:51:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=; b=pwR2tuQDHtFD7I/itOGhzPqoY/
	Nbq5dDLmt9ptu5Vd7dTFIdFhXNRrjtp+qdp/V+9mRpuSXKDCuoUoxX4f2yNX5cgSs/Mvi6+WBVibV
	HZB5eFgf6UMl+H9BmA2CpOjdMUwWHNn/2iSxk1SQLDaJmuqgcW7SAmbNcmg5VdIg+wauNWi6Ceuwy
	F5pswXxkMS1L6e5GvrupVQbDHnKYmrxMsbM0fd14CUxfb+AHtEHzQqWpbIjLwkaBwj05Oq0n5vJl0
	1W3BeQq70ClY1hAVXYZ6yeytYIOu5s+64Y4yrHtTaF07NaLWg2JhhjElBh6Wg3+2QlFdiuqaPV34C
	URfugG1g==;
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLoe-0000000CEse-2HpI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 12:51:42 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1858503c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 04:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030276; x=1798635076; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=lU6sSl5uFAQzX2uYProMCMEjMCrOLEh0sN20aprsNgwEYxEKKMwMRbX4CfEdWoPsl3
         FJx0mN0DSljtGKEwTHolwxQM/076mGSSr7S+cZ5tp8Rb3Lqu/yYOf2reBgvmRQ2gkwsk
         iGAoZKlanE/7n8l7dDOQo3iP5o4jPRfg1tOWJbID/jOPubV04eo1mzJPzKX0UNQLUieN
         VgvLGQgqZmUzNJIBfb1z/FsTPzxGo/4vKAaMBpQ8WJjL491T9ZHtat29ApCUyKW25utM
         VDmqQpcCPlzVrGhNjCpOxK0MHFGVbiej3C7hlOPuauj6CRXtp28m8ir/g6XvmRtWbOKn
         BK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030276; x=1798635076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K4gIBklSZdHn75gB/cTJ3VrG5K0oW5jE9O7P7ztNxg=;
        b=tVGMvOw+KPy+gHBIVogw8UW4qXDLiGixvBof2PdPCPyBs5aNI4Eb73vgBfG2qNVl6o
         9aESWYu0f0Qf6IquUsj/ZboVeCTGqfRQYAtzhD49kasdEeIapx73WHsS5AvVGvhPglyj
         nNSXZNc/RDevIVC9FafUzEq3zrme9ZOts6J4t5CjZl9EPtQfvjp6Qrgcnf+zQ/Qk4xzy
         q2gFvchGYvCifb+HKdVFY1BpRmYzjqci3chqR+nDT0H7NC+1aRdiEnMyHe7UO5pqhY9s
         0bJ7J4FFf8wqrDAPsQ1yizTcHr9/tZo0g5r99pJIah0DX5lahFrEMaog6PWaA2rBFWZV
         ZJOA==
X-Forwarded-Encrypted: i=1; AL+hErGh+CE6KebktsehbvCYpB0DQ+UCxGhc+WHJQH527ckcxKadZnmpiSI36q81KCfVU/eh4Mt71pbuthsLDGZZrL1v@lists.infradead.org
X-Gm-Message-State: AB4q+uG6nUZICkzgS/qAocQxmQ1orremBVprDuCh5Je3gbGHbH/s+0Ma
	vz40QPWwq+GefPZyYw+Z4B20nOuMuQ8nwbPBWcb1BwNOkBhzmeqpSwfS
X-Gm-Gg: AZFdTZdLA6p3TK5CCrVlyBFMGY1oBK05fgK97HYKb/50oj2a+DZHRrxrLj2Nb/Eabxs
	5AgyfRteC5so/fRmv8AK6DvEYCX6IvMNZ6XDribOqlziSe9t/HvNHBI8RL2ivAvtbpIAiYa8ImO
	YEWP5HuPg0mlfwG/9IFUXT1khCjRg4l2SG5sO4XpTwEir6GED+9qho6VIaD8LU3COV+lWX1MU/n
	howFpEE2z+xBdc3/kFZeDuy+a0mU1ffEw9lQmtjHQ34gI3xKYYWnW4QWGFqnPEEh9YwsqsTJIus
	xspfwAnzA7pTAhMUj+oFc8TKsNNM7+w9rHhI5Dr0wUcXIRf5KQipxUYivtwGvQ/m8836yQ92qVz
	fZw9XBquhILtrPT0s5jC75ssrFg0O7ngnDvK+u3yNbW0Xx9zNe72J9zDnSyrfsD2m8On5Q+VQyR
	WUcFScPG8sZJ3hTy/cnqoaWDzsEd4zRfkjuhetL60sydOspbVkbE8Eg+OF0WJy8yAGGlPW+D8FQ
	DMc5eQqFI/vJEIqmDT73xkI3GKtohJVADfq53ceS7Y7HhNZ2xIxrU2Zuj21Xb3TZ1MIh0je/bX/
	d7v3eqckDF+U+6R+8YD8s4Y0LQrEqVpLFmRMiMfm269RFF8oY9/1uqAqKew6znFx9hpmtbv+mps
	3Gcyt+9JspaelUY/6vgQp6+72+0gOFK5ajOO6HmCuTzctBCJDJYVNR4bKTmxTkUl1xCgPnhl6t8
	z3Ze3TrGx7/uCtxZr6iCaPiy3dHR98CabewK1zptWbBK6O69g=
X-Received: by 2002:a05:701a:cc05:10b0:1c7:826c:a7b0 with SMTP id a92af1059eb24-1c9b6883cb3mr5296957c88.9.1798030275826;
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
Received: from localhost.localdomain ([2001:ee0:8204:a678:9405:1f05:96b:3d8d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm40318833c88.15.2026.12.23.04.51.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 04:51:15 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Sugar Zhang <sugar.zhang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	cassiogabrielcontato@gmail.com,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/3] ASoC: rockchip: rockchip_i2s: Improve runtime PM clock management
Date: Wed, 23 Dec 2026 19:51:02 +0700
Message-Id: <20261223125105.4862-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.37.1 (Apple Git-137.1)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_125140_554698_B05ABD20 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series moves hclk management to runtime PM so it can be disabled
while the device is suspended, reducing power consumption. It also
fixes a few issues in the error paths.

Compile-tested only.

Link v1: 
https://lore.kernel.org/all/20261223053905.184995-1-phucduc.bui@gmail.com/

Changes since v1: 
 - Set the regmap to cache-only mode in probe()

Best regards,
Phuc

bui duc phuc (3):
  ASoC: rockchip: rockchip_i2s: Restore regcache cache-only mode on sync
    failure
  ASoC: rockchip: rockchip_i2s: Fix unbalanced clk disable on probe
    failure
  ASoC: rockchip: rockchip_i2s: Let runtime PM control hclk

 sound/soc/rockchip/rockchip_i2s.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

-- 
2.43.0


