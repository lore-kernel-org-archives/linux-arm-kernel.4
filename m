Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232F3606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=svrXdOS2;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MpOY3X+j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yJVV4s3M/z1fCNbY2+pQRnac7qqi0lYbfYfoormg0Go=; b=svrXdOS2h3EGmby88Tv9BTodhs
	o5IvNGXI00S2ns2ansxcEUxZd0QgKmOqiryN5PNiJRIjEWeFBaUcR52d5hl9ofMTJidkAmL5i0LFN
	mvV4O9o4FHxMDwCJ4tdFm5ypSBU8p1HO7og4K09KVUWCtBT5sDgxqy/6X+VEB75PPqhVii1CgFveu
	mee6XHyadGC3/mH56oc013HT8/cjZdFjs/9qD2MR8JwWHqAS/zzrZESFKfmNg0qblXu+QKAYACrrG
	lsfrwb5QPwh4RFUtG4qHnvzPxyanHA/uEJPvb3FSBRvcN0iRbDl8AuCg1iqk+++BkjAvLD5xh+hTt
	GfikcEjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIb1-0000000GO1E-0mFV;
	Fri, 04 Dec 2026 02:00:23 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZIat-0000000GNzh-0K8D
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:00:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=yJ
	VV4s3M/z1fCNbY2+pQRnac7qqi0lYbfYfoormg0Go=; b=MpOY3X+jAG+0aDt1hX
	OlvV1mds+32pBH1deeR7c0HATH56Jyu5sv7Y7IV3luZvGbulcvHxFMlLNaKZLKBn
	dospDbB8CWbDuJIHaZgZj7IWOnwcOwPHWOepBO6e86jhHgB6YLAVVQveKB0N1/J1
	fd15adWWXRbXW8ToeVLUcjQ7A=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDn4SmaHhJrl6eQJw--.8321S2;
	Fri, 04 Dec 2026 09:59:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] iio: adc: ab8500-gpadc: depend on IIO=y
Date: Fri,  4 Dec 2026 09:59:53 +0800
Message-ID: <179634959304.74470.2476674549192687766@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PigvCgDn4SmaHhJrl6eQJw--.8321S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr47Aw1kArW3Gw4xZFyUtrb_yoW8XrWfpF
	Z7K3s0kryDGFWFyr4xtFyrCay5Wws3J34Y9FWrJa48ursxZrWqyrnIgw17KFy8Ars3trnr
	X3y5Kw1q9FWjywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZNVsUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RwO1msSHpyhmQAA3q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_180019_044069_0C883958 
X-CRM114-Status: GOOD (  11.82  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AB8500_GPADC selects a built-in platform driver, but can be enabled when
IIO=m. In that configuration the parent directory is entered for modules
and the selected ADC object is not built in.

Require a built-in IIO core, keeping the AB8500 and regulator
dependencies intact.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 07063bbfa98e ("iio: adc: New driver for the AB8500 GPADC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Starting from the ARM u8500 defconfig, GPADC was selectable with IIO=m
before the change but not afterwards. IIO=y still allowed GPADC. This
was a Kconfig test using the kernel dummy cross tools; no target binary
was built.

 drivers/iio/adc/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index a802d8ee4dd9cd7ddeea0d109b21a4bdd6435464..a0b7e27913d6fbbeeac18e7f7d9e65be5ddf3ce4 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -24,7 +24,7 @@ config 88PM886_GPADC
 
 config AB8500_GPADC
 	bool "ST-Ericsson AB8500 GPADC driver"
-	depends on AB8500_CORE && REGULATOR_AB8500
+	depends on IIO=y && AB8500_CORE && REGULATOR_AB8500
 	default y
 	help
 	  AB8500 Analog Baseband, mixed signal integrated circuit GPADC

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


