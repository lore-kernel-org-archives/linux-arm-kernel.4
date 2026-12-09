Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F52B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ti2sP5bL;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=d6nipS9R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cIla6+jMBgkC/NiS3cm+6cn/HmvK8B90By1ZADM03Qg=; b=ti2sP5bL8FlzMe
	4r9XcynF8bvDm2/V+s9YeL0nqe1WFtvbAUJzZGqtH7Bs/GfR8QudiVQVajzZBY6ahlcZbD5Rl0tvW
	pOEZNVylwLA9Ssp3HTpnt7aM7azMozWZOSF//+femP43o2It6zGdg1UUgSEb5lWAQtX19boyUGc7s
	UUCW/Of6pM4K+IXMFr6+Yq2YvUvf1gYYtcSE1Ojnwccb4HLUh3GcJdL9qOvd3He8cTvYQkxkeW7iC
	u6QhR8OchQA8ux7VuOs1LUP6sIgcf++GzaCrNkGgBogq6oSw7lNGl7R1AUsO+LNRaV0hbrFKX8frG
	ZwNrPRULtx35VIS4IChg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJU3-0000000CQ2a-17mu;
	Wed, 09 Dec 2026 15:21:31 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJU0-0000000CQ01-1RK2
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:21:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=cIla6+jMBgkC/NiS3cm+6cn/HmvK8B90By1ZADM03Qg=; b=d6nipS9R+a3/LE0Wp3HuTSqNqS
	MTj1GvfPStUP/r4ygclY7EMU3RR4yPii7HmAQxmDMDkNLoJWR1a2yv3Fh/ev2hcWvxF1/Ian9u+jH
	ULBEHTWot0LfCROWG4IdjiVkTVVWSTLdRCBRdn5XmKBs2qPTEawKsNbWgIHKQ8VF9pih4nbtlHEHp
	GPyn4UAFvOJkM4c9cxCs4MslJbtFaGHSzARQTNK6nk3jn7Mdro4FLCzLfPY/72pomRWd2orJGEnJc
	hrhsMNkNk5HkLF4kwRly/V7AgrP4cBsA05G64iVVXzV5S4VISKohNNTukUvMkRNRsmk5IBGyjzAxR
	4KMIymxg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbJTp-00793r-0q;
	Wed, 09 Dec 2026 15:21:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: daniel@thingy.jp
Cc: arnd@arndb.de,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	krzk+dt@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	romain.perier@gmail.com
Subject: Re: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON 65S535D Pro
Date: Wed,  9 Dec 2026 23:21:05 +0800
Message-ID: <20261209152105.8-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
References: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072128_384642_3FCC09F4 
X-CRM114-Status: GOOD (  10.48  )
X-Spam-Score: -4.4 (----)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

On the IP question: they are not the same block nor a variant of it -- I do
not think a driver could be made to match with small changes -- but they are
clearly the same series, and a lot of the behaviour carries over, so your
drivers are a very useful reference for the M7642 side.  I would be glad to
help with the cleanup and maintenance of that pile of commits, but I have no
hardware to actually verify anything on, so for now I am of limited use
there.

On ethernet: I had a first look and did not find anything flushing the DMA
path, so that may well be exactly what is missing.  I will dig into it
slowly.  Thanks for the pointer.

Best regards,
Emfox

