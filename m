Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58954606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZxbRWA2A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=iTszmovp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=; b=ZxbRWA2AJrm5m/htq44vftIabn
	aOLbZ7YnfCz3nZVupeSCboNBQEGQsJhIpF74m9IFgQYAz7JZSEnhnnLGGe6R3xbC4zEU53dQw13IG
	CmXlA5H1ehOdwG7Ubk3JCXsMYN/wFzbh6KlRjs4Dup26rBfshVJHUQX8rqV6UPDW5IM9DDXxebB5F
	FGyRCCstz7m2Efs2WkJuIjXCvBLHH+PfHK/pcXFMM0/FUWiw2h6esqIV0OJ5ZnrR3UdQfV0E7qLxT
	SmdEQzEur3F4ifjZeGtF3R34t8bX66qyC4OxDE2HP1UHUgbXl47OdWMzTDL/NNBFMdUdOPnvc2DhZ
	5tS+a6Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai8y-00000007jms-1GWy;
	Mon, 07 Dec 2026 23:29:16 +0000
Received: from omta036.useast.a.cloudfilter.net ([44.202.169.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai8v-00000007jlk-21QR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:29:14 +0000
Received: from eig-obgw-5002b.ext.cloudfilter.net ([10.0.29.226])
	by cmsmtp with ESMTPS
	id afSRx8ETe4vCDai8kx9Lno; Mon, 07 Dec 2026 23:29:02 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ai8jxtMoR2M28ai8jxNGXl; Mon, 07 Dec 2026 23:29:01 +0000
X-Authority-Analysis: v=2.4 cv=ff+ty1QF c=1 sm=1 tr=0 ts=6b17413d
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=utsJVfWauTlvaXfUhzYA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=jpeUG+N236pv4R85CHcm438YIPBFOKZvFS7Sj7usU+g=; b=iTszmovphyd51RKMeghuNAPotX
	q6py9bFjPzBxfP28p2mP7Pc8bXvF8lQ+wBbnY3ZvCTJ7Jd6BtxSZPikOtFHh8qy8wu2rGvZVPO/Zj
	9+0mUzezuTYUWgUR7+8ysgDyY7tXb6GCZBGNsktl91CwnH9m0isbfqtdWjTSxvqCuGiSQeJ3emC+8
	CT0Yha7XYFmobIIIWdqH6WO9rVc+KA8RujEFjU3nTHHkqMejyB/Dvx4gLRZx93IrE5Aqllt1IcyrG
	+KGbyPeXGDU9aoLyIQ8/tU96lViq5OAZ7wl43N2n5ZGja1ycDN0TDHGuznsvffBA8AaMC7utNh5cB
	ZMfhRK+g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39952 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xai8j-00000000PSM-01Mg;
	Tue, 08 Dec 2026 04:59:01 +0530
Date: Mon, 7 Dec 2026 15:29:00 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>, linux-hwmon@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org
Subject: Re: [PATCH] hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before
 scaling by clk_rate
Message-ID: <0dcae927-2878-4470-86ff-be40e4ac5dbe@roeck-us.net>
References: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xai8j-00000000PSM-01Mg
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39952
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 50
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfLOZmJu4ny937l8QF6RSDSAZh8/xihxw2/Q+gyNNUvKMMElvBh0rTZdznzyVIwbsS5nrL3ZOnF/Ecp/qDWl5L8dsKyNELV2lPIaSaILXDb57+qVtp7zj
 LSDVjEBtmSYkYyQZzB54wIE3P6yq121YAnIc5y5I6wleZqayXM4YeThuIIs3Zp3fGuY6f/qzeqnqtco9B+VlZQHRuLXPCRsTqNHUlhKgbbMydTVekHL6PJRe
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_152913_582650_0084AA43 
X-CRM114-Status: UNSURE (   5.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.4 (-)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:03:42PM -0600, Weidong Wang wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> aspeed_pwm_apply() limits the period to ULLONG_MAX / clk_rate so that
> the multiplication by clk_rate cannot overflow, but multiplies the
> unclamped duty cycle by clk_rate. For a very long period and duty cycle
> the product wraps and a wrong duty point is programmed instead of 100%.
> 
> Clamp the duty cycle to the limited period before the multiplication.
> 
> Found by a static analysis tool.
> 
> Fixes: 7e1449cd15d1 ("hwmon: (aspeed-g6-pwm-tacho): Support for ASPEED g6 PWM/Fan tach")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Applied.

Thanks,
Guenter

