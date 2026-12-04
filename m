Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656AB606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5602v1d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=IPBMLAw9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0P79EcVopPxGOvriPgEnaPG1RM3Qdi1QPCFLyBEk9Eo=; b=s5602v1dI/uxHwWtOV7He9pZXP
	WObu6aipKHtC0Q9WgsqDMFGP2TE6A3ACgBVXGpZGXa94yiusftv/zsT8Hmxdcv6RcOXxXr/2Bd0Va
	EoBZtEeIBt1wSIc59POiXiIC9GPeoBHYQPi3Yv89qMwG1hcM+kPHDr8pSN55w62duOLZ7qHANJs6w
	pRC56nFvxAsEbYvrPE+tZrX1nm5cjfFLrXPuwcSClo5/6XvKe9fn3vmWhTtYmvSznMGkViNW7/2Vu
	OdBaFpZPTx2Hv2nIc7rYT6+YqdqXgZkQwf0wF1tRwI4grozLV0/m0pnrj1ru2/OXOb3Ws4U4qzVGP
	p18FV1gQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLvB-0000000GiE9-309Y;
	Fri, 04 Dec 2026 05:33:26 +0000
Received: from omta38.uswest2.a.cloudfilter.net ([35.89.44.37])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLum-0000000Gi8d-2qQk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 05:33:02 +0000
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ZEqRxoorAVK9UZLuWxUHsT; Fri, 04 Dec 2026 05:32:44 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ZLuVxJcqrZHbuZLuVxoROk; Fri, 04 Dec 2026 05:32:44 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b12507c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=Byx-y9mGAAAA:8
 a=9MDRqcYBW4wMODXjstkA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=0P79EcVopPxGOvriPgEnaPG1RM3Qdi1QPCFLyBEk9Eo=; b=IPBMLAw9VIHLJHLbWgC8J5Vi1E
	9f/XcR0Zg3GEUSAHZrw9t6XOZ8vW2yRQ0jqW0kWIsWLCF4qpVLq3GKHHjlQrT+W3nBE5CvUUPiNHN
	oOW+AYmtPMm0YbK8spdLHPz3oVQMgaj/ZV+WeB+9jNi5DWbEZ5+JjQm85pXJhQdOIuUHvT+fO1SO0
	CuRFkvSUthgQDekNzjMIHuTDXKsXDYYMpHwQQ5K1HnlwDagKu6+SorEC45pMLJ4VnKwZd4pgJsMQ5
	AoGUD/YMNsU6UPexTuRGIRJ/3nCMNo5aWjOa9di30Y0GOdW1HPwftEL75KIn/hcCYqgxzjfNx5qFR
	9kqEQP0A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:40968 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xZLuV-00000000b1M-0zxG;
	Fri, 04 Dec 2026 11:02:43 +0530
Date: Thu, 3 Dec 2026 21:32:42 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Liviu Dudau <liviu.dudau@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	linux-hwmon@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH] hwmon: (vexpress) use IS_ENABLED() for
 CONFIG_REGULATOR_VEXPRESS
Message-ID: <9266c6b4-b544-4403-af51-5d313f6e3a7d@roeck-us.net>
References: <179635096045.74470.14679551183623100373@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635096045.74470.14679551183623100373@163.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xZLuV-00000000b1M-0zxG
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:40968
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIVpre0jbWYpioebkC+1bcv9Wx9q8/rCKggz/TEuti3s9C/j9lpGgI6T4qklrnZe5O+s2n0MlEf4zz3ENcjcxo8Ly3H8NEh0MbDtv7slYdrgDLf952Bf
 wWvxU4Dt6PMF1lH8Sjjfp+XX5RNuLStJpzemnsnl5k17iqo3CmVLUR0V/Unas//3xXY/1KzSOI39R9n0UUbob+kKodgmBRoOJ3FB69Nard0P9uVzfjx8ri9i
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_213300_797832_B5C19B76 
X-CRM114-Status: UNSURE (   6.88  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 10:22:40AM +0800, Pengpeng Hou wrote:
> Both the Versatile Express regulator and hwmon drivers match the voltage
> node. The hwmon driver is intended to expose voltage only when the
> regulator driver is not configured; its current guard still claims
> voltage when the regulator is modular.
> 
> Use IS_ENABLED for the voltage attributes and match entry. The other
> hwmon sensors remain available.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 48ed88772446 ("hwmon: Versatile Express hwmon driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied.

Thanks,
Guenter

