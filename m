Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF95D606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 13:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QDIZkOMk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKsl7gAP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=; b=QDIZkOMk10mSET
	ecSvFgRd7AQCrwhcp93NZ2oTXSDHmaEqLb7Semxv4aauH8np6VL0dGJwOGDUySOS51ArCVMInBvmL
	dcvfxHZxHjxDi418nhwabFDt0z1b61FzLae2ytzRdXQSwHjUN6NhsrlZKCVNvIVU4UHqjN08HLjwi
	syVqWwC/rkHP2NcL4sLd669EEnQrkvoGGtDLTiLylAPZBf6YhFCAjhMXVhui5fKLCtmAnsc0u9G9G
	SZGYsADhxiU+5Ow3z0Vxet4q+Rqzhdy8tiN8SBtEyid9twiZsWui8UnDw0eQwVYfL1Yg1G9jEppXA
	AcOvEiEZUH6Gd7wpqEYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitJJ-00000005fVQ-0dqF;
	Wed, 30 Dec 2026 13:01:45 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitJF-00000005fUX-2dDI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 13:01:43 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so45871935e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 05:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635700; x=1799240500; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=YKsl7gAPRyR77Y090nbCTtzOUHdAZFp2nndHpFXWGxFCEXkNuSxEvuNBmsjkkDr8gd
         tEqf+etwHfAT5lpC9eAdREj5PJ2c5AGbRkJwJ21oi5zK2PlAR02oeGZpGSuRzFKC1mcZ
         VQNPvUpMGJzCVqbMrUZyUkkWFBBE2xJTb5hHCjsR+9Y8zm3MbdjLK0L3cAjOg+6BIOJw
         lRFdFRXPlG7wxFdNcbba7anQSqdnFEFDE+ZbKlqC7cbT5WHpSh9X5byvA2YeIj3ECOxN
         xzN4SguDxDY7cYuZ31gb3KwGMRZLZ2Fgpt18XIRvLnz07YO+2ktWUXSSlFeQBYU1NDw9
         ISEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635700; x=1799240500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=kBbfgxwqXv4j0Njk1AHnoPaP6XUV+6tsP+RtcrMM9hX3PYgb2BU9H4MbJdLGHH4s70
         6Lt9aVbFDRMBk9bpO563AjOUnrjqF9NRlqJLxYsNwOihNZXZbs6WX09GNvcuB9xdIyGO
         r6aS6RQdpvkxz8r51zjXvYHA7x5VQSVzzu/bq351/x0Ness+JTkJ1ZpTbQD/iK/P3uLV
         CjyrcHsC/3nkbEvnjdk1KLAFdoMG60AMgLflza37oZO6TOEz7jR+3svwpcF9zada/s3f
         LjNqmQQzjtCGXta6rf9+IiuCG4kwZR3jY9hQMYZCMXWxH/zeFcFXNryib6aGNChwJoiR
         j5dw==
X-Forwarded-Encrypted: i=1; AL+hErEWXCCklXKE1Csk7obYfWdnIg/8XF28omYCi05Q3b5o1SMpm/Z7QXCm6u7HaqPW9+uE6NUhoGu1uSlbHO5ITpu1@lists.infradead.org
X-Gm-Message-State: AB4q+uEyjZI7PJz17wtIax3M2v3QNFVd5duPIPSfRTlO5dJ62erK3/e4
	j7ecXBSjQvtEbf+tCYz8TpFIOA/AR6eNY3JuKGzDHga+osr4PWhZkv5M
X-Gm-Gg: AZFdTZdDY3l40z1Lj7nsvXW5zuS57GpnuR7IPGU3Krtk4z4nwXpH4ds2OteX17NceGn
	VMXYLyB0e6LiplcWsND+tKqyk3XmulCUbfphjsrZPfWaOjwfkY5uIyFp5Lm5R6kTwGKQjVqs9Tq
	xqH/vf7BfHBh/0S1V1VjTNXCDH+RupEQbQ3j+j+ozCPBcqEXep/ihKtTsv1nZMJP/cGX7F+dE+0
	YXXRjA9UPYmAQdLyVe3q0uvGotg/ZMba3eY6TrKASkkDY68ccH06ITjhdtnYvMyKXOs5LqPKzl/
	Pbs/WiL5LoE41Qopddc5Q8ZtdkOW7h9sJUnmYdCPkOa/8pJJsLIdU3tBaY6fQzEIKPSR437U3iE
	v1lhnAkEcq+Wou8h/Cdkvg356b700x79PeOG/5KB+NElhrqFrcQXSfYhdWf4AelrVFnz3mqE26c
	T16XBDbM5idrz0Jj1Q+YZXpkP/a6QcahvOb836Y6hm05hp4zgSMTZ4Sbq4KemXHDBo5kq4pP5sO
	epgQRmowpY2cCCN6b9Svy80kRKCWb+WEHA9b39j5yE7T/CgSJT1p0BbTnz2jstNYxztxUecPsnV
	JlDP04R15qq21sa4SPgGu8gQnTf6H07o0Dh9GNGSijelty+GsBhgcPjq3JYAdpY8naw=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr436642015e9.7.1798635699419;
        Wed, 30 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm639844455e9.10.2026.12.30.05.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:01:38 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Date: Wed, 30 Dec 2026 14:01:33 +0100
Message-ID: <20261230130133.424646-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_050141_701349_ABD7A1E6 
X-CRM114-Status: GOOD (  11.29  )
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

Hi Igor,

I tested this on a Khadas VIM3 (Amlogic A311D, G12B) with
7.4.0-next-20261221+ (your patch applied on top of next-20261221).

On this board, deep suspend (mem) with the default ondemand governor
used to hang on resume; only the performance governor was a usable
workaround. With your patch, the board resumes reliably and the first
OPP switch after resume no longer hangs.

Tested over a dozen mem-to-RAM resume cycles, including:
 - ondemand idle and several cycles with both clusters forced to 1 GHz;
 - performance -> mem -> ondemand after resume;
 - switching to the top OPPs (1.8 GHz little / 2.208 GHz big) after
   resume.

The firmware leaves the PLLs disabled and in reset as you described
(e.g. HHI_SYS_PLL_CNTL0 goes from 0xd80204fa to 0x280204fa or from
0xd8010486 to 0x28010486; HHI_SYS1_PLL_CNTL0 from 0xd80204e9 to
0x280204e9), and your hooks restored them in these runs.

One observation, in case it is useful for a v2: when the big cluster is
parked on cpub_clk_dyn at 1 GHz while sys_pll was left programmed at
1.608 GHz (saved CPU control 0x64010400, saved sys_pll control
0xd8010486), the resume hook occasionally timed out waiting for lock:

  sys_pll_dco: restore failed pll=0x18010486
  sys_pll_dco: no lock after resume, CPU left on cpub_clk_dyn

The board still resumed and a subsequent switch to performance and the
top OPPs (1.8 / 2.208 GHz) worked, so in our runs this looked like a
benign lock timeout at the lower OPP voltage rather than a hang, but it
is probably worth being aware of.

I only have G12B (VIM3) hardware, so G12A and SM1 remain untested on my
side.

Tested-by: Jose Nieto <jnieto.alaber@gmail.com>

I understand from Jerome's reply that the notifier-based approach is not
the preferred long-term solution; I am reporting this as VIM3 regression
data and am happy to test a rework on VIM3 if useful.

Thanks,
Jose

