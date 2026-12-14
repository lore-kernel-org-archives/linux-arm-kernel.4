Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E293606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LRvoXgVY;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hoolepBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=; b=LRvoXgVY82OGRM
	YRWB8MB/sypPXzPmjRvqq9BjKoKmfGpd2V95L8L4pPKmnaJS2N1lEmkLovJaSuqXgY+pAs4j8S9QO
	4LQN85qBH5h6tSnf0CwDWLC4npV9xbQ1qP68A+VEjVGCOCi1RjkiAqnnLaYCW5FpBeakUuGWu7zRg
	DZb9c2SQFeZni4oFEtekPYY0tRdrXhHElv59kh/EMvvkKozxlRdEhwcaOs8sAe/IfQS4NpDGWeLgf
	5PYIOuRlhbZdYvZiWtN0HNE69sz6uHpOey0FHTKUkcJWu5IS9fDGIuhgyufO1cii9oh2LvO7lJs5J
	M8KVUWMruez0ki6ZHfHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5y1-00000007eJ2-4BVv;
	Mon, 14 Dec 2026 13:19:50 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5xy-00000007eIg-3Pyh
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:19:48 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1239679b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797254385; x=1797859185; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=;
        b=hoolepBPKE+ZNGU0gQCnwnxfKcRXpcn0upbrEk42JZ/ynHwtxjMJRxvFCvgkEdmcEz
         n3DSod9Ohf0kbm6PFIE2nk8AQzdXYERm1M+31X0e339noetq1YsF2l7pFO+s3uafNr+2
         ZITuqaUIpDfhxpUchpKNCaQPWXleNH1prlHvDOvhSAp5Hhvg8K9wpbjlBpethQj29IHR
         rVEBkXYPs6R11X2YpME5NI0Ag2nopFdDIq0iqPG1nqlqzZf3nDEX0MCN51m+nDxPplKu
         gdf1jYMMPcrKFfVRlHG0xLSZTY2q7OlEVyC0NWD9W1pLmHMyIeFm0Qj4guDyj5hpcecB
         f6yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254385; x=1797859185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V5yRIhLDBtFZcEIraw5t6Q1ShLPZAAvG/C/vQIFCR3c=;
        b=TlvF5fiACODXr1jCFHRvc6/8JCC9faLsI4vM3WnfWRW/3LaL/uJIsY0MdY9EqjUNA4
         ZlGyAd0jk4Mv5nLwqWTMg0V6LScQfa7qAs0Mc/kP3XgDr1WqbX42kI+q//Vj5uKe7yrj
         xFFNaK9NxHkMNo6vC/1UvyBCpx4RA2hRrWc+b4YEOn+pqhBzwjQj0M8T2G1pkvlHgkQ4
         k95S83Er4hGi7wUtjaVOuiWetnT1WIu+nWEMte9fy1R6riCmK8avmwLhWUfc4rYa3S9I
         GmrpvofrKDdUgT49DNZUu4KuPgn3ZhsYEFqHexqxwFwB2T+tccLKUOGuyF09cEyLxguv
         sVyw==
X-Forwarded-Encrypted: i=1; AL+hErHYEegDfDwKJ1QgRVlXWPFJAp+1zoZC3/AofrwU/xBS8Kl/TAn5wItLuUW7nkT2Sn6PwF5IkJoCzG+88h7mLy5S@lists.infradead.org
X-Gm-Message-State: AB4q+uEx4B0VuwffSnoordnssxL+uqEabhYNTBJCvfh2jMMEen1pPDWb
	4ISNkikV7cJo6eIBUvS7u0zvy87cu3mCYFSSbNBQaXXe32GD/6/J2/HpkepC6sNAC3WUUjFHqvw
	59tcbOghjbWk=
