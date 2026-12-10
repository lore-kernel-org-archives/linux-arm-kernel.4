Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677D2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y5BrXBbp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FpRDzhEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ouc4zzYAwajYl896MzCuVxM5EkgcHEUKqoUT3iiOOs=; b=Y5BrXBbp63HECg88kuULRoS6YG
	EOuxNWDsxJYxpRbEH8nY7S626ODoq5CBXcff4K1syIxvFXjnpFrOFjEVZeb3bh5u5pbdFQZbfx7Ah
	wj/IBGbrKNsHHmedTSQlPyIDMunwRAwc90sJX5nh38ExBI+PQvEdDS4Sf5NY+uEHxqnTSUMbY9RJN
	rZp4AL8VrXaxnDLCn7dQ/YYpO6UXDJ98izmqHX2MBJapJRqZZn3rxmJU4a8RWNtiSNiudrXVV2weN
	hKGb3NO/qxeG+1mHBhgBeGYaXAywnx8QWmvHJEhC4vtt349zFsoA5aNLDUhC7NtbQN5GnfXBzebUy
	JyI9Bxuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhxs-0000000G8pG-01S3;
	Thu, 10 Dec 2026 17:29:56 +0000
Received: from omta40.uswest2.a.cloudfilter.net ([35.89.44.39])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhxp-0000000G8o4-42Zn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:29:55 +0000
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id bY8KxeKbGyb4YbhxcxG7Dr; Thu, 10 Dec 2026 17:29:40 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bhxbxMhqlDPUgbhxbx6ss7; Thu, 10 Dec 2026 17:29:39 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b1ae184
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10
 a=lDvSY8DyhF8K5EzcO_MA:9 a=CjuIK1q_8ugA:10 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=6ouc4zzYAwajYl896MzCuVxM5EkgcHEUKqoUT3iiOOs=; b=FpRDzhEbhyqyJA+GEhooaci6/7
	fWyGWymT6YrlajoWo5buzeW8GeMiQQvj2wRqpSVXu7bMAlmCnKKKfJQFjXRYTAB3irAzMQ4fTTLz9
	s0+4A6P0KfCLIsWrfmZgvFe47szfS1Wh+NlIT0XTCI0nfukKtR85poiQnPeZh1iQv+mHVNq1CUJ+d
	xUr/utVm+aCquOK1DvWHk5I+55URFYHH8OWy7yobamzcapfQDVTO5fbBNH1EpgtM0pXZHHSK9wZTK
	jn0wPLF07336Tu2tGIMV43f+IyKoLY80DH3Bl29WUWhH2bXocsm4lDibrOKb/r/gUqQjrPG72blpg
	51aR6d3g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45326 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbhxb-000000044i6-0Vjm;
	Thu, 10 Dec 2026 22:59:39 +0530
Date: Thu, 10 Dec 2026 09:29:38 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Emfox Zhou <emfox@debian.org>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
Message-ID: <4147d54c-4e49-4cf0-a84a-fddde562c17a@roeck-us.net>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-3-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210085155.7-3-emfox@debian.org>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbhxb-000000044i6-0Vjm
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45326
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 29
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfKMmErJQfYcjw0HxG6cXGhrL+xjeEePdd4KbrFWjo/CYfE/XJw8sCF4vztTjHNS6GaffQkjEJjgUIeo0iIQBVPp8mej4kFhRYNRoOEjx9+mPE+Qt6GbS
 3FU6Gi3ksl/AegL3JYMeT3dCIUaLhktNxL9iCVw3d6sP07QsqJTW2JnRpU/1VKMScDjE80Y0M386z+zfST2o7aPoLPwfSFdTuEtDA2PGtXYrTl21r1bzI8rU
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_092954_041330_ED487F57 
X-CRM114-Status: UNSURE (   8.37  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:51:55PM +0800, Emfox Zhou wrote:
> The block sits at 0x1f006000.  Writing 1 to the kick register loads the
> counter and starts the countdown; a zero timeout disarms it.  The current
> count cannot be read back, so the driver caches the timeout it programmed
> and a ping simply loads the counter again.
> 

That does not describe the driver.

> The node is already in the SoC devicetree that is under review.

This would be appropriate for a comment, but not for a patch description.

Either case, as has been pointed out, this watchdog is already supported
with an existing driver (drivers/watchdog/msc313e_wdt.c). Please add support
for this specific device to that driver (if that is even needed).

Thanks,
Guenter

