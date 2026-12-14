Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09304606A689
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ILgRVwGH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZk1cF1X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=; b=ILgRVwGHIOEhWs/W5PZqlA+5Y0
	I/5cVB0UvAASEqMIhUd9yS5vG9d2sMH7Z7HTCBJXvClx/lxnXXHYrrDNs4o2b/Ei1w8V0n2SdJLRp
	GjE7/tORElU2hv+2Idh5dWjGq3l94toaMtjPMsQ4MV/ovYaJoYXsS0JU/lJEppDcq4ye4mlAQifaj
	MZmVIg/qSDA2pCyJbSJFIPqs3cGYoQWv8cUqCYKb0Uj1O6foRmlsrJTsUZ3vUOTalqmyxPVjhRyxK
	F6k1N1zu/hNNcioypRlYrUbFIByZNN1Q/ubvkwokB2+jYAo8M/bQG8ie15jWxpaadZmwrWL+Wofqp
	T13idL/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cr-00000007LdQ-3sAX;
	Mon, 14 Dec 2026 11:27:01 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Cn-00000007Lam-3flx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:26:59 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1659300b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 03:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247617; x=1797852417; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=tZk1cF1XBRlfwdbR5dH6wRGjv3JmjYQCDowUHXAjD17E/PKzCn12YIiHZi6Pl29NL2
         LPZIVm8uv2+6+9z/s1FpDjK/1sKeHfIUDMOapljWjYm4YALl6pzDLB2yPBzFQZQmf7HU
         mGn7N2XRhxo+JbaR95lWX21fdWCuCQzV6/U4jydDCxUEiZbwW+5wq709SV/VyT8Ngu2L
         8tz5PzTrS8STzpg5cX1s+aXQ2ZF7a5UaLTU5I6Ga5v7LAz8SnbUYIO5DbjpweOLqH+oH
         fs6tOdoAD31eJt3NNeAEZLbCjD15ByzqSFyZRVV/kEUEiQOv2D8agwlqYUP3vcjbKesF
         yrQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247617; x=1797852417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ma6x/SWauuumC9xe9LLC83yH2efmh5r0W6zlAj2MY8g=;
        b=fXlj0+0J1FkPPshkTgbJn7erzV0M/osMiFym3UnJRgtKgg5MGeOSMe7997U0oDNR02
         a5ELBFcAzHxUtsa9FyiNqZuI+A7zPzkEsza1kzM/NXpQwg3itqEzSIlc8mosMQWfMSYN
         ZaxCibcOEYh57hY0W5g14ObcMkPMhYkUl2kSZzqU+WRF053r6KJGqbfPFZikipn6m5RM
         3tTgmzLKeD8TUFggIUT+oIVoxqyTCcCq8pu1v/J2sGHezwQ+cnyHekahhUWsX6JjA7V/
         Chvynky9P9hda9RAQUwi4ypXpO9Ge7uYN9mYRWvzSDNole5f6YlUnc/n7q7bH1Cpfk9F
         Ev/g==
X-Forwarded-Encrypted: i=1; AL+hErFAjgjLOqiOfOzj8NabpEGh3IUfN3QiKL7ZpZlPZ5/0HNsq/AyH4lWTi9AHbJp7VmdGSoy5CnEdqu0ABikpWFuL@lists.infradead.org
X-Gm-Message-State: APuU4Z/wJ8ueYq2b/BX30N5jx3+mbgXQAp17/52QNy2RtqqXcpTM62Nd
	C49xd8NsRP0V5U8nWVU/3E6Xy6flIBnP4LFzkwaS0t5d1pnZ3N0wvrG/
X-Gm-Gg: AZFdTZe0y5bjeDwfBgQ0h+i2Q+Q2Ga3wU/cA40OgDOvsTCQEWKSZAo9HWLySYfI+0Z6
	mPJZcEcTAb2LkJF9N2OzlBPFsJeHSAv1h5JBzX6UeiAc/KBdF4dIijxkBAvLbfwfu4wh/12h4Kh
	50IKyjM1qDp0JASQ9/7iiaYzEeOqVH0qaP1ibFeXxub/gwAnJ1gKMgUIMGMALqmVS7pDq85EV+4
	6cvPe9NTCp2bhSGL8r5xAARXoJwOWT98iZZckODBVDMaRnjRriQbws42Jf24vlCuElG3MglWwQR
	LhMRMVqLhql+WVjjPqKWTCNg9NAJNZmS8ldpsd4JJiRv/N8sXO53dzl2q4CmgNZrRhvI7B9e1n6
	3VdhMgIjpYx3nVB1lWYCcB9MAVOXAfKPsREwmsybddVvvJ6Q36erDXT1dIhZzsDg1PLqL6ZMdKJ
	QWOcFxedjz1NFwA8v1q8BW7uRfId7zdlDHF3yG8C1MIRH4czy2sra3FRd9ngAAd6vbhJmlserjd
	HWv7P8UYyS3HjIH2Xhpi/eM2hwcVqnnD/23nbECez1pfqZ6Qtl5aPTlXIJ3pwYewHV2wkaVkdNw
	k1bm8Fved7uVO1gE1UduH3R1PX9wuQAGvkfSIWxqhZiU9jgLF0l+2bwVRGBXatXFwG58MmTKTnb
	8HJjo3/rfN0/aa4002v2+st1nO/ilxglrMBME6UiCi+LokAjHSy0aCrPMcwgjDfCFYQQ=
X-Received: by 2002:a05:6a00:4507:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8e983f2ea97mr5017324b3a.35.1797247616765;
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm3356527b3a.8.2026.12.14.03.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:26:56 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/3] ASoC: rockchip: rockchip_sai: Runtime PM and IRQ probe cleanups
Date: Mon, 14 Dec 2026 18:26:37 +0700
Message-ID: <20261214112640.532744-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_032657_955265_057D839F 
X-CRM114-Status: UNSURE (   8.17  )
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all, 

This series cleans up runtime PM and IRQ handling in rockchip_sai and has
been tested on a Rockchip RK3576 ArmSoM Sige5 board:
 - Acquire a runtime PM reference in the IRQ handler while the device is 
   active.
 - Enable runtime PM earlier in probe and use a devm action for suspend 
   cleanup.
 - Propagate negative error codes other than -ENXIO from 
   platform_get_irq_optional().

Best regards, 
Phuc


bui duc phuc (3):
  ASoC: rockchip: rockchip_sai: Hold a runtime PM reference in IRQ
    handlers
  ASoC: rockchip: rockchip_sai: Enable runtime PM earlier in probe
  ASoC: rockchip: rockchip_sai: Propagate optional IRQ lookup errors

 sound/soc/rockchip/rockchip_sai.c | 118 ++++++++++++++----------------
 1 file changed, 55 insertions(+), 63 deletions(-)

-- 
2.43.0