X-Gm-Gg: AZFdTZeGT8jyBv6buZ+LCKaoRT9sKkXZTk7j6TEhLccjp66Zic07oxTuesON+o7geYY
	1ztY7Ow9dkAhxlrza0fSnMl+2ot+frRRQwnDWvAZ8x+ouePB2VhzklZYuly2WY5sIMqjnMU+3m9
	Pco9ZdXUsVsGKuqgzrBwrD0KUJc1otgIN66sxXKrPcVQ3x6dfC/pm+i9Ev4dsIVLsS1KZGV0Zqy
	Vwdsis6fGhTm/OIjBgZnIXnLo5QvGuSGmAsIw+eihwQsCNAg+h2bxk/ZIQi8JdfDhO6MhqstLTI
	w5Q4v9TmpZc8dUvjWmxuToboGJJmdWF9op7gMBcbdTXmm1lbTokZGAnyORqHmwgsxd4VC5dMNPL
	t/QY7oTrCzoxnD/szXKkR4Lmi3pwvvlp9E2Ci/XyM3IbFOb3D9FmeuGQY5rpCoFsQQmhAWSUivU
	WCzu0xWsLLqcl5YjmKHT3EOCGlqeh4IXMYAIB+IYf3H0ZPCOiKfpyyosyMl2a2uaI3KkdqbtMXK
	imJqgOUI1SWByAkwT1rUryksR9nIuzLIfloHTCrskzPhtUNkjp0drGzjLB1UEZSmlxLwAv/I2w7
	lLC/4ZmhaRpjOjpFxvYFhv5BHJKPwlj2qi5/fdtIs4+ZAnUWBYg8XldgdJ7TS77IfyoeqW12CY3
	AquLB2cEj0XyF1yDA4SM=
X-Received: by 2002:a17:90b:4d01:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b8e0647c76mr4842848a91.22.1797254385371;
        Mon, 14 Dec 2026 05:19:45 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm18042445a91.0.2026.12.14.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:19:44 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	zxyan0222@gmail.com,
	rohan.g.thomas@altera.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2] net: stmmac: dwmac-socfpga: complete cross-timestamp on ATSNS
Date: Mon, 14 Dec 2026 20:19:39 +0700
Message-ID: <20261214131939.1293092-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179725183259.3136.10270169650369868891@kernel.org>
References: <20261211123621.939253-1-jjc@jclark.com> <179725183259.3136.10270169650369868891@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051946_948787_0DCC4FA7 
X-CRM114-Status: GOOD (  11.49  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Could this interleaving happen?

Yes, in principle, once the handler drains the FIFO on XGMAC (see
below), but this patch neither causes nor widens it.

When stmmac_enable() disables a channel, it clears
STMMAC_FLAG_EXT_SNAPSHOT_EN under aux_ts_lock without waiting for a
handler that already saw the flag set to finish draining the FIFO.

That gap is in common code, not specific to XGMAC: on GMAC4,
timestamp_interrupt() has the same window against intel_crosststamp()
if it entered before the disable and already passed both flag checks.

> The race seems to become reachable once "net: stmmac: xgmac: deliver
> external timestamp events" makes the handler read
> XGMAC_TIMESTAMP_STATUS.

Yes. In net-next today the handler reads 0xb20, so it never drains the
FIFO on XGMAC. Once that series is applied, the window exists with or
without this patch.

> The cover letter also mentions a separate fix to the generic aux
> snapshot handler, to be sent by Zxyan Zhu. Will that fix close this
> window, or does the handler also need to be serialized against
> smtg_crosststamp()?

Zhu's patch does not close it: it only checks that the PTP_ACR channel
mask is non-zero before ilog2(). An in-flight handler can still read
PTP_ACR before stmmac_enable() clears the mask, or after
smtg_crosststamp() arms its internal trigger.

Nothing is needed in smtg_crosststamp(), which now holds aux_ts_lock
throughout. A separate fix in common code should serialise the handler
with the disable path in stmmac_enable() before aux_ts_lock is
released, covering smtg_crosststamp() and intel_crosststamp() alike.

James

