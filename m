Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0118C606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 20:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZcUVZroL;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I49sPc8k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=; b=ZcUVZroLq0sto6VQp24jbpP1uI
	FGNsyzaCa4h0xWIsJkh8iVWaTjEvEzM4AoAx9bb2ExwMtOwl70Q6bvih/ta1A74h7rIBgMwAYVPCv
	MLqd/g+rH4oPJzsQzJQzMg9I+/iPVi5BKx8QGgitIZcmjPz9w5z45yAwgEU1hmxV6xVZft1oHNl7X
	VauE2i4kkNZx0juxPe8zZY35j+QzSWBHD3jaNCKtg/5Z/+mSVsUpa7EMQliXqme+iXCotdmQclmJ/
	gBKThtjk/mvF0wMDvvDbcJoBL8rXAqhEoJhrMJA3AerMWZhtDB7KlMyCF1ijpkIcVpTV5xMC9dUxK
	9UlSZv8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLN-00000001BM4-00nN;
	Sat, 28 Nov 2026 20:48:25 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPLJ-00000001BLI-31dE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 20:48:23 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-92157f2e8c1so79224766d6.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 12:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898900; x=1796503700; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=I49sPc8kHqFPzVR+fRz7QFmgboChkzQpet/HRUvFI5DOse37HyJnsHS6UvY+RbUiMw
         et8Y6efUDcVcsjjbZXPBFb20DqgVn101EyzkIyJCgGqzwa6Yp6XT3esRcjlHP0LBE9b2
         zJpBhWsXCveKrxmir64BvT7u7u2+c9tDvMKfLEebVQmUxlY+SwbCpEfAWma3Nhtprx4V
         ze7mGHWRLDDT5dQ4oJ2yGf79XB+6Z2TQVyDsNDHbvrkx3LctqOG0+qgTpq1iVBhKASzQ
         1r8A5t4q4L60awayv3f9gkNhy+jwuXHTRldmdwngQ0wSHTjGz6h5nY2CY81sHfHTgIw2
         YdIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898900; x=1796503700;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q47aRM2QNGqkFqQBA85EIO0RPyTAnys38T1MItbpufI=;
        b=hVVVKiuE8vGICU71s1zR/MOsMaT0w7c4tfzc8ekR4OSFzxkb4xtjKKrgJKmCjophng
         IHSB0uG/NDLzTVr/bLe3BNWmHRa6KPl3v602UhibzAShfO4zNiJ3ZPtmJiTLyiRd/xQW
         fdBG60XJtFxWMcbqezoKVD94em5pxbOnpImAsHk4NLYPnyP/LmIgmB+aU3o+GYM5AHIr
         V9idJo6nvZEY7Jy2glsqF1OkFhl44e97iNcTMXDiPmOAjVZzQLcB9uhrpzgCxZ+feq5m
         NJE2i1UbBtoSuLBqXsbLlFjc2D36W63EYOYY0SHDWRFhkYM57wjqCyDjf80+9p6oimBc
         jliA==
X-Forwarded-Encrypted: i=1; AL+hErHXQyKVbnO9X7K4DYlHjtXTTC3yx4EKIwUYlzUzEdSIgsH9G/isE4IP9+/o/EE02W3njRDYHnAYmY4SSvtSvCaT@lists.infradead.org
X-Gm-Message-State: APuU4Z+G7bvowg0qwkGht2wf5WZrPSQwdPC/eqSAV2dckskTMo+SoePD
	NjcpooKkGjV3Ww6MYGU0CQ7aSG23DH8gI4k7tX5kUJQ1Cw/UvTe3Ld6x
X-Gm-Gg: AZFdTZeu072Nmgfz+8xzUaNBe8mYpCG26k3A467+83Bzh/yzXUGFt1/cTJzG7licNKq
	n92EuzdaarF2++CQsUnHxd+xDE7BOw0hPg08JsdAmjkg6s+ezQQ6JWVDdtotIxWMjQU3QNGRxZf
	yqCMP0FBkmdxQimO8L4uWGR6beaCtHUHbS8NRxkYDElEn5mfRswYV8NzDpIa2KDZcgXZoXnjTwY
	chqjMmYMKho0FMgZ7j2Lm+Fc+pCbREIMqUuX4bQb2JGTdZpsruhBpaCn4FxafswUdlZivgl6Hah
	w0OwtVto1XlM/ntYq2gnkqA+ghxx4m9zcM6khwIF//E8+unpo5BXeeCth2dsXq6jfb2soLGqGD5
	EiRWI5sBmD1jDRGmWNqkS4od9BfDHLPs5oEMJGrW0sWbmYg7dfWnvIfWpQnhtN6cap487ZktUj2
	LkkS2W6O9NPDXalAcqUUgV0UZWnQeSMCRteQ5AGZXshLXlSAT6iBL3iU8JeVZrJ+VpChnhzN8bC
	0WGaU4lgUyhnUD5ZHdFyNUW3w3Wj86EcFWWmdW6WqtmAThqm9+EBrP5VCJygG21IDDSoCAYEXb9
	WKLWi6xpT8OvyBrMZ5ngDTFQVIA66vJHQZFD+8Q/klS90GsBpwkJ+/LBzLcXptING937B3O8TNF
	3rmmv87gvogMinX3I6nHwiBZ3NJ5O6e4l0voW
X-Received: by 2002:a05:620a:5411:20b0:94a:a39:6fb7 with SMTP id af79cd13be357-94a0a397806mr1734117685a.46.1795898899958;
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:19 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>
Subject: [PATCH 0/2] crypto: rockchip - fix hash timeouts and debugfs leak
Date: Sat, 28 Nov 2026 15:47:43 -0500
Message-ID: <20261128204745.1044083-1-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_124821_770465_7071040E 
X-CRM114-Status: UNSURE (   9.59  )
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

On RK3288 (tested on an ASUS Tinker Board) all hardware hashes of the
rockchip crypto driver currently fail with "HASH idle timeout" and the
rk-md5/rk-sha1/rk-sha256 self-tests fail. Patch 1 fixes the inverted
completion poll that causes this.

Patch 2 fixes a debugfs directory leak with
CONFIG_CRYPTO_DEV_ROCKCHIP_DEBUG=n, which leads to an oops when the
stale stats file is read after the module is removed (found while
testing patch 1 by reloading the module).

Timur Kussainov (2):
  crypto: rockchip - fix inverted hash completion poll
  crypto: rockchip - fix debugfs leak when stats are disabled

 drivers/crypto/rockchip/rk3288_crypto.c       | 19 +++++++------------
 drivers/crypto/rockchip/rk3288_crypto_ahash.c |  2 +-
 2 files changed, 8 insertions(+), 13 deletions(-)

-- 
2.47.3


