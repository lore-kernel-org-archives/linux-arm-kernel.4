Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274B3606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bGLkaHRQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6Rp4Zd3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=; b=bGLkaHRQWUpVuQ+FVeDDQJ17Id
	hIO7Bv1B855hsf5bBI2RTsTnUOWl0SqZzVfvSRMiLbqT1GL13/ZcEBIWCg8ciiEP0SkmcAa2mvbil
	1vnbigK/hNbqmmO7CRZpk3LGVooraotl5z1Y7HRrVCdljnCmiiqeqit0eWXCtImi3FcLBcbKySgyH
	RFlldoSnnwiPZEaFTi56EtLTBU7VKjtCtEieRjzQW1yBFzXBI/cjlBtXShm3BCFwDc0PwgIPhNyTs
	MBJMlxcDmOgvpIFhoH0NW75FczIoYNVO7ftKUAHlTezX7NCTlkk/cKD1q0MIh5sJZmTjH2zjpGVcN
	EnWEPoSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4p-000000096cU-46Vv;
	Mon, 14 Dec 2026 23:03:27 +0000
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdF4n-000000096bV-1iqv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:03:26 +0000
Received: by mail-pj1-x1031.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so39653a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 15:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797289404; x=1797894204; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=;
        b=G6Rp4Zd3QNMyQJPmGvPP/sVvEFoNJjKNU4mOwlEOGbufIjNJuqt+qEzh2RupMO2zgl
         43PL3VUmXqWCNO4/uiPmDVgimmI6TpmRxKQZC+e5ymwpe2oD2M/BW311dtoPk1pF4ILO
         u4yYffaPDNErFfkjc9EyGxOeP68+CW5zzyyC5fDrxX9iv3Vo37MueZWgd1haHe3dbOnW
         m6FY/9VG2aZSbB3Y/OPdqlJY4L3yZzHLl/TeTTfplXALFbzLKlJrgJ6XDac9kDLME49K
         9ZlTxEidlg/c5hbpcs/qaHOaHmJCryUPuTpYccBOCm+tlpILU9L0Cx9iyD93CDHNQn81
         CT2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289404; x=1797894204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njCOf1JCXXsnoPO94EZhaErUZd5yauicnywduAp/tjA=;
        b=vcB9O0jh24YEsv4BP/E2QLuqRcaboRAIbtADTav9Wqg+1G95+nb+E5GjSXxrSgTOuQ
         FnBasAeJ29YCSoOLnjiW9MAMyDN2B0iCNNVXZBMEOpskgttun9/SA+hT0OXSY0Eil7ga
         DyIATZzoh0h8/NgamxReXNkP1YklPjugRcJQ5lgWw1uhfxvLe9snmqSQ/BQ6ZHqx6Jwk
         0OdncN85wFaxZWh03r8dbCvKtiCD2WZS1UL2TIvSzHKWYgmnpscNgorddRUIkn4IyYIs
         Xf0IKCe2LQFVH4o09D9Pz940HvXTps2yV6JEMg/nxORqa+Kdd7xrK/7wbIjM2GuBPLof
         qi5Q==
X-Gm-Message-State: AB4q+uEVKfsNVIjjxBfBqo+ffP8JLwB7DkOncSI20hTUJBN0cpmCcIx/
	O3r6UHeFQ/DQzmn98u8fsNH5Njt1aYRDraGWvkvGt8V8T4enTnK2c1rY
X-Gm-Gg: AZFdTZfjjcfyUmX1obPEAJcRV3NvmeAgX8DbkmEbwtJCg8N13Wxo9ted6fkx1pQF8DX
	PPgWLEh1NZoJJTJgOf9xjE7JyyX47/MoPqjg+LPdpCmG5XcScMXR2snzlx/XRmJ9N3oe2/VfKNc
	WUBwz8G+ZMlD/iiT5RDJz+NOpSgrSFemc2+q4PkI6qq8nY74OdmVHZvF+mMT4JrmP5JRuy/LiS5
	wnvliJvl1CRa7rjIVT9sf9zeg6/rTvqXW6qLMQh0XT2yVFj2OQwD3rS91ih4F/ynqsZD6P1fhk7
	TMzOxNdErn0aRHWZmfy3VXWOjMIJu3HFkJ7Lni0ruefC/74WzHp67jFRRZZfK2hV0P6udmVZTb8
	DSYbYM1TaDFIhMm1STekcrjWrAOhHsKGgIwnZGOdnn2YNoyGL0/s+YjA+IfZMktmsgzTNaZrlca
	TV0sZo/oVS4jxQ8ZP9xO4iCHymXhn0UZmfTT03zY8z2hGLokO3Ttc9uLOeuJD622KyP2fV29BvC
	ES3J1i8PAFm/sLGbmU6TxhbhWsoOcUArHUQudUd/1h5Qv87o3+5Lzbs3WmKxzX2nH7+YDV/3lxM
	EDS03Xc+VC/AtzCMZAd2vrKXPNf6deJRCrCKV+1mfgNIcIBLTjYtm+OJf/Px8/S5gacl3LDW0Zc
	H3JC5VTsFyfvPeK3OmztFd/+8oefOWtQxVs3GAHukcu1j7KmcPajyvu5nwO+IEHSN0McTV6yrvu
	/tZhDgjLaYmMsKeTxyBQFttiACTm1mWeBJ84BFv2SXwfTSNRTWJGlzbkDN22hp
X-Received: by 2002:a17:90b:1f86:b0:3b0:9a2e:b494 with SMTP id 98e67ed59e1d1-3b931357faemr414725a91.54.1797289404191;
        Mon, 14 Dec 2026 15:03:24 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b933adc798sm159363a91.2.2026.12.14.15.03.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:03:23 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH 0/2] pinctrl: armada-xp: fix and move MPP suspend/resume
Date: Mon, 14 Dec 2026 15:03:19 -0800
Message-ID: <20261214230321.327865-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_150325_449038_FD8CD134 
X-CRM114-Status: UNSURE (   9.01  )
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

Patch 1 fixes the soc info lookup in the Armada XP MPP suspend/resume
callbacks. They read the driver data, which is the struct mvebu_pinctrl,
not the soc info. On the usual 32-bit split this makes nregs negative,
so the MPP registers have never been saved or restored.

Patch 2 moves the callbacks to the noirq phase, as was done for Armada
37xx. Today the pins are still muxed as reset left them when
resume_device_irqs() unmasks the GPIO interrupts. This came up in
review of a gpio-mvebu patch that moves its line configuration restore
to the noirq phase [1].

Compile-tested on arm (multi_v7, W=1, with and without CONFIG_PM_SLEEP).
Not tested on hardware.

[1] https://lore.kernel.org/linux-gpio/20261214221310.98932-1-rosenp@gmail.com/

Rosen Penev (2):
  pinctrl: armada-xp: fix the soc info lookup in suspend/resume
  pinctrl: armada-xp: restore the MPP configuration in the noirq phase

 drivers/pinctrl/mvebu/pinctrl-armada-xp.c | 25 +++++++++++++++--------
 1 file changed, 16 insertions(+), 9 deletions(-)

-- 
2.56.1


