Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FB6606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 17:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQXixRs7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GnWxaMEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=; b=QQXixRs7MrYjqEY1+rm6oLSoi1
	ZPqGX18249Qdb9l2t2TI4igM+U2iaGP4czPMnk8s1QLUoNyafEG4iIkRWq8BV04tOdNnf8op1kw0Y
	V+hv5v4xnfxbWxVli0xfANIjeFOQLlGkKWd/HdBDDTwyl2rAGwx6S53+RRd19x+TwEmoolSAUn9iT
	wRqpGUWM7/fd4+zgIVLm8JxBgTVak8TCeyY9hTclyYlArhEF56wZArQ7riUq5YlQEL0j8wq+tjOvq
	HI/gFQc33eWEUqLqH//Wbn9XbbRf3mH+Ol6C2jVhxJfviW1sFoxRbQ0gKpDDAkiv+Z1T7fl13N9OS
	RdGNudqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexwu-000000059yj-28Ek;
	Sat, 19 Dec 2026 17:10:24 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xexwq-000000059y1-3tiE
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 17:10:23 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso247973f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700219; x=1798305019; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=GnWxaMEYdCyofSQp3uYR/ODXtNzqoIEOAMBtamjtQgf05SoYFDeRyKwk1uHQhZ0kpR
         7cWYj/lAFsOPbnqZUwReuQqZIf5URkSG0WIFW+4ZVnxByiBtr79nr6idpqQddyZqZt3o
         oQGAv9bRw6+soMTFeTGB8/WKDwChDMgUZYOCFsyxJuWPxLKhE1hIj78PhFW08fIWlPjn
         RqFCj3n1UPJT9sAdjvx17YNrQPe/LvBg6dlVFkRyuT9dUvF5WVjSO85YYuyFpTDiJK0n
         ceB6D/XHdbSxMuwG0+gQq6E/Zrw51CWdqkWbCn4jSDjuTxD37LPPaEXkSJzkLYz5AQYa
         PTFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700219; x=1798305019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=Ky/9Nzwq82oWFy3amcQEtiC9aL1hNB98uLREmSjnm81ZOEeGcPYT9ni84zlEb1a0FW
         KvOhJnJFbJWX256ZXaQ/StYBORseKFpNL9vRm8GgShKsoYLvIcBRFofGtY3PsCotnvVF
         mgc6krUGBrmCHAbzxz2dsIoaeRk5aCqpwPJsbv4YhRkGsjUTAyw1pasqzWJ64sx5Sn0v
         3hJVg/KB9aCyq+I8hI6nxLX2VANmsa2mhbVvLimBKV3CjrNAEocHIMljMcOW3WU4nCJV
         PPeMbxgLer2E4mOh8A/XQbGuz5lTnfeKwOtgERaaj1WHZWuPr6PdRg0vv5+09XuYdquq
         tHpQ==
X-Forwarded-Encrypted: i=1; AL+hErE6Y70GcB7KpkMMkNaWiNHFV12GESwRevZbm7DpMF1jFnrL13UqgOnEi7772+yiAWOPG7nJE0m6WX2uT+JCvnw3@lists.infradead.org
X-Gm-Message-State: AB4q+uEoN3MKhXne2+ulwnj2SegfvwehpzmGsCItNFwtGZgOQZg10OZ2
	PKEbEttly4q0+WULAkIrXpOWmjbbI4SEjkgxGAM6qed0SVm9YY27du7Z
X-Gm-Gg: AZFdTZfu+MYXoKD/mZDg5xhjXTJV9Vz9TGGZmn/n4LJB2R7uAwviJPdfsGm0XHkhjBF
	TG1QUKEm/ZPy8XkKySREYax4CW85eSVdt17jBdMMBq2ZeH9nU+LWdlE2pv+iQoxsEAvOndsdV4H
	uitfbHWgJk44TN4lnNmytb5yBdSGs6puWj8xx08YDCHkuxGyE3oDfRyngBmqNnMkaE2MevNBqdx
	tYMPcb94Qq14mACIIgbex6xgUpS+j++5MHVFEp1J/vvGI/wrVQOIeNzpg14xvSDkdXChPIjX/6J
	US0HVj18GfcVTPrpyIGC6ZOmozAJZrEfFtpMaRkNBXvbelZEDC6+vCMv6J+iuS7metbL6ALzovj
	oW0GEbzQ1O/oi1umTZXcHF4pbb+J715+ygn12qvWiefA3xuUNOBVPvrvJc3Hedkrc8ltUsM+hnF
	/sXvhh2IEWhKuMiOt9LwnkQesJUQBTbrpBh3lsPbzFdudx2pIoUxSZpDQM65rSuDAcBOPIfRt2D
	LXnLBW1Q6EuOGTMg+gvZ3rmOFOetCqolWMKNGo+3Wah5WUZsYDZrmLsEJjl8ErBrA5vt0u9nAcM
	17Xw0o59MW8AhyAsofuZV8m/JObrrTXqvYbfzwPiC4HxgnH0RpAO1pRo1PVkLFRcvQPk1+oNjzk
	wO1qFOokOXv4B8ty0Rg==
X-Received: by 2002:a05:6000:604:b0:4ec:a2b6:1211 with SMTP id ffacd0b85a97d-4eee32f1c1bmr3782166f8f.18.1797700218817;
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 19 Dec 2026 18:10:13 +0100
Message-ID: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_091021_451209_5D8CD315 
X-CRM114-Status: GOOD (  11.83  )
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch is new in v2. The D1 CCU driver has no notifiers for
the Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the
CPUs run from it. The patch moves cpux to PLL_PERI(1X) during the
change and waits for the PLL to lock again, as the T113 user manual
asks. The OPP table must not be applied without it.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors.

Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0


