Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9B3606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 02:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PXzwKvSP;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AajPhV8q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/316ZFHaqCGmezNsbXCZrt1zC3ALaSfe4W86lHnvCKg=; b=PXzwKvSP21kNTZ
	f71oaOcnXtjPgdqTY08XCRS840E8gyGv+zcaBzmpPm1kxLfqaJzdLT9b6139WYNPZKkf6RGKc7JJ7
	WvdtH+oj22AZjAqcj1+WPT/Jg+3lC2XeUmNGXQi5NrHLV7EiL2r7aqbcNUfw+k8pAtChZ+H1E/rXv
	xqa/wrPn32n8RW/cSkhCOnrP+JZyBQkbCEMR2YlndIvjySNlhzQ3vN0yand3QdN/IwiQ6StC1Uccc
	QiSkDPJY/mbzK5gv0bL/xf/YCgZkznMWiK9keS8JFASGdZZRgXJprxNHvWHLO8q40KAGAyHthr7rQ
	5Hgz0Lxfbx++H1bmGfuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHMi-0000000Gv92-3aIp;
	Sat, 26 Dec 2026 02:18:36 +0000
Received: from mail.lucidmail.xyz ([2a01:4f8:1c1a:5a04::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhHMf-0000000Gv8c-2a9w
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 02:18:34 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 443BE17803E;
	Sat, 26 Dec 2026 03:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798251502; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=/316ZFHaqCGmezNsbXCZrt1zC3ALaSfe4W86lHnvCKg=;
	b=AajPhV8qGyvFtxrd2OumPT4WWAqtoePJ/aHLexMeSL+IahaMHZ1beOPnDA714ea/rPvnVV
	BEduVCDyoqcBUZMcsLRRyL2XAbj2DpU/ldGy72EWs36ne9wULJj5xJcVWN6Jxg/lusQku0
	E/lslWEkU9Nsvl4J82UR80T6dLtIvy5+Wgr5kUu1UM5lu+9s63LDZ24Nu/beY2Zj7S3m2O
	5Or/Pvhq3R/2qDJ0p+TlwEFqJmURyn+Khgg4CHPa79quk0nJFUwhs0gbX0LjtMhm2A0kn7
	1SXT9g8fgtf6oZZSSZ2EOkt3ze0L/jK4S7ZG+eUdxq7UEaAVQWXI7uhIdO7mOg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Yangtao Li <tiny.windzz@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Cody Eksal <masterr3c0rd@epochal.quest>,
	Paul Kocialkowski <paulk@sys-base.io>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] sunxi: A133: Add CPU speed grade detection and OPP table
Date: Sat, 26 Dec 2026 03:18:15 +0100
Message-ID: <20261226021815.451136-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261118-a133-series-v2-0-8bcec9c9aadf@gmail.com>
References: <20261118-a133-series-v2-0-8bcec9c9aadf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_181833_852921_D8DE99A4 
X-CRM114-Status: GOOD (  14.12  )
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FROM_SUSPICIOUS_NTLD,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rajan,

> - A133P: the TrimUI Smart Pro (an "A133 Plus") stock kernel selects a
>   grade named "c0", which neither vendor table I have contains. I found
>   no published table or selection rule for it, so the A133P is not
>   covered; it can be added when such data appears.

I have a TrimUI Smart Pro and can provide both.

Selection rule, from disassembling the stock kernel: if the marking ID
(low 16 bits of the SID word at 0x00) is 0x8000, it uses c0, regardless of
the bin. My device reads 0x8000, with die revision 6, and the stock kernel
logs "using table: c0". If I read patch 3 right, it would treat this chip
as a normal part and use one of a3-a6.

The c0 voltages, from the device tree of the running stock kernel
(target, min, max in uV where it lists three values):

   408 MHz   900000
   600 MHz   900000
   816 MHz   900000
  1008 MHz   900000
  1200 MHz   937500  937500  940000
  1416 MHz  1020000 1020000 1025000
  1608 MHz  1100000
  1800 MHz  1180000 1180000 1187500
  2000 MHz  1250000 1250000 1257500

There is no 1320, 1464 or 1512 MHz in c0.

I use this table up to 1800 MHz on my device, with a 7.4 based kernel. It
passed short load tests with checked results, but no long-term tests. I
left out 2000 MHz, because 1.25 V is above the 1.2 V recommended maximum
for VDD_CPU in the A133 datasheet. I haven't found a datasheet for the
A133P.

The CPU supply on this device is a TCS4838, not the PMIC. It has 12.5 mV
steps, so I had to allow 1025000 as the target for 1416 MHz.

Would you like to add this to your series? Otherwise I can send a patch on
top of it. I'm happy to test either on my device.

I used an AI assistant (Claude Code) to analyze the stock firmware and to
draft this mail.

Thanks,
Leonard

